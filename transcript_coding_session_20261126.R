# calculations
# result of expression is automatically printed

3+5 * 12 / 7

4 * 17

## assign value to variable
## the variable is created on the fly
## assignments do not print
weight_kg <- 55

## refer to/use the variable
weight_kg / 1000

## Download data file for excercises
download.file(
  "https://swcarpentry.github.io/r-novice-gapminder/data/gapminder_data.csv",
  destfile = "gapminder_data.csv" # destination filename
  )

## read data from file into R's so-called global environment ("our workspace")
gapminder <- read.csv("gapminder_data.csv")


## statements distributed over 2 lines
3 + 5

3 +
  5  # R prompt switches from ">" to "+" if a statement is not ended at newline

3
  + 5


## first few lines of a table aka dataframe
head (gapminder)

## summary for each of the dataframe's columns
summary(gapminder)


## validating answer about years in data set
## - distribute statement over multiple lines & indent to make it easier to see its structurr
## - evaluate & print by marking parts of the statement and sending them to the R session by typing Crtl+Enter
length(
  unique(
    gapminder$year
    )
  )

## the different years, sorted
sort(unique(gapminder$year))

##
order(unique(gapminder$year))

# manual visualization
head (gapminder)

## install an additional package - analogue to the download.file for the data set
install.packages("ggplot2")

## load library into current R session  - analogue to the read.csv for the data set
library(ggplot2)


## scatter plot of GDP per capita over year
ggplot(gapminder, aes(year, gdpPercap)) +
  geom_point()

# What patterns do you notice in the data?
# Are there any outlier points that stand out?
# What do you think those high values of GDP per capita might represent?


## clarify which column of the gapminder dataframe goes onto x and y axes
## doing so in `ggplot()` sets this for the whole plot
ggplot(gapminder, aes(x = year, y = gdpPercap)) +
  geom_point()

## doing the aesthetic mapping in `geom_point()` sets this for these points only
ggplot(gapminder) +
  geom_point(aes(x = year, y = gdpPercap))

## but for the plot as it is, this makes no difference


## Modify to color by continent
ggplot(gapminder) +
  geom_point(aes(x = year, y = gdpPercap, color = continent))

## label the outliers with country name

## Chatbot suggested new package:
## WARNING: do not use this package without very careful checks for your own work:
## it silently drops data (doesn't plot all that is handed over to the plotting function)
## we decided to remove that package later on
install.packages("ggrepel")
library(ggrepel)

ggplot(gapminder) +
  geom_point(aes(x = year, y = gdpPercap, color = continent)) +
  geom_text(
    data = subset(
      gapminder,
      gdpPercap > quantile(gdpPercap, 0.75) + 1.5 * IQR(gdpPercap)
    ),
    aes(x = year, y = gdpPercap, label = country)
  )
# looks good, but in reality the outlier criterion does not work

## using geom_text() which faithfully labels all data points considered outlier by the criterion.
## and that are far too many
ggplot(gapminder) +
  geom_point(aes(x = year, y = gdpPercap, color = continent)) +
  geom_text(
    data = subset(
      gapminder,
      gdpPercap > quantile(gdpPercap, 0.75) + 1.5 * IQR(gdpPercap)
    ),
    aes(x = year, y = gdpPercap, label = country)
)

# we don't want to use ggrepel any more since it does not plot faithfully what data we hand over
remove.packages("ggrepel")

## how to find out what happens inside the outlier criterion

## we copy the outlier calculation from the code above.
## But it expects a variable gdpPercap, which does not exist.
## The plotting statement uses the gdpPercap column from the gapminder data set.
## So we first assign a variable gdpPercap that takes the values from that column:
gdpPercap <- gapminder$gdpPercap

## we can now calculate the outlier criterion and assing the results to a new variable
## this way, we can then inspect the results in various ways.
## For data analyses, it is good practice to separate calculations like the outliers from plotting.
subset_gapminder <- subset(
  gapminder,
  gdpPercap > quantile(gdpPercap, 0.75) + 1.5 * IQR(gdpPercap)
)

ggplot(gapminder,  aes(x = continent, y = gdpPercap, label = country)) +
  geom_point() +
  geom_text_repel(data = subset_gapminder)

