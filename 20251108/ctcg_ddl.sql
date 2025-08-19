/*create schema alog;
GO
create schema config;
GO
create schema ingestion_log;
GO
create schema mstr;
GO
create schema rfnc;
GO
create schema temp_dump;
GO
 
 -- logging tables
create table alog.ctcg_file_metadata (
    	file_id_ bigint IDENTITY(1,1)
	, trigger_id bigint
	, storage nvarchar(50)
	, container nvarchar(50)
	, file_path nvarchar(50)
	, recordset_processed nvarchar(50)
	, file_name_ nvarchar(100)
	, is_deleted int
	, is_archieved int
	, insert_process_dt_id bigint
);
GO

create table alog.event_log(
	event_id bigint,
	process_identifier bigint,
	process_code bigint,
	event_log nvarchar(max),
	event_status nvarchar(50),
	pipeline_name nvarchar(max),
	pipeline_trigger_name nvarchar(max),
	parent_pipeline_name nvarchar(max),
	pipeline_trigger_time nvarchar(max),
	pipeline_run_id nvarchar(max),
	parent_pipeline_run_id nvarchar(max),
	insert_process_dt_id bigint
);
GO

create table alog.process_log(
	process_identifier bigint,
	process_code bigint,
	recon_dataset_recordSet_id nvarchar(50),
	process_name nvarchar(50),
	process_description nvarchar(max),
	process_status nvarchar(50),
	process_start_time nvarchar(max),
	process_end_time nvarchar(max),
	pipeline_name nvarchar(max),
	pipeline_trigger_name nvarchar(max),
	parent_pipeline_name nvarchar(max),
	pipeline_trigger_time nvarchar(max),
	pipeline_run_id nvarchar(max),
	parent_pipeline_run_id nvarchar(max),
	insert_process_dt_id bigint
);
GO

create table ingestion_log.logs(
	dataset_name nvarchar(max),
	dataset_id bigint,
	step_no bigint,
	logs varchar(max),
	step_status varchar(20),
	pipeline_name varchar(max),
	pipeline_trigger_name varchar(max),
	parent_pipeline_name varchar(max),
	pipeline_trigger_time varchar(max),
	pipeline_run_id varchar(max),
	parent_pipeline_run_id varchar(max),
	insert_process_dt_id bigint
);
GO

-- config tables

create table config.adf_config(
	config_id bigint,
	dataset_id bigint,
	parameter_name varchar(max),
	parameter_value varchar(max),
	insert_process_dt_id bigint,
	insert_by varchar(max),
	update_process_dt_id bigint,
	update_by varchar(max)
);
GO

create table config.data_source(
	dataset_id bigint,
	dataset_name varchar(255),
	data_source varchar(255),
	data_dest varchar(255),
	insert_process_dt_id bigint,
	insert_by varchar(255),
	update_process_dt_id bigint,
	update_by varchar(255)
);
GO

create table config.trigger_config(
	trigger_id bigint,
	load_type nvarchar(max),
	sheet_list nvarchar(max),
	key_col_dict nvarchar(max),
	key_vault_url nvarchar(max),
	blob_storage_name nvarchar(max),
	key_vault_blob_secret nvarchar(max),
	blob_container nvarchar(max),
	blob_directory nvarchar(max),
	file_name_ nvarchar(max),
	sql_server_domain nvarchar(max),
	db_name_ nvarchar(max),
	schema_ nvarchar(max),
	dataset_name nvarchar(max),
	check_trade_date_flag nvarchar(max),
	insert_process_dt_id bigint,
	inserted_by nvarchar(max),
	update_process_dt_id bigint,
	updated_by nvarchar(max)
);
GO

create table config.url_connection_details(
	id bigint,
	dataset_id bigint,
	category varchar(255),
	category_value varchar(255),
	insert_process_dt_id bigint,
	insert_by varchar(255),
	update_process_dt_id bigint,
	update_by varchar(255)
);
GO

-- master tables

create table mstr.boundary(
	country_id bigint,
	boundary_id bigint,
	boundary_name nvarchar(100),
	boundary_type_name nvarchar(50),
	status_code int,
	insert_process_dt_id bigint,
	insert_by nvarchar(max),
	update_process_dt_id bigint,
	update_by nvarchar(max)
);
GO

create table mstr.country(
	country_id bigint,
	country_iso2code nvarchar(2),
	country_name nvarchar(50),
	status_code int,
	insert_process_dt_id bigint,
	insert_by nvarchar(max),
	update_process_dt_id bigint,
	update_by nvarchar(max)
);
GO

create table mstr.dim_calendar(
	id bigint,
	date_ nvarchar(12),
	year_ int,
	month_ int,
	day_ int,
	week_of_year int,
	quarter_ int,
	weekend_indicator int,
	ou nvarchar(50),
	market nvarchar(max),
	holiday_identifier int,
	insert_process_dt_id bigint,
	update_process_dt_id bigint
);
GO

create table mstr.usr(
	user_id_ bigint,
	user_name_ nvarchar(max),
	user_active int,
	insert_process_dt_id bigint,
	insert_by nvarchar(max),
	update_process_dt_id bigint,
	update_by nvarchar(max)
);
GO

-- reference tables

create table rfnc.ctcg_rules_config(
	config_id bigint,
	trigger_id bigint,
	rule_classification nvarchar(max),
	rule_ nvarchar(max),
	insert_process_dt_id bigint,
	insert_by nvarchar(max),
	update_process_dt_id bigint,
	update_by nvarchar(max)
);
GO

create table rfnc.data_structure(
	struct_id bigint,
	trigger_id bigint,
	column_order bigint,
	column_name nvarchar(max),
	insert_process_dt_id bigint,
	insert_by nvarchar(max),
	update_process_dt_id bigint,
	update_by nvarchar(max)
);
GO

create table rfnc.dim_communication(
	communication_id bigint,
	communication_type nvarchar(max),
	communication_link nvarchar(max),
	insert_process_dt_id bigint,
	insert_by nvarchar(max),
	update_process_dt_id bigint,
	update_by nvarchar(max)
);
GO

create table rfnc.reconciliation_dataset(
	reconciliation_dataset_id bigint,
	reconciliation_dataset_code nvarchar(max),
	reconciliation_dataset_desc nvarchar(max),
	insert_process_dt_id bigint,
	insert_by nvarchar(max),
	update_process_dt_id bigint,
	update_by nvarchar(max)
);
GO

create table rfnc.reconciliation_record_set(
	reconciliation_dataset_id bigint,
	reconciliation_record_id bigint,
	trigger_id bigint,
	reconciliation_dataset_name nvarchar(max),
	reconciliation_description nvarchar(max),
	insert_process_dt_id bigint,
	insert_by nvarchar(max),
	update_process_dt_id bigint,
	update_by nvarchar(max)
);
GO*/