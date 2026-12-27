-- Every restatement reported from a filing must name the filing that made it and the filing
-- whose value it replaced, and those two filings must differ. Version 1 has no prior filing.
-- Derived Q4 rows are excluded: they come from two filings, so no single accession applies.
-- Returns the rows that break the rule; the test passes when it returns none.

select
    version_id,
    ticker,
    metric,
    period_end,
    version_number,
    accession_number,
    prior_accession_number
from {{ ref('fct_fundamentals') }}
where not is_derived
  and (
        (is_restatement
            and (accession_number is null
                 or prior_accession_number is null
                 or accession_number = prior_accession_number))
     or (not is_restatement and prior_accession_number is not null)
  )
