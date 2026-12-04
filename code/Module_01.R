#--------------------------#
# MB5370: Techniques in Marine Science 1
# Programming Fundamentals
# Nur Imannina Binti Adam
# 15/09/2026

#--------------------------------------#
# Worksop 01. Introduction ####

# R syntaz and working in scripts ####
#This section introduces us to R by running simple calculation inside a script. 

## Basic arithmetic (e.g. wrangling sea surface temperatures)
24.5 + 1.2
32.0 / 4

# Indexed outputs
2 + 1

1:30

# Incomplete lines of code
6*
  2 

6 * 2

#Functions and arguments
years_old <- 25.7
round(years_old) # rounds up
floor(years_old) # rounds down

years_old <- 25.765
round (years_old, 2) # comma after the obect to specify argument

?round #go to help

args(round) # use args in the Console

# Objects and Assignment
## This section focuses on understanding how data is stored in R and why that matters. 

# Saving a single value 
coral_count <- 42

# Saving a vector of multiple fish lengths (in mm)
fish_lengths <- c(124, 152, 98, 221, 146)

# Manipulating objects
coral_count +1 

coral_count + coral_count

Coral_Count <-1
coral_count + Coral_Count

# Object naming rules
#01_age <- 25 # starts with a number

#!_age <- 25 # no special symbols

#coral count <- 25 # no spaces

'coral count' <- 25 # spaces used but with back ticks

# Debugging code
# Field survey data
quadrat_area_m2 <- 0.25
number_of_quadrats <- 16
total_area_surveyed <- quadrat_area_m2 * number_of_quadrats

# Lets print out the result
print(total_area_surveyed)

# Installing and loading tidyverse
library(tidyverse) #load into current session


# Checking structures
# Assiggn variable values
site_name <- "Heron_Island"
transect_depth_m <- 12.5
bleaching_present <- TRUE

# Check using function class ()
class (site_name)
class(transect_depth_m)
class(bleaching_present)

# Check using function str ()
str(site_name)
str(transect_depth_m)
str(bleaching_present)

# Rounding numbers
# Tracking the age of an old-growth Porites coral colony
years_old <- 25.765

# Clean this up for our summary report
round(years_old, 1)

# Manipulating outputs
# Make variables
years_old <- 25.765
rounded_age <-round(years_old, 1)

# Combine text and data variables
paste("Average colony age is", rounded_age, "years old")

# Data structures
fish_lengths <- c(124, 152, 98, 221, 146)

coral_spp <- c("Porites", "Acropora", "Montastrea")

class(fish_lengths)
class(coral_spp)

notes <- c("Acropora", 27.5, TRUE)
notes <- list ("Acropora", 27.5, TRUE)

notes

notes[[1]]

# Data frames and tibbles
my_dataframe <- data.frame(no = c(1,2,3), c("Plectropomus", "Scarus", "Pomacentrus"), c(TRUE, FALSE, TRUE))
my_dataframe
str(my_dataframe)

my_dataframe$no = as.factor(my_dataframe$no)
str (my_dataframe)

# Set working directory
#setwd("c:/Users/DrShark/Desktop/MyDocuments/Class2026/Finat_Data/Data/")

# Getting set up with R projects

# MB5370_Module_1_Coding.Rproj
# data/ <- For raw, unedited data files (CSVs, shapes, etc.)
# code/ <- For dirty/heavy data manipulation code
# output/ <- For processed tables, figures, and saved objects
# docs/ <- For your rendered write-ups and final documents

