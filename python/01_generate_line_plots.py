import pandas as pd
import seaborn as sns

def plot_life_expectancy(df, country, outdir="results"):
    country_data = df[df["country"] == country]
    plot = sns.relplot(data=country_data, x="year", y="lifeExp", kind="line")
    plot.savefig(f"{outdir}/{country}_lifeExp.png")

gapminder = pd.read_csv("data/gapminder_data.csv")
americas = gapminder[gapminder["continent"] == "Americas"]

for country in americas["country"].unique():
    plot_life_expectancy(americas, country)
