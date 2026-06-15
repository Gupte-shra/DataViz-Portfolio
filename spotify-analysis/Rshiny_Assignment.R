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
    menuItem("Overview", tabName = "overview", icon = icon("dashboard")),
    menuItem("Popularity Analysis", tabName = "Popularity", icon = icon("star")),
    menuItem("Liveliness Analysis", tabName = "Liveness", icon = icon("headphones")),
    menuItem("key", tabName = "Trackkey", icon = icon("compact-disc")),
    menuItem("Go to Playlist", icon = icon("music"),
             href = "https://open.spotify.com/")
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
  # first box for the Top 10 Artists by Popularity
  ,box(
    title = "Top 10 Artists by Popularity "
    ,status = "primary"
    ,solidHeader = TRUE
    ,collapsible = TRUE
    ,plotOutput("Top10", height = "500px")
  )
  
)
 
frow6 <- fluidRow(
  tabBox(
    title = "Music Data Table"
    ,width = 6
    ,id = "dataTabBox"
    ,tabPanel(
      title = "Combo1"
      ,dataTableOutput("Albumbyartists")
    )
    ,tabPanel(
      title = "Combo2"
      ,dataTableOutput("AlbumbyTrack")
    )
    ,tabPanel(
      title = "Combo3"
      ,dataTableOutput("TrackbyArtist")
    )
    ,tabPanel(
      title = "Combo4"
      ,dataTableOutput("GenrebyArtist")
    )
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

frow7 <- fluidRow(
  
  # first box for Distribution by Liveliness
  box(
    title = "Distribution by Liveliness"
    ,status = "primary"
    ,solidHeader = TRUE 
    ,collapsible = TRUE
    ,plotOutput("Live", height = "500px")
  )
  
  # second box for Liveliness Features
  ,box(
    title = "Liveliness by Danceability and Energy"
    ,status = "primary"
    ,solidHeader = TRUE 
    ,collapsible = TRUE 
    ,plotOutput("Livedance", height = "500px")
  ) 
  
)

frow8 <- fluidRow(
  
  # first box for Loudness VS Liveliness 
  box(
    title = "Loudness VS Liveliness "
    ,status = "primary"
    ,solidHeader = TRUE
    ,collapsible = TRUE
    ,plotOutput("LiveLoud", height = "500px")
  )
  
  # second box for the Speechiness VS Popularity 
  ,box(
    title = "Speechiness VS Liveliness "
    ,status = "primary"
    ,solidHeader = TRUE
    ,collapsible = TRUE
    ,plotOutput("LiveSpeech", height = "500px")
    
  )
  
)

frow9 <- fluidRow(
  
  # first box for the Valence VS Popularity 
  box(
    title = "Valence VS Liveliness  "
    ,status = "primary"
    ,solidHeader = TRUE
    ,collapsible = TRUE
    ,plotOutput("LiveValence", height = "500px")
  )
  
  # second box for Correlation Matrix
  ,box(
    title = "Corelation "
    ,status = "primary"
    ,solidHeader = TRUE
    ,collapsible = TRUE
    ,plotOutput("LiveCorplot", height = "500px")
  )
  
)
frow10 <- fluidRow(
  
  # first box for the Top 10 Artists by Popularity
  box(
    title = "Top 10 Artists by Liveliness "
    ,status = "primary"
    ,solidHeader = TRUE
    ,collapsible = TRUE
    ,plotOutput("LiveTop10", height = "500px")
  )
  
  # second box for Tempo Distribution by key
  ,box(
    title = "Tempo Distribution by liveness "
    ,status = "primary"
    ,solidHeader = TRUE
    ,collapsible = TRUE
    ,plotOutput("LiveTempo", height = "500px")
  )
)

frow11 <- fluidRow(
  
  # first box for Distribution by key
  box(
    title = "Distribution by key"
    ,status = "primary"
    ,solidHeader = TRUE 
    ,collapsible = TRUE
    ,plotOutput("key", height = "500px")
  )
  
  # second box for key Features
  ,box(
    title = "key by Danceability and Energy"
    ,status = "primary"
    ,solidHeader = TRUE 
    ,collapsible = TRUE 
    ,plotOutput("Gendance", height = "500px")
  ) 
  
)

frow12 <- fluidRow(
  
  # first box for Loudness VS key 
  box(
    title = "Loudness VS key "
    ,status = "primary"
    ,solidHeader = TRUE
    ,collapsible = TRUE
    ,plotOutput("GenLoud", height = "500px")
  )
  
  # second box for the Speechiness VS key 
  ,box(
    title = "Speechiness VS key "
    ,status = "primary"
    ,solidHeader = TRUE
    ,collapsible = TRUE
    ,plotOutput("GenSpeech", height = "500px")
    
  )
  
)

frow13 <- fluidRow(
  
  # first box for the Valence VS key 
  box(
    title = "Valence VS Liveliness  "
    ,status = "primary"
    ,solidHeader = TRUE
    ,collapsible = TRUE
    ,plotOutput("GenValence", height = "500px")
  )
  ,box(
    title = "Tempo Distribution by key "
    ,status = "primary"
    ,solidHeader = TRUE
    ,collapsible = TRUE
    ,plotOutput("GenTempo", height = "500px")
  )
  
  # second box for Tempo Distribution by key

)

# combine the three fluid rows to make the body
body <- dashboardBody(tabItem(tabName = "overview", frow1), 
                      tabItem(tabName = "Populartity", frow2, frow3, frow4, frow6),
                      tabItem(tabName = "Liveness", frow7, frow8, frow9, frow10),
                      tabItem(tabName = "Trackkey", frow11, frow12, frow13))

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
    summary_data <- dfdataset %>%
      group_by(popularity) %>%
      summarize(mean_valence = mean(valence, na.rm = TRUE))
    ggplot(summary_data, aes(x = factor(popularity), y = mean_valence, group = 1, color = factor(popularity))) + 
      geom_line() + 
      geom_point() +
      xlab("Popularity") + 
      ylab("Mean Valence") + 
      ggtitle("Mean Valence across Popularity Levels") + 
      theme(legend.position = "none")
  })
  
  output$Corplot <- renderPlot({library(corrplot)
    selected_cols <- dfdataset %>% select(popularity, danceability, energy, speechiness, loudness)
    corr_matrix <- cor(selected_cols, use = "complete.obs")
    corrplot(corr_matrix, method = "color", tl.cex = 0.8, number.cex = 0.7, addCoef.col = "black")})
  
  output$Top10 <- renderPlot({
    top_artists <- dfdataset %>%
      group_by(artists) %>%
      summarize(avg_popularity = mean(popularity, na.rm = TRUE)) %>%
      arrange(desc(avg_popularity)) %>%
      slice_head(n = 10)
    ggplot(top_artists, aes(x = reorder(artists, avg_popularity), y = avg_popularity)) + 
      geom_bar(stat = "identity", fill = "purple", color = "white") + 
      xlab("Artists") + 
      ylab("Average Popularity") + 
      ggtitle("Top 10 Artists by Average Popularity") + 
      theme(axis.text.x = element_text(angle = 45, hjust = 1))
  })
  
  output$Live <- renderPlot({ ggplot(dfdataset, aes(x = liveness)) + 
      geom_histogram(binwidth = 1, fill = "orange", color = "black") + 
      xlab("Liveliness") + 
      ylab("Count") + 
      ggtitle("Distribution of Liveliness")})
  
  output$Livedance <- renderPlot({
    ggplot(dfdataset, aes(x = danceability, y = energy, color = liveness)) + 
      geom_point() + 
      xlab("Danceability") + 
      ylab("Energy") + 
      ggtitle("Danceability vs. Energy by Liveliness") + 
      theme(legend.position = "bottom")
  })
  
  output$LiveLoud <- renderPlot({
    mean_loudness <- dfdataset %>%
      group_by(liveness) %>%
      summarize(mean_loudness = mean(loudness, na.rm = TRUE))
    ggplot(mean_loudness, aes(x = as.numeric(factor(liveness)), y = mean_loudness, group = 1)) + 
      geom_line() + 
      geom_point() +
      xlab("Liveliness") + 
      ylab("Mean Loudness") + 
      ggtitle("Mean Loudness across Liveliness Levels") + 
      theme_minimal()
  })
  
  output$LiveSpeech <- renderPlot({
    mean_speech <- dfdataset %>%
      group_by(liveness) %>%
      summarize(mean_speech = mean(speechiness, na.rm = TRUE))
    ggplot(mean_speech, aes(x = as.numeric(factor(liveness)), y = mean_speech, group = 1)) + 
      geom_line() + 
      geom_point() +
      xlab("Liveliness") + 
      ylab("Mean Loudness") + 
      ggtitle("Mean Loudness across Liveliness Levels") + 
      theme_minimal()
  })
  
  
  output$LiveValence <- renderPlot({
    summary_data <- dfdataset %>%
      group_by(liveness) %>%
      summarize(mean_valence = mean(valence, na.rm = TRUE))
    ggplot(summary_data, aes(x = factor(liveness), y = mean_valence, group = 1, color = factor(liveness))) + 
      geom_line() + 
      geom_point() +
      xlab("Liveliness") + 
      ylab("Mean Valence") + 
      ggtitle("Mean Valence across Liveliness Levels") + 
      theme(legend.position = "none")
  })
  
  output$LiveCorplot <- renderPlot({library(corrplot)
    selected_cols <- dfdataset %>% select(liveness, danceability, energy, speechiness, loudness)
    corr_matrix <- cor(selected_cols, use = "complete.obs")
    corrplot(corr_matrix, method = "color", tl.cex = 0.8, number.cex = 0.7, addCoef.col = "black")})
  
  output$LiveTop10 <- renderPlot({
    top_artists <- dfdataset %>%
      group_by(artists) %>%
      summarize(avg_liveness = mean(liveness, na.rm = TRUE)) %>%
      arrange(desc(avg_liveness)) %>%
      slice_head(n = 10)
    ggplot(top_artists, aes(x = reorder(artists, avg_liveness), y = avg_liveness)) + 
      geom_bar(stat = "identity", fill = "maroon", color = "white") + 
      xlab("Artists") + 
      ylab("Average liveness") + 
      ggtitle("Top 10 Artists by Average Liveness") + 
      theme(axis.text.x = element_text(angle = 45, hjust = 1))
  })
  
  output$LiveTempo <- renderPlot({
    ggplot(dfdataset, aes(x = liveness, fill = tempo)) + 
      geom_density(alpha = 0.5) + 
      xlab("Density") + 
      ylab("Tempo") + 
      ggtitle("Tempo Distribution by Liveliness") + 
      theme(legend.position = "bottom")
  })
  
  output$key <- renderPlot({ ggplot(dfdataset, aes(x = key)) +
      geom_bar(fill = "skyblue", color = "white") +
      xlab("key") +
      ylab("Count") +
      ggtitle("Distribution of keys") +
      theme(axis.text.x = element_text(angle = 45, hjust = 1))})
  
  output$Gendance <- renderPlot({
    ggplot(dfdataset, aes(x = key, y = danceability, fill = key)) + 
      geom_boxplot() + 
      xlab("key") + 
      ylab("Danceability") + 
      ggtitle("Danceability by key") +
      theme(axis.text.x = element_text(angle = 45, hjust = 1))
  })
  
  output$GenLoud <- renderPlot({
    avg_loudness <- dfdataset %>%
      group_by(key) %>%
      summarize(avg_loudness = mean(loudness, na.rm = TRUE))
    ggplot(avg_loudness, aes(x = reorder(key, avg_loudness), y = avg_loudness, fill = key)) + 
      geom_bar(stat = "identity") + 
      xlab("key") + 
      ylab("Average Loudness") + 
      ggtitle("Average Loudness by key") +
      theme(axis.text.x = element_text(angle = 45, hjust = 1))
  })
  
  output$GenSpeech <- renderPlot({
    ggplot(dfdataset, aes(x = factor(key), y = speechiness, fill = factor(key))) + 
      geom_boxplot() + 
      xlab("key") + 
      ylab("Speechiness") + 
      ggtitle("Speechiness across Liveliness Levels") + 
      theme(legend.position = "none")
  })
  
  
  output$GenValence <- renderPlot({
    summary_data <- dfdataset %>%
      group_by(key) %>%
      summarize(mean_valence = mean(valence, na.rm = TRUE))
    ggplot(summary_data, aes(x = factor(key), y = mean_valence, group = 1, color = factor(key))) + 
      geom_line() + 
      geom_point() +
      xlab("key") + 
      ylab("Mean Valence") + 
      ggtitle("Mean Valence across key Levels") + 
      theme(legend.position = "none")
  })
  
  output$GenTop10 <- renderPlot({
    top_artists <- dfdataset %>%
      count(artists, sort = TRUE) %>%
      top_n(10, n)
    
    ggplot(top_artists, aes(x = reorder(artists, n), y = n)) + 
      geom_bar(stat = "identity", fill = "lightpink", color = "white") + 
      xlab("Artists") + 
      ylab("Number of Tracks") + 
      ggtitle("Top 10 Artists by Track Count") + 
      theme(axis.text.x = element_text(angle = 45, hjust = 1))
  })
  
  output$GenTempo <- renderPlot({
    ggplot(dfdataset, aes(x = tempo, fill = key)) + 
      geom_density(alpha = 0.6) + 
      xlab("Tempo") + 
      ylab("Density") + 
      ggtitle("Tempo Distribution by key")
  })
  output$Albumbyartists <- renderDataTable(dfdataset %>% group_by(artists) %>% summarize('Album Count' = n_distinct(album_name)))
  output$AlbumbyTrack <- renderDataTable(dfdataset %>% group_by(album_name) %>% summarize('Track Count' = n_distinct(track_name)))
  output$TrackbyArtist <- renderDataTable(dfdataset %>% group_by(artists) %>% summarize('Track Count' = n_distinct(track_name)))
  output$GenrebyArtist <- renderDataTable(dfdataset %>% group_by(track_genre) %>% summarize('Artist Count' = n_distinct(artists)))
  
  
  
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