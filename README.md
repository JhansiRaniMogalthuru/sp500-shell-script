# S&P 500 Company Data – Shell Script

## Overview

This project is a Bash shell script that fetches S&P 500 company data from a CSV file and extracts the **company name, headquarters location, and founding year**.

The extracted companies are sorted by their founding year and displayed in a simple, readable format.

## Features

* Fetches the CSV data directly from the provided URL
* Extracts company name
* Extracts headquarters location
* Extracts founding year
* Sorts companies by founding year
* Displays the results in a readable format
* Handles CSV fields containing commas and quoted values

## Technologies Used

* Bash / Shell Scripting
* `curl`
* Python CSV module
* Command-line processing

## Data Source

The script uses the S&P 500 companies dataset provided by the `datasets` GitHub repository.

## How to Run

### 1. Clone the repository

```bash
git clone <your-github-repository-url>
cd sp500-shell-script
```

### 2. Give execution permission

```bash
chmod +x companies.sh
```

### 3. Run the script

```bash
./companies.sh
```

## Sample Output

```text
Company Name | Location | Founding Year
------------------------------------------
Company A | Location A | 1800
Company B | Location B | 1850
Company C | Location C | 1900
```

The actual output is generated directly from the CSV dataset when the script is executed.

## Project Structure

```text
sp500-shell-script/
│
├── companies.sh
└── README.md
```

## What I Learned

This task helped me gain practical experience with **Bash scripting, CSV processing, data extraction, sorting, command-line tools, and handling structured data**.
