import pandas as pd
import seaborn as sns

fpath = "data/gapminder_data.csv"

gapminder = pd.read_csv(fpath)

print(gapminder.describe())

americas = gapminder[gapminder["continent"] == "Americas"]
sns.relplot(data=americas, x="year", y="lifeExp", kind="line", col="country", col_wrap=5)

africa = gapminder[gapminder["continent"] == "Africa"]
sns.relplot(data=africa, x="year", y="lifeExp", kind="line", col="country", col_wrap=5)
