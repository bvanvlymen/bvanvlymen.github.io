# BesHandyman card images

Source for the two images the site uses for BesHandyman. Nothing in this folder is deployed.

| Image | Size | Used for |
| :--- | :--- | :--- |
| `public/images/beshandyman.png` | 1600×900 | Project card on the homepage |
| `public/images/beshandyman-og.png` | 1200×630 | Link previews (Open Graph and X) for the BesHandyman page |

- `card.html` draws both on a canvas: `#card` for the homepage card, `#og` for the link preview (same layout with tighter vertical spacing).
- `field.png` is the background glow, without the grid or any text. The grid and everything else are drawn on top.
- `render.sh` renders both views with headless Chromium and writes them to `public/images/`.

## Regenerate

```bash
bash design/beshandyman-card/render.sh
```

It needs headless Chromium (Playwright's `chrome-headless-shell` is found automatically, or set `CHROME=/path/to/chrome`) and the Liberation Sans font (`fonts-liberation` on Ubuntu). Commit the two PNGs afterwards; pushing to `main` deploys them.

To preview while editing, open `card.html#card` or `card.html#og` in Chrome.

## Editing

All content is in `draw()` in `card.html`.

- **Badge:** change `'BUILD IN PROGRESS'`, for example to `'LIVE'`. The pill keeps its right edge and resizes to fit the text.
- **Other text:** each line keeps its font size, letter spacing, and anchor (the left margin, the centre of its box or pill, or the right edge), so a changed string stays aligned.

The sizes, spacing, and positions were measured from the original card (commit `6e9984c`), so this redraw matches it apart from the capital B in BesHandyman and the badge's even padding.
