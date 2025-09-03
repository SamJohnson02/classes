import numpy as np
import pandas as pd
import requests
import random
import time
from io import StringIO

teams = [
  'ATL', 'BOS', 'BRK', 'CHI', 'CHO', 'CLE', 'DAL', 'DEN', 'DET', 'GSW',
  'HOU', 'IND', 'LAC', 'LAL', 'MEM', 'MIA', 'MIL', 'MIN', 'NOP', 'NYK',
  'OKC', 'ORL', 'PHI', 'PHO', 'POR', 'SAC', 'SAS', 'TOR', 'UTA', 'WAS'
  ]

len(teams) # 30

team_dict = {
  'ATL': 'Atlanta Hawks', 'BOS': 'Boston Celtics', 'BRK': 'Brooklyn Nets', 
  'CHI': 'Chicago Bulls', 'CHO': 'Charlotte Hornets', 'CLE': 'Cleveland Cavaliers',
  'DAL': 'Dallas Mavericks', 'DEN': 'Denver Nuggets', 'DET': 'Detroit Pistons',
  'GSW': 'Golden State Warriors', 'HOU': 'Houston Rockets', 'IND': 'Indiana Pacers',
  'LAC': 'Los Angeles Clippers', 'LAL': 'Los Angeles Lakers', 'MEM': 'Memphis Grizzlies',
  'MIA': 'Miami Heat', 'MIL': 'Milwaukee Bucks', 'MIN': 'Minnesota Timberwolves',
  'NOP': 'New Orleans Pelicans', 'NYK': 'New York Knicks', 'OKC': 'Oklahoma City Thunder',
  'ORL': 'Orlando Magic', 'PHI': 'Philadelphia 76ers', 'PHO': 'Phoenix Suns',
  'POR': 'Portland Trail Blazers', 'SAC': 'Sacramento Kings', 'SAS': 'San Antonio Spurs',
  'TOR': 'Toronto Raptors', 'UTA': 'Utah Jazz', 'WAS': 'Washington Wizards'
  }

len(team_dict) # 30

seasons = [2024]

len(seasons) # 1

nba_df = pd.DataFrame()

for season in seasons:

  for team in teams:

    url = f'https://www.basketball-reference.com/teams/{team}/{season}/gamelog-advanced'
    print(url)

    response = requests.get(url, headers={'User-Agent': 'Mozilla/5.0'})

    visible_html = response.text.replace('<!--', '')

    df_list = pd.read_html(StringIO(visible_html), header=1)

    print(len(df_list))
    # if(len(df_list) == 1):
    #   team_df= df_list[0]
    # else:
    #   df_list[1]['G'] = df_list[1]['G'] + 82
    #   team_df = pd.concat([df_list[0], df_list[1]], ignore_index=True)
    
    # # drop rows where 'G' is NaN or equal to 'G'
    # team_df = team_df.dropna(subset=['G'])
    # team_df = team_df[team_df['G'] != 'G']
    # team_df = team_df.reset_index(drop=True)

    # # keep only the first 10 columns
    # team_df = team_df.iloc[:, 1:11]

    # # rename some columns
    # team_df = team_df.rename(columns={'Unnamed: 3': 'At', 'TM': 'OPts', 'Opp.1': 'DPts' })

    # nba_df = pd.concat([nba_df, team_df], ignore_index=True)

    time.sleep(random.randint(4, 6))  

print(nba_df.shape)