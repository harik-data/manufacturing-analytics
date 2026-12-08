# manufacturing_analytics (dbt project)

Practice dbt project on Snowflake for a fictional US manufacturer.
Setup steps and the ticket backlog are in the parent folder (README.md, TASKS.md).

First commands in the dbt Cloud Studio IDE:

    dbt deps
    dbt build --select stg_erp__plants
