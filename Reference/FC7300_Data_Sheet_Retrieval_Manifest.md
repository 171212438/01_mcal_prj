# FC7300 Data Sheet Rev.A5 - Engineering Retrieval Manifest

> Purpose: routing map for ChatGPT / RAG / Agent / engineering QA over the uploaded source PDF. The manifest stores page ranges, indexes, hashes, chunk IDs and retrieval keys; it does not replace the source PDF text.

## 1. Source Document

| Field | Value |
| --- | --- |
| doc_id | FC7300_DS_A5 |
| file_name | FC7300_Data_Sheet.pdf |
| title | FC7300 Data Sheet |
| revision | A5 |
| page_count | 77 |
| file_size_bytes | 8253683 |
| file_sha256 | 74737594b79f366f57e274ed4517ce43fb033b15404dad21c73941674f4f336a |
| manifest_json_sha256 | cd43830b3cfbc0180963e9dc6ad634e01778af118e1087e79d1a0d63f9065e62 |

## 2. Coverage Summary

| Metric | Value |
| --- | --- |
| coverage_level | document-region/section/page/table/figure/revision/topic/chunk-routing |
| complete_page_coverage | True |
| complete_retrieval_coverage | True |
| page_count | 77 |
| document_region_count | 7 |
| section_count | 60 |
| figure_count | 35 |
| table_count | 45 |
| topic_route_count | 22 |
| revision_history_entry_count | 6 |
| page_index_count | 77 |
| page_fallback_chunk_count | 77 |
| chunk_count | 230 |
| renderable_page_count | 77 |
| indexed_figure_page_count | 22 |
| indexed_table_span_page_count | 48 |
| indexed_figure_or_table_page_count | 58 |
| missing_pages_from_page_index | [] |
| missing_pages_from_page_fallback_chunks | [] |
| pages_without_section_or_region_route | [] |
| pages_without_nonfallback_route | [] |
| range_model | overlapping page ranges allowed; page may map to multiple sections/tables/figures |

Note: `renderable_page_count` means all PDF pages have a page-level render/fallback route. `indexed_figure_page_count`, `indexed_table_span_page_count`, and `indexed_figure_or_table_page_count` indicate pages with explicit figure/table retrieval routes.

## 3. Retrieval Policy

1. Electrical, timing, package, pinout, feature-comparison, and revision-history questions route to this Data Sheet first.
2. For known limitations, deviations, or workaround decisions, cross-check the FC7300 Errata Sheet before final engineering conclusions.
3. For detailed module behavior, register fields, base addresses, and software flow, route from this manifest to the FC7300 Reference Manual.
4. For SDK API usage, route from module/topic names here to the SDK User Guide and SDK header documentation.
5. When a question targets a table or figure, retrieve the full table_span or figure_span page range, not only the caption page.
6. All page-range answers should include source document, revision, section/table/figure number, and PDF page range.

## 4. Document Region Index

| id | region | page_range | retrieval_use | chunk_id |
| --- | --- | --- | --- | --- |
| region_cover | Cover / Document Identity | 1 | title, document revision | chunk_region_cover |
| region_toc | Table of Contents | 2-4 | chapter and section routing | chunk_region_toc |
| region_list_of_figures | List of Figures | 5-6 | figure/caption routing | chunk_region_list_of_figures |
| region_list_of_tables | List of Tables | 7-8 | table/caption routing | chunk_region_list_of_tables |
| region_main_content | Main Content | 9-73 | sections, electrical specs, timing, package, pinout | chunk_region_main_content |
| region_revision_history | Revision History | 74-76 | revision delta and change traceability | chunk_region_revision_history |
| region_contact_disclaimer | Contact Us / Disclaimer | 77 | legal notice and contact metadata | chunk_region_contact_disclaimer |

## 5. Section Index

| section | title | page_range | tags | chunk_id |
| --- | --- | --- | --- | --- |
| 1 | Chapter 1 Introduction | 9-13 | general | chunk_section_FC7300_DS_section_1 |
| 1.1 | Part Ordering | 9 | general, ordering | chunk_section_FC7300_DS_section_1_1 |
| 1.1.1 | Orderable Part Number | 9 | general, ordering | chunk_section_FC7300_DS_section_1_1_1 |
| 1.2 | Marking Rule | 10 | marking, package | chunk_section_FC7300_DS_section_1_2 |
| 1.3 | Abbreviations | 10-13 | general, abbreviations | chunk_section_FC7300_DS_section_1_3 |
| 2 | Chapter 2 Features | 14-19 | features | chunk_section_FC7300_DS_section_2 |
| 2.1 | Block Diagram | 14 | features, block_diagram | chunk_section_FC7300_DS_section_2_1 |
| 2.2 | Feature Summary | 15-17 | features | chunk_section_FC7300_DS_section_2_2 |
| 2.3 | Feature Comparison | 18-19 | features, comparison | chunk_section_FC7300_DS_section_2_3 |
| 3 | Chapter 3 General | 20-27 | general | chunk_section_FC7300_DS_section_3 |
| 3.1 | Absolute Maximum Ratings | 20 | electrical, limits | chunk_section_FC7300_DS_section_3_1 |
| 3.2 | Operation Condition | 20-21 | electrical, operating_conditions, power | chunk_section_FC7300_DS_section_3_2 |
| 3.3 | Thermal Operating Condition | 21 | thermal | chunk_section_FC7300_DS_section_3_3 |
| 3.4 | Clock Operating Condition | 21-23 | clock | chunk_section_FC7300_DS_section_3_4 |
| 3.5 | LVR, LVD, HVD, and POR Operating Requirements | 23 | power, reset, por, lvd, hvd | chunk_section_FC7300_DS_section_3_5 |
| 3.6 | Power Mode Transition | 24 | power, low_power | chunk_section_FC7300_DS_section_3_6 |
| 3.7 | Chip IDD | 24-26 | power, current, idd | chunk_section_FC7300_DS_section_3_7 |
| 3.8 | PMC Internal LDO | 26 | power, ldo, pmc | chunk_section_FC7300_DS_section_3_8 |
| 3.9 | ESD Ratings | 27 | esd, reliability | chunk_section_FC7300_DS_section_3_9 |
| 4 | Chapter 4 I/O Parameter | 28-31 | io | chunk_section_FC7300_DS_section_4 |
| 4.1 | I/O Structure | 28 | io, structure | chunk_section_FC7300_DS_section_4_1 |
| 4.2 | IO DC Specification | 28-30 | io, dc | chunk_section_FC7300_DS_section_4_2 |
| 4.3 | IO AC Specification | 30-31 | io, ac | chunk_section_FC7300_DS_section_4_3 |
| 5 | Chapter 5 Clock Specification | 32-35 | clock | chunk_section_FC7300_DS_section_5 |
| 5.1 | FOSC Specification | 32 | clock, fosc | chunk_section_FC7300_DS_section_5_1 |
| 5.2 | SOSC Specification | 33 | clock, sosc | chunk_section_FC7300_DS_section_5_2 |
| 5.3 | FIRC96M Specification | 33 | clock, firc | chunk_section_FC7300_DS_section_5_3 |
| 5.4 | SIRC12M Specification | 33 | clock, sirc | chunk_section_FC7300_DS_section_5_4 |
| 5.5 | SIRC32k Specification | 34 | clock, sirc | chunk_section_FC7300_DS_section_5_5 |
| 5.6 | PLL Specification | 34-35 | clock, pll | chunk_section_FC7300_DS_section_5_6 |
| 6 | Chapter 6 Non-Volatile Memory (NVM) | 36 | memory, nvm | chunk_section_FC7300_DS_section_6 |
| 6.1 | NVM Retention | 36 | memory, nvm, retention | chunk_section_FC7300_DS_section_6_1 |
| 6.2 | NVM Program/Erase Time | 36 | memory, nvm, program_erase | chunk_section_FC7300_DS_section_6_2 |
| 6.3 | NVM Max Read Timing | 36 | memory, nvm, read_timing | chunk_section_FC7300_DS_section_6_3 |
| 7 | Chapter 7 Analog | 37-40 | analog | chunk_section_FC7300_DS_section_7 |
| 7.1 | 12-bit SAR ADC | 37-38 | analog, adc | chunk_section_FC7300_DS_section_7_1 |
| 7.1.1 | ADC Operation Specification | 37-38 | analog, adc | chunk_section_FC7300_DS_section_7_1_1 |
| 7.1.2 | ADC Sampling Circuit Specification | 38 | analog, adc, sampling | chunk_section_FC7300_DS_section_7_1_2 |
| 7.2 | CMP Specification | 39 | analog, cmp | chunk_section_FC7300_DS_section_7_2 |
| 7.3 | TMU Specification | 39-40 | analog, temperature, tmu | chunk_section_FC7300_DS_section_7_3 |
| 8 | Chapter 8 Peripherals | 41-55 | peripherals | chunk_section_FC7300_DS_section_8 |
| 8.1 | FCSPI Specification | 41-49 | peripherals, spi, fcspi | chunk_section_FC7300_DS_section_8_1 |
| 8.1.1 | FCSPI 3V Specification | 43-45 | peripherals, spi, fcspi, 3v | chunk_section_FC7300_DS_section_8_1_1 |
| 8.1.2 | FCSPI 5V Specification | 46-48 | peripherals, spi, fcspi, 5v | chunk_section_FC7300_DS_section_8_1_2 |
| 8.1.3 | FCSPI Pin Options | 49 | peripherals, spi, fcspi, pinout | chunk_section_FC7300_DS_section_8_1_3 |
| 8.2 | MSC Specification | 50 | peripherals, msc | chunk_section_FC7300_DS_section_8_2 |
| 8.3 | SDDF Specification | 51 | peripherals, sddf | chunk_section_FC7300_DS_section_8_3 |
| 8.4 | ENET Specification | 52-54 | peripherals, ethernet, enet | chunk_section_FC7300_DS_section_8_4 |
| 8.5 | OSPI Specification | 55 | peripherals, ospi, spi | chunk_section_FC7300_DS_section_8_5 |
| 9 | Chapter 9 Debug Modules | 56-58 | debug | chunk_section_FC7300_DS_section_9 |
| 9.1 | SWD Specification | 56 | debug, swd | chunk_section_FC7300_DS_section_9_1 |
| 9.2 | Trace Block | 57 | debug, trace | chunk_section_FC7300_DS_section_9_2 |
| 9.3 | JTAG Interface | 57-58 | debug, jtag | chunk_section_FC7300_DS_section_9_3 |
| 10 | Chapter 10 Package | 59-62 | package | chunk_section_FC7300_DS_section_10 |
| 10.1 | Thermal Data | 59 | package, thermal | chunk_section_FC7300_DS_section_10_1 |
| 10.2 | Package Dimensions | 60-62 | package, dimensions | chunk_section_FC7300_DS_section_10_2 |
| 11 | Chapter 11 Pinout | 63-73 | pinout | chunk_section_FC7300_DS_section_11 |
| 11.1 | Pinout Diagrams | 63-65 | pinout, diagrams | chunk_section_FC7300_DS_section_11_1 |
| 11.2 | Pin Definitions | 65-73 | pinout, definitions | chunk_section_FC7300_DS_section_11_2 |
| REVISION_HISTORY | Revision History | 74-76 | revision_history | chunk_section_FC7300_DS_section_REVISION_HISTORY |

## 6. Figure Index

| figure | id | title | page_range | tags | chunk_id |
| --- | --- | --- | --- | --- | --- |
| 1 | FC7300_DS_figure_001 | Ordering information | 9 | general, ordering | chunk_figure_FC7300_DS_figure_001 |
| 2 | FC7300_DS_figure_002 | FC7300F8MDT block diagram | 14 | features, block_diagram | chunk_figure_FC7300_DS_figure_002 |
| 3 | FC7300_DS_figure_003 | FC7300F4MDD block diagram | 14 | features, block_diagram | chunk_figure_FC7300_DS_figure_003 |
| 4 | FC7300_DS_figure_004 | FC7300F4MDS block diagram | 14 | features, block_diagram | chunk_figure_FC7300_DS_figure_004 |
| 5 | FC7300_DS_figure_005 | I/O structure | 28 | io | chunk_figure_FC7300_DS_figure_005 |
| 6 | FC7300_DS_figure_006 | Crystal connection diagram | 32 | clock, fosc | chunk_figure_FC7300_DS_figure_006 |
| 7 | FC7300_DS_figure_007 | ADC sampling circuit | 38 | adc | chunk_figure_FC7300_DS_figure_007 |
| 8 | FC7300_DS_figure_008 | FCSPI master mode timing (CPHA = 0) | 41 | spi, fcspi | chunk_figure_FC7300_DS_figure_008 |
| 9 | FC7300_DS_figure_009 | FCSPI master mode timing (CPHA = 1) | 41 | spi, fcspi | chunk_figure_FC7300_DS_figure_009 |
| 10 | FC7300_DS_figure_010 | FCSPI slave mode timing (CPHA = 0) | 42 | spi, fcspi | chunk_figure_FC7300_DS_figure_010 |
| 11 | FC7300_DS_figure_011 | FCSPI slave mode timing (CPHA = 1) | 42 | spi, fcspi | chunk_figure_FC7300_DS_figure_011 |
| 12 | FC7300_DS_figure_012 | MSC timing | 50 | msc | chunk_figure_FC7300_DS_figure_012 |
| 13 | FC7300_DS_figure_013 | SDDF timing | 51 | sddf | chunk_figure_FC7300_DS_figure_013 |
| 14 | FC7300_DS_figure_014 | MII receive timing diagram | 52 | ethernet, enet | chunk_figure_FC7300_DS_figure_014 |
| 15 | FC7300_DS_figure_015 | MII transmit timing diagram | 52 | ethernet, enet | chunk_figure_FC7300_DS_figure_015 |
| 16 | FC7300_DS_figure_016 | RMII receive timing diagram | 52 | ethernet, enet | chunk_figure_FC7300_DS_figure_016 |
| 17 | FC7300_DS_figure_017 | RMII transmit timing diagram | 53 | ethernet, enet | chunk_figure_FC7300_DS_figure_017 |
| 18 | FC7300_DS_figure_018 | RGMII receive timing diagram | 53 | ethernet, enet | chunk_figure_FC7300_DS_figure_018 |
| 19 | FC7300_DS_figure_019 | RGMII transmit timing diagram | 53 | ethernet, enet | chunk_figure_FC7300_DS_figure_019 |
| 20 | FC7300_DS_figure_020 | MDIO timing diagram | 54 | ethernet, enet, mdio | chunk_figure_FC7300_DS_figure_020 |
| 21 | FC7300_DS_figure_021 | OSPI SDR/DDR in mode | 55 | ospi, spi | chunk_figure_FC7300_DS_figure_021 |
| 22 | FC7300_DS_figure_022 | OSPI SDR/DDR out mode | 55 | ospi, spi | chunk_figure_FC7300_DS_figure_022 |
| 23 | FC7300_DS_figure_023 | HyperRAM mode | 55 | ospi, hyperram | chunk_figure_FC7300_DS_figure_023 |
| 24 | FC7300_DS_figure_024 | SWD clock timing diagram | 56 | debug, swd | chunk_figure_FC7300_DS_figure_024 |
| 25 | FC7300_DS_figure_025 | SWD data timing diagram | 56 | debug, swd | chunk_figure_FC7300_DS_figure_025 |
| 26 | FC7300_DS_figure_026 | Trace block timing diagram | 57 | debug, trace | chunk_figure_FC7300_DS_figure_026 |
| 27 | FC7300_DS_figure_027 | JTAG clock timing diagram | 57 | debug, jtag | chunk_figure_FC7300_DS_figure_027 |
| 28 | FC7300_DS_figure_028 | Boundary timing diagram | 57 | debug, boundary_scan | chunk_figure_FC7300_DS_figure_028 |
| 29 | FC7300_DS_figure_029 | JTAG TAP timing diagram | 58 | debug, jtag | chunk_figure_FC7300_DS_figure_029 |
| 30 | FC7300_DS_figure_030 | 176LQFP-EP package outline drawing (top view) | 60 | package | chunk_figure_FC7300_DS_figure_030 |
| 31 | FC7300_DS_figure_031 | 176LQFP-EP package outline drawing (bottom view) | 61 | package | chunk_figure_FC7300_DS_figure_031 |
| 32 | FC7300_DS_figure_032 | 320LFBGA package outline drawing | 62 | package | chunk_figure_FC7300_DS_figure_032 |
| 33 | FC7300_DS_figure_033 | 176LQFP-EP pinout | 63 | pinout | chunk_figure_FC7300_DS_figure_033 |
| 34 | FC7300_DS_figure_034 | 320LFBGA pinout (top view, for FC7300F8MDT and FC7300F4MDD) | 64 | pinout | chunk_figure_FC7300_DS_figure_034 |
| 35 | FC7300_DS_figure_035 | 320LFBGA pinout (top view, for FC7300F4MDS) | 65 | pinout | chunk_figure_FC7300_DS_figure_035 |

## 7. Table Index

| table | id | title | page_range | tags | chunk_id |
| --- | --- | --- | --- | --- | --- |
| 1 | FC7300_DS_table_001 | FC7300 feature list | 18-19 | features, comparison | chunk_table_FC7300_DS_table_001 |
| 2 | FC7300_DS_table_002 | Absolute maximum ratings | 20 | electrical, limits | chunk_table_FC7300_DS_table_002 |
| 3 | FC7300_DS_table_003 | Operating requirements | 20-21 | electrical, operating_conditions | chunk_table_FC7300_DS_table_003 |
| 4 | FC7300_DS_table_004 | Thermal operating condition | 21 | thermal | chunk_table_FC7300_DS_table_004 |
| 5 | FC7300_DS_table_005 | Max. functional clock of modules | 22-23 | clock | chunk_table_FC7300_DS_table_005 |
| 6 | FC7300_DS_table_006 | LVR/LVD/HVD and POR | 23 | power, reset, por, lvd, hvd | chunk_table_FC7300_DS_table_006 |
| 7 | FC7300_DS_table_007 | Power mode transition time | 24 | power, low_power | chunk_table_FC7300_DS_table_007 |
| 8 | FC7300_DS_table_008 | Chip RUN IDD | 24-25 | power, current, idd | chunk_table_FC7300_DS_table_008 |
| 9 | FC7300_DS_table_009 | Chip low power IDD | 26 | power, current, idd, low_power | chunk_table_FC7300_DS_table_009 |
| 10 | FC7300_DS_table_010 | V25 LDO specification | 26 | power, ldo | chunk_table_FC7300_DS_table_010 |
| 11 | FC7300_DS_table_011 | V15 LDO specification | 26 | power, ldo | chunk_table_FC7300_DS_table_011 |
| 12 | FC7300_DS_table_012 | V11 LDO specification | 26 | power, ldo | chunk_table_FC7300_DS_table_012 |
| 13 | FC7300_DS_table_013 | ESD ratings | 27 | esd, reliability | chunk_table_FC7300_DS_table_013 |
| 14 | FC7300_DS_table_014 | 3V IO DC specification | 28-29 | io, dc, 3v | chunk_table_FC7300_DS_table_014 |
| 15 | FC7300_DS_table_015 | 5V IO DC specification | 29-30 | io, dc, 5v | chunk_table_FC7300_DS_table_015 |
| 16 | FC7300_DS_table_016 | Maximum frequency of operation of pads | 30 | io, ac, pad | chunk_table_FC7300_DS_table_016 |
| 17 | FC7300_DS_table_017 | 3V IO AC specification | 31 | io, ac, 3v | chunk_table_FC7300_DS_table_017 |
| 18 | FC7300_DS_table_018 | 5V IO AC specification | 31 | io, ac, 5v | chunk_table_FC7300_DS_table_018 |
| 19 | FC7300_DS_table_019 | FOSC specification | 32 | clock, fosc | chunk_table_FC7300_DS_table_019 |
| 20 | FC7300_DS_table_020 | SOSC (32K) specification | 33 | clock, sosc | chunk_table_FC7300_DS_table_020 |
| 21 | FC7300_DS_table_021 | FIRC96M specification | 33 | clock, firc | chunk_table_FC7300_DS_table_021 |
| 22 | FC7300_DS_table_022 | SIRC12M specification | 33 | clock, sirc | chunk_table_FC7300_DS_table_022 |
| 23 | FC7300_DS_table_023 | SIRC32k specification | 34 | clock, sirc | chunk_table_FC7300_DS_table_023 |
| 24 | FC7300_DS_table_024 | PLL0 and PLL1 specification | 34-35 | clock, pll | chunk_table_FC7300_DS_table_024 |
| 25 | FC7300_DS_table_025 | NVM retention specification | 36 | memory, nvm, retention | chunk_table_FC7300_DS_table_025 |
| 26 | FC7300_DS_table_026 | FC7300 NVM program/erase time | 36 | memory, nvm, program_erase | chunk_table_FC7300_DS_table_026 |
| 27 | FC7300_DS_table_027 | ADC operation specification | 37-38 | analog, adc | chunk_table_FC7300_DS_table_027 |
| 28 | FC7300_DS_table_028 | ADC sampling circuit specification | 38 | analog, adc, sampling | chunk_table_FC7300_DS_table_028 |
| 29 | FC7300_DS_table_029 | CMP specification | 39 | analog, cmp | chunk_table_FC7300_DS_table_029 |
| 30 | FC7300_DS_table_030 | TMU_TV specification | 40 | analog, temperature, tmu | chunk_table_FC7300_DS_table_030 |
| 31 | FC7300_DS_table_031 | TMU_TF specification | 40 | analog, temperature, tmu | chunk_table_FC7300_DS_table_031 |
| 32 | FC7300_DS_table_032 | FCSPI 3V specification | 43-45 | spi, fcspi, 3v | chunk_table_FC7300_DS_table_032 |
| 33 | FC7300_DS_table_033 | FCSPI 5V specification | 46-48 | spi, fcspi, 5v | chunk_table_FC7300_DS_table_033 |
| 34 | FC7300_DS_table_034 | FCSPI pin options | 49 | spi, fcspi, pinout | chunk_table_FC7300_DS_table_034 |
| 35 | FC7300_DS_table_035 | MSC electrical specification | 50 | msc | chunk_table_FC7300_DS_table_035 |
| 36 | FC7300_DS_table_036 | SDDF electrical specification | 51 | sddf | chunk_table_FC7300_DS_table_036 |
| 37 | FC7300_DS_table_037 | MII/RMII electrical specification | 53-54 | ethernet, enet, mii, rmii | chunk_table_FC7300_DS_table_037 |
| 38 | FC7300_DS_table_038 | RGMII electrical specification | 54 | ethernet, enet, rgmii | chunk_table_FC7300_DS_table_038 |
| 39 | FC7300_DS_table_039 | MDIO electrical specification | 54 | ethernet, enet, mdio | chunk_table_FC7300_DS_table_039 |
| 40 | FC7300_DS_table_040 | OSPI timing | 55 | ospi, spi | chunk_table_FC7300_DS_table_040 |
| 41 | FC7300_DS_table_041 | SWD electrical specification | 56 | debug, swd | chunk_table_FC7300_DS_table_041 |
| 42 | FC7300_DS_table_042 | Trace block electrical specification | 57 | debug, trace | chunk_table_FC7300_DS_table_042 |
| 43 | FC7300_DS_table_043 | JTAG electrical specification | 58 | debug, jtag | chunk_table_FC7300_DS_table_043 |
| 44 | FC7300_DS_table_044 | Package thermal simulation data | 59 | package, thermal | chunk_table_FC7300_DS_table_044 |
| 45 | FC7300_DS_table_045 | FC7300F8MDT pinout definition | 65-73 | pinout | chunk_table_FC7300_DS_table_045 |

## 8. Topic Route Index

| topic | pages | primary_sections | tables | figures |
| --- | --- | --- | --- | --- |
| ordering_part_number | 9 | FC7300_DS_section_1_1, FC7300_DS_section_1_1_1 |  | FC7300_DS_figure_001 |
| marking_rule | 10 | FC7300_DS_section_1_2 |  |  |
| abbreviations | 10-13 | FC7300_DS_section_1_3 |  |  |
| features_comparison | 14-19 | FC7300_DS_section_2_2, FC7300_DS_section_2_3 | FC7300_DS_table_001 | FC7300_DS_figure_002, FC7300_DS_figure_003, FC7300_DS_figure_004 |
| electrical_absolute_max_and_operating_conditions | 20-21 | FC7300_DS_section_3_1, FC7300_DS_section_3_2 | FC7300_DS_table_002, FC7300_DS_table_003 |  |
| thermal_and_power_current | 21,24-26,59 | FC7300_DS_section_3_3, FC7300_DS_section_3_7, FC7300_DS_section_10_1 | FC7300_DS_table_004, FC7300_DS_table_008, FC7300_DS_table_009, FC7300_DS_table_044 |  |
| clock_operating_conditions | 21-35 | FC7300_DS_section_3_4, FC7300_DS_section_5_1, FC7300_DS_section_5_2, FC7300_DS_section_5_3, FC7300_DS_section_5_4, FC7300_DS_section_5_5, FC7300_DS_section_5_6 | FC7300_DS_table_005, FC7300_DS_table_019, FC7300_DS_table_020, FC7300_DS_table_021, FC7300_DS_table_022, FC7300_DS_table_023, FC7300_DS_table_024 | FC7300_DS_figure_006 |
| lvr_lvd_hvd_por_reset | 23 | FC7300_DS_section_3_5 | FC7300_DS_table_006 |  |
| power_mode_transition_and_ldo | 24,26 | FC7300_DS_section_3_6, FC7300_DS_section_3_8 | FC7300_DS_table_007, FC7300_DS_table_010, FC7300_DS_table_011, FC7300_DS_table_012 |  |
| esd | 27 | FC7300_DS_section_3_9 | FC7300_DS_table_013 |  |
| io_dc_ac_pads | 28-31 | FC7300_DS_section_4_1, FC7300_DS_section_4_2, FC7300_DS_section_4_3 | FC7300_DS_table_014, FC7300_DS_table_015, FC7300_DS_table_016, FC7300_DS_table_017, FC7300_DS_table_018 | FC7300_DS_figure_005 |
| nvm_retention_program_erase_read_timing | 36 | FC7300_DS_section_6_1, FC7300_DS_section_6_2, FC7300_DS_section_6_3 | FC7300_DS_table_025, FC7300_DS_table_026 |  |
| adc_cmp_tmu_analog | 37-40 | FC7300_DS_section_7_1, FC7300_DS_section_7_1_1, FC7300_DS_section_7_1_2, FC7300_DS_section_7_2, FC7300_DS_section_7_3 | FC7300_DS_table_027, FC7300_DS_table_028, FC7300_DS_table_029, FC7300_DS_table_030, FC7300_DS_table_031 | FC7300_DS_figure_007 |
| fcspi_timing_pin_options | 41-49 | FC7300_DS_section_8_1, FC7300_DS_section_8_1_1, FC7300_DS_section_8_1_2, FC7300_DS_section_8_1_3 | FC7300_DS_table_032, FC7300_DS_table_033, FC7300_DS_table_034 | FC7300_DS_figure_008, FC7300_DS_figure_009, FC7300_DS_figure_010, FC7300_DS_figure_011 |
| msc_sddf_timing | 50-51 | FC7300_DS_section_8_2, FC7300_DS_section_8_3 | FC7300_DS_table_035, FC7300_DS_table_036 | FC7300_DS_figure_012, FC7300_DS_figure_013 |
| enet_mii_rmii_rgmii_mdio | 52-54 | FC7300_DS_section_8_4 | FC7300_DS_table_037, FC7300_DS_table_038, FC7300_DS_table_039 | FC7300_DS_figure_014, FC7300_DS_figure_015, FC7300_DS_figure_016, FC7300_DS_figure_017, FC7300_DS_figure_018, FC7300_DS_figure_019, FC7300_DS_figure_020 |
| ospi_hyperram_timing | 55 | FC7300_DS_section_8_5 | FC7300_DS_table_040 | FC7300_DS_figure_021, FC7300_DS_figure_022, FC7300_DS_figure_023 |
| debug_swd_trace_jtag | 56-58 | FC7300_DS_section_9_1, FC7300_DS_section_9_2, FC7300_DS_section_9_3 | FC7300_DS_table_041, FC7300_DS_table_042, FC7300_DS_table_043 | FC7300_DS_figure_024, FC7300_DS_figure_025, FC7300_DS_figure_026, FC7300_DS_figure_027, FC7300_DS_figure_028, FC7300_DS_figure_029 |
| package_dimensions | 59-62 | FC7300_DS_section_10_1, FC7300_DS_section_10_2 | FC7300_DS_table_044 | FC7300_DS_figure_030, FC7300_DS_figure_031, FC7300_DS_figure_032 |
| pinout_diagrams_and_pin_definitions | 63-73 | FC7300_DS_section_11_1, FC7300_DS_section_11_2 | FC7300_DS_table_045 | FC7300_DS_figure_033, FC7300_DS_figure_034, FC7300_DS_figure_035 |
| revision_history | 74-76 |  |  |  |
| contact_disclaimer | 77 |  |  |  |

## 9. Revision History Index

| revision | date | page_range | summary | chunk_id |
| --- | --- | --- | --- | --- |
| A0 | 2024/04/30 | 74 | PPAP release | chunk_revision_A0 |
| A1 | 2024/07/30 | 74 | Updated block diagrams, feature comparison, Chip IDD, FOSC typical value, pinout attachment version, editorial changes | chunk_revision_A1 |
| A2 | 2024/11/22 | 74-75 | Updated ordering note, F4MDD block diagram, DMA instance count, clock operating conditions, PLL data, attachment version | chunk_revision_A2 |
| A3 | 2025/03/21 | 75 | Added FCPIT to block diagrams; updated operating requirements, clock specs, PLL, ADC, TMU, FCSPI, pinout notes | chunk_revision_A3 |
| A4 | 2025/04/30 | 75-76 | Updated FCUART clock description, LDO Cout values, NVM erase-time rows, FCSPI typo | chunk_revision_A4 |
| A5 | 2026/03/12 | 76 | Updated absolute max note names, V15 note, FOSC Stop mode wording, NVM timeout note, FCSPI pin options, MSC/ENET typos, package and pinout editorial changes | chunk_revision_A5 |

## 10. Full Page Coverage Index

Each PDF page has a fallback chunk and may also route to sections, tables, figures, revisions and document regions. Multiple values are intentional and preserve cross-page/overlap coverage.

| page | regions | sections | tables | figures | revisions | fallback_chunk_id | text_sha256 |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | Cover / Document Identity |  |  |  |  | chunk_page_FC7300_DS_A5_001 | ba37cbef61fa72be... |
| 2 | Table of Contents |  |  |  |  | chunk_page_FC7300_DS_A5_002 | ffd6cdb6e410d537... |
| 3 | Table of Contents |  |  |  |  | chunk_page_FC7300_DS_A5_003 | 28ac4ad060e51f33... |
| 4 | Table of Contents |  |  |  |  | chunk_page_FC7300_DS_A5_004 | 4d0d665454375c51... |
| 5 | List of Figures |  |  |  |  | chunk_page_FC7300_DS_A5_005 | d6bc21a3540efc1e... |
| 6 | List of Figures |  |  |  |  | chunk_page_FC7300_DS_A5_006 | 90edc32ae02f7e4c... |
| 7 | List of Tables |  |  |  |  | chunk_page_FC7300_DS_A5_007 | 0026629558f87e6c... |
| 8 | List of Tables |  |  |  |  | chunk_page_FC7300_DS_A5_008 | 6c65eb8b9267de24... |
| 9 | Main Content | 1 Chapter 1 Introduction, 1.1 Part Ordering, 1.1.1 Orderable Part Number |  | Figure 1. Ordering information |  | chunk_page_FC7300_DS_A5_009 | 02b43a47acf65304... |
| 10 | Main Content | 1 Chapter 1 Introduction, 1.2 Marking Rule, 1.3 Abbreviations |  |  |  | chunk_page_FC7300_DS_A5_010 | 28058ea8319adced... |
| 11 | Main Content | 1 Chapter 1 Introduction, 1.3 Abbreviations |  |  |  | chunk_page_FC7300_DS_A5_011 | 94ffa124489a6058... |
| 12 | Main Content | 1 Chapter 1 Introduction, 1.3 Abbreviations |  |  |  | chunk_page_FC7300_DS_A5_012 | ecf485f0644b10cd... |
| 13 | Main Content | 1 Chapter 1 Introduction, 1.3 Abbreviations |  |  |  | chunk_page_FC7300_DS_A5_013 | 9913e58e4d7ba1f6... |
| 14 | Main Content | 2 Chapter 2 Features, 2.1 Block Diagram |  | Figure 2. FC7300F8MDT block diagram, Figure 3. FC7300F4MDD block diagram, Figure 4. FC7300F4MDS block diagram |  | chunk_page_FC7300_DS_A5_014 | a19a6413676895af... |
| 15 | Main Content | 2 Chapter 2 Features, 2.2 Feature Summary |  |  |  | chunk_page_FC7300_DS_A5_015 | 984a8831311cacd5... |
| 16 | Main Content | 2 Chapter 2 Features, 2.2 Feature Summary |  |  |  | chunk_page_FC7300_DS_A5_016 | 0e4badc3e9c92375... |
| 17 | Main Content | 2 Chapter 2 Features, 2.2 Feature Summary |  |  |  | chunk_page_FC7300_DS_A5_017 | 9b5786ba73646f3b... |
| 18 | Main Content | 2 Chapter 2 Features, 2.3 Feature Comparison | Table 1. FC7300 feature list |  |  | chunk_page_FC7300_DS_A5_018 | 900d3a7535fa99ab... |
| 19 | Main Content | 2 Chapter 2 Features, 2.3 Feature Comparison | Table 1. FC7300 feature list |  |  | chunk_page_FC7300_DS_A5_019 | d8a872763448a3d7... |
| 20 | Main Content | 3 Chapter 3 General, 3.1 Absolute Maximum Ratings, 3.2 Operation Condition | Table 2. Absolute maximum ratings, Table 3. Operating requirements |  |  | chunk_page_FC7300_DS_A5_020 | 2dc8a6a922bb4646... |
| 21 | Main Content | 3 Chapter 3 General, 3.2 Operation Condition, 3.3 Thermal Operating Condition, 3.4 Clock Operating Condition | Table 3. Operating requirements, Table 4. Thermal operating condition |  |  | chunk_page_FC7300_DS_A5_021 | 4e2cfffc10971204... |
| 22 | Main Content | 3 Chapter 3 General, 3.4 Clock Operating Condition | Table 5. Max. functional clock of modules |  |  | chunk_page_FC7300_DS_A5_022 | 08a7f239946900dd... |
| 23 | Main Content | 3 Chapter 3 General, 3.4 Clock Operating Condition, 3.5 LVR, LVD, HVD, and POR Operating Requirements | Table 5. Max. functional clock of modules, Table 6. LVR/LVD/HVD and POR |  |  | chunk_page_FC7300_DS_A5_023 | 8747b6a8f07ab553... |
| 24 | Main Content | 3 Chapter 3 General, 3.6 Power Mode Transition, 3.7 Chip IDD | Table 7. Power mode transition time, Table 8. Chip RUN IDD |  |  | chunk_page_FC7300_DS_A5_024 | 728a1b94f685d44c... |
| 25 | Main Content | 3 Chapter 3 General, 3.7 Chip IDD | Table 8. Chip RUN IDD |  |  | chunk_page_FC7300_DS_A5_025 | 5cfd70c3454edf73... |
| 26 | Main Content | 3 Chapter 3 General, 3.7 Chip IDD, 3.8 PMC Internal LDO | Table 9. Chip low power IDD, Table 10. V25 LDO specification, Table 11. V15 LDO specification, Table 12. V11 LDO specification |  |  | chunk_page_FC7300_DS_A5_026 | 7ec87276e56d3487... |
| 27 | Main Content | 3 Chapter 3 General, 3.9 ESD Ratings | Table 13. ESD ratings |  |  | chunk_page_FC7300_DS_A5_027 | 1030720322c83777... |
| 28 | Main Content | 4 Chapter 4 I/O Parameter, 4.1 I/O Structure, 4.2 IO DC Specification | Table 14. 3V IO DC specification | Figure 5. I/O structure |  | chunk_page_FC7300_DS_A5_028 | b2d5b67150d3ee17... |
| 29 | Main Content | 4 Chapter 4 I/O Parameter, 4.2 IO DC Specification | Table 14. 3V IO DC specification, Table 15. 5V IO DC specification |  |  | chunk_page_FC7300_DS_A5_029 | 692aaa07c06aceae... |
| 30 | Main Content | 4 Chapter 4 I/O Parameter, 4.2 IO DC Specification, 4.3 IO AC Specification | Table 15. 5V IO DC specification, Table 16. Maximum frequency of operation of pads |  |  | chunk_page_FC7300_DS_A5_030 | 470d3f8457370eef... |
| 31 | Main Content | 4 Chapter 4 I/O Parameter, 4.3 IO AC Specification | Table 17. 3V IO AC specification, Table 18. 5V IO AC specification |  |  | chunk_page_FC7300_DS_A5_031 | e576566a69dd3247... |
| 32 | Main Content | 5 Chapter 5 Clock Specification, 5.1 FOSC Specification | Table 19. FOSC specification | Figure 6. Crystal connection diagram |  | chunk_page_FC7300_DS_A5_032 | 4ca8e782044fc30d... |
| 33 | Main Content | 5 Chapter 5 Clock Specification, 5.2 SOSC Specification, 5.3 FIRC96M Specification, 5.4 SIRC12M Specification | Table 20. SOSC (32K) specification, Table 21. FIRC96M specification, Table 22. SIRC12M specification |  |  | chunk_page_FC7300_DS_A5_033 | 8603a6bda38f32d4... |
| 34 | Main Content | 5 Chapter 5 Clock Specification, 5.5 SIRC32k Specification, 5.6 PLL Specification | Table 23. SIRC32k specification, Table 24. PLL0 and PLL1 specification |  |  | chunk_page_FC7300_DS_A5_034 | bec372ac88c798ed... |
| 35 | Main Content | 5 Chapter 5 Clock Specification, 5.6 PLL Specification | Table 24. PLL0 and PLL1 specification |  |  | chunk_page_FC7300_DS_A5_035 | 6fea5c1e330368a1... |
| 36 | Main Content | 6 Chapter 6 Non-Volatile Memory (NVM), 6.1 NVM Retention, 6.2 NVM Program/Erase Time, 6.3 NVM Max Read Timing | Table 25. NVM retention specification, Table 26. FC7300 NVM program/erase time |  |  | chunk_page_FC7300_DS_A5_036 | 0a01c6e331396c67... |
| 37 | Main Content | 7 Chapter 7 Analog, 7.1 12-bit SAR ADC, 7.1.1 ADC Operation Specification | Table 27. ADC operation specification |  |  | chunk_page_FC7300_DS_A5_037 | 3d1a66dd7ab287d6... |
| 38 | Main Content | 7 Chapter 7 Analog, 7.1 12-bit SAR ADC, 7.1.1 ADC Operation Specification, 7.1.2 ADC Sampling Circuit Specification | Table 27. ADC operation specification, Table 28. ADC sampling circuit specification | Figure 7. ADC sampling circuit |  | chunk_page_FC7300_DS_A5_038 | fd1e5037951283ce... |
| 39 | Main Content | 7 Chapter 7 Analog, 7.2 CMP Specification, 7.3 TMU Specification | Table 29. CMP specification |  |  | chunk_page_FC7300_DS_A5_039 | fbbb35a005ca5696... |
| 40 | Main Content | 7 Chapter 7 Analog, 7.3 TMU Specification | Table 30. TMU_TV specification, Table 31. TMU_TF specification |  |  | chunk_page_FC7300_DS_A5_040 | d3c5e92aef9c42fc... |
| 41 | Main Content | 8 Chapter 8 Peripherals, 8.1 FCSPI Specification |  | Figure 8. FCSPI master mode timing (CPHA = 0), Figure 9. FCSPI master mode timing (CPHA = 1) |  | chunk_page_FC7300_DS_A5_041 | d3a076747f05c215... |
| 42 | Main Content | 8 Chapter 8 Peripherals, 8.1 FCSPI Specification |  | Figure 10. FCSPI slave mode timing (CPHA = 0), Figure 11. FCSPI slave mode timing (CPHA = 1) |  | chunk_page_FC7300_DS_A5_042 | 364075edf8839d04... |
| 43 | Main Content | 8 Chapter 8 Peripherals, 8.1 FCSPI Specification, 8.1.1 FCSPI 3V Specification | Table 32. FCSPI 3V specification |  |  | chunk_page_FC7300_DS_A5_043 | f5907cca789bb42f... |
| 44 | Main Content | 8 Chapter 8 Peripherals, 8.1 FCSPI Specification, 8.1.1 FCSPI 3V Specification | Table 32. FCSPI 3V specification |  |  | chunk_page_FC7300_DS_A5_044 | 8b134048adc4b483... |
| 45 | Main Content | 8 Chapter 8 Peripherals, 8.1 FCSPI Specification, 8.1.1 FCSPI 3V Specification | Table 32. FCSPI 3V specification |  |  | chunk_page_FC7300_DS_A5_045 | 0158097c84ff939e... |
| 46 | Main Content | 8 Chapter 8 Peripherals, 8.1 FCSPI Specification, 8.1.2 FCSPI 5V Specification | Table 33. FCSPI 5V specification |  |  | chunk_page_FC7300_DS_A5_046 | b02d2f8a2fe78ad9... |
| 47 | Main Content | 8 Chapter 8 Peripherals, 8.1 FCSPI Specification, 8.1.2 FCSPI 5V Specification | Table 33. FCSPI 5V specification |  |  | chunk_page_FC7300_DS_A5_047 | 43d8443920fbf69f... |
| 48 | Main Content | 8 Chapter 8 Peripherals, 8.1 FCSPI Specification, 8.1.2 FCSPI 5V Specification | Table 33. FCSPI 5V specification |  |  | chunk_page_FC7300_DS_A5_048 | 4a22fd42b5e4f98e... |
| 49 | Main Content | 8 Chapter 8 Peripherals, 8.1 FCSPI Specification, 8.1.3 FCSPI Pin Options | Table 34. FCSPI pin options |  |  | chunk_page_FC7300_DS_A5_049 | 34f41efe001c48c4... |
| 50 | Main Content | 8 Chapter 8 Peripherals, 8.2 MSC Specification | Table 35. MSC electrical specification | Figure 12. MSC timing |  | chunk_page_FC7300_DS_A5_050 | fa1b82cfdfa2b387... |
| 51 | Main Content | 8 Chapter 8 Peripherals, 8.3 SDDF Specification | Table 36. SDDF electrical specification | Figure 13. SDDF timing |  | chunk_page_FC7300_DS_A5_051 | 400260d543f20321... |
| 52 | Main Content | 8 Chapter 8 Peripherals, 8.4 ENET Specification |  | Figure 14. MII receive timing diagram, Figure 15. MII transmit timing diagram, Figure 16. RMII receive timing diagram |  | chunk_page_FC7300_DS_A5_052 | b811c06eefb6413a... |
| 53 | Main Content | 8 Chapter 8 Peripherals, 8.4 ENET Specification | Table 37. MII/RMII electrical specification | Figure 17. RMII transmit timing diagram, Figure 18. RGMII receive timing diagram, Figure 19. RGMII transmit timing diagram |  | chunk_page_FC7300_DS_A5_053 | 7082e0a39f78a0d6... |
| 54 | Main Content | 8 Chapter 8 Peripherals, 8.4 ENET Specification | Table 37. MII/RMII electrical specification, Table 38. RGMII electrical specification, Table 39. MDIO electrical specification | Figure 20. MDIO timing diagram |  | chunk_page_FC7300_DS_A5_054 | 26ced620f04f7043... |
| 55 | Main Content | 8 Chapter 8 Peripherals, 8.5 OSPI Specification | Table 40. OSPI timing | Figure 21. OSPI SDR/DDR in mode, Figure 22. OSPI SDR/DDR out mode, Figure 23. HyperRAM mode |  | chunk_page_FC7300_DS_A5_055 | f8e1d48b460712dd... |
| 56 | Main Content | 9 Chapter 9 Debug Modules, 9.1 SWD Specification | Table 41. SWD electrical specification | Figure 24. SWD clock timing diagram, Figure 25. SWD data timing diagram |  | chunk_page_FC7300_DS_A5_056 | 66cd0368bb2445e2... |
| 57 | Main Content | 9 Chapter 9 Debug Modules, 9.2 Trace Block, 9.3 JTAG Interface | Table 42. Trace block electrical specification | Figure 26. Trace block timing diagram, Figure 27. JTAG clock timing diagram, Figure 28. Boundary timing diagram |  | chunk_page_FC7300_DS_A5_057 | cef6efe2421f1e5f... |
| 58 | Main Content | 9 Chapter 9 Debug Modules, 9.3 JTAG Interface | Table 43. JTAG electrical specification | Figure 29. JTAG TAP timing diagram |  | chunk_page_FC7300_DS_A5_058 | 2d1f0de2b09affd3... |
| 59 | Main Content | 10 Chapter 10 Package, 10.1 Thermal Data | Table 44. Package thermal simulation data |  |  | chunk_page_FC7300_DS_A5_059 | a2c1300fbb385750... |
| 60 | Main Content | 10 Chapter 10 Package, 10.2 Package Dimensions |  | Figure 30. 176LQFP-EP package outline drawing (top view) |  | chunk_page_FC7300_DS_A5_060 | 942ec538f5d77146... |
| 61 | Main Content | 10 Chapter 10 Package, 10.2 Package Dimensions |  | Figure 31. 176LQFP-EP package outline drawing (bottom view) |  | chunk_page_FC7300_DS_A5_061 | 9ce83368ae8235ba... |
| 62 | Main Content | 10 Chapter 10 Package, 10.2 Package Dimensions |  | Figure 32. 320LFBGA package outline drawing |  | chunk_page_FC7300_DS_A5_062 | 5e969a9fa004166c... |
| 63 | Main Content | 11 Chapter 11 Pinout, 11.1 Pinout Diagrams |  | Figure 33. 176LQFP-EP pinout |  | chunk_page_FC7300_DS_A5_063 | dd0271f76336380d... |
| 64 | Main Content | 11 Chapter 11 Pinout, 11.1 Pinout Diagrams |  | Figure 34. 320LFBGA pinout (top view, for FC7300F8MDT and FC7300F4MDD) |  | chunk_page_FC7300_DS_A5_064 | 0fee5ed1f5cb9075... |
| 65 | Main Content | 11 Chapter 11 Pinout, 11.1 Pinout Diagrams, 11.2 Pin Definitions | Table 45. FC7300F8MDT pinout definition | Figure 35. 320LFBGA pinout (top view, for FC7300F4MDS) |  | chunk_page_FC7300_DS_A5_065 | 37abc0078a20c2fa... |
| 66 | Main Content | 11 Chapter 11 Pinout, 11.2 Pin Definitions | Table 45. FC7300F8MDT pinout definition |  |  | chunk_page_FC7300_DS_A5_066 | 9538547551eca65c... |
| 67 | Main Content | 11 Chapter 11 Pinout, 11.2 Pin Definitions | Table 45. FC7300F8MDT pinout definition |  |  | chunk_page_FC7300_DS_A5_067 | 9f534317ce14a284... |
| 68 | Main Content | 11 Chapter 11 Pinout, 11.2 Pin Definitions | Table 45. FC7300F8MDT pinout definition |  |  | chunk_page_FC7300_DS_A5_068 | 677661ed4cfdd8d5... |
| 69 | Main Content | 11 Chapter 11 Pinout, 11.2 Pin Definitions | Table 45. FC7300F8MDT pinout definition |  |  | chunk_page_FC7300_DS_A5_069 | 265ae43b7fc6c755... |
| 70 | Main Content | 11 Chapter 11 Pinout, 11.2 Pin Definitions | Table 45. FC7300F8MDT pinout definition |  |  | chunk_page_FC7300_DS_A5_070 | 50053c9a6ee095b0... |
| 71 | Main Content | 11 Chapter 11 Pinout, 11.2 Pin Definitions | Table 45. FC7300F8MDT pinout definition |  |  | chunk_page_FC7300_DS_A5_071 | 421715145a98b831... |
| 72 | Main Content | 11 Chapter 11 Pinout, 11.2 Pin Definitions | Table 45. FC7300F8MDT pinout definition |  |  | chunk_page_FC7300_DS_A5_072 | 261065574f22c8fa... |
| 73 | Main Content | 11 Chapter 11 Pinout, 11.2 Pin Definitions | Table 45. FC7300F8MDT pinout definition |  |  | chunk_page_FC7300_DS_A5_073 | b6224f6b2318b45c... |
| 74 | Revision History | REVISION_HISTORY Revision History |  |  | A0, A1, A2 | chunk_page_FC7300_DS_A5_074 | 7671f0f97303e425... |
| 75 | Revision History | REVISION_HISTORY Revision History |  |  | A2, A3, A4 | chunk_page_FC7300_DS_A5_075 | e1bf7fea78c2d8c1... |
| 76 | Revision History | REVISION_HISTORY Revision History |  |  | A4, A5 | chunk_page_FC7300_DS_A5_076 | b4c53f6b6956931f... |
| 77 | Contact Us / Disclaimer |  |  |  |  | chunk_page_FC7300_DS_A5_077 | 6c31432c6d2d130f... |

## 11. Chunk Routing Model

- `document_region` chunks route front matter, main content, revision history, and disclaimer regions.
- `section` chunks route chapter/section/subsection spans.
- `table_span` chunks preserve complete table page ranges, including continuation pages.
- `figure_span` chunks preserve complete figure/caption page routes.
- `page_fallback` chunks guarantee one retrievable fallback route for every PDF page from 1 to 77.

## 12. Validation

| Check | Value |
| --- | --- |
| empty_missing_page_lists_normalized | True |
| visual_content_metric_renamed_to_renderable_page_count | True |
| pages_with_table_or_figure_route_count | 58 |
| source_pdf_exists | True |
| source_pdf_page_count_matches_manifest | True |
| source_pdf_sha256 | 74737594b79f366f57e274ed4517ce43fb033b15404dad21c73941674f4f336a |
| all_pages_indexed | True |
| all_pages_have_fallback_chunk | True |
| all_pages_have_region_or_section_route | True |
| figures_indexed | True |
| tables_indexed | True |
| sections_indexed | True |
| complete_retrieval_coverage | True |