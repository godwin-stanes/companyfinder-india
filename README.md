# CompanyFinder India

A static company-search directory for people who need to identify and review Indian company records quickly. It is designed for chartered accountants, lawyers, business owners, and other professionals who need a clear way to search a compact company dataset.

## Project overview

CompanyFinder India turns a CSV of 600 company records into a responsive, browser-based directory. The search page presents company names and key identifiers together, supports filters for state and status, and opens a detail panel for the selected record.

The project has no application server, database, build step, or third-party runtime dependency. The browser loads companies.csv beside index.html, parses it, and performs search and filtering locally. This makes the files suitable for GitHub Pages.

## Objectives

- Make company records faster to find than searching a spreadsheet manually.
- Help distinguish companies with similar names by showing CIN, state, status, date, and paid-up capital.
- Support common naming variations, previous company names, partial queries, and small spelling errors.
- Keep the project simple to host and maintain as static files.

## Features

- **Company-name search:** Search current names using full or partial text.
- **Previous-name search:** Search the old_name field when a previous name is present.
- **CIN search:** Search full or partial company numbers, including pasted CINs.
- **Fuzzy matching:** Search tolerates small spelling differences in words. Common forms are normalized: Pvt/Private, Ltd/Limited, Infra/Infrastructure, and Tech/Technology.
- **Suggestions while typing:** Displays a short list of matching companies with their CINs. Selecting a suggestion opens that company’s detail panel.
- **State and status filters:** Narrow the matching records using the CSV’s state and status values. Both filters default to All States and All Statuses.
- **Company cards:** Show the current name, previous name when available, CIN, state, status, incorporation date, and paid-up capital.
- **Company detail panel:** Opens the complete available record, including a copy-CIN control. Missing previous names are shown as “No previous name listed.”
- **Initial directory view:** Displays all 600 records when no search or filters are applied. Search or filtering limits the initial rendered result set and provides a “Show more” control when needed.
- **Responsive layout:** Adapts the search, filters, cards, and detail panel to narrow screens.
- **Loading and error states:** Shows a loading message while the CSV is read and a helpful message if the file cannot be loaded.
- **No-result state:** Shows a helpful message when a search or filter combination has no matches. The initial no-query view displays all companies.

## Technology

- **HTML** provides the document structure, search controls, results, and accessible detail dialog.
- **CSS** is embedded in index.html and provides the white-and-navy responsive interface.
- **JavaScript** is embedded in index.html and handles CSV loading, search, matching, filters, and details.
- **Fuse.js:** Not used. Fuzzy matching is implemented directly in the project’s JavaScript.
- **PapaParse:** Not used. A small CSV parser in the project handles quoted fields and escaped quotes without a package.

No package manager or install step is required.

## Project structure

    outputs/
    ├── index.html        # Complete HTML, CSS, and JavaScript application
    ├── companies.csv     # 600 company records loaded by the page
    ├── start-server.bat  # Optional Windows launcher for local preview
    ├── README.md         # Project documentation
    └── screenshots/      # Genuine browser screenshots for the portfolio
        ├── homepage.png
        ├── search-results.png
        ├── company-details.png
        └── mobile-view.png

All four files have a purpose. There are no library bundles, build outputs, or unused dependencies in this folder. The Node verification script used during development is kept outside this deployable folder.

## Run locally on Windows

1. Make sure Node.js is installed. In Command Prompt or PowerShell, run node --version.
2. Double-click start-server.bat in this folder.
3. Leave the command window open. Visit http://localhost:8000/ in your browser.
4. Press Ctrl+C in the command window to stop the server.

The launcher uses Node’s built-in HTTP module; it does not add a backend to the website. If port 8000 is already in use, stop the other process using that port and run the launcher again.

The page uses fetch() to read the CSV, so opening index.html directly as a file:// URL may be blocked by browser security rules. Use the launcher or another local static-file server.

## CSV data format

companies.csv has a header row and seven columns:

| Column | Meaning | Example / format |
| --- | --- | --- |
| company_number | Company Identification Number (CIN) or company number | U63241UP2023PTC100000 |
| name | Current company name | Chandika Textiles Private Limited |
| old_name | Previous company name, if available | Everline Foods Pvt Ltd; may be blank |
| state | State recorded for the company | Uttar Pradesh |
| incorporated | Incorporation date | YYYY-MM-DD |
| status | Company status | Active, Strike Off, Amalgamated, or Under Liquidation |
| paid_up_capital_inr | Paid-up capital in Indian rupees | Numeric value such as 14200000 |

The website expects these column names. Keep the CSV in the same folder as index.html and preserve the header row when updating the data.

## Search behavior

The search code builds normalized indexes for each record once after the CSV loads. It lowercases text, removes punctuation and diacritics, and maps the common abbreviations listed above to a shared form.

For each query, the site checks current name, previous name, and company number. It prioritizes exact normalized matches and substring matches, then token matches and a bounded Levenshtein edit-distance check for small spelling errors. Tokens of four to seven characters allow one edit; tokens of eight or more characters allow up to two. Shorter tokens use exact or prefix matching. CIN matching also supports partial alphanumeric input.

Search results are ranked by match strength. State and status filters are then applied to the records shown. Because company names can repeat, a name query can return multiple records; the CIN and other card details help distinguish them.

## Portfolio screenshots

Capture these views from the running website and save the PNG files in the screenshots folder. The image paths below are relative to this README and will work when the project is published on GitHub.

### Homepage preview

The captured homepage shows the search area, dashboard statistics, filters, and company listings.

![CompanyFinder India homepage preview](screenshots/homepage.png)

### Company search results

The captured results use the real query “Bluepeak Infra” and show matching records.

![Company search results](screenshots/search-results.png)

### Company details panel

The captured detail panel shows the complete available record for Bluepeak Infra India Limited.

![Company details panel](screenshots/company-details.png)

### Mobile responsive view

The captured mobile layout uses Chrome DevTools responsive emulation at 390 × 844.

![CompanyFinder India mobile responsive view](screenshots/mobile-view.png)

## Testing results

The Node.js verification script checked the shipped CSV parser and search functions:

- **600** records loaded from the CSV with all seven expected columns.
- **600/600** exact CIN queries returned the associated record.
- **600/600** exact company-name queries included the associated record.
- **90/90** non-empty previous-name queries included the associated record.
- Partial-name and one-character typo-tolerant fixture searches passed.
- State, status, and combined filter predicates passed for the dataset’s **10 states** and **4 statuses**.
- **0** duplicate CINs; no missing required values; all incorporation dates and paid-up capital values were valid.
- JavaScript syntax, HTML element references, CSS brace balance, and the relative CSV path passed static checks.

The dataset has 510 blank old_name cells; previous name is optional. Company names are not unique, so name searches can return more than one record.

**Browser verification:** The live site was opened locally in Chrome. Genuine screenshots were captured for the homepage, Bluepeak Infra search results, a company details panel, and the responsive 390 × 844 mobile layout. Chrome DevTools showed a 404 request for the optional `/favicon.ico`; the application and CSV loaded. No application code or CSV data was changed for the screenshot capture.

## GitHub Pages

Upload index.html, companies.csv, and optionally README.md to the repository’s publishing root. start-server.bat is only for local Windows preview and can be omitted from the hosted site. In the repository’s Settings → Pages, configure publishing from the branch and folder containing index.html and companies.csv (for example, main and /(root)).

GitHub Pages publishes the CSV as a static file alongside the page. Only publish data intended to be publicly accessible.
