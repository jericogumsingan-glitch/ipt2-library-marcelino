# SLCB Library Catalog

**Name:** Jerico Gumsingan Marcelino  
**Section:** BSIT 3-B  
**School:** St. Louis College of Bulanao

## Project Description
This project is a simple library catalog. It uses JSON to store book information, PHP to display the books, and MySQL to save book records.

## Project Files
- **fixed.json** – Valid sample JSON file for Part 1.
- **books.json** – List of eight library books.
- **catalog.php** – Displays books in an HTML table.
- **books-api.php** – Returns books in JSON with query filters.
- **books-db.php** – Gets book records from MySQL.
- **books.sql** – Database export.

## Part 1: JSON Errors and Fixes
1. **Line 3:** Changed single quotes to double quotes.
2. **Line 9:** Changed `True` to `true`.
3. **Line 10:** Removed the leading zero from `03`.
4. **Line 11:** Removed an extra comma from the array.
5. **Line 12:** Removed an extra comma after the book details.
6. **Line 14:** Added double quotes around `isbn`.
7. **Line 16:** Removed a comment because comments are not allowed in JSON.
8. **Line 18:** Added a missing comma after copies.

**Important:** The included `fixed.json` is a valid sample, not a verified copy of the exact Appendix A from the activity sheet. Compare it with the original activity sheet before submitting.

## Features
- Displays the list of books.
- Shows total copies and available books.
- Filters books by genre and availability.
- Connects to a MySQL database.
- Returns JSON data through the API.
- Handles invalid JSON and database connection errors.

## Screenshots
Save your actual screenshots in `screenshots/` using these filenames. The images will appear below after you upload them to GitHub.

### JSON Files
![Fixed JSON](screenshots/fixed-json.png)
![Books JSON](screenshots/books-json.png)

### PHP Catalog
![Working Catalog](screenshots/catalog-working.png)
![Invalid JSON Error](screenshots/catalog-error.png)

### API Tests in Postman
![All Books](screenshots/postman-api-all-books.png)
![Poetry Filter](screenshots/postman-api-poetry.png)
![Available Books](screenshots/postman-api-available.png)
![Combined Filters](screenshots/postman-api-combined.png)

### Database Tests in Postman
![Database Success](screenshots/postman-database-success.png)
![Database Error](screenshots/postman-database-error.png)

## Reflection Questions

**1. Why does `books-api.php` send a Content-Type header, but `catalog.php` does not?**

The API sends JSON data, so it tells other programs that the response is JSON. The catalog displays an HTML page, so the browser handles it as HTML.

**2. Why do we need to convert `"1"` to `true` and `"Poetry,Classic"` to an array?**

MySQL may return values as text. We convert them so the JSON response uses the correct data types.

**3. What happens if we forget `array_values()` after filtering?**

The filtered array may keep its original numeric keys. PHP may encode it as a JSON object instead of a list, which can cause problems for programs expecting an array.

## What I Learned
I learned how JSON, PHP, and MySQL work together in a library catalog. I also learned how to filter books, fix JSON errors, and connect PHP to a database.

## Conclusion
This activity helped me practice using JSON, PHP, and MySQL to create a simple library catalog.
