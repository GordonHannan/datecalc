# Date Calculator

A single-file, offline date calculator. No build step, no dependencies, nothing sent anywhere.

Live: https://dates.hannan.ws (GitHub Pages, custom domain via Cloudflare DNS)

## What it does

- **Between two dates** — years/months/days breakdown, total days, weeks, weekdays, hours, minutes, seconds.
- **Add or subtract** — date plus or minus years, months, weeks, days. Optionally count days as business days.
- **Business days** — Mon–Fri count between dates, with a paste-in holiday list to skip.
- **About a date** — weekday, day of year, ISO week, quarter, leap year, relative to today.

All math uses whole calendar days in your local time zone. Month arithmetic clamps to month end (Jan 31 + 1 month = Feb 28/29).

## Run locally

Open `index.html` in a browser. That's it.
