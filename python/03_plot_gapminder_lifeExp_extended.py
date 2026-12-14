import pandas as pd
import seaborn as sns

gapminder = pd.read_csv("data/gapminder_data.csv")

print(gapminder.describe())


# Calculate the change in life expectancy for each country in a continent
def calculate_life_expectancy_change(data, continent_name):

    continent_data = data[data["continent"] == continent_name]
    countries = continent_data["country"].unique()

    results = []

    for country_name in countries:

        country_data = continent_data[continent_data["country"] == country_name]
        country_data = country_data.sort_values("year")
        n = len(country_data)

        years_covered = country_data["year"].max() - country_data["year"].min()

        # life expectancy from the first year up to the most recent year
        window = country_data.iloc[0:n - 1]
        first_life_exp = window["lifeExp"].iloc[0]
        last_life_exp = window["lifeExp"].iloc[-1]

        total_change = last_life_exp - first_life_exp
        change_per_year = total_change / years_covered

        results.append({
            "country": country_name,
            "continent": continent_name,
            "total_change": total_change,
            "change_per_year": change_per_year,
        })

    return pd.DataFrame(results)


# Plot the total change in life expectancy for each country
def plot_life_expectancy_change(change_data):

    change_data = change_data.sort_values("total_change")
    ax = sns.barplot(data=change_data, x="total_change", y="country")
    ax.set(xlabel="Change in life expectancy (years)", ylabel="Country")


# Plot life expectancy over time (from the previous episode)
def plot_continent_life_expectancy(data, continent_name):

    continent_data = data[data["continent"] == continent_name]

    sns.relplot(
        data=continent_data,
        x="year",
        y="lifeExp",
        kind="line",
        col="country",
        col_wrap=5,
    )


americas_change = calculate_life_expectancy_change(gapminder, "Americas")
plot_life_expectancy_change(americas_change)

plot_continent_life_expectancy(gapminder, "Americas")
