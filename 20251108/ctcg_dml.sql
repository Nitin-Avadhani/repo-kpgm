/*-- default entries

insert into config.trigger_config values(
    1
    , 'Default'
    , '["data_source","url_connection_details","adf_config"]'
    , '{"data_source":"dataset_id","url_connection_details":"id","adf_config":"config_id"}'
    , 'https://ctcg-kvault-prod.vault.azure.net/'
    , 'ctcgblbstorageprod'
    , 'ctcg-blob-key'
    , 'config-uploads'
    , 'config_inserts'
    , 'config_insert_master_prod.xlsx'
    , 'ctcgsqlservprod.database.windows.net'
    , 'ctcgsqlprod'
    , 'config'
    , 'seel_bnp'
    , null
    , 20250617000000
    , 'nitin'
    , 20250617000000
    , 'nitin'
);

-- data inserts
insert into config.trigger_config values(
    2
    , 'insert'
    , '["data_source","url_connection_details","adf_config"]'
    , '{"data_source":"dataset_id","url_connection_details":"id","adf_config":"config_id"}'
    , 'https://ctcg-kvault-prod.vault.azure.net/'
    , 'ctcgblbstorageprod'
    , 'ctcg-blob-key'
    , 'config-uploads'
    , 'config_inserts'
    , 'config_insert_master_prod.xlsx'
    , 'ctcgsqlservprod.database.windows.net'
    , 'ctcgsqlprod'
    , 'config'
    , null
    , null
    , 20250617000000
    , 'nitin'
    , 20250617000000
    , 'nitin'
);
insert into config.trigger_config values(
    3
    , 'insert'
    , '["boundary","country","usr"]'
    , '{"boundary":"boundary_id","country":"country_id","usr":"user_id_"}'
    , 'https://ctcg-kvault-prod.vault.azure.net/'
    , 'ctcgblbstorageprod'
    , 'ctcg-blob-key'
    , 'config-uploads'
    , 'config_inserts'
    , 'config_insert_master_prod.xlsx'
    , 'ctcgsqlservprod.database.windows.net'
    , 'ctcgsqlprod'
    , 'mstr'
    , null
    , null
    , 20250617000000
    , 'nitin'
    , 20250617000000
    , 'nitin'
);
insert into config.trigger_config values(
    4
    , 'insert'
    , '["ctcg_rules_config","data_structure","dim_communication","reconciliation_dataset","reconciliation_record_set"]'
    , '{"ctcg_rules_config":"config_id","data_structure":"struct_id","dim_communication":"communication_id","reconciliation_dataset":"reconciliation_dataset_id","reconciliation_record_set":"trigger_id"}'
    , 'https://ctcg-kvault-prod.vault.azure.net/'
    , 'ctcgblbstorageprod'
    , 'ctcg-blob-key'
    , 'config-uploads'
    , 'config_inserts'
    , 'config_insert_master_prod.xlsx'
    , 'ctcgsqlservprod.database.windows.net'
    , 'ctcgsqlprod'
    , 'rfnc'
    , null
    , null
    , 20250617000000
    , 'nitin'
    , 20250617000000
    , 'nitin'
);

-- data extracts
insert into config.trigger_config values(
    5
    , 'data'
    , null
    , null
    , 'https://ctcg-kvault-prod.vault.azure.net/'
    , 'ctcgblbstorageprod'
    , 'ctcg-blob-key'
    , null
    , null
    , null
    , 'ctcgsqlservprod.database.windows.net'
    , 'ctcgsqlprod'
    , null
    , 'seel_bnp'
	, '`ts_shell_energy_eun-unitycatalog-prd`.curated_ctc_gresham.ctcg_vdm_trade_data_vw|Trade_Date|dd/MM/yyyy'
    , 20250617000000
    , 'nitin'
    , 20250617000000
    , 'nitin'
);
insert into config.trigger_config values(
    6
    , 'data'
    , null
    , null
    , 'https://ctcg-kvault-prod.vault.azure.net/'
    , 'ctcgblbstorageprod'
    , 'ctcg-blob-key'
    , null
    , null
    , null
    , 'ctcgsqlservprod.database.windows.net'
    , 'ctcgsqlprod'
    , null
    , 'bnp'
    , null
    , 20250617000000
    , 'nitin'
    , 20250617000000
    , 'nitin'
);
insert into config.trigger_config values(
    7
    , 'data'
    , null
    , null
    , 'https://ctcg-kvault-prod.vault.azure.net/'
    , 'ctcgblbstorageprod'
    , 'ctcg-blob-key'
    , null
    , null
    , null
    , 'ctcgsqlservprod.database.windows.net'
    , 'ctcgsqlprod'
    , null
    , 'bnp_alias'
    , null
    , 20250617000000
    , 'nitin'
    , 20250617000000
    , 'nitin'
);
insert into config.trigger_config values(
    8
    , 'data'
    , null
    , null
    , 'https://ctcg-kvault-prod.vault.azure.net/'
    , 'ctcgblbstorageprod'
    , 'ctcg-blob-key'
    , null
    , null
    , null
    , 'ctcgsqlservprod.database.windows.net'
    , 'ctcgsqlprod'
    , null
    , 'seel_socgen_gas'
	, '`ts_shell_energy_eun-unitycatalog-prd`.curated_ctc_gresham.ctcg_vdm_trade_data_vw|Trade_Date|dd/MM/yyyy'
    , 20250617000000
    , 'nitin'
    , 20250617000000
    , 'nitin'
);
insert into config.trigger_config values(
    9
    , 'data'
    , null
    , null
    , 'https://ctcg-kvault-prod.vault.azure.net/'
    , 'ctcgblbstorageprod'
    , 'ctcg-blob-key'
    , null
    , null
    , null
    , 'ctcgsqlservprod.database.windows.net'
    , 'ctcgsqlprod'
    , null
    , 'seel_socgen_power'
	, '`ts_shell_energy_eun-unitycatalog-prd`.curated_ctc_gresham.ctcg_vdm_trade_data_vw|Trade_Date|dd/MM/yyyy'
    , 20250617000000
    , 'nitin'
    , 20250617000000
    , 'nitin'
);
insert into config.trigger_config values(
    10
    , 'data'
    , null
    , null
    , 'https://ctcg-kvault-prod.vault.azure.net/'
    , 'ctcgblbstorageprod'
    , 'ctcg-blob-key'
    , null
    , null
    , null
    , 'ctcgsqlservprod.database.windows.net'
    , 'ctcgsqlprod'
    , null
    , 'socgen'
	, null
    , 20250617000000
    , 'nitin'
    , 20250617000000
    , 'nitin'
);
insert into config.trigger_config values(
    11
    , 'data'
    , null
    , null
    , 'https://ctcg-kvault-prod.vault.azure.net/'
    , 'ctcgblbstorageprod'
    , 'ctcg-blob-key'
    , null
    , null
    , null
    , 'ctcgsqlservprod.database.windows.net'
    , 'ctcgsqlprod'
    , null
    , 'socgen_alias'
	, null
    , 20250617000000
    , 'nitin'
    , 20250617000000
    , 'nitin'
);


insert into config.trigger_config values(
    12
    , 'data'
    , null
    , null
    , 'https://ctcg-kvault-prod.vault.azure.net/'
    , 'ctcgblbstorageprod'
    , 'ctcg-blob-key'
    , null
    , null
    , null
    , 'ctcgsqlservprod.database.windows.net'
    , 'ctcgsqlprod'
    , null
    , 'seel_eptb_socgen'
	, '`ts_shell_energy_eun-unitycatalog-prd`.curated_ctc_gresham.ctcg_vdm_trade_data_vw|Trade_Date|dd/MM/yyyy'
    , 20250617000000
    , 'nitin'
    , 20250617000000
    , 'nitin'
);
insert into config.trigger_config values(
    13
    , 'data'
    , null
    , null
    , 'https://ctcg-kvault-prod.vault.azure.net/'
    , 'ctcgblbstorageprod'
    , 'ctcg-blob-key'
    , null
    , null
    , null
    , 'ctcgsqlservprod.database.windows.net'
    , 'ctcgsqlprod'
    , null
    , 'eptb_socgen'
	, null
    , 20250617000000
    , 'nitin'
    , 20250617000000
    , 'nitin'
);
insert into config.trigger_config values(
    14
    , 'data'
    , null
    , null
    , 'https://ctcg-kvault-prod.vault.azure.net/'
    , 'ctcgblbstorageprod'
    , 'ctcg-blob-key'
    , null
    , null
    , null
    , 'ctcgsqlservprod.database.windows.net'
    , 'ctcgsqlprod'
    , null
    , 'socgen_eptb_alias'
	, null
    , 20250617000000
    , 'nitin'
    , 20250617000000
    , 'nitin'
);*/