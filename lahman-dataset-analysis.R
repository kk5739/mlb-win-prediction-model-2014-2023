install.packages("Lahman")
library(Lahman)
library(dplyr)
library(ggplot2)
library(caret)

head(Teams)

teams <- Teams
head(teams)

## Exploratory Data Analysis ##

teams <- teams %>% ## add into current data set
  mutate(runs_per_game = R/(W+L))

tail(teams)

teams_year <- teams %>% 
  group_by(yearID) %>% 
  summarize(mean_runs = mean(runs_per_game, na.rm=TRUE))

head(teams_year) 

## Plot ##
teams_year %>% 
  ggplot(aes(x=yearID, y=mean_runs)) +
  geom_line() +
  geom_point() +
  ggtitle("Avg MLB Runs by Year")

## Model 1. Predict Wins by Team for last 10 years ##

df_clean <- teams %>% 
  select(name, yearID, W, L, R, H, X2B, X3B, HR, SO, BB, RA) %>% # RA is 'runs allowed'
  filter(yearID >= 2014)

tail(df_clean) # make sure the dataset is in the correct range

lm1 <- lm(W ~ R + H + X2B + X3B + HR + SO + BB + RA, 
          data = df_clean) # W is the target
summary(lm1)


## Model 2. Predict Wins by Team with significant variables (R, H, HR, SO, RA)  

lm2 <- lm(W ~ R + H + HR + SO + BB + RA,
          data = df_clean)
summary(lm2)


preds <- predict(lm2, df_clean)

## Add 'preds' into the columns

df_clean$pred <- preds
head(df_clean)

## To see how far off the model’s predicted wins are from the actual wins for each team ##
RMSE(df_clean$pred, df_clean$W)

## Plot ##
df_clean %>% 
  ggplot(aes(x= pred, y= W)) +
  geom_point() +
  geom_smooth() +
  ggtitle('Predicted Wins vs. Actual')
