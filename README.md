# QR Generator

Aplicacion web para generar codigos QR personalizados, construida con Ruby y Sinatra.

## Requisitos

- Ruby 3.0+
- Bundler

## Instalacion

```bash
git clone <repo-url>
cd qr-generator
bundle install
```

## Uso

```bash
ruby app.rb
```

Abre [http://localhost:3000](http://localhost:3000) en tu navegador.

## Funcionalidades

- **Multiples tipos de QR**: texto, URL, email y WiFi
- **Colores personalizables**: color del codigo y del fondo
- **Fondo transparente** (SVG)
- **Formatos**: SVG y PNG
- **Niveles de correccion de errores**: L (7%), M (15%), Q (25%), H (30%)
- **Descarga directa** del archivo generado

## Stack

- [Sinatra](https://sinatrarb.com/) - framework web
- [rqrcode](https://github.com/whomwah/rqrcode) - generacion de QR
- [chunky_png](https://github.com/wvanbergen/chunky_png) - exportacion a PNG
- [Puma](https://puma.io/) - servidor HTTP

## Estructura

```
qr-generator/
├── Gemfile
├── app.rb
└── views/
    └── index.erb
```

## API

### POST /generate

Genera un codigo QR.

| Parametro  | Tipo   | Default  | Descripcion                              |
|------------|--------|----------|------------------------------------------|
| `data`     | string | -        | Contenido del QR (requerido)             |
| `format`   | string | `svg`    | Formato de salida: `svg` o `png`         |
| `size`     | int    | `300`    | Tamano en px (solo PNG)                  |
| `color`    | string | `000000` | Color del QR (hex sin #)                 |
| `bg_color` | string | `ffffff` | Color de fondo (hex sin #, `none` = transparente) |
| `level`    | string | `m`      | Correccion: `l`, `m`, `q`, `h`          |

Respuesta JSON:

```json
{
  "format": "svg",
  "data": "<svg>...</svg>"
}
```

## Autor

Hecho por **Alfonso Altamar** ([@aaltamar12](https://github.com/aaltamar12))

## Licencia

MIT License

Copyright (c) 2026 Alfonso Altamar

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
