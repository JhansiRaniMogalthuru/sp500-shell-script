#!/bin/bash

URL="https://raw.githubusercontent.com/datasets/s-and-p-500-companies/refs/heads/main/data/constituents.csv"

curl -s "$URL" | python -c '
import sys
import csv
import re

reader = csv.DictReader(sys.stdin)

rows = []

for row in reader:
    name = row.get("Security", "")
    location = row.get("Headquarters Location", "")
    founded = row.get("Founded", "")

    rows.append((founded, name, location))
    rows.sort(
    key=lambda x: int(re.search(r"\d{4}", x[0]).group())
    if re.search(r"\d{4}", x[0])
    else 9999
)
print("Company Name | Location | Founding Year")
print("------------------------------------------")

for founded, name, location in rows:
    print(f"{name} | {location} | {founded}")
'