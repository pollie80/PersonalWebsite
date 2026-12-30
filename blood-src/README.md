# The /blood version

The same site as the main page, written in [Blood](https://github.com/anomalyco/blood) with [blood-web](https://github.com/anomalyco/blood-web).
Blood writes the HTML at build time, then runs as WebAssembly in the browser for the language, theme, menu, photos and copy button.

It uses the main site's stylesheet, images and translations. Blood is an early pre-alpha, so the versions are pinned.

| File | What it holds |
|---|---|
| `page/state.blood` | What the page remembers and how clicks change it |
| `page/draw.blood` | The HTML |
| `page/text.blood` | All text, generated from the main site by `text.mjs` |
| `page/exports.blood` | The functions the browser calls |
| `site/main.blood` | Writes the finished files to `../blood` |

## Rebuild

Run these from the repository root. Docker has to be running.

    node blood-src/text.mjs
    docker build -t blood-site blood-src
    docker run --rm -v "${PWD}:/site" blood-site

Project names, dates, skill tags and links are written directly in `page/draw.blood`, so change those in both places.
