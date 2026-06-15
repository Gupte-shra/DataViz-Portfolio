# 🏦 Banking Analysis Dashboard (R Shiny)

An interactive **R Shiny** dashboard for exploring banking revenue performance.

## Features
- **KPI value boxes:** total profit account, market share, and profit margin
- **Revenue per Account** and **Revenue per Product** bar charts
- Regional breakdown of revenue
- Built with `shiny`, `shinydashboard`, `ggplot2`, and `dplyr`

## Files
| File | Description |
|------|-------------|
| `app.R` | Full Shiny application (UI + server) |
| `bank.csv` | Sample banking dataset (account, product, region, revenue) |

## Run it locally
```r
install.packages(c("shiny", "shinydashboard", "ggplot2", "dplyr"))
shiny::runApp("app.R")
```
