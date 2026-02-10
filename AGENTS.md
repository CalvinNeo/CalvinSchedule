# Repository Guidelines

## Project Structure & Module Organization
- `hohhot.md` is the primary document, containing the trip plan, dates, transport, and reservations.
- No other source, test, or asset directories exist yet. If you add new plans, place them at the repo root alongside `hohhot.md` and keep filenames short and descriptive (e.g., `beijing.md`).

## Build, Test, and Development Commands
- No build system or test runner is configured.
- Recommended workflow: edit with a Markdown-aware editor and preview changes locally. If you must validate formatting, run a Markdown preview in your editor rather than adding scripts to the repo.

## Coding Style & Naming Conventions
- Keep Markdown heading depth consistent: `#` for title, `##` for sections, and `Day X` blocks for daily itineraries.
- Use the existing date format and tone: `YYYY-MM-DD`, weekday in parentheses, concise bullet points.
- Prefer short list items, one idea per bullet, and avoid long paragraphs.
- For time-sensitive items, add qualifiers like “以票面为准” and include both direction and time (e.g., “07:31 呼和浩特东 → 08:58 大同南”).

## Testing Guidelines
- No automated tests. Manually review for:
  - Date consistency across sections.
  - Transport times matching the day schedule.
  - Reservation notes placed under a clear “预约/购票” section.

## Commit & Pull Request Guidelines
- Commit messages in history are short and action-oriented (e.g., “add time”, “renew”). Follow that style and keep them under ~50 characters.
- If the change is exploratory, a short prefix like `RFC` is acceptable (see “RFC 1” in history).
- PRs (if used) should include:
  - A 2–3 sentence summary of itinerary changes.
  - A checklist of dates and transport legs touched.
  - Any new reservation requirements and their sources.

## Content Accuracy & Updates
- Clearly label anything tentative or to-be-verified, and separate confirmed information from “参考/以票面为准” notes.
- When updating dates, update all dependent sections (日程, 交通时刻, 预约/购票, 提醒) in the same change.
