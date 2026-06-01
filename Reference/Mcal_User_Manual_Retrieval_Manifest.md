# FC7xxx MCAL User Manual Rev.1.5.1 - Engineering Retrieval Manifest

> Purpose: routing map for ChatGPT / RAG / Agent / engineering QA over the uploaded source PDF. The manifest stores page ranges, indexes, hashes, chunk IDs and retrieval keys; it does not replace the source PDF text.

## 1. Source Document

| Field | Value |
| --- | --- |
| doc_id | FC7XXX_MCAL_USER_MANUAL_REV_1_5_1 |
| file_name | Mcal_User_Manual.pdf |
| title | FC7xxx MCAL User Manual |
| revision | 1.5.1 |
| date | April 2026 |
| confidentiality | Flagchip Confidential and Proprietary |
| page_count | 50 |
| body_page_count | 46 |
| file_size_bytes | 3106544 |
| file_sha256 | efd89b76f5b5672b16f921153a11c62f4a5bc5ced7f5e0889e947a6b5152e803 |
| manifest_json_sha256_excluding_self_field | 8fa897202f94ec12ed765917b0d15f718632fc335ced24d5771a307c4d4599b3 |
| delivered_manifest_json_sha256 | 5fdbbc411f6881d6c59140b7bdf7770de30838de0f94705163ef0cae16cff038 |
| target_device_families | ["FC7300", "FC7240"] |
| cover_target_devices | ["FC7300F8MDQxXxxxT1B", "FC7300F8MDTxXxxxT1B", "FC7300F4MDDxXxxxT1B", "FC7300F4MDDxXxxxT1C", "FC7300F4MDSxXxxxT1B", "FC7300F4MDSxXxxxT1C", "FC7240F2MDSxXxxxT1A"] |
| notes | ["PDF physical pages 1-50 are used as primary retrieval page numbers.", "Body page labels 1/46-46/46 start at PDF physical page 5.", "Manifest stores routing metadata, page hashes, chunk IDs and retrieval keys; it does not replace the PDF text."] |

## 2. Coverage Summary

| Metric | Value |
| --- | --- |
| coverage_level | document-region/chapter/section/page/table/figure/visual-block/module/package-path/workflow/extra-feature/ecosystem/revision/topic/chunk-routing |
| complete_page_coverage | True |
| complete_retrieval_coverage | True |
| page_count | 50 |
| body_page_count | 46 |
| document_region_count | 14 |
| chapter_count | 11 |
| section_count | 52 |
| captioned_table_count | 4 |
| structured_table_count | 7 |
| captioned_figure_count | 17 |
| workflow_visual_block_count | 9 |
| production_module_count | 29 |
| stub_module_count | 7 |
| target_device_pattern_count | 28 |
| package_path_count | 17 |
| workflow_route_count | 12 |
| extra_feature_count | 11 |
| ecosystem_partner_count | 5 |
| topic_route_count | 25 |
| revision_history_entry_count | 3 |
| page_index_count | 50 |
| page_fallback_chunk_count | 50 |
| chunk_count | 269 |
| pages_with_embedded_images | [14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 36, 42, 43, 44, 45] |
| pages_with_captioned_figures | [9, 12, 19, 20, 26, 36, 37, 39, 40, 41, 42, 43, 44, 45] |
| pages_with_structured_tables | [5, 6, 7, 8, 10, 11, 32, 33, 50] |
| missing_pages_from_page_index | [] |
| missing_pages_from_page_fallback_chunks | [] |
| pages_without_region_route | [] |
| pages_without_section_or_region_route | [] |
| pages_without_nonfallback_route | [] |
| range_model | overlapping page ranges allowed; a page may map to multiple sections/tables/figures/workflows/topics |

## 3. Validation

| Check | Result |
| --- | --- |
| all_pages_indexed | True |
| all_pages_have_fallback_chunk | True |
| document_regions_cover_all_pages | True |
| sections_or_regions_cover_all_pages | True |
| all_pages_have_nonfallback_route | True |
| figure_routes_indexed | True |
| structured_table_routes_indexed | True |
| production_modules_indexed | True |
| stub_modules_indexed | True |
| complete_page_coverage | True |
| complete_retrieval_coverage | True |

## 4. Retrieval Policy

1. For installation, plugin, project creation, integration or build/debug questions, route first to the workflow_route_index and then to the matching section range.
2. For module availability, ASIL level, multi-core type or stub replacement questions, route to production_module_index / stub_module_index and full Table 2 pages.
3. For package directory questions, route to package_directory_index and Section 2.2 page range.
4. For extra APIs/configuration items beyond AUTOSAR R20-11, route to extra_feature_index and Tables 4-5.
5. For safety behavior, use Chapter 7 for MCAL internal mechanisms and Chapter 8 for MCU-level safety assumptions; cross-check the FC7XXX safety manual when required.
6. For hardware register, bit field and electrical behavior questions, this user manual is not the authority; route onward to the FC7300 Reference Manual, Data Sheet or module-specific user manuals.
7. All retrieval answers should include the source document title, revision, section/table/figure/chunk and physical PDF page range.

## 5. Document Region Index

| id | region | page_range | retrieval_use | chunk_id |
| --- | --- | --- | --- | --- |
| region_cover | Cover / Document Identity | 1 | title, revision, target devices | chunk_region_region_cover |
| region_about | About This Document | 2 | purpose, audience, scope of document | chunk_region_region_about |
| region_toc | Table of Contents | 3-4 | global chapter and section routing | chunk_region_region_toc |
| region_chapter_1 | Chapter 1 Introduction | 5-8 | manual scope, acronyms, target variants | chunk_region_region_chapter_1 |
| region_chapter_2 | Chapter 2 Safety MCAL Package | 9-13 | MCAL module scope, production/stub modules, package directory structure | chunk_region_region_chapter_2 |
| region_chapter_3 | Chapter 3 MCAL Usage | 14-31 | EB tresos installation, license activation, plugin import/update, project creation, integration, build/debug | chunk_region_region_chapter_3 |
| region_chapter_4 | Chapter 4 Extra Feature beyond AUTOSAR R20-11 | 32-33 | extra MCAL features, added APIs/config items | chunk_region_region_chapter_4 |
| region_chapter_5 | Chapter 5 ECU System Environment | 34-41 | AUTOSAR version/variant, system safe state, software architecture, multicore/cache consistency | chunk_region_region_chapter_5 |
| region_chapter_6 | Chapter 6 AUTOSAR Ecosystem | 42-45 | AUTOSAR BSW partners and MCU safety library | chunk_region_region_chapter_6 |
| region_chapter_7 | Chapter 7 MCAL safety mechanisms | 46 | MCAL DET/DEM/configuration/runtime safety mechanisms | chunk_region_region_chapter_7 |
| region_chapter_8 | Chapter 8 MCU safety mechanisms | 47 | MCU safety assumptions and system-level mechanisms | chunk_region_region_chapter_8 |
| region_chapter_9 | Chapter 9 Known Issues | 48 | known issues | chunk_region_region_chapter_9 |
| region_chapter_10 | Chapter 10 Deviations and Limitations | 49 | common deviations and limitations | chunk_region_region_chapter_10 |
| region_chapter_11 | Chapter 11 Revision History | 50 | document revision history | chunk_region_region_chapter_11 |

## 6. Chapter Index

| chapter | title | page_range | body_page_range | tags | chunk_id |
| --- | --- | --- | --- | --- | --- |
| 1 | Introduction | 5-8 | 1-4 | introduction, scope, acronyms, target_devices | chunk_chapter_chapter_1 |
| 2 | Safety MCAL Package | 9-13 | 5-9 | mcal_package, modules, ASIL_D, package_structure | chunk_chapter_chapter_2 |
| 3 | MCAL Usage | 14-31 | 10-27 | usage, installation, EB_tresos, plugins, project, integration, build_debug | chunk_chapter_chapter_3 |
| 4 | Extra Feature beyond AUTOSAR R20-11 | 32-33 | 28-29 | AUTOSAR_R20_11, extra_features, APIs, configuration | chunk_chapter_chapter_4 |
| 5 | ECU System Environment | 34-41 | 30-37 | system_environment, safe_state, multicore, cache | chunk_chapter_chapter_5 |
| 6 | AUTOSAR Ecosystem | 42-45 | 38-41 | AUTOSAR, BSW, ecosystem, safety_library | chunk_chapter_chapter_6 |
| 7 | MCAL safety mechanisms | 46 | 42 | MCAL_safety, DET, DEM, configuration_errors | chunk_chapter_chapter_7 |
| 8 | MCU safety mechanisms | 47 | 43 | MCU_safety, assumptions, FMEDA, CMU, DMA, ADC | chunk_chapter_chapter_8 |
| 9 | Known Issues | 48 | 44 | known_issues | chunk_chapter_chapter_9 |
| 10 | Deviations and Limitations | 49 | 45 | deviations, limitations | chunk_chapter_chapter_10 |
| 11 | Revision History | 50 | 46 | revision_history | chunk_chapter_chapter_11 |

## 7. Section Index

| section | title | page_range | body_page_range | tags | chunk_id |
| --- | --- | --- | --- | --- | --- |
| ABOUT | About This Document | 2 |  | about, audience, integration | chunk_section_MCAL_ABOUT_About_This_Document |
| 1 | Chapter 1 Introduction | 5-8 | 1-4 | introduction, scope, acronyms, target_devices | chunk_section_MCAL_1_Chapter_1_Introduction |
| 1.1 | About This Manual | 5 | 1 | introduction | chunk_section_MCAL_1_1_About_This_Manual |
| 1.2 | Document Conventions | 5 | 1 | conventions, notes, warnings | chunk_section_MCAL_1_2_Document_Conventions |
| 1.3 | Acronyms and Abbreviations | 5-6 | 1-2 | acronyms, abbreviations, glossary | chunk_section_MCAL_1_3_Acronyms_and_Abbreviations |
| 1.4 | Purpose | 7 | 3 | purpose, safety_objectives, AoU | chunk_section_MCAL_1_4_Purpose |
| 1.5 | Scope | 7-8 | 3-4 | scope, target_devices, variants | chunk_section_MCAL_1_5_Scope |
| 2 | Chapter 2 Safety MCAL Package | 9-13 | 5-9 | mcal_package, ASIL_D, modules | chunk_section_MCAL_2_Chapter_2_Safety_MCAL_Package |
| 2.1 | MCAL Component | 9-11 | 5-7 | modules, production_modules, stub_modules, AUTOSAR_layered_architecture | chunk_section_MCAL_2_1_MCAL_Component |
| 2.2 | SW package Content | 11-13 | 7-9 | package_structure, EB_Plugins, DemoBoard, static_code | chunk_section_MCAL_2_2_SW_package_Content |
| 3 | Chapter 3 MCAL Usage | 14-31 | 10-27 | usage, installation, project, build_debug | chunk_section_MCAL_3_Chapter_3_MCAL_Usage |
| 3.1 | Configuration Tools Installation | 14-20 | 10-16 | EB_tresos, license, plugins | chunk_section_MCAL_3_1_Configuration_Tools_Installation |
| 3.1.1 | EB tresos Installation | 14 | 10 | EB_tresos, installation | chunk_section_MCAL_3_1_1_EB_tresos_Installation |
| 3.1.2 | EB Client License Administrator Installation | 15-16 | 11-12 | license_administrator, installation | chunk_section_MCAL_3_1_2_EB_Client_License_Administrator_Installation |
| 3.1.3 | EB License Activation | 16-18 | 12-14 | license_activation | chunk_section_MCAL_3_1_3_EB_License_Activation |
| 3.1.3.1 | Online Activation | 16 | 12 | online_activation | chunk_section_MCAL_3_1_3_1_Online_Activation |
| 3.1.3.2 | Offline Activation | 17-18 | 13-14 | offline_activation | chunk_section_MCAL_3_1_3_2_Offline_Activation |
| 3.1.4 | MCAL Plugins Installation | 18-20 | 14-16 | plugins, installation, link_file, EB_Plugins | chunk_section_MCAL_3_1_4_MCAL_Plugins_Installation |
| 3.1.5 | MCAL Plugins Update | 20 | 16 | plugins, update, cache | chunk_section_MCAL_3_1_5_MCAL_Plugins_Update |
| 3.2 | MCAL Project Creation | 20-25 | 16-21 | project_creation, EB_tresos | chunk_section_MCAL_3_2_MCAL_Project_Creation |
| 3.2.1 | Creat an EB tresos Project from Scratch | 20-23 | 16-19 | project_creation, scratch, FC7300_target, variant_selection | chunk_section_MCAL_3_2_1_Creat_an_EB_tresos_Project_from_Scratch |
| 3.2.2 | Import an Existing EB tresos Project | 23-25 | 19-21 | project_import, existing_project, DemoBoard | chunk_section_MCAL_3_2_2_Import_an_Existing_EB_tresos_Project |
| 3.3 | MCAL Project Integration | 25-31 | 21-27 | integration, static_code, build_debug | chunk_section_MCAL_3_3_MCAL_Project_Integration |
| 3.3.1 | Integration of Configurations with Static Code | 25-26 | 21-22 | integration, static_code, BSW, OS, startup, link_script | chunk_section_MCAL_3_3_1_Integration_of_Configurations_with_Static_Code |
| 3.3.2 | Build and Debug | 26-31 | 22-27 | build_debug, compiler, debugger | chunk_section_MCAL_3_3_2_Build_and_Debug |
| 3.3.2.1 | Build and Debug with Flagchip FC_IDE | 26-29 | 22-25 | FC_IDE, GDB, J-Link, GNU, debug | chunk_section_MCAL_3_3_2_1_Build_and_Debug_with_Flagchip_FC_IDE |
| 3.3.2.2 | Build and Debug with IAR Embedded Workbench | 29-31 | 25-27 | IAR, I_jet, multicore_debug, debug | chunk_section_MCAL_3_3_2_2_Build_and_Debug_with_IAR_Embedded_Workbench |
| 4 | Chapter 4 Extra Feature beyond AUTOSAR R20-11 | 32-33 | 28-29 | AUTOSAR_R20_11, extra_features, added_API | chunk_section_MCAL_4_Chapter_4_Extra_Feature_beyond_AUTOSAR_R20_11 |
| 5 | Chapter 5 ECU System Environment | 34-41 | 30-37 | environment, variant, safe_state, multicore, cache | chunk_section_MCAL_5_Chapter_5_ECU_System_Environment |
| 5.1 | MCAL Version and Variant | 34 | 30 | AUTOSAR_R20_11, variant, Common_module | chunk_section_MCAL_5_1_MCAL_Version_and_Variant |
| 5.2 | System Safe State | 34 | 30 | safe_state, reset, power_off, DEM, DET | chunk_section_MCAL_5_2_System_Safe_State |
| 5.3 | ECU System Software Architecture | 34-35 | 30-31 | software_architecture, BSW, RTE, DMA, NVM, WdgM, HwIOAb | chunk_section_MCAL_5_3_ECU_System_Software_Architecture |
| 5.4 | Multicore Considerations | 36-41 | 32-37 | multicore, EcuC, Os, cache, data_consistency | chunk_section_MCAL_5_4_Multicore_Considerations |
| 5.4.1 | Multicore Startup Procedure | 37 | 33 | multicore, startup, Mcu_Init, Port_Init, Dma_Init, TrgSel_Init | chunk_section_MCAL_5_4_1_Multicore_Startup_Procedure |
| 5.4.2 | Multicore De-Initialization | 37 | 33 | multicore, deinitialization | chunk_section_MCAL_5_4_2_Multicore_De_Initialization |
| 5.4.3 | Multicore Interrupts | 38 | 34 | multicore, interrupts, ISR | chunk_section_MCAL_5_4_3_Multicore_Interrupts |
| 5.4.4 | Data Consistency in Multicore System | 38-41 | 34-37 | multicore, data_consistency, memory, cache | chunk_section_MCAL_5_4_4_Data_Consistency_in_Multicore_System |
| 5.4.4.1 | Multicore Shared Data Consistency | 38-39 | 34-35 | shared_data, DMB_DSB, ITCM, DTCM, backdoor_address | chunk_section_MCAL_5_4_4_1_Multicore_Shared_Data_Consistency |
| 5.4.4.2 | Data Consistency when Cache Enabled | 39-41 | 35-37 | cache, write_back, write_through, cache_line | chunk_section_MCAL_5_4_4_2_Data_Consistency_when_Cache_Enabled |
| 6 | Chapter 6 AUTOSAR Ecosystem | 42-45 | 38-41 | AUTOSAR, ecosystem, BSW, safety_library | chunk_section_MCAL_6_Chapter_6_AUTOSAR_Ecosystem |
| 6.1 | AUTOSAR BASIC SW Package | 42-44 | 38-40 | BSW, AUTOSAR_partners | chunk_section_MCAL_6_1_AUTOSAR_BASIC_SW_Package |
| 6.1.1 | MICROSAR Classic Vector SLP4 | 42 | 38 | Vector, MICROSAR, DaVinci, Green_Hills | chunk_section_MCAL_6_1_1_MICROSAR_Classic_Vector_SLP4 |
| 6.1.2 | INTEWORK-EAS-CP | 43 | 39 | Hirain, INTEWORK, IAR, GreenHills | chunk_section_MCAL_6_1_2_INTEWORK_EAS_CP |
| 6.1.3 | ORIENTAIS Classic AUTOSAR (CECT) | 43-44 | 39-40 | CECT, ORIENTAIS, IAR, GreenHills | chunk_section_MCAL_6_1_3_ORIENTAIS_Classic_AUTOSAR_CECT |
| 6.1.4 | NeuSAR cCore (Neusoft REACH) | 44 | 40 | Neusoft, NeuSAR, IAR, GreenHills | chunk_section_MCAL_6_1_4_NeuSAR_cCore_Neusoft_REACH |
| 6.2 | MCU Safety Library | 45 | 41 | safety_library, ASIL, SEooC | chunk_section_MCAL_6_2_MCU_Safety_Library |
| 6.2.1 | FC7XXX Safety Frame (ZhiCong) | 45 | 41 | ZhiCong, Safety_Frame, ASIL, SPFM, LFM | chunk_section_MCAL_6_2_1_FC7XXX_Safety_Frame_ZhiCong |
| 7 | Chapter 7 MCAL safety mechanisms | 46 | 42 | MCAL_safety, DET, DEM, configuration_constraints, runtime_checks | chunk_section_MCAL_7_Chapter_7_MCAL_safety_mechanisms |
| 8 | Chapter 8 MCU safety mechanisms | 47 | 43 | MCU_safety, assumptions, FMEDA, CMU, DMA, ADC, OS | chunk_section_MCAL_8_Chapter_8_MCU_safety_mechanisms |
| 9 | Chapter 9 Known Issues | 48 | 44 | known_issues | chunk_section_MCAL_9_Chapter_9_Known_Issues |
| 10 | Chapter 10 Deviations and Limitations | 49 | 45 | deviations, limitations | chunk_section_MCAL_10_Chapter_10_Deviations_and_Limitations |
| 11 | Chapter 11 Revision History | 50 | 46 | revision_history | chunk_section_MCAL_11_Chapter_11_Revision_History |

## 8. Structured Table Index

| table | id | title | page_range | kind | section | tags | chunk_id |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Table 1 | table_001_acronyms | Acronyms and Abbreviations | 5-6 | captioned_table | 1.3 | acronyms, abbreviations | chunk_table_table_001_acronyms |
| Uncaptioned scope table | table_scope_target_ic_variants | Project Name / Project Brief / Target IC Variants | 7-8 | structured_table | 1.5 | target_devices, variants, scope | chunk_table_table_scope_target_ic_variants |
| Table 2 | table_002_production_modules | List of Production Modules | 10-11 | captioned_table | 2.1 | production_modules, ASIL_D, multicore_type, functional_group | chunk_table_table_002_production_modules |
| Uncaptioned stub module list | table_stub_modules | Detailed stub modules list | 11 | structured_table | 2.1 | stub_modules, WdgIf, CryIf, EthIf, EthTrcv, LinIf, Dem, Os | chunk_table_table_stub_modules |
| Table 4 | table_004_added_features | MCAL Added Features | 32 | captioned_table | 4 | extra_features, AUTOSAR_R20_11 | chunk_table_table_004_added_features |
| Table 5 | table_005_added_apis_config_items | MCAL Added APIs and Configuration Items | 32-33 | captioned_table | 4 | extra_features, added_API, configuration_items | chunk_table_table_005_added_apis_config_items |
| Revision History table | table_revision_history | Major changes since the last release | 50 | structured_table | 11 | revision_history | chunk_table_table_revision_history |

## 9. Figure Index

| figure | id | title | page_range | tags | chunk_id |
| --- | --- | --- | --- | --- | --- |
| Figure 1 | figure_001 | MCAL Scope | 9 | MCAL, AUTOSAR_layered_architecture, modules | chunk_figure_figure_001_MCAL_Scope |
| Figure 2 | figure_002 | File Structure | 12 | package_structure, EB_Plugins, DemoBoard | chunk_figure_figure_002_File_Structure |
| Figure 3 | figure_003 | FC7xxx MCAL Package | 19 | plugin_installation, package | chunk_figure_figure_003_FC7xxx_MCAL_Package |
| Figure 4 | figure_004 | EB Cache Files | 20 | plugin_update, cache_clear | chunk_figure_figure_004_EB_Cache_Files |
| Figure 5 | figure_005 | Integration Manual Guidance | 26 | integration_manual, static_code | chunk_figure_figure_005_Integration_Manual_Guidance |
| Figure 6 | figure_006 | EcuC Configurations | 36 | multicore, EcuC, partition | chunk_figure_figure_006_EcuC_Configurations |
| Figure 7 | figure_007 | Os Application Configurations | 36 | multicore, Os, application | chunk_figure_figure_007_Os_Application_Configurations |
| Figure 8 | figure_008 | Multicore Initialization | 37 | multicore, startup_sequence | chunk_figure_figure_008_Multicore_Initialization |
| Figure 9 | figure_009 | Data Modified by Core0 | 39 | cache, data_consistency | chunk_figure_figure_009_Data_Modified_by_Core0 |
| Figure 10 | figure_010 | Data Modified by Core1 | 40 | cache, data_consistency | chunk_figure_figure_010_Data_Modified_by_Core1 |
| Figure 11 | figure_011 | Data Write Back by Core0 | 40 | cache, write_back | chunk_figure_figure_011_Data_Write_Back_by_Core0 |
| Figure 12 | figure_012 | Data Write Back by Core1 | 41 | cache, write_back | chunk_figure_figure_012_Data_Write_Back_by_Core1 |
| Figure 13 | figure_013 | MICROSAR Classic Vector SLP4 Modules | 42 | AUTOSAR, Vector, MICROSAR | chunk_figure_figure_013_MICROSAR_Classic_Vector_SLP4_Modules |
| Figure 14 | figure_014 | Hirain INTEWORK-EAS-CP Modules | 43 | AUTOSAR, Hirain, INTEWORK | chunk_figure_figure_014_Hirain_INTEWORK_EAS_CP_Modules |
| Figure 15 | figure_015 | CECT ORIENTAIS Modules | 44 | AUTOSAR, CECT, ORIENTAIS | chunk_figure_figure_015_CECT_ORIENTAIS_Modules |
| Figure 16 | figure_016 | Neusoft NeuSAR Modules | 44 | AUTOSAR, Neusoft, NeuSAR | chunk_figure_figure_016_Neusoft_NeuSAR_Modules |
| Figure 17 | figure_017 | ZhiCong Safety Library Modules | 45 | safety_library, ZhiCong, Safety_Frame | chunk_figure_figure_017_ZhiCong_Safety_Library_Modules |

## 10. Workflow Visual Block Index

| id | title | page_range | section | tags | chunk_id |
| --- | --- | --- | --- | --- | --- |
| visual_eb_tresos_installation | EB tresos installation screenshots | 14-15 | 3.1.1 | screenshot, EB_tresos, installation | chunk_visual_visual_eb_tresos_installation |
| visual_license_admin_installation | EB Client License Administrator installation screenshots | 15-16 | 3.1.2 | screenshot, license_admin | chunk_visual_visual_license_admin_installation |
| visual_online_activation | EB online activation screenshots | 16 | 3.1.3.1 | screenshot, online_activation | chunk_visual_visual_online_activation |
| visual_offline_activation | EB offline activation screenshots | 17-18 | 3.1.3.2 | screenshot, offline_activation | chunk_visual_visual_offline_activation |
| visual_plugin_installation | MCAL plugin installation screenshots | 18-20 | 3.1.4 | screenshot, plugins, link_file | chunk_visual_visual_plugin_installation |
| visual_project_creation | EB tresos project creation screenshots | 20-23 | 3.2.1 | screenshot, project_creation | chunk_visual_visual_project_creation |
| visual_project_import | Import existing EB tresos project screenshots | 23-25 | 3.2.2 | screenshot, project_import | chunk_visual_visual_project_import |
| visual_fc_ide_debug | Flagchip FC_IDE build/debug screenshots | 26-29 | 3.3.2.1 | screenshot, FC_IDE, debug | chunk_visual_visual_fc_ide_debug |
| visual_iar_debug | IAR Embedded Workbench build/debug screenshots | 29-31 | 3.3.2.2 | screenshot, IAR, debug | chunk_visual_visual_iar_debug |

## 11. Target Device Index

| device_pattern | source | page_range |
| --- | --- | --- |
| FC7300F8MDQxXxxxT1B | cover | 1 |
| FC7300F8MDTxXxxxT1B | cover | 1 |
| FC7300F4MDDxXxxxT1B | cover | 1 |
| FC7300F4MDDxXxxxT1C | cover | 1 |
| FC7300F4MDSxXxxxT1B | cover | 1 |
| FC7300F4MDSxXxxxT1C | cover | 1 |
| FC7240F2MDSxXxxxT1A | cover | 1 |
| FC7240F2MDS1P100T1A | scope_table | 7-8 |
| FC7240F2MDS1P144T1A | scope_table | 7-8 |
| FC7240F2MDS1P176T1A | scope_table | 7-8 |
| FC7300F4MDD1A320T1B | scope_table | 7-8 |
| FC7300F4MDD1P176T1B | scope_table | 7-8 |
| FC7300F4MDD2A320T1B | scope_table | 7-8 |
| FC7300F4MDD2P176T1B | scope_table | 7-8 |
| FC7300F4MDD3A320T1B | scope_table | 7-8 |
| FC7300F4MDS1A320T1B | scope_table | 7-8 |
| FC7300F4MDS1P176T1B | scope_table | 7-8 |
| FC7300F4MDS2A320T1B | scope_table | 7-8 |
| FC7300F4MDS2P176T1B | scope_table | 7-8 |
| FC7300F8MDT2A320T1B | scope_table | 7-8 |
| FC7300F8MDT2P176T1B | scope_table | 7-8 |
| FC7300F8MDQ1A320T1A | scope_table | 7-8 |
| FC7300F8MDQ1A257T1A | scope_table | 7-8 |
| FC7300F8MDQ1P176T1A | scope_table | 7-8 |
| FC7300F4MDD1A180T1C | scope_table | 7-8 |
| FC7300F4MDD1A320T1C | scope_table | 7-8 |
| FC7300F4MDS1A180T1C | scope_table | 7-8 |
| FC7300F4MDS1A320T1C | scope_table | 7-8 |

## 12. MCAL Production Module Index

| no | module | multi_core_type | functional_group | asil_level | page_range | chunk_id |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | MCU | Type I | Microcontroller Drivers | ASIL D | 10 | chunk_module_production_MCU |
| 2 | WDG | Type II | Microcontroller Drivers | ASIL D | 10 | chunk_module_production_WDG |
| 3 | GPT | Type II | Microcontroller Drivers | ASIL D | 10 | chunk_module_production_GPT |
| 4 | FLS | Type I | Memory Drivers | ASIL D | 10 | chunk_module_production_FLS |
| 5 | Crypto | Type III | Crypto Drivers | ASIL D | 10 | chunk_module_production_Crypto |
| 6 | CAN | Type II | Communication Drivers | ASIL D | 10 | chunk_module_production_CAN |
| 7 | LIN | Type II | Communication Drivers | ASIL D | 10 | chunk_module_production_LIN |
| 8 | SPI | Type II | Communication Drivers | ASIL D | 10 | chunk_module_production_SPI |
| 9 | ENET | Type II | Communication Drivers | ASIL D | 10 | chunk_module_production_ENET |
| 10 | ADC | Type II | I/O Drivers | ASIL D | 10 | chunk_module_production_ADC |
| 11 | DIO | Type III | I/O Drivers | ASIL D | 10 | chunk_module_production_DIO |
| 12 | PORT | Type I | I/O Drivers | ASIL D | 10 | chunk_module_production_PORT |
| 13 | PWM | Type II/Type III | I/O Drivers | ASIL D | 10 | chunk_module_production_PWM |
| 14 | ICU | Type II | I/O Drivers | ASIL D | 10-11 | chunk_module_production_ICU |
| 15 | OCU | Type II | I/O Drivers | ASIL D | 10-11 | chunk_module_production_OCU |
| 16 | DMA | Type II/Type III | Complex Drivers | ASIL D | 10-11 | chunk_module_production_DMA |
| 17 | I2C | Type II | Complex Drivers | ASIL D | 10-11 | chunk_module_production_I2C |
| 18 | TrgSel | Type I | Complex Drivers | ASIL D | 10-11 | chunk_module_production_TrgSel |
| 19 | MB | Type III | Complex Drivers | ASIL D | 10-11 | chunk_module_production_MB |
| 20 | MSC | Type II | Complex Drivers | ASIL D | 10-11 | chunk_module_production_MSC |
| 21 | SENT | Type II | Complex Drivers | ASIL D | 10-11 | chunk_module_production_SENT |
| 22 | UART | Type II | Complex Drivers | ASIL D | 10-11 | chunk_module_production_UART |
| 23 | OSPI | Type I | Complex Drivers | ASIL D | 10-11 | chunk_module_production_OSPI |
| 24 | SDADC | Type II | Complex Drivers | ASIL D | 10-11 | chunk_module_production_SDADC |
| 25 | SSI | Type II | Complex Drivers | ASIL D | 10-11 | chunk_module_production_SSI |
| 26 | QDT | Type II | Complex Drivers | ASIL D | 10-11 | chunk_module_production_QDT |
| 27 | PFLS | Type I | Complex Drivers | ASIL D | 10-11 | chunk_module_production_PFLS |
| 28 | CRC | Type I | Library | ASIL D | 10-11 | chunk_module_production_CRC |
| 29 | FEE | Type I | Memory Hardware Abstraction | ASIL D | 10-11 | chunk_module_production_FEE |

## 13. Stub Module Index

| no | module | functional_group | page_range | chunk_id |
| --- | --- | --- | --- | --- |
| 30 | WdgIf | Onboard Device Abstraction | 11 | chunk_module_stub_WdgIf |
| 31 | CryIf | Crypto Hardware Abstraction | 11 | chunk_module_stub_CryIf |
| 32 | EthIf | Communication Hardware Abstraction | 11 | chunk_module_stub_EthIf |
| 33 | EthTrcv | Communication Hardware Abstraction | 11 | chunk_module_stub_EthTrcv |
| 34 | LinIf | Communication Hardware Abstraction | 11 | chunk_module_stub_LinIf |
| 35 | Dem | System Service Stub | 11 | chunk_module_stub_Dem |
| 36 | Os | System Service Stub | 11 | chunk_module_stub_Os |

## 14. Package Directory Index

| path | description | page_range | chunk_id |
| --- | --- | --- | --- |
| MCAL/EB_Plugins | EB tresos plugins for all MCAL modules, including UM/IM docs, module configuration files and template files | 12-13 | chunk_path_MCAL_EB_Plugins |
| MCAL/EB_Plugins/eclipse/plugins/<Module> | Module plugin folders such as Adc, Can, Common and others | 12 | chunk_path_MCAL_EB_Plugins_eclipse_plugins_Module |
| MCAL/Src | Static source code of all MCAL modules | 12 | chunk_path_MCAL_Src |
| DemoBoard/<Chip_Variant> | Examples for all chip variants, including FC7240F2MDS, FC7300F4MDD, FC7300F4MDS, FC7300F8MDQ and FC7300F8MDT | 12-13 | chunk_path_DemoBoard_Chip_Variant |
| DemoBoard/<Chip_Variant>/_BSW_generate | Stub files generated by BSW modules | 13 | chunk_path_DemoBoard_Chip_Variant__BSW_generate |
| DemoBoard/<Chip_Variant>/_Compile_Related_Files | Common files such as systick and DET driver | 13 | chunk_path_DemoBoard_Chip_Variant__Compile_Related_Files |
| DemoBoard/<Chip_Variant>/_MCAL_multicore_generate_8M | Generated files from EB tresos for MCAL modules | 13 | chunk_path_DemoBoard_Chip_Variant__MCAL_multicore_generate_8M |
| DemoBoard/<Chip_Variant>/App | Simple usage demo of MCAL modules | 13 | chunk_path_DemoBoard_Chip_Variant_App |
| DemoBoard/<Chip_Variant>/Include | Headers for common modules | 13 | chunk_path_DemoBoard_Chip_Variant_Include |
| DemoBoard/<Chip_Variant>/Source | Main entry and common source files | 13 | chunk_path_DemoBoard_Chip_Variant_Source |
| DemoBoard/<Chip_Variant>/MiddleWare | Middleware for semi-hosting and MPU configuration | 13 | chunk_path_DemoBoard_Chip_Variant_MiddleWare |
| DemoBoard/<Chip_Variant>/tools/EB_Project | Project files and configurations for EB tresos | 13 | chunk_path_DemoBoard_Chip_Variant_tools_EB_Project |
| DemoBoard/<Chip_Variant>/tools/FC_Project | Project files, startup and linker scripts for Flagchip FC_IDE | 13 | chunk_path_DemoBoard_Chip_Variant_tools_FC_Project |
| DemoBoard/<Chip_Variant>/tools/GHS_FC_Project | GreenHills Eclipse plugin project integrated in Flagchip FC_IDE | 13 | chunk_path_DemoBoard_Chip_Variant_tools_GHS_FC_Project |
| DemoBoard/<Chip_Variant>/tools/GHS_Project | GreenHills Multi IDE project files | 13 | chunk_path_DemoBoard_Chip_Variant_tools_GHS_Project |
| DemoBoard/<Chip_Variant>/tools/HighTec_Project | HighTec Development Platform project files | 13 | chunk_path_DemoBoard_Chip_Variant_tools_HighTec_Project |
| DemoBoard/<Chip_Variant>/tools/IAR_Project | IAR Embedded Workbench project files | 13 | chunk_path_DemoBoard_Chip_Variant_tools_IAR_Project |

## 15. Extra Feature Index

| module | feature | description | added_api | added_configuration_item | page_range | chunk_id |
| --- | --- | --- | --- | --- | --- | --- |
| ADC | Channel Delay | Configure a delay when the ADC instance is triggered |  | AdcChannelDelay | 32-33 | chunk_feature_ADC_Channel_Delay |
| SPI | SPI Slave mode | Slave mode for asynchronous transmission with one job per sequence and one channel per job |  | SpiHwUnitMode | 32-33 | chunk_feature_SPI_SPI_Slave_mode |
| ETH | ETH MII read/write via clause 45 protocol | Additional interfaces for Ethernet transceivers accessed via MII clause 45 protocol | Eth_WriteMmd, Eth_ReadMmd | EthCtrlEnableMmd | 32-33 | chunk_feature_ETH_ETH_MII_read_write_via_clause_45_protocol |
| CAN | Split FIFO Hrh | Split each FIFO filter into one Hardware Object |  |  | 32-33 | chunk_feature_CAN_Split_FIFO_Hrh |
| PWM | FTU global time base | Start multiple FTU instance counters at the same time | Pwm_StartGlobalTime, Pwm_StopGlobalTime |  | 32-33 | chunk_feature_PWM_FTU_global_time_base |
| ICU | IcuGetInputLevel | Read channel real-time input level of relative hardware channel | Icu_GetInputLevel |  | 32-33 | chunk_feature_ICU_IcuGetInputLevel |
| ICU | FTU global time base | Start multiple FTU instance counters at the same time | Icu_StartGlobalTime, Icu_StopGlobalTime |  | 32-33 | chunk_feature_ICU_FTU_global_time_base |
| GPT | FTU global time base | Start multiple FTU instance counters at the same time | Gpt_StartGlobalTime, Gpt_StopGlobalTime |  | 32-33 | chunk_feature_GPT_FTU_global_time_base |
| WDG | WDG direct service | Select watchdog servicing as interrupt routine or direct user operation | Wdg_Service | WdgEnableDirectService | 32-33 | chunk_feature_WDG_WDG_direct_service |
| Fee | Foreign block | Share data block between bootloader and application in the same flash address region |  | Fee Swap Foreign Blocks Support, Fee Configuration Assignment, Fee Maximum Number of Blocks, Fee Block Assignment | 32-33 | chunk_feature_Fee_Foreign_block |
| Fls | ECC handler | Software integrator handles flash ECC errors during runtime | Fls_ECC_Handler |  | 32-33 | chunk_feature_Fls_ECC_handler |

## 16. Workflow Route Index

| id | title | page_range | tags | chunk_id |
| --- | --- | --- | --- | --- |
| workflow_usage_overview | Overall MCAL usage flow | 14 | usage_flow | chunk_workflow_workflow_usage_overview |
| workflow_eb_tresos_install | EB tresos installation | 14 | EB_tresos, installation | chunk_workflow_workflow_eb_tresos_install |
| workflow_license_admin_install | EB Client License Administrator installation | 15-16 | license_admin, installation | chunk_workflow_workflow_license_admin_install |
| workflow_online_activation | EB license online activation | 16 | license, online_activation | chunk_workflow_workflow_online_activation |
| workflow_offline_activation | EB license offline activation | 17-18 | license, offline_activation | chunk_workflow_workflow_offline_activation |
| workflow_plugin_install | MCAL plugin installation through .link file | 18-20 | plugins, link_file, EB_Plugins | chunk_workflow_workflow_plugin_install |
| workflow_plugin_update | MCAL plugin update and EB cache cleanup | 20 | plugins, update, cache | chunk_workflow_workflow_plugin_update |
| workflow_project_from_scratch | Create EB tresos project from scratch | 20-23 | project_creation, FC7300_target, variant | chunk_workflow_workflow_project_from_scratch |
| workflow_import_existing_project | Import existing EB tresos project | 23-25 | project_import, DemoBoard, FC_Project | chunk_workflow_workflow_import_existing_project |
| workflow_static_code_integration | Integrate configurations with static code | 25-26 | integration, static_code, BSW, OS, startup, link_script | chunk_workflow_workflow_static_code_integration |
| workflow_fc_ide_build_debug | Build and debug with Flagchip FC_IDE | 26-29 | FC_IDE, GNU, J_Link, debug | chunk_workflow_workflow_fc_ide_build_debug |
| workflow_iar_build_debug | Build and debug with IAR Embedded Workbench | 29-31 | IAR, I_jet, multicore_debug | chunk_workflow_workflow_iar_build_debug |

## 17. AUTOSAR Ecosystem / Safety Library Index

| id | name | compiler | autosar_version | page_range | figure | chunk_id |
| --- | --- | --- | --- | --- | --- | --- |
| ecosystem_vector_microsar | MICROSAR Classic Vector SLP4 | Green Hills, Version: 2012 | AUTOSAR 4.x and Rxx-11 | 42 | Figure 13 | chunk_ecosystem_ecosystem_vector_microsar |
| ecosystem_hirain_intework | INTEWORK-EAS-CP | IAR/GreenHills | AUTOSAR 4.2.2/R22-11 | 43 | Figure 14 | chunk_ecosystem_ecosystem_hirain_intework |
| ecosystem_cect_orientais | ORIENTAIS Classic AUTOSAR (CECT) | IAR/GreenHills | AUTOSAR 4.x and Rxx-11 | 43-44 | Figure 15 | chunk_ecosystem_ecosystem_cect_orientais |
| ecosystem_neusoft_neusar | NeuSAR cCore (Neusoft REACH) | IAR/GreenHills | AUTOSAR 3.1.5/4.2.2/R19-11 | 44 | Figure 16 | chunk_ecosystem_ecosystem_neusoft_neusar |
| ecosystem_zhicong_safety_frame | FC7XXX Safety Frame (ZhiCong) | IAR/GreenHills | can be integrated into AUTOSAR as a complex driver or non-AUTOSAR architecture | 45 | Figure 17 | chunk_ecosystem_ecosystem_zhicong_safety_frame |

## 18. Topic Route Index

| topic_id | title | page_range | tags | chunk_id |
| --- | --- | --- | --- | --- |
| document_identity | Document identity, revision and target devices | 1 | cover, revision, target_devices | chunk_topic_document_identity |
| about_and_audience | About document, purpose and intended audience | 2 | about, audience | chunk_topic_about_and_audience |
| target_devices_and_scope | FC7300/FC7240 target variants and IC variant scope | 1,7-8 | target_devices, scope, variants | chunk_topic_target_devices_and_scope |
| acronyms | MCAL/AUTOSAR acronyms and abbreviations | 5-6 | acronyms, abbreviations | chunk_topic_acronyms |
| mcal_package_modules | MCAL package production modules and AUTOSAR layered scope | 9-11 | modules, ASIL_D, production_modules | chunk_topic_mcal_package_modules |
| stub_modules | Stub modules that integrator must replace with BSW modules | 11 | stub_modules, BSW | chunk_topic_stub_modules |
| package_directory_structure | MCAL/EB_Plugins, MCAL/Src and DemoBoard directory structure | 12-13 | package, directory, source_code | chunk_topic_package_directory_structure |
| eb_tresos_and_license | EB tresos and EB Client License Administrator installation/activation | 14-18 | EB_tresos, license | chunk_topic_eb_tresos_and_license |
| plugin_install_update | FC7XXX MCAL plugin installation and update | 18-20 | plugins, update, EB_cache | chunk_topic_plugin_install_update |
| project_creation_import | EB tresos project creation and import flows | 20-25 | project, creation, import | chunk_topic_project_creation_import |
| project_integration | Static code and configuration integration into AUTOSAR project | 25-26 | integration, static_code, BSW, OS | chunk_topic_project_integration |
| build_debug | Build/debug with Flagchip FC_IDE and IAR Embedded Workbench | 26-31 | build, debug, FC_IDE, IAR | chunk_topic_build_debug |
| autosar_extra_features | Extra features beyond AUTOSAR R20-11 and added APIs/configuration items | 32-33 | AUTOSAR_R20_11, extra_features | chunk_topic_autosar_extra_features |
| mcal_version_variant | MCAL AUTOSAR version and IC variant configuration | 34 | version, variant, Common_module | chunk_topic_mcal_version_variant |
| system_safe_state | System safe state and MCAL error reporting behavior | 34 | safe_state, DEM, DET | chunk_topic_system_safe_state |
| ecu_architecture | ECU system software architecture and upper layer interactions | 34-35 | architecture, BSW, RTE, WdgM, NVM, HwIOAb | chunk_topic_ecu_architecture |
| multicore_startup | Multicore configuration, startup, deinitialization and interrupts | 36-38 | multicore, EcuC, Os, startup, interrupts | chunk_topic_multicore_startup |
| data_consistency_cache | Multicore data consistency and cache write-back/write-through considerations | 38-41 | cache, data_consistency, write_back, write_through | chunk_topic_data_consistency_cache |
| autosar_ecosystem | AUTOSAR BSW ecosystem partners | 42-44 | AUTOSAR, BSW, ecosystem | chunk_topic_autosar_ecosystem |
| mcu_safety_library | FC7XXX Safety Frame / ZhiCong safety library | 45 | safety_library, ZhiCong, ASIL | chunk_topic_mcu_safety_library |
| mcal_safety_mechanisms | MCAL safety mechanisms: DET, DEM, configuration/runtime checks | 46 | MCAL_safety, DET, DEM | chunk_topic_mcal_safety_mechanisms |
| mcu_safety_mechanisms | MCU safety assumptions, safety mechanisms, FMEDA and application-dependent checks | 47 | MCU_safety, FMEDA, CMU, DMA, ADC | chunk_topic_mcu_safety_mechanisms |
| known_issues | Known Issues | 48 | known_issues | chunk_topic_known_issues |
| deviations_limitations | Common deviations and limitations | 49 | deviations, limitations | chunk_topic_deviations_limitations |
| revision_history | Revision history | 50 | revision_history | chunk_topic_revision_history |

## 19. Revision History Index

| version | date | description | page_range | chunk_id |
| --- | --- | --- | --- | --- |
| 1.0.0 | 2024-10-11 | Initial Release | 50 | chunk_revision_rev_1_0_0 |
| 1.1.0 | 2025-01-26 | Added description for FC7300F8MDQ | 50 | chunk_revision_rev_1_1_0 |
| 1.2.0 | 2025-06-03 | Changed Document Structure; Added descriptions for EB tresos installation and activation; Added section Multicore Considerations | 50 | chunk_revision_rev_1_2_0 |

## 20. Full Page Coverage Index

| page | body_page | regions | chapters | sections | tables | figures | visual_blocks | topics | fallback_chunk_id | text_sha256_prefix |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 1 |  | region_cover |  |  |  |  |  | document_identity, target_devices_and_scope | chunk_page_fallback_001 | 2f61ccdf56b7 |
| 2 |  | region_about |  | ABOUT |  |  |  | about_and_audience | chunk_page_fallback_002 | 27dc141b4714 |
| 3 |  | region_toc |  |  |  |  |  |  | chunk_page_fallback_003 | 9613d721371e |
| 4 |  | region_toc |  |  |  |  |  |  | chunk_page_fallback_004 | 01bd2f906112 |
| 5 | 1/46 | region_chapter_1 | chapter_1 | 1, 1.1, 1.2, 1.3 | table_001_acronyms |  |  | acronyms | chunk_page_fallback_005 | 774986665fc3 |
| 6 | 2/46 | region_chapter_1 | chapter_1 | 1, 1.3 | table_001_acronyms |  |  | acronyms | chunk_page_fallback_006 | b94180f2213b |
| 7 | 3/46 | region_chapter_1 | chapter_1 | 1, 1.4, 1.5 | table_scope_target_ic_variants |  |  | target_devices_and_scope | chunk_page_fallback_007 | e526c856820b |
| 8 | 4/46 | region_chapter_1 | chapter_1 | 1, 1.5 | table_scope_target_ic_variants |  |  | target_devices_and_scope | chunk_page_fallback_008 | 31f7a47a5516 |
| 9 | 5/46 | region_chapter_2 | chapter_2 | 2, 2.1 |  | figure_001 |  | mcal_package_modules | chunk_page_fallback_009 | d812180ed69f |
| 10 | 6/46 | region_chapter_2 | chapter_2 | 2, 2.1 | table_002_production_modules |  |  | mcal_package_modules | chunk_page_fallback_010 | 4a2f9d11f135 |
| 11 | 7/46 | region_chapter_2 | chapter_2 | 2, 2.1, 2.2 | table_002_production_modules, table_stub_modules |  |  | mcal_package_modules, stub_modules | chunk_page_fallback_011 | fdaf92289166 |
| 12 | 8/46 | region_chapter_2 | chapter_2 | 2, 2.2 |  | figure_002 |  | package_directory_structure | chunk_page_fallback_012 | 2a79b30b652e |
| 13 | 9/46 | region_chapter_2 | chapter_2 | 2, 2.2 |  |  |  | package_directory_structure | chunk_page_fallback_013 | b792b0cf2d29 |
| 14 | 10/46 | region_chapter_3 | chapter_3 | 3, 3.1, 3.1.1 |  |  | visual_eb_tresos_installation | eb_tresos_and_license | chunk_page_fallback_014 | cc82e3c8e61c |
| 15 | 11/46 | region_chapter_3 | chapter_3 | 3, 3.1, 3.1.2 |  |  | visual_eb_tresos_installation, visual_license_admin_installation | eb_tresos_and_license | chunk_page_fallback_015 | f1fd10c06c22 |
| 16 | 12/46 | region_chapter_3 | chapter_3 | 3, 3.1, 3.1.2, 3.1.3, 3.1.3.1 |  |  | visual_license_admin_installation, visual_online_activation | eb_tresos_and_license | chunk_page_fallback_016 | cdce0bf0b504 |
| 17 | 13/46 | region_chapter_3 | chapter_3 | 3, 3.1, 3.1.3, 3.1.3.2 |  |  | visual_offline_activation | eb_tresos_and_license | chunk_page_fallback_017 | 9840c0f8da90 |
| 18 | 14/46 | region_chapter_3 | chapter_3 | 3, 3.1, 3.1.3, 3.1.3.2, 3.1.4 |  |  | visual_offline_activation, visual_plugin_installation | eb_tresos_and_license, plugin_install_update | chunk_page_fallback_018 | 84cb9065f821 |
| 19 | 15/46 | region_chapter_3 | chapter_3 | 3, 3.1, 3.1.4 |  | figure_003 | visual_plugin_installation | plugin_install_update | chunk_page_fallback_019 | 89828ff2b4e8 |
| 20 | 16/46 | region_chapter_3 | chapter_3 | 3, 3.1, 3.1.4, 3.1.5, 3.2, 3.2.1 |  | figure_004 | visual_plugin_installation, visual_project_creation | plugin_install_update, project_creation_import | chunk_page_fallback_020 | 46f5d38273be |
| 21 | 17/46 | region_chapter_3 | chapter_3 | 3, 3.2, 3.2.1 |  |  | visual_project_creation | project_creation_import | chunk_page_fallback_021 | 72d21b764a34 |
| 22 | 18/46 | region_chapter_3 | chapter_3 | 3, 3.2, 3.2.1 |  |  | visual_project_creation | project_creation_import | chunk_page_fallback_022 | 111110aa7f29 |
| 23 | 19/46 | region_chapter_3 | chapter_3 | 3, 3.2, 3.2.1, 3.2.2 |  |  | visual_project_creation, visual_project_import | project_creation_import | chunk_page_fallback_023 | 0319242467ea |
| 24 | 20/46 | region_chapter_3 | chapter_3 | 3, 3.2, 3.2.2 |  |  | visual_project_import | project_creation_import | chunk_page_fallback_024 | b919c9c977e6 |
| 25 | 21/46 | region_chapter_3 | chapter_3 | 3, 3.2, 3.2.2, 3.3, 3.3.1 |  |  | visual_project_import | project_creation_import, project_integration | chunk_page_fallback_025 | 35582f219ccb |
| 26 | 22/46 | region_chapter_3 | chapter_3 | 3, 3.3, 3.3.1, 3.3.2, 3.3.2.1 |  | figure_005 | visual_fc_ide_debug | project_integration, build_debug | chunk_page_fallback_026 | 6dd432b85d19 |
| 27 | 23/46 | region_chapter_3 | chapter_3 | 3, 3.3, 3.3.2, 3.3.2.1 |  |  | visual_fc_ide_debug | build_debug | chunk_page_fallback_027 | 59218efb7e2b |
| 28 | 24/46 | region_chapter_3 | chapter_3 | 3, 3.3, 3.3.2, 3.3.2.1 |  |  | visual_fc_ide_debug | build_debug | chunk_page_fallback_028 | d38db4424186 |
| 29 | 25/46 | region_chapter_3 | chapter_3 | 3, 3.3, 3.3.2, 3.3.2.1, 3.3.2.2 |  |  | visual_fc_ide_debug, visual_iar_debug | build_debug | chunk_page_fallback_029 | d562fe07d3ba |
| 30 | 26/46 | region_chapter_3 | chapter_3 | 3, 3.3, 3.3.2, 3.3.2.2 |  |  | visual_iar_debug | build_debug | chunk_page_fallback_030 | e17f20f204a0 |
| 31 | 27/46 | region_chapter_3 | chapter_3 | 3, 3.3, 3.3.2, 3.3.2.2 |  |  | visual_iar_debug | build_debug | chunk_page_fallback_031 | bc2580c2f02e |
| 32 | 28/46 | region_chapter_4 | chapter_4 | 4 | table_004_added_features, table_005_added_apis_config_items |  |  | autosar_extra_features | chunk_page_fallback_032 | 82fd688f505b |
| 33 | 29/46 | region_chapter_4 | chapter_4 | 4 | table_005_added_apis_config_items |  |  | autosar_extra_features | chunk_page_fallback_033 | 05eb12a98ca3 |
| 34 | 30/46 | region_chapter_5 | chapter_5 | 5, 5.1, 5.2, 5.3 |  |  |  | mcal_version_variant, system_safe_state, ecu_architecture | chunk_page_fallback_034 | f8ca738878b3 |
| 35 | 31/46 | region_chapter_5 | chapter_5 | 5, 5.3 |  |  |  | ecu_architecture | chunk_page_fallback_035 | 2b5d57c37836 |
| 36 | 32/46 | region_chapter_5 | chapter_5 | 5, 5.4 |  | figure_006, figure_007 |  | multicore_startup | chunk_page_fallback_036 | 679033e2f8a0 |
| 37 | 33/46 | region_chapter_5 | chapter_5 | 5, 5.4, 5.4.1, 5.4.2 |  | figure_008 |  | multicore_startup | chunk_page_fallback_037 | bc2285574bf6 |
| 38 | 34/46 | region_chapter_5 | chapter_5 | 5, 5.4, 5.4.3, 5.4.4, 5.4.4.1 |  |  |  | multicore_startup, data_consistency_cache | chunk_page_fallback_038 | 5cf52e47208d |
| 39 | 35/46 | region_chapter_5 | chapter_5 | 5, 5.4, 5.4.4, 5.4.4.1, 5.4.4.2 |  | figure_009 |  | data_consistency_cache | chunk_page_fallback_039 | 492eecdd0af4 |
| 40 | 36/46 | region_chapter_5 | chapter_5 | 5, 5.4, 5.4.4, 5.4.4.2 |  | figure_010, figure_011 |  | data_consistency_cache | chunk_page_fallback_040 | 244000983b01 |
| 41 | 37/46 | region_chapter_5 | chapter_5 | 5, 5.4, 5.4.4, 5.4.4.2 |  | figure_012 |  | data_consistency_cache | chunk_page_fallback_041 | fc6c59081e6f |
| 42 | 38/46 | region_chapter_6 | chapter_6 | 6, 6.1, 6.1.1 |  | figure_013 |  | autosar_ecosystem | chunk_page_fallback_042 | c3c95d01de76 |
| 43 | 39/46 | region_chapter_6 | chapter_6 | 6, 6.1, 6.1.2, 6.1.3 |  | figure_014 |  | autosar_ecosystem | chunk_page_fallback_043 | fff9d8c32433 |
| 44 | 40/46 | region_chapter_6 | chapter_6 | 6, 6.1, 6.1.3, 6.1.4 |  | figure_015, figure_016 |  | autosar_ecosystem | chunk_page_fallback_044 | 0af8f32d963b |
| 45 | 41/46 | region_chapter_6 | chapter_6 | 6, 6.2, 6.2.1 |  | figure_017 |  | mcu_safety_library | chunk_page_fallback_045 | abb6480e021a |
| 46 | 42/46 | region_chapter_7 | chapter_7 | 7 |  |  |  | mcal_safety_mechanisms | chunk_page_fallback_046 | b01a1f246154 |
| 47 | 43/46 | region_chapter_8 | chapter_8 | 8 |  |  |  | mcu_safety_mechanisms | chunk_page_fallback_047 | dab34d92ebbc |
| 48 | 44/46 | region_chapter_9 | chapter_9 | 9 |  |  |  | known_issues | chunk_page_fallback_048 | f06fdeccdbd8 |
| 49 | 45/46 | region_chapter_10 | chapter_10 | 10 |  |  |  | deviations_limitations | chunk_page_fallback_049 | 6f60f3e31930 |
| 50 | 46/46 | region_chapter_11 | chapter_11 | 11 | table_revision_history |  |  | revision_history | chunk_page_fallback_050 | 63c240b8e09b |

## 21. Page Fallback Chunk Index

| page | body_page_label | chunk_id | text_sha256_prefix | text_char_count |
| --- | --- | --- | --- | --- |
| 1 |  | chunk_page_fallback_001 | 2f61ccdf56b7 | 244 |
| 2 |  | chunk_page_fallback_002 | 27dc141b4714 | 594 |
| 3 |  | chunk_page_fallback_003 | 9613d721371e | 5963 |
| 4 |  | chunk_page_fallback_004 | 01bd2f906112 | 1425 |
| 5 | 1/46 | chunk_page_fallback_005 | 774986665fc3 | 1219 |
| 6 | 2/46 | chunk_page_fallback_006 | b94180f2213b | 1272 |
| 7 | 3/46 | chunk_page_fallback_007 | e526c856820b | 2032 |
| 8 | 4/46 | chunk_page_fallback_008 | 31f7a47a5516 | 210 |
| 9 | 5/46 | chunk_page_fallback_009 | d812180ed69f | 1596 |
| 10 | 6/46 | chunk_page_fallback_010 | 4a2f9d11f135 | 1493 |
| 11 | 7/46 | chunk_page_fallback_011 | fdaf92289166 | 1569 |
| 12 | 8/46 | chunk_page_fallback_012 | 2a79b30b652e | 987 |
| 13 | 9/46 | chunk_page_fallback_013 | b792b0cf2d29 | 2181 |
| 14 | 10/46 | chunk_page_fallback_014 | cc82e3c8e61c | 1268 |
| 15 | 11/46 | chunk_page_fallback_015 | f1fd10c06c22 | 479 |
| 16 | 12/46 | chunk_page_fallback_016 | cdce0bf0b504 | 603 |
| 17 | 13/46 | chunk_page_fallback_017 | 9840c0f8da90 | 598 |
| 18 | 14/46 | chunk_page_fallback_018 | 84cb9065f821 | 490 |
| 19 | 15/46 | chunk_page_fallback_019 | 89828ff2b4e8 | 949 |
| 20 | 16/46 | chunk_page_fallback_020 | 46f5d38273be | 1089 |
| 21 | 17/46 | chunk_page_fallback_021 | 72d21b764a34 | 385 |
| 22 | 18/46 | chunk_page_fallback_022 | 111110aa7f29 | 1347 |
| 23 | 19/46 | chunk_page_fallback_023 | 0319242467ea | 385 |
| 24 | 20/46 | chunk_page_fallback_024 | b919c9c977e6 | 278 |
| 25 | 21/46 | chunk_page_fallback_025 | 35582f219ccb | 1111 |
| 26 | 22/46 | chunk_page_fallback_026 | 6dd432b85d19 | 1021 |
| 27 | 23/46 | chunk_page_fallback_027 | 59218efb7e2b | 312 |
| 28 | 24/46 | chunk_page_fallback_028 | d38db4424186 | 425 |
| 29 | 25/46 | chunk_page_fallback_029 | d562fe07d3ba | 606 |
| 30 | 26/46 | chunk_page_fallback_030 | e17f20f204a0 | 466 |
| 31 | 27/46 | chunk_page_fallback_031 | bc2580c2f02e | 167 |
| 32 | 28/46 | chunk_page_fallback_032 | 82fd688f505b | 2271 |
| 33 | 29/46 | chunk_page_fallback_033 | 05eb12a98ca3 | 668 |
| 34 | 30/46 | chunk_page_fallback_034 | f8ca738878b3 | 2797 |
| 35 | 31/46 | chunk_page_fallback_035 | 2b5d57c37836 | 2968 |
| 36 | 32/46 | chunk_page_fallback_036 | 679033e2f8a0 | 1802 |
| 37 | 33/46 | chunk_page_fallback_037 | bc2285574bf6 | 1487 |
| 38 | 34/46 | chunk_page_fallback_038 | 5cf52e47208d | 2769 |
| 39 | 35/46 | chunk_page_fallback_039 | 492eecdd0af4 | 2680 |
| 40 | 36/46 | chunk_page_fallback_040 | 244000983b01 | 1256 |
| 41 | 37/46 | chunk_page_fallback_041 | fc6c59081e6f | 1287 |
| 42 | 38/46 | chunk_page_fallback_042 | c3c95d01de76 | 1376 |
| 43 | 39/46 | chunk_page_fallback_043 | fff9d8c32433 | 1246 |
| 44 | 40/46 | chunk_page_fallback_044 | 0af8f32d963b | 753 |
| 45 | 41/46 | chunk_page_fallback_045 | abb6480e021a | 1040 |
| 46 | 42/46 | chunk_page_fallback_046 | b01a1f246154 | 2753 |
| 47 | 43/46 | chunk_page_fallback_047 | dab34d92ebbc | 3210 |
| 48 | 44/46 | chunk_page_fallback_048 | f06fdeccdbd8 | 154 |
| 49 | 45/46 | chunk_page_fallback_049 | 6f60f3e31930 | 277 |
| 50 | 46/46 | chunk_page_fallback_050 | 63c240b8e09b | 410 |

## 22. Generation Notes

- Full page fallback is provided for every physical PDF page 1-50.
- Section ranges are intentionally overlapping to preserve parent/child section context and pages where one section continues while another starts.
- The document contains 4 captioned tables and several uncaptioned structured tables that are indexed for retrieval completeness.
- Workflow screenshots are indexed as visual blocks because many procedure screenshots are not numbered as figures.
- The cover revision is Rev 1.5.1, while the revision history table visible on page 50 lists versions 1.0.0-1.2.0 only; both facts are preserved without normalization.

## 23. Chunk Routing Summary

| chunk_kind | count |
| --- | --- |
| captioned_table | 4 |
| chapter | 11 |
| document_region | 14 |
| ecosystem_partner | 5 |
| extra_feature | 11 |
| figure | 17 |
| package_path | 17 |
| page_fallback | 50 |
| production_module | 29 |
| revision_history_entry | 3 |
| section | 52 |
| structured_table | 3 |
| stub_module | 7 |
| topic_route | 25 |
| workflow | 12 |
| workflow_visual_block | 9 |