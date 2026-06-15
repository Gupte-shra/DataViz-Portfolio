# load the shinydashboard package
library(shiny)
#install.packages('shinydashboard')
require(shinydashboard)
library(ggplot2)
library(dplyr)

#Cleaning the dataset and considering the above average popularity of the songs

dfdataset <- read.csv('dataset.csv',stringsAsFactors = F,header=T)
dfdataset <- subset(dataset, !(popularity >= 0 & popularity <= 75) )
header <- dashboardHeader(title = "Top Music on Spotify") 

sidebar <- dashboardSidebar(
  sidebarMenu(
    menuItem("Dashboard", tabName = "dashboard", icon = icon("dashboard")),
    menuItem("Song Genre", tabName = "Genra", icon = icon("music"))
  )
)

frow1 <- fluidRow(
  valueBoxOutput("Artists")
  ,valueBoxOutput("Albums")
  ,valueBoxOutput("Tracks")
)

frow2 <- fluidRow(
  
  # first box for Distribution by Popularity
  box(
    title = "Distribution by Popularity"
    ,status = "primary"
    ,solidHeader = TRUE 
    ,collapsible = TRUE
    ,plotOutput("Popularity", height = "500px")
  )
  
  # second box for Popularity Features
  ,box(
    title = "Popularity by Danceability and Energy"
    ,status = "primary"
    ,solidHeader = TRUE 
    ,collapsible = TRUE 
    ,plotOutput("Danceability", height = "500px")
  ) 
  
)

frow3 <- fluidRow(
  
  # first box for Loudness VS Popularity 
  box(
    title = "Loudness VS Popularity "
    ,status = "primary"
    ,solidHeader = TRUE
    ,collapsible = TRUE
    ,plotOutput("Loud", height = "500px")
  )
  
  # second box for the Speechiness VS Popularity 
  ,box(
    title = "Speechiness VS Popularity "
    ,status = "primary"
    ,solidHeader = TRUE
    ,collapsible = TRUE
    ,plotOutput("Speech", height = "500px")
    
  )
  
)

frow4 <- fluidRow(
  
  # first box for the Valence VS Popularity 
  box(
    title = "Valence VS Popularity "
    ,status = "primary"
    ,solidHeader = TRUE
    ,collapsible = TRUE
    ,plotOutput("Valence", height = "500px")
  )

  # second box for Correlation Matrix
  ,box(
    title = "Corelation "
    ,status = "primary"
    ,solidHeader = TRUE
    ,collapsible = TRUE
    ,plotOutput("Corplot", height = "500px")
  )
  
)
frow5 <- fluidRow(
  tabBox(
    title = "Account Data Table"
    ,width = 10
    ,id = "dataTabBox"
    ,tabPanel(
      title = "Revenue1"
      ,dataTableOutput("salesbymodel")
    )
    ,tabPanel(
      title = "Revenue2"
      ,dataTableOutput("salesbyquarter")
    )
    ,tabPanel(
      title = "Revenue3"
      ,dataTableOutput("prioryearsales")
    )
  )
)


# combine the three fluid rows to make the body
body <- dashboardBody(frow1, frow2, frow3, frow4)

ui <- dashboardPage(header, sidebar, body, skin='green')

# create the server functions for the dashboard  
server <- function(input, output) { 
  
  total.artists <- dfdataset %>%
    summarize(total_artists = n_distinct(artists))
  total.albums <- dfdataset %>%
    summarize(total_albums = n_distinct(album_name))
  total.tracks <- dfdataset %>%
    summarize(total_tracks = n_distinct(track_name))
  
  
  output$Artists <- renderValueBox({
    valueBox(
      formatC(total.artists, format="d", big.mark=',')
      ,'Artists'
      ,icon = icon("A" , lib='glyphicon')
      ,color = "black")
    
    
  })
  
  output$Albums <- renderValueBox({
    
    valueBox(
      formatC(total.albums, format="d", big.mark=',')
      ,'Albums'
      ,icon = icon("A",lib='glyphicon')
      ,color = "black")
    
  })
  
  output$Tracks <- renderValueBox({
    
    valueBox(
      formatC(total.tracks, format="d", big.mark=',')
      ,'Tracks'
      ,icon = icon("T",lib='glyphicon')
      ,color = "black")
    
  })
  
  output$Popularity <- renderPlot({ ggplot(dfdataset, aes(x = popularity)) + 
      geom_histogram(binwidth = 1, fill = "green", color = "black") + 
      xlab("Popularity") + 
      ylab("Count") + 
      ggtitle("Distribution of Popularity")})
  
  output$Danceability <- renderPlot({
    ggplot(dfdataset, aes(x = danceability, y = energy, color = popularity)) + 
      geom_point() + 
      xlab("Danceability") + 
      ylab("Energy") + 
      ggtitle("Danceability vs. Energy by Popularity") + 
      theme(legend.position = "bottom")
  })
  
  output$Loud <- renderPlot({
    ggplot(dfdataset, aes(x = factor(popularity), y = loudness, fill = factor(popularity))) + 
    geom_boxplot() + 
    xlab("Popularity") + 
    ylab("Loudness") + 
    ggtitle("Loudness across Popularity Levels") + 
    theme(legend.position = "none")
})
  
output$Speech <- renderPlot({
  ggplot(dfdataset, aes(x = factor(popularity), y = speechiness, fill = factor(popularity))) + 
  geom_boxplot() + 
  xlab("Popularity") + 
  ylab("Speechiness") + 
  ggtitle("Speechiness across Popularity Levels") + 
  theme(legend.position = "none")
})


output$Valence <- renderPlot({
  ggplot(dfdataset, aes(x = factor(popularity), y = valence, fill = factor(popularity))) + 
  geom_boxplot() + 
  xlab("Popularity") + 
  ylab("Valence") + 
  ggtitle("Valence across Popularity Levels") + 
  theme(legend.position = "none")
})

output$Corplot <- renderPlot({library(corrplot)
  numeric_cols <- dfdataset %>% select_if(is.numeric)
  corr_matrix <- cor(numeric_cols, use = "complete.obs")
  corrplot(corr_matrix, method = "color", tl.cex = 0.8, number.cex = 0.7, addCoef.col = "black")})

output$shareBar <- renderPlot({
  ggplot(data = dfBank, 
         aes(x=Region, y=Revenue, fill=factor(Product))) + 
    geom_bar(position = "dodge", stat = "identity") + ylab("Revenue (in Euros)") + 
    xlab("Region") + theme(legend.position="bottom" 
                           ,plot.title = element_text(size=15, face="bold")) + 
    ggtitle("Revenue by Region") + labs(fill = "Product")
  
})


output$salesbymodel <- renderDataTable(dfBank %>% group_by(Account) %>% summarize('Expected Revenue' = sum(Revenue)))
output$salesbyquarter <- renderDataTable(dfBank %>% group_by(Region) %>% summarize('Expected Revenue' = sum(Revenue)))
output$prioryearsales <- renderDataTable(dfBank %>% group_by(Product) %>% summarize('Expected Revenue' = sum(Revenue)))



output$NameBox <- renderInfoBox({
  infoBox(
    title = "Date"
    ,value = Sys.Date()
    ,color = "purple"
    ,icon = icon("tachometer")
  )
})

}

shinyApp(ui, server)