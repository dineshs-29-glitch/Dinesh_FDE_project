# ETL Pipeline Through Web Scraping and API Calling

S.Dinesh | PRN 250200200 | Section 02

The 16 December 2026 snapshot contains 20 used cars, 16 watches, 44 televisions, 18 phones and 250 movies. The notebook includes 15 questions and one four-plot dashboard for each dataset. See data/source_manifest.csv and data/collection_summary.csv for the source URLs and quality checks. If the Colab runtime has no project files, the notebook prompts once for the small companion ZIP (about 358 KB), which contains the source CSVs and saved HTML pages.

## Reproduce the results

Install requirements.txt and open the notebook in JupyterLab from this folder. Run on a copy since the public pages refresh on every full run. For a fresh Colab runtime, upload `250200200_Dinesh_Sec2_FDE_Colab_data.zip` when the first setup cell prompts. The movie section reads data/movies.json exported from the authenticated RapidAPI playground. In Colab, the notebook reads RAPIDAPI_KEY from Colab Secrets and calls RapidAPI directly. Outside Colab, it uses the saved real API response.

## Database

The final notebook section builds supabase_append.sql from the five clean CSVs. Execute the entire file as one query in the Supabase SQL Editor for the intended project. The private schema fde_250200200 holds five tables. The script stages the CSV values in temporary tables and skips existing content hashes. Changed listing values produce a new version. The query compares every column, including collection times. Run sql_verification.sql separately for committed totals and samples.

The signed-in Supabase SQL Editor executed the Python-generated SQL in Dinesh-FDE. The five tables contain 348 rows in total, and the saved verification reports exact matches. See data/supabase_results.csv and supabase_results.png. The final notebook cell also performs the required Python append and read-back check: save SUPABASE_DB_URL in Colab Secrets and enable notebook access before running that cell. The Python-to-Supabase connection has not yet been verified in this packaged local run.

## Completion status
The local executed copy has 131 executed code cells and no saved cell errors. Its last database cell correctly reports that Colab Secrets are unavailable outside Colab; the live Python-to-Supabase append still needs to be run in Colab. The API dataset contains the 250-row response exported from the authenticated RapidAPI playground; a fresh API request requires the saved RAPIDAPI_KEY secret.

## GitHub repository
This project is published on the public `main` branch at [github.com/dineshs-29-glitch/Dinesh_FDE_project](https://github.com/dineshs-29-glitch/Dinesh_FDE_project). The repository keeps the notebook and supporting documents at the root, CSV/JSON data in `data/`, and dashboard PNGs in `dashboards/`. The GitHub PDF is a losslessly re-compressed copy of the 19-page presentation, prepared to fit GitHub's browser upload limit; the local submission PDF is unchanged.

## Submission
For the course submission, upload the executed notebook and presentation PDF. The repository also contains supporting CSVs, dashboards, SQL, requirements, this README, the viva guide, verification outputs, and the small Colab data ZIP.
