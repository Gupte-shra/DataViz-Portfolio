# 🎵 Spotify Top Music Analysis

An analysis of top tracks on Spotify, delivered as **both** an interactive R Shiny dashboard and a Tableau visualization.

## Highlights
- Filters tracks by **popularity** to focus on top performers
- Explores **genre, artists, albums, and track** counts via KPI boxes
- Examines audio features — **danceability, energy, tempo** — and their relationships
- Communicates findings for a non-technical audience

## Files
| File | Description |
|------|-------------|
| `RShiny.R`, `Rshiny_Assignment.R` | R Shiny application code |
| `dataset.csv` | Raw Spotify tracks dataset |
| `dfdataset.csv` | Cleaned/filtered dataset (above-average popularity) |
| `Final SPOTIFY.twb` | Tableau workbook |
| `reports/TopMusicSpotify.pdf` | Presentation of findings |
| `reports/*.png` | Dashboard preview screenshots |

## Run the Shiny app locally
```r
install.packages(c("shiny", "shinydashboard", "ggplot2", "dplyr"))
shiny::runApp("RShiny.R")
```

> The Tableau workbook (`.twb`) requires Tableau Desktop. See the PDF in `reports/` for a static view.
