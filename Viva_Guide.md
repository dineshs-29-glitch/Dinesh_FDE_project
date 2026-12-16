# Viva Guide — FDE Project

**S.Dinesh | PRN 250200200 | Section 02**

## Project in one sentence

This project collects four product datasets from web pages and one movie dataset from the IMDb RapidAPI endpoint, cleans each dataset with pandas, saves CSV files and charts, and prepares append-only PostgreSQL loading with row checks.

## Source data and row counts

| Dataset | Source | Clean rows |
| --- | --- | ---: |
| Used cars | CarDekho Chennai listings | 20 |
| Men's watches | JustWatches collection | 16 |
| Smart TVs | Flipkart listings | 44 |
| 5G phones | Flipkart listings | 18 |
| IMDb movies | IMDb 236 Top 250 RapidAPI endpoint | 250 |

## ETL questions

**What does ETL mean?** Extract obtains the source page or API response, Transform parses fields and removes duplicates, and Load writes the cleaned data to CSV and the Supabase tables.

**Why keep raw CSVs?** They preserve the source fields before cleaning, making it possible to compare the transformations with the original extracted values.

**How are missing values treated?** If the page or API omits a value, the cleaned dataset keeps it missing instead of filling in a made-up value.

**What transformations are used?** Prices, years, counts, ratings, RAM/storage, battery and distance are converted from text to numeric types. Car odometer text is normalized to kilometres. TV variants are deduplicated by model ID; other datasets use their source URL or IMDb ID as a key. Phones are restricted to prices under ₹30,000.

**Why save source URLs and collection time?** They help identify where and when each observation was collected. The source manifest also records the API endpoint.

## Database and API

**Where are the tables?** In schema `fde_250200200`: `cars`, `watches`, `televisions`, `phones` and `movies`.

**How is the load rerun-safe?** The generated SQL stages the current CSV rows, adds rows by a stable source fingerprint and reads back stored values for comparison. It does not delete the existing tables or replace existing rows.

**How do I run the authenticated steps in Colab?** Store `RAPIDAPI_KEY` and `SUPABASE_DB_URL` in Colab Secrets and allow notebook access. The first setup cell asks for the small companion ZIP only if the runtime is missing the project files. The API cell uses the RapidAPI secret; the final database cell uses the Supabase secret.

**What is verified so far?** A saved SQL Editor verification reports 348 matching rows across five tables. The packaged notebook has been executed locally against the saved snapshot without cell errors. The live Colab Python API and Python-to-Supabase branches still need to be run in the signed-in Colab session.

## Safe credential practice

Keep both secrets in Colab Secrets. Never put the API key, database password or connection URI in notebook source, output, screenshots or GitHub files.
