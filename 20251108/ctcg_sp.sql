/*-- GET LOG SP
CREATE PROCEDURE rfnc.sp_monitoring_dashboard_summary_filtered
    @StartDate bigint = NULL,
    @EndDate bigint = NULL,
    @ProcessIdentifier INT = NULL,
    @DatasetCode NVARCHAR(100) = NULL,
    @RecordSetName NVARCHAR(255) = NULL,
	@TriggerId INT = null
AS
BEGIN
    SET NOCOUNT ON;

    drop table if exists #temp_dump;
	DECLARE @CurrentYearMonth NVARCHAR(6) = cast(LEFT(CONVERT(VARCHAR(8), GETDATE(), 112), 6) as bigint);
--	select @StartDate = COALESCE(cast(convert(varchar, TRY_CAST(@StartDate as datetime), 112) as bigint), CAST(LEFT(CONVERT(VARCHAR(8), GETDATE(), 112), 6) AS BIGINT));
--	select @EndDate = COALESCE(cast(convert(varchar, TRY_CAST(@EndDate as datetime), 112) as bigint), CAST(LEFT(CONVERT(VARCHAR(8), GETDATE(), 112), 6) AS BIGINT));
	
    if @StartDate is not null and @StartDate = ''
    begin
    	set @StartDate = null
    end;
    
    if @EndDate is not null and @EndDate = ''
    begin
    	set @EndDate = null
    end;
    
    if @ProcessIdentifier is not null and @ProcessIdentifier = ''
    begin
    	set @ProcessIdentifier = null
    end;
    
    if @DatasetCode is not null and @DatasetCode = ''
    begin
    	set @DatasetCode = null
    end;
    
    if @RecordSetName is not null and @RecordSetName = ''
    begin
    	set @RecordSetName = null
    end;
    
    if @TriggerId is not null and @TriggerId = ''
    begin
    	set @TriggerId = null
    end;
    
	with process_cte as (
		select
			*
			, REPLACE(
		      REPLACE(
		        REPLACE(
		          REPLACE(
		            REPLACE(LTRIM(RTRIM(process_start_time)), 'T', ' '),
		          'Z', ''),
		        CHAR(13), ''),  -- Carriage return
		      CHAR(10), ''),    -- Line feed
		    CHAR(9), '')        -- Tab
		    as pro_start
		    , REPLACE(
		      REPLACE(
		        REPLACE(
		          REPLACE(
		            REPLACE(LTRIM(RTRIM(process_end_time)), 'T', ' '),
		          'Z', ''),
		        CHAR(13), ''),  -- Carriage return
		      CHAR(10), ''),    -- Line feed
		    CHAR(9), '')        -- Tab
		  	as pro_end
		  	, SUBSTRING(recon_dataset_recordSet_id, 1, CHARINDEX('::', recon_dataset_recordSet_id) - 1) dataset_id
			, SUBSTRING(recon_dataset_recordSet_id, CHARINDEX('::', recon_dataset_recordSet_id) + 2, LEN(recon_dataset_recordSet_id)) as record_set_id
		 from alog.process_log
		 where 
		 	(@ProcessIdentifier IS NULL OR process_identifier = @ProcessIdentifier)
		 	AND (
	            (@StartDate IS NULL AND @EndDate IS NULL AND cast(LEFT(CAST(insert_process_dt_id AS NVARCHAR), 6) as bigint) = @CurrentYearMonth)
	            OR (
	            	@StartDate IS NOT NULL AND @EndDate IS NOT NULL AND 
	                CAST(SUBSTRING(CAST(insert_process_dt_id AS NVARCHAR), 1, 8) AS BIGINT) BETWEEN @StartDate AND @EndDate
	            )
          	)
	),
	combined_event as (
		select
			pr.process_identifier
			, pr.process_code
			, pr.process_name
			, pr.process_description
			, pr.process_status
			, pr.pro_start as process_start
			, pr.pro_end as process_end
			, pr.pipeline_name
			, pr.pipeline_run_id
			, pr.pipeline_trigger_name 
			, pr.pipeline_trigger_time 
			, pr.parent_pipeline_name
			, pr.parent_pipeline_run_id
			, pr.dataset_id
			, pr.record_set_id
			, cast(LEFT(CAST(pr.insert_process_dt_id AS NVARCHAR), 8) as bigint) as insert_date_id
			, ev.event_id
			, ev.event_log 
			, ev. event_status
			, ev.pipeline_name as event_pipeline
			, ev.pipeline_run_id as event_pipe_run_id
			, ev.pipeline_trigger_name as event_pipe_trigger_name
			, ev.pipeline_trigger_time as event_trigger_time
			, ev.parent_pipeline_name as event_parent_pipe
			, ev.parent_pipeline_run_id as event_parent_pipe_id
		from process_cte pr
		left join alog.event_log ev
		on
			pr.process_identifier = ev.process_identifier
			and pr.process_code = ev.process_code
			and (@ProcessIdentifier IS NULL OR ev.process_identifier = @ProcessIdentifier)
	),
	combined_recon as (
		SELECT
			ce.*,
	        d.reconciliation_dataset_code,
	        d.reconciliation_dataset_desc,
	        r.reconciliation_dataset_name,
	        r.reconciliation_description,
	        r.trigger_id 
	    FROM rfnc.reconciliation_dataset d
	    inner JOIN rfnc.reconciliation_record_set r
	        ON d.reconciliation_dataset_id = r.reconciliation_dataset_id
	    inner JOIN combined_event ce
	    on
	    	r.reconciliation_dataset_id = ce.dataset_id
	    	and r.reconciliation_record_id = ce.record_set_id
	)
	select * into #temp_dump from combined_recon
	WHERE 
		(@DatasetCode IS NULL OR reconciliation_dataset_code = @DatasetCode)
      	AND (@RecordSetName IS NULL OR reconciliation_dataset_name = @RecordSetName)
      	AND (@TriggerId IS NULL OR trigger_id = @TriggerId)
	
      	--select * from #temp_dump
	-- Complete process details
	SELECT
		process_identifier
		, process_code
		, process_name
		, process_description
		, process_status
		, parent_pipeline_name
		, pipeline_name
		, min(process_start) as process_start
		, max(process_end) as process_end
		, RIGHT('00' + CAST(DATEDIFF(SECOND, 
		    MIN(CONVERT(VARCHAR, process_start, 120)), 
		    MAX(CONVERT(VARCHAR, process_end, 120))
		) / 3600 AS VARCHAR), 2) + ':' + 
		RIGHT('00' + CAST((DATEDIFF(SECOND, 
		    MIN(CONVERT(VARCHAR, process_start, 120)), 
		    MAX(CONVERT(VARCHAR, process_end, 120))
		) % 3600) / 60 AS VARCHAR), 2) + ':' + 
		RIGHT('00' + CAST(DATEDIFF(SECOND, 
		    MIN(CONVERT(VARCHAR, process_start, 120)), 
		    MAX(CONVERT(VARCHAR, process_end, 120))
		) % 60 AS VARCHAR), 2) AS total_duration

		, insert_date_id
	from #temp_dump
	group by
		parent_pipeline_name
		, pipeline_name
		, process_identifier
		, process_code
		, process_name
		, process_description
		, process_status
		, insert_date_id
	order by
		process_identifier
		, process_code;
	
	
	-- Complete event details
	select
		process_identifier
		, process_code
		, event_id
		, event_log
		, event_status
		, event_parent_pipe
		, event_pipeline
		, insert_date_id
	from #temp_dump
	order by
		process_identifier
		, process_code
		, event_id
		
	-- Commplete recon set details
	SELECT 
		trigger_id
		, reconciliation_dataset_code
		, reconciliation_dataset_desc
		, reconciliation_dataset_name
		, reconciliation_description
		, process_identifier
		, process_status
		, event_status
		, insert_date_id
	from (
		select
			process_identifier
			, trigger_id
			, process_status
			, event_status
			, MIN(event_id) as event_id
			, MIN(reconciliation_dataset_code) as reconciliation_dataset_code
			, MIN(reconciliation_dataset_desc) as reconciliation_dataset_desc
			, MIN(reconciliation_dataset_name) as reconciliation_dataset_name
			, MIN(reconciliation_description) as reconciliation_description
			, insert_date_id
		from #temp_dump
		group by
			process_identifier
			, trigger_id
			, process_status
			, event_status
			, insert_date_id
	) tmp
	order by
		process_identifier
		, event_id
END;*/


--GET CALENDAR DETAILS
CREATE PROCEDURE rfnc.sp_populate_calendar
    @OU VARCHAR(10) = NULL,
    @Market VARCHAR(50) = NULL
AS
BEGIN
	
    SET NOCOUNT ON;

    DECLARE @Year INT = YEAR(GETDATE());
    DECLARE @StartDate DATE = DATEFROMPARTS(@Year, 1, 1);
    DECLARE @EndDate DATE = DATEFROMPARTS(@Year, 12, 31);
    DECLARE @InsertDT BIGINT = CONVERT(BIGINT, FORMAT(GETDATE(), 'yyyyMMddHHmmss'));

    -- Compute Good Friday
    DECLARE @a INT = @Year % 19;
    DECLARE @b INT = @Year / 100;
    DECLARE @c INT = @Year % 100;
    DECLARE @d INT = @b / 4;
    DECLARE @e INT = @b % 4;
    DECLARE @f INT = (@b + 8) / 25;
    DECLARE @g INT = (@b - @f + 1) / 3;
    DECLARE @h INT = (19 * @a + @b - @d - @g + 15) % 30;
    DECLARE @i INT = @c / 4;
    DECLARE @k INT = @c % 4;
    DECLARE @l INT = (32 + 2 * @e + 2 * @i - @h - @k) % 7;
    DECLARE @m INT = (@a + 11 * @h + 22 * @l) / 451;
    DECLARE @month INT = (@h + @l - 7 * @m + 114) / 31;
    DECLARE @day INT = ((@h + @l - 7 * @m + 114) % 31) + 1;
    DECLARE @EasterSunday DATE = DATEFROMPARTS(@Year, @month, @day);
    DECLARE @GoodFriday DATE = DATEADD(DAY, -2, @EasterSunday);

    
	IF @OU IS NULL AND @Market IS NULL
    BEGIN
	    select 
	    	@OU = ou
	    	, @Market = market 
	    from mstr.dim_calendar dc
		where id = cast(YEAR(GETDATE()) as nvarchar(5))+'12'+'31';
	END;
	
    -- Generate and insert calendar data
    WITH Calendar AS (
        SELECT @StartDate AS DateValue
        UNION ALL
        SELECT DATEADD(DAY, 1, DateValue)
        FROM Calendar
        WHERE DateValue < @EndDate
    )
    INSERT INTO mstr.dim_calendar  (
        id, date_, year_, month_, day_, week_of_year, quarter_,
        weekend_indicator, ou, market, holiday_identifier,
        insert_process_dt_id, update_process_dt_id
    )
    SELECT 
        CONVERT(INT, FORMAT(DateValue, 'yyyyMMdd')) AS id,
        cast(DateValue as nvarchar(10)) AS date_,
        YEAR(DateValue) AS year_,
        MONTH(DateValue) AS month_,
        DAY(DateValue) AS day_,
        DATEPART(WEEK, DateValue) AS week_of_year,
        DATEPART(QUARTER, DateValue) AS quarter_,
        CASE WHEN DATENAME(WEEKDAY, DateValue) IN ('Saturday', 'Sunday') THEN 1 ELSE 0 END AS weekend_indicator,
        @OU AS ou,
        @Market AS market,
        CASE 
            WHEN DateValue = @GoodFriday OR 
                 (MONTH(DateValue) = 1 AND DAY(DateValue) = 1) OR 
                 (MONTH(DateValue) = 12 AND DAY(DateValue) = 25)
            THEN 1 ELSE 0 
        END AS holiday_identifier,
        @InsertDT AS insert_process_dt_id,
        @InsertDT AS update_process_dt_id
    FROM Calendar
    OPTION (MAXRECURSION 366);
END;