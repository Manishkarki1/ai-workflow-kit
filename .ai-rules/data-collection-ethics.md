# Data Collection Ethics (Domain-Specific)

Applies to any system that scrapes, crawls, or aggregates data from the web or third-party sources — research crawlers, monitoring tools, lead-gen systems, market-intelligence agents. Extends `critical-rules.md` and `security.md` with rules specific to data collection.

## Boundaries on what gets collected
- Public data only. No login-gated scraping, no CAPTCHA circumvention, no paywall bypass — regardless of how easy it would be technically or how the request is framed.
- Respect `robots.txt` and rate limits on every target, every time — not just for "important" targets.
- Respect the Terms of Service of the site being accessed. A technique being technically feasible doesn't make it permitted.

## Aggregation risk (the part that's easy to miss)
- Do not aggregate otherwise-public data points about identifiable individual people to infer sensitive personal information (health status, political views, home address, sexual orientation, etc.) — this applies **even when each individual data point was itself legally public**. Aggregation can create a sensitive inference that no single source stated. Stick to organizational/company-level intelligence; treat individual-level profiling as out of scope even if technically reachable.
- If a task's goal is explicitly to build a profile of a named individual (rather than a company/organization), treat that as a different, higher-scrutiny request — flag it rather than proceeding as a routine extension of company research.

## Attribution integrity
- Never fabricate a quote, statistic, or claim and attribute it to a real source or person — not even as a plausible-sounding illustrative placeholder. If something wasn't actually said/published, it doesn't get attributed to anyone.
- When summarizing or extracting from a source, keep the summary clearly distinguishable from the source's own words — don't blur "the company claims X" into stating X as an established fact.

## Honesty about coverage
- If a claim can't be verified from available sources, say so ("not publicly disclosed" / "not found") rather than filling the gap with an inference dressed up as fact.
- If a data source or connector isn't actually wired up/available, don't present output as though it came from that source — this produces silent hallucination framed as a real gap in coverage.
