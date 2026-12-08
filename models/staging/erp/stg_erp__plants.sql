-- Worked example of a staging model. Pattern: source -> rename/cast/clean -> select.
-- Staging rules: 1 model per source table, no joins, no business logic,
-- only renaming, type casting, light cleaning.

with source as (

    select * from {{ source('erp', 'plants') }}

),

renamed as (

    select
        upper(trim(plant_id))                       as plant_id,      -- raw has 'plt-004'
        plant_name,
        country_code,
        region,
        currency                                    as currency_code,
        coalesce(
            try_to_date(opened_date, 'YYYY-MM-DD'),
            try_to_date(opened_date, 'DD.MM.YYYY')  -- Stuttgart uses DE format
        )                                           as opened_date,
        _loaded_at

    from source

)

select * from renamed
