# Superstore Sales Analysis (SQL)

**Business question:** Where does a retail store make and lose money, and what should management change?

The scenario is simulated. The data is the public Superstore sample dataset from Kaggle (9,994 order lines, 2014 to 2017 sales), not data from a real company.

## Tools
SQL (SQLite), Python (pandas, matplotlib) for loading the data and drawing charts.

## Approach
1. Loaded the CSV into a SQLite table called `orders`.
2. Wrote six queries in [`superstore_analysis.sql`](superstore_analysis.sql) covering total performance, region, sub-category, loss-making products, discount level and customer segment.
3. Charted the two clearest results.

## Key findings
| Area | Finding |
|---|---|
| Overall | Sales of about $2.30M and profit of about $286K, a 12.5% margin |
| Region | West has the highest margin (14.9%). Central has the lowest (7.9%) despite $501K in sales |
| Sub-category | Tables (about -$17.7K), Bookcases (-$3.5K) and Supplies (-$1.2K) lose money overall |
| Products | The largest losses come from the Cubify CubeX 3D Printer, a Lexmark laser printer and several conference tables |
| Discounts | Average profit per order line is $66.90 with no discount and $26.50 at 1 to 20%, but -$77.86 at 21 to 40% and -$106.71 above 40% |
| Segment | Home Office has the highest margin (14.0%). Consumer brings in the most profit in dollars |


![Average profit by discount level](images/profit_by_discount.png)
![Total profit by sub-category](images/profit_by_subcategory.png)

## Recommendations
- Limit discounts above 20%, starting with tables and bookcases.
- Review pricing and costs for Tables, Bookcases and the loss-making printers.
- Investigate why the Central region earns a much lower margin than West and East.

## Limitations
- The analysis is descriptive. Deep discounts are linked with losses, but this does not prove they cause them, because discounted products may also be lower-margin products.
- The data is a fictional sample, so the findings do not apply to a real business.
- Discount bands were chosen by me. Different cut-offs could change the picture.

## Next steps
- Compare discount effects within each sub-category.
- Analyse monthly trends and shipping modes.
- Build a Power BI dashboard from the same data.

## How to run
## Data
Public Superstore sales sample, downloaded from [Kaggle](https://www.kaggle.com/datasets/vivek468/superstore-dataset-final). The data is not included in this repository.

## How to run
1. Download the CSV from the Kaggle link above.
2. Load it into SQLite as a table named `orders`.
3. Run the queries in `superstore_analysis.sql`.
## Author
Bijay Khadka, MRes AI in Business | [LinkedIn](https://www.linkedin.com/in/bijaykhadka-ai)
