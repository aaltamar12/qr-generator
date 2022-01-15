require "sinatra"
require "rqrcode"
require "base64"

set :port, 3000
set :bind, "0.0.0.0"

get "/" do
  erb :index
end

post "/generate" do
  content_type :json

  data = params[:data]&.strip
  halt 400, { "Content-Type" => "application/json" }, { error: "No data provided" }.to_json if data.nil? || data.empty?

  size = params[:size]&.to_i || 300
  size = [[size, 100].max, 1000].min

  color = params[:color] || "000000"
  bg_color = params[:bg_color]
  bg_color = "ffffff" if bg_color.nil? || bg_color.empty?
  transparent_bg = bg_color == "none"
  format = params[:format] || "svg"
  level = (params[:level] || "m").to_sym
  level = :m unless %i[l m q h].include?(level)

  qr = RQRCode::QRCode.new(data, level: level)

  case format
  when "svg"
    svg_opts = {
      module_size: 6,
      shape_rendering: "crispEdges",
      color: color
    }
    svg_opts[:fill] = bg_color unless transparent_bg
    svg = qr.as_svg(**svg_opts)
    svg = svg.sub(/<\?xml[^?]*\?>/, "").strip
    if svg =~ /width="(\d+)" height="(\d+)"/
      w, h = $1, $2
      svg = svg.sub("<svg ", "<svg viewBox=\"0 0 #{w} #{h}\" ")
    end
    { format: "svg", data: svg }.to_json
  when "png"
    png = qr.as_png(
      size: size,
      border_modules: 2,
      color: ChunkyPNG::Color.from_hex("##{color}"),
      fill: transparent_bg ? ChunkyPNG::Color::TRANSPARENT : ChunkyPNG::Color.from_hex("##{bg_color}")
    )
    encoded = Base64.strict_encode64(png.to_s)
    { format: "png", data: "data:image/png;base64,#{encoded}" }.to_json
  else
    halt 400, { error: "Invalid format" }.to_json
  end
rescue => e
  content_type :json
  halt 400, { error: e.message }.to_json
end
