# Assignment requirements checklist

**Requirements source:** `Mid_Sem_Lab_Exam_Sec2.pdf` for the Section 02 web tasks and analysis questions; `📢 FDE Project Submission – 15 Marks (PPT Presentation).pdf` for the five-task ETL and presentation deliverables. The classmate notebook/PDF informed visual style and code complexity only.

**Applicable tasks:** Mid-semester Tasks 1, 2, 3, and 6, plus the IMDb Top 250 RapidAPI task requested for this project. The unselected mid-semester tasks are out of scope.

The 15 numbered analysis questions below for each web task and its four-plot dashboard come from the mid-semester lab. The IMDb API task is included because you requested it; its 15 optional analysis prompts in the notebook are an added extension and are not treated as assignment-PDF requirements. The classmate materials do not add requirements.

## Assignment-wide ETL and data checks

- [x] Four web task pipelines use live source pages and retain source URLs and collection date (16 December 2026, Asia/Kolkata).
- [x] Save raw and cleaned CSVs for each web task.
- [x] Check expected columns, types, duplicate rows, missing cells, and raw/clean row counts.
- [x] Keep missing source values null; do not invent missing ratings or specifications.
- [x] Show Extract, Transform, and Load steps in the executed notebook. Each web task has extraction code/output and multiple documented transformations.
- [x] Provide append-only, rerun-safe Supabase code that creates absent tables and reads back/compares the current source batch.
- [x] Verify five table loads through Supabase SQL Editor. It returned 348 exact matches.
- [ ] Execute the required Python-to-Supabase connection and append load in Colab. The local notebook run cannot access Colab Secrets.
- [x] Prepare API extraction, transformation, analysis, and safe-load cells for the IMDb RapidAPI task. In Colab, the extraction cell reads `RAPIDAPI_KEY` from Secrets; local execution uses the saved real JSON response.
- [ ] Run the live Python RapidAPI request in Colab and verify its HTTP response and 250 unique IDs.
- [x] The signed-in Top 250 Movies request returned 250 unique IDs. All 15 movie analyses and the dashboard have saved outputs.
- [x] Add a first-cell prompt for one small companion ZIP (about 358 KB) when Colab lacks the `data/` and `cache/` folders.
- [x] Execute all 131 notebook code cells against the saved real-data snapshot locally; the executed notebook has no saved cell errors.
- [x] Keep credentials out of deliverables.
- [ ] Commit final files to the authorized private GitHub repository; no successful push has been verified yet.
- [x] Do not upload to Classroom without an explicit request.

## Mid-semester Task 1 — Used cars in Chennai

**Source and fields:** [CarDekho page 2](https://www.cardekho.com/used-cars+in+chennai/page-2); title, exact rupee price, manufacturing year, make, model, odometer distance, address, fuel, transmission, source URL, collection time.

- [x] Extract live page listings and link exact prices by listing URL; save 20 raw and 20 clean rows.
- [x] Transform by removing duplicate rows; convert year and price to numeric; parse odometer text to kilometres; normalize address text; strip trailing model-year ranges; calculate rounded price in lakhs; sort by price.
- [x] Save cleaned data and report columns, dtypes, duplicates, missing values, and row counts.
- [x] Prepare append/read-back load to `fde_250200200.cars`; SQL Editor loading was verified. Direct Python loading is still pending.
- [x] Answer the 15 required analysis questions with the live cleaned data:
  1. Which manufacturing year has the most listings, and its average price?
  2. What is the average price of all used cars?
  3. Which car is most expensive, and its year and kilometres used?
  4. What is the correlation between kilometres used and price?
  5. Which model appears most often?
  6. Which address appears most often?
  7. What is the average distance used?
  8. Which manufacturing year has the lowest average price?
  9. How many cars have under 50,000 kilometres?
  10. Which model has the highest average price?
  11. What is the minimum-to-maximum price range?
  12. Which car has the lowest kilometres used, and its price?
  13. By year, what are the listing count and average kilometres used?
  14. Which address has the highest average price?
  15. How many distinct model names appear?
- [x] Build a four-plot Matplotlib dashboard.

## Mid-semester Task 2 — Men's watches under ₹20,000

**Source and fields:** [JustWatches collection](https://www.justwatches.com/collections/watches-for-men-under-20000); title, brand, review count, average star rating, price, source URL, collection time.

- [x] Extract live collection products and save 16 raw and 16 clean rows.
- [x] Transform by removing duplicate source URLs; parse the selling price; convert price, reviews, and rating to numeric values; preserve ratings as null when reviews are absent; validate positive prices and ratings from 0 to 5.
- [x] Save cleaned data and report columns, dtypes, duplicates, missing values, and row counts.
- [x] Prepare append/read-back load to `fde_250200200.watches`; SQL Editor loading was verified. Direct Python loading is still pending.
- [x] Answer the 15 required analysis questions with the live cleaned data:
  1. Which watch has the highest star rating, and its price?
  2. What is the average watch price?
  3. Which brand has the most watches?
  4. Which watch has the most reviews, and its rating?
  5. What is the rating/price correlation?
  6. Which brand has the highest average rating?
  7. How many watches have more than 100 reviews?
  8. Which watch is least expensive, and its rating?
  9. What is the rating distribution?
  10. Which brand has the highest average price?
  11. Which watch is most expensive, and its review count?
  12. How many distinct brands appear?
  13. What is the average review count?
  14. By brand, what are the listing count and average price?
  15. Which watch pairs the highest rating with the lowest price?
- [x] Build a four-plot Matplotlib dashboard.

## Mid-semester Task 3 — Smart TVs under ₹30,000

**Source and fields:** [Flipkart smart TVs under ₹30,000](https://www.flipkart.com/televisions/~best-smart-tv-under-rs30000/pr?sid=ckf,czl); title, model ID, launch year, total sound output, warranty, rating count, review count, star rating, price, source URL, collection time. The extraction covers two listing pages.

- [x] Extract live listings and save 47 raw and 44 cleaned unique-model rows.
- [x] Transform by renaming fields; trim and normalize titles/model IDs; parse prices, years, rating/review counts, sound power, ratings, and warranty durations to numeric types; keep omitted ratings/counts null; deduplicate by model ID while retaining original order; validate required IDs, positive prices, and ratings from 0 to 5.
- [x] Save cleaned data and report columns, dtypes, duplicates, missing values, and row counts.
- [x] Prepare append/read-back load to `fde_250200200.televisions`; SQL Editor loading was verified. Direct Python loading is still pending.
- [x] Answer the 15 required analysis questions with the live cleaned data:
  1. Which TV model has the highest rating, and its price?
  2. What is the average price and how many TVs are above it?
  3. Which launch year has the most models?
  4. Which model has the highest sound output, and its warranty?
  5. What is the warranty-duration distribution?
  6. Which model has the most reviews, and its rating?
  7. What is the rating/price correlation?
  8. How many TVs have more than 1,000 ratings?
  9. Which model-ID prefix is most common?
  10. What is average total sound output?
  11. Which launch year has the highest average rating?
  12. How many TVs have exactly one year of warranty?
  13. What is the minimum-to-maximum price range?
  14. Which model has the lowest rating, and its review count?
  15. By launch year, what are the model count and average price?
- [x] Build a four-plot Matplotlib dashboard.

## Mid-semester Task 6 — 5G phones under ₹30,000

**Source and fields:** [Flipkart 5G phones](https://www.flipkart.com/q/5g-mobiles-under-30000); title, price, RAM, ROM, rear camera, front camera, battery capacity, processor, handset warranty, source URL, collection time. The extraction covers the first page and keeps products below ₹30,000.

- [x] Extract live listings and save 24 raw and 18 cleaned rows below the price cap.
- [x] Transform by removing duplicate source URLs; parse rupee prices and numeric RAM/ROM/battery fields; extract the handset warranty duration; filter to positive prices below ₹30,000; retain missing cameras, processors, and warranties as null.
- [x] Save cleaned data and report columns, dtypes, duplicates, missing values, and row counts.
- [x] Prepare append/read-back load to `fde_250200200.phones`; SQL Editor loading was verified. Direct Python loading is still pending.
- [x] Answer the 15 required analysis questions with the live cleaned data:
  1. Which phone has the highest battery capacity, and its price?
  2. What are average RAM and ROM?
  3. Which processor appears most often, and how many models use it?
  4. Which phone has the highest rear-camera resolution, and its price?
  5. What is the battery/price correlation?
  6. Which phone has the highest front-camera resolution, and its processor?
  7. What is the warranty-duration distribution?
  8. Which processor has the highest average price?
  9. How many phones have more than 5,000 mAh battery capacity?
  10. Which phone offers the most ROM for the lowest price?
  11. What is the average price for each RAM amount?
  12. Which phone is cheapest, and its RAM and ROM?
  13. How many distinct processors appear?
  14. By processor, what are the listing count and average battery capacity?
  15. Which phone has the highest combined rear/front camera resolution, and its price?
- [x] Build a four-plot Matplotlib dashboard.


## IMDb Top 250 RapidAPI task

- [x] Run GET Top 250 Movies in the IMDb 236 playground. Save the JSON body and the raw CSV.
- [x] Retain ID, title, year, genres, runtime, rating, votes, Metascore, budget and gross. Remove duplicate IDs, join genre lists, and convert numeric fields.
- [x] Save 250 clean rows. Preserve 19 missing Metascores, 23 missing budgets and 4 missing worldwide grosses.
- [x] Complete 15 additional analysis questions and the four-chart movie dashboard.
- [x] Verify all five tables in Supabase with counts, full row comparisons and sample results.

## Submission

- [x] Saved outputs for all 80 analysis and dashboard prompts, source manifest, ten CSVs, five dashboards, SQL and dependencies.
- [x] Include database results in the notebook and presentation after verification.
- [x] Export matching PPTX and PDF with the title ETL Pipeline Through Web Scraping and API Calling, student details, objective, sources and data types, libraries, code and outputs for each stage and closing slide.
- [x] Review the files for credentials and package the submission.


- [ ] Direct Python database execution remains unverified. The signed-in SQL Editor executed the statements generated by Python. The notebook’s final cell reads `SUPABASE_DB_URL` from Colab Secrets, appends safely and compares saved rows when run in Colab.
