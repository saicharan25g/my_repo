
CREATE OR REPLACE PROCEDURE fix_date_in_batches(batch_size INT)
LANGUAGE plpgsql
AS $$
DECLARE
    v_rows_updated INT;
    v_batch_no INT := 1;
BEGIN
    LOOP
        -- Update in batches
        WITH cte AS (
            SELECT *
            FROM source_table
            WHERE date_column IS NOT NULL
            LIMIT batch_size
        )
        UPDATE source_table s
        SET date_column = TO_DATE(s.date_column, 'MM-DD-YY')
        FROM cte
        WHERE s.primary_id = cte.primary_id;

        -- Get number of rows updated
        GET DIAGNOSTICS v_rows_updated = ROW_COUNT;

        -- Insert into tracking table
        INSERT INTO update_tracking(batch_no, updated_count)
        VALUES (v_batch_no, v_rows_updated);

        -- Exit condition
        IF v_rows_updated = 0 THEN
            EXIT;
        END IF;

        v_batch_no := v_batch_no + 1;
    END LOOP;
END;
$$;