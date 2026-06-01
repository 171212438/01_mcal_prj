# Arm Cortex-M7 Software Developer Errata Notice - Engineering Retrieval Manifest

> Purpose: routing map for ChatGPT / RAG / Agent / engineering QA over the uploaded source PDF. The manifest stores page ranges, indexes, hashes, chunk IDs and retrieval keys; it does not replace the source PDF text.

## 1. Source Document

| Field | Value |
| --- | --- |
| doc_id | ARM_CORTEX_M7_AT610_AT611_SDEN_1068427_V11_0 |
| file_name | Arm_Cortex-M7_Software_Developer_Errata_Notice.pdf |
| title | Cortex-M7 (AT610) and Cortex-M7 with FPU (AT611) Software Developer Errata Notice |
| document_id | SDEN-1068427 |
| document_version | 11.0 |
| date_of_issue | May 28, 2024 |
| confidentiality | Non-Confidential |
| product | Cortex-M7 (AT610) and Cortex-M7 with FPU (AT611) |
| page_count | 63 |
| file_size_bytes | 447605 |
| file_sha256 | c4e31658732e82f79d47c42c008daf937e2aee96f04d378caa9942f0c3c35df5 |
| official_documentation_url | https://developer.arm.com/documentation/SDEN1068427/0110/ |
| manifest_json_sha256 | 93dde4bdd9c153821a9cef868c1c564c532c774d74eb7d3432cf6d78bcc210b4 |

## 2. Coverage Summary

| Metric | Value |
| --- | --- |
| coverage_level | document-region/section/category/page/table/errata-item/summary/change-control/topic/chunk-routing |
| complete_page_coverage | True |
| complete_retrieval_coverage | True |
| page_count | 63 |
| document_region_count | 9 |
| section_count | 45 |
| category_count | 5 |
| errata_item_count | 26 |
| category_a_count | 1 |
| category_a_rare_count | 0 |
| category_b_count | 6 |
| category_b_rare_count | 1 |
| category_c_count | 18 |
| open_errata_count | 9 |
| fixed_errata_count | 17 |
| deprecated_id_mapping_count | 15 |
| change_control_version_count | 11 |
| structured_table_count | 4 |
| topic_route_count | 12 |
| page_index_count | 63 |
| page_fallback_chunk_count | 63 |
| chunk_count | 175 |
| pages_with_embedded_images | 1 |
| pages_with_vector_drawings | 36 |
| missing_pages_from_page_index |  |
| missing_pages_from_page_fallback_chunks |  |
| pages_without_region_route |  |
| pages_without_section_route |  |
| pages_without_nonfallback_route |  |
| range_model | overlapping page ranges allowed; a page may map to multiple sections, categories, errata items, tables and topics |

## 3. Retrieval Policy

1. For Cortex-M7 core erratum questions, route first to errata_item_index by erratum ID, title keyword, category, register/signal keyword, or affected revision.
2. Retrieve the full errata item page_range, not only the heading page, because conditions, implications and workaround text frequently continue onto the next page.
3. For release/version questions, route to change_control_index and errata_summary_index before detail pages.
4. For fixed/open status questions, cross-check summary_table_found_in_versions and summary_table_fixed_in_version with source_fault_status in the detail item.
5. For FC7300-specific engineering decisions, cross-check this Arm errata notice against the FC7300 Errata Sheet and the chip Reference Manual.
6. This manifest is a routing artifact only; final answers should fetch the corresponding source PDF page content via page_range or chunk_id.

## 4. Document Region Index

| id | region | page_range | retrieval_use | chunk_id |
| --- | --- | --- | --- | --- |
| region_cover | Cover / Document identity | 1 | document title, version, issue date, document ID | chunk_region_cover |
| region_legal_feedback | Legal notice / inclusive language / feedback | 2 | copyright, confidentiality, later issue URL, feedback channels | chunk_region_legal_feedback |
| region_contents | Contents | 3-4 | global section and errata item routing | chunk_region_contents |
| region_introduction | Introduction / Scope / Categorization of errata | 5 | scope and Category A/B/C severity definitions | chunk_region_introduction |
| region_change_control | Change Control | 6-8 | document version deltas and new/updated errata traceability | chunk_region_change_control |
| region_errata_summary | Errata summary table | 9-10 | ID, area, category, summary, found/fixed product revisions | chunk_region_errata_summary |
| region_errata_descriptions | Errata descriptions | 11-60 | detailed status, conditions, implications and workaround routing | chunk_region_errata_descriptions |
| region_proprietary_notice | Proprietary notice | 61-62 | license, patent, trademark, liability and export terms | chunk_region_proprietary_notice |
| region_product_document_info | Product and document information | 63 | product status, completeness status and revision notation | chunk_region_product_document_info |

## 5. Section / Category Index

| section_id | level | kind | title | page_range | chunk_id |
| --- | --- | --- | --- | --- | --- |
| COVER | 1 | front_matter | Cover / Document identity | 1 | chunk_section_COVER |
| LEGAL_FEEDBACK | 1 | front_matter | Legal notice / inclusive language / feedback | 2 | chunk_section_LEGAL_FEEDBACK |
| CONTENTS | 1 | front_matter | Contents | 3-4 | chunk_section_CONTENTS |
| INTRODUCTION | 1 | section | Introduction | 5 | chunk_section_INTRODUCTION |
| SCOPE | 2 | subsection | Scope | 5 | chunk_section_SCOPE |
| CATEGORIZATION_OF_ERRATA | 2 | subsection | Categorization of errata | 5 | chunk_section_CATEGORIZATION_OF_ERRATA |
| CHANGE_CONTROL | 1 | section | Change Control | 6-8 | chunk_section_CHANGE_CONTROL |
| ERRATA_SUMMARY_TABLE | 1 | table_section | Errata summary table | 9-10 | chunk_section_ERRATA_SUMMARY_TABLE |
| ERRATA_DESCRIPTIONS | 1 | section | Errata descriptions | 11-60 | chunk_section_ERRATA_DESCRIPTIONS |
| CATEGORY_A | 2 | category | Category A | 11-12 | chunk_section_CATEGORY_A |
| CATEGORY_A_RARE | 2 | category_empty | Category A (rare) | 12 | chunk_section_CATEGORY_A_RARE |
| CATEGORY_B | 2 | category | Category B | 13-24 | chunk_section_CATEGORY_B |
| CATEGORY_B_RARE | 2 | category | Category B (rare) | 25-26 | chunk_section_CATEGORY_B_RARE |
| CATEGORY_C | 2 | category | Category C | 27-60 | chunk_section_CATEGORY_C |
| PROPRIETARY_NOTICE | 1 | section | Proprietary notice | 61-62 | chunk_section_PROPRIETARY_NOTICE |
| PRODUCT_DOCUMENT_INFORMATION | 1 | section | Product and document information | 63 | chunk_section_PRODUCT_DOCUMENT_INFORMATION |
| PRODUCT_STATUS | 2 | subsection | Product status | 63 | chunk_section_PRODUCT_STATUS |
| PRODUCT_COMPLETENESS_STATUS | 3 | subsection | Product completeness status | 63 | chunk_section_PRODUCT_COMPLETENESS_STATUS |
| PRODUCT_REVISION_STATUS | 3 | subsection | Product revision status | 63 | chunk_section_PRODUCT_REVISION_STATUS |
| ERRATUM_1259864 | 3 | errata_item | 1259864 - Data corruption in a sequence of Write-Through stores and loads | 11-12 | chunk_section_ERRATUM_1259864 |
| ERRATUM_412512 | 3 | errata_item | 412512 - Cortex-M7 TPIU might lose trace data in configurations with an ETM but no ITM | 13-14 | chunk_section_ERRATUM_412512 |
| ERRATUM_426115 | 3 | errata_item | 426115 - Interrupting a FAULTMASK-setting instruction might cause incorrect MPU instruction attributes | 15-16 | chunk_section_ERRATUM_426115 |
| ERRATUM_440977 | 3 | errata_item | 440977 - Increasing priority using a write to BASEPRI does not take effect immediately | 17-18 | chunk_section_ERRATUM_440977 |
| ERRATUM_565285 | 3 | errata_item | 565285 - Core can send AXI transactions that permit reordering when it should not | 19-20 | chunk_section_ERRATUM_565285 |
| ERRATUM_1013783 | 3 | errata_item | 1013783 - PLD might perform linefill to address that would generate a MemManage Fault | 21-22 | chunk_section_ERRATUM_1013783 |
| ERRATUM_2328489 | 3 | errata_item | 2328489 - TCM bandwidth sharing between AHBS writes and software stores might not function correctly when using TCM wait states | 23-24 | chunk_section_ERRATUM_2328489 |
| ERRATUM_443753 | 3 | errata_item | 443753 - A sequence of cacheable stores to memory locations that always return bus faults might cause deadlock | 25-26 | chunk_section_ERRATUM_443753 |
| ERRATUM_399743 | 3 | errata_item | 399743 - The Fault Address Register (FAR) might be corrupted when BFHFNMIGN is set | 27-28 | chunk_section_ERRATUM_399743 |
| ERRATUM_408519 | 3 | errata_item | 408519 - Incorrect GTS packet generation when global timestamps are enabled during debug using the ITM | 29-30 | chunk_section_ERRATUM_408519 |
| ERRATUM_416915 | 3 | errata_item | 416915 - HFSR.FORCED bit is not set for configurable priority faults which result in LOCKUP | 31-32 | chunk_section_ERRATUM_416915 |
| ERRATUM_421025 | 3 | errata_item | 421025 - Early forwarding from load is incorrectly cancelled inside IT block | 33-34 | chunk_section_ERRATUM_421025 |
| ERRATUM_422825 | 3 | errata_item | 422825 - MPU fetch attributes might transiently be incorrect after an exception return | 35-36 | chunk_section_ERRATUM_422825 |
| ERRATUM_423541 | 3 | errata_item | 423541 - Interrupts on a bus-aborting strongly-ordered or device load to the stack pointer might cause incorrect exception stacking | 37-38 | chunk_section_ERRATUM_423541 |
| ERRATUM_431216 | 3 | errata_item | 431216 - Unimplemented bits of BASEPRI do not read-as-zero | 39-40 | chunk_section_ERRATUM_431216 |
| ERRATUM_449383 | 3 | errata_item | 449383 - Write to FPCCR.ASPEN while a Single-precision FP MAC is completing might corrupt the FP register bank | 41-42 | chunk_section_ERRATUM_449383 |
| ERRATUM_486321 | 3 | errata_item | 486321 - Incorrect behavior of profiling counters | 43-44 | chunk_section_ERRATUM_486321 |
| ERRATUM_505438 | 3 | errata_item | 505438 - TPIU cannot be flushed in Debug state if Cortex-M7 TPIU is used | 45-46 | chunk_section_ERRATUM_505438 |
| ERRATUM_513195 | 3 | errata_item | 513195 - Lock Status Indication incorrectly reads as one for debugger reads | 47-48 | chunk_section_ERRATUM_513195 |
| ERRATUM_636315 | 3 | errata_item | 636315 - Software programming errors might not be reported for on-line MBIST access to the I-Cache | 49-50 | chunk_section_ERRATUM_636315 |
| ERRATUM_702596 | 3 | errata_item | 702596 - Single stepping Cortex-M7 enters pending exception handler | 51-52 | chunk_section_ERRATUM_702596 |
| ERRATUM_1267980 | 3 | errata_item | 1267980 - ECC error causes data corruption when the data cache error bank registers are locked | 53 | chunk_section_ERRATUM_1267980 |
| ERRATUM_1313001 | 3 | errata_item | 1313001 - Store after cache invalidate without intervening barrier might cause inconsistent memory view | 54-55 | chunk_section_ERRATUM_1313001 |
| ERRATUM_1315869 | 3 | errata_item | 1315869 - Data corruption for load following Store-Exclusive | 56-57 | chunk_section_ERRATUM_1315869 |
| ERRATUM_1518990 | 3 | errata_item | 1518990 - Value used for DWT Data Value Comparison is in memory-endianness format, not little-endian | 58 | chunk_section_ERRATUM_1518990 |
| ERRATUM_3092511 | 3 | errata_item | 3092511 - Cortex-M7 can halt in an incorrect address when breakpoint and exception occurs simultaneously | 59-60 | chunk_section_ERRATUM_3092511 |

## 6. Errata Item Index

| errata_id | category | page_range | fixed_status | summary_found | summary_fixed | workaround_type | title | chunk_id |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 1259864 | Category A | 11-12 | fixed | r0p1, r0p2, r1p0, r1p1 | r1p2 | no_direct_workaround_with_mitigation_recommendation | Data corruption in a sequence of Write-Through stores and loads | chunk_erratum_1259864 |
| 412512 | Category B | 13-14 | fixed | r0p1 | r0p2 | none | Cortex-M7 TPIU might lose trace data in configurations with an ETM but no ITM | chunk_erratum_412512 |
| 426115 | Category B | 15-16 | fixed | r0p1 | r0p2 | available | Interrupting a FAULTMASK-setting instruction might cause incorrect MPU instruction attributes | chunk_erratum_426115 |
| 440977 | Category B | 17-18 | fixed | r0p1 | r0p2 | available | Increasing priority using a write to BASEPRI does not take effect immediately | chunk_erratum_440977 |
| 565285 | Category B | 19-20 | open | r0p1, r0p2, r1p0, r1p1, r1p2 | Open | required_software_sequence_or_avoidance | Core can send AXI transactions that permit reordering when it should not | chunk_erratum_565285 |
| 1013783 | Category B | 21-22 | open | r0p1, r0p2, r1p0, r1p1, r1p2 | Open | available | PLD might perform linefill to address that would generate a MemManage Fault | chunk_erratum_1013783 |
| 2328489 | Category B | 23-24 | open | r0p1, r0p2, r1p0, r1p1, r1p2 | Open | available | TCM bandwidth sharing between AHBS writes and software stores might not function correctly when using TCM wait states | chunk_erratum_2328489 |
| 443753 | Category B (rare) | 25-26 | fixed | r0p1 | r0p2 | available | A sequence of cacheable stores to memory locations that always return bus faults might cause deadlock | chunk_erratum_443753 |
| 399743 | Category C | 27-28 | fixed | r0p1 | r0p2 | available | The Fault Address Register (FAR) might be corrupted when BFHFNMIGN is set | chunk_erratum_399743 |
| 408519 | Category C | 29-30 | fixed | r0p1 | r0p2 | available | Incorrect GTS packet generation when global timestamps are enabled during debug using the ITM | chunk_erratum_408519 |
| 416915 | Category C | 31-32 | fixed | r0p1 | r0p2 | none | HFSR.FORCED bit is not set for configurable priority faults which result in LOCKUP | chunk_erratum_416915 |
| 421025 | Category C | 33-34 | fixed | r0p1 | r0p2 | available_or_guidance | Early forwarding from load is incorrectly cancelled inside IT block | chunk_erratum_421025 |
| 422825 | Category C | 35-36 | fixed | r0p1 | r0p2 | not_required_or_scenario_avoidance | MPU fetch attributes might transiently be incorrect after an exception return | chunk_erratum_422825 |
| 423541 | Category C | 37-38 | fixed | r0p1 | r0p2 | not_required_or_scenario_avoidance | Interrupts on a bus-aborting strongly-ordered or device load to the stack pointer might cause incorrect exception stacking | chunk_erratum_423541 |
| 431216 | Category C | 39-40 | fixed | r0p1 | r0p2 | available_or_guidance | Unimplemented bits of BASEPRI do not read-as-zero | chunk_erratum_431216 |
| 449383 | Category C | 41-42 | fixed | r0p1 | r0p2 | available | Write to FPCCR.ASPEN while a Single-precision FP MAC is completing might corrupt the FP register bank | chunk_erratum_449383 |
| 486321 | Category C | 43-44 | fixed | r0p1, r0p2, r1p0 | r1p1 | none | Incorrect behavior of profiling counters | chunk_erratum_486321 |
| 505438 | Category C | 45-46 | fixed | r0p2, r1p0 | r1p1 | available_or_guidance | TPIU cannot be flushed in Debug state if Cortex-M7 TPIU is used | chunk_erratum_505438 |
| 513195 | Category C | 47-48 | fixed | r0p1, r0p2, r1p0 | r1p1 | available_or_guidance | Lock Status Indication incorrectly reads as one for debugger reads | chunk_erratum_513195 |
| 636315 | Category C | 49-50 | open | r0p1, r0p2, r1p0, r1p1, r1p2 | Open | none | Software programming errors might not be reported for on-line MBIST access to the I-Cache | chunk_erratum_636315 |
| 702596 | Category C | 51-52 | fixed | r0p1 | r0p2 | partial_or_likelihood_reduction | Single stepping Cortex-M7 enters pending exception handler | chunk_erratum_702596 |
| 1267980 | Category C | 53 | open | r0p1, r0p2, r1p0, r1p1, r1p2 | Open | required_software_sequence_or_avoidance | ECC error causes data corruption when the data cache error bank registers are locked | chunk_erratum_1267980 |
| 1313001 | Category C | 54-55 | open | r0p1, r0p2, r1p0, r1p1, r1p2 | Open | available | Store after cache invalidate without intervening barrier might cause inconsistent memory view | chunk_erratum_1313001 |
| 1315869 | Category C | 56-57 | open | r0p1, r0p2, r1p0, r1p1, r1p2 | Open | not_required_or_scenario_avoidance | Data corruption for load following Store-Exclusive | chunk_erratum_1315869 |
| 1518990 | Category C | 58 | open | r0p1, r0p2, r1p0, r1p1, r1p2 | Open | available | Value used for DWT Data Value Comparison is in memory-endianness format, not little-endian | chunk_erratum_1518990 |
| 3092511 | Category C | 59-60 | open | REL, r0px, r1p0, r1p1 | Open | available_or_guidance | Cortex-M7 can halt in an incorrect address when breakpoint and exception occurs simultaneously | chunk_erratum_3092511 |

## 7. Errata Summary Table Route

| errata_id | category | summary_table_pages | detail_page_range | found_in_versions | fixed_in_version |
| --- | --- | --- | --- | --- | --- |
| 1259864 | Category A | 9-10 | 11-12 | r0p1, r0p2, r1p0, r1p1 | r1p2 |
| 412512 | Category B | 9-10 | 13-14 | r0p1 | r0p2 |
| 426115 | Category B | 9-10 | 15-16 | r0p1 | r0p2 |
| 440977 | Category B | 9-10 | 17-18 | r0p1 | r0p2 |
| 565285 | Category B | 9-10 | 19-20 | r0p1, r0p2, r1p0, r1p1, r1p2 | Open |
| 1013783 | Category B | 9-10 | 21-22 | r0p1, r0p2, r1p0, r1p1, r1p2 | Open |
| 2328489 | Category B | 9-10 | 23-24 | r0p1, r0p2, r1p0, r1p1, r1p2 | Open |
| 443753 | Category B (rare) | 9-10 | 25-26 | r0p1 | r0p2 |
| 399743 | Category C | 9-10 | 27-28 | r0p1 | r0p2 |
| 408519 | Category C | 9-10 | 29-30 | r0p1 | r0p2 |
| 416915 | Category C | 9-10 | 31-32 | r0p1 | r0p2 |
| 421025 | Category C | 9-10 | 33-34 | r0p1 | r0p2 |
| 422825 | Category C | 9-10 | 35-36 | r0p1 | r0p2 |
| 423541 | Category C | 9-10 | 37-38 | r0p1 | r0p2 |
| 431216 | Category C | 9-10 | 39-40 | r0p1 | r0p2 |
| 449383 | Category C | 9-10 | 41-42 | r0p1 | r0p2 |
| 486321 | Category C | 9-10 | 43-44 | r0p1, r0p2, r1p0 | r1p1 |
| 505438 | Category C | 9-10 | 45-46 | r0p2, r1p0 | r1p1 |
| 513195 | Category C | 9-10 | 47-48 | r0p1, r0p2, r1p0 | r1p1 |
| 636315 | Category C | 9-10 | 49-50 | r0p1, r0p2, r1p0, r1p1, r1p2 | Open |
| 702596 | Category C | 9-10 | 51-52 | r0p1 | r0p2 |
| 1267980 | Category C | 9-10 | 53 | r0p1, r0p2, r1p0, r1p1, r1p2 | Open |
| 1313001 | Category C | 9-10 | 54-55 | r0p1, r0p2, r1p0, r1p1, r1p2 | Open |
| 1315869 | Category C | 9-10 | 56-57 | r0p1, r0p2, r1p0, r1p1, r1p2 | Open |
| 1518990 | Category C | 9-10 | 58 | r0p1, r0p2, r1p0, r1p1, r1p2 | Open |
| 3092511 | Category C | 9-10 | 59-60 | REL, r0px, r1p0, r1p1 | Open |

## 8. Deprecated ID Mapping

| previous_id | current_id | page_range | current_title |
| --- | --- | --- | --- |
| 839170 | 412512 | 13-14 | Cortex-M7 TPIU might lose trace data in configurations with an ETM but no ITM |
| 834922 | 426115 | 15-16 | Interrupting a FAULTMASK-setting instruction might cause incorrect MPU instruction attributes |
| 837070 | 440977 | 17-18 | Increasing priority using a write to BASEPRI does not take effect immediately |
| 838169 | 443753 | 25-26 | A sequence of cacheable stores to memory locations that always return bus faults might cause deadlock |
| 830969 | 399743 | 27-28 | The Fault Address Register (FAR) might be corrupted when BFHFNMIGN is set |
| 839169 | 408519 | 29-30 | Incorrect GTS packet generation when global timestamps are enabled during debug using the ITM |
| 834971 | 416915 | 31-32 | HFSR.FORCED bit is not set for configurable priority faults which result in LOCKUP |
| 833872 | 421025 | 33-34 | Early forwarding from load is incorrectly cancelled inside IT block |
| 834923 | 422825 | 35-36 | MPU fetch attributes might transiently be incorrect after an exception return |
| 834924 | 423541 | 37-38 | Interrupts on a bus-aborting strongly-ordered or device load to the stack pointer might cause incorrect exception stacking |
| 837069 | 431216 | 39-40 | Unimplemented bits of BASEPRI do not read-as-zero |
| 839269 | 449383 | 41-42 | Write to FPCCR.ASPEN while a Single-precision FP MAC is completing might corrupt the FP register bank |
| 850724 | 486321 | 43-44 | Incorrect behavior of profiling counters |
| 850725 | 505438 | 45-46 | TPIU cannot be flushed in Debug state if Cortex-M7 TPIU is used |
| 851031 | 513195 | 47-48 | Lock Status Indication incorrectly reads as one for debugger reads |

## 9. Change Control Index

| version | date | page_range | new_errata_ids | updated_errata_ids | chunk_id |
| --- | --- | --- | --- | --- | --- |
| v11.0 | May 28, 2024 | 6 | 3092511 | 412512, 426115, 440977, 565285, 443753, 399743, 408519, 416915, 421025, 422825, 423541, 431216, 449383, 486321, 505438, 513195 | chunk_change_control_v11_0 |
| v10.0 | October 25, 2021 | 7 | 2328489 |  | chunk_change_control_v10_0 |
| v9.0 | December 04, 2019 | 7 | 1518990 |  | chunk_change_control_v9_0 |
| v8.0 | November 28, 2018 | 7 | 1267980, 1313001, 1315869 | 1013783 | chunk_change_control_v8_0 |
| v7.0 | November 09, 2018 | 7 | 1259864, 565285, 1013783, 636315, 702596 |  | chunk_change_control_v7_0 |
| v6.0 | July 16, 2015 | 7 | 486321, 505438, 513195 | 443753, 416915, 421025 | chunk_change_control_v6_0 |
| v5.0 | March 29, 2015 | 7 |  |  | chunk_change_control_v5_0 |
| v4.0 | December 04, 2014 | 8 | 412512, 440977, 443753, 408519, 449383 |  | chunk_change_control_v4_0 |
| v3.0 | November 11, 2014 | 8 | 426115, 416915, 422825, 423541, 431216 |  | chunk_change_control_v3_0 |
| v2.0 | September 12, 2014 | 8 | 399743, 421025 |  | chunk_change_control_v2_0 |
| v1.0 | April 28, 2014 | 8 |  |  | chunk_change_control_v1_0 |

## 10. Structured Table Index

| id | title | page_range | kind | chunk_id |
| --- | --- | --- | --- | --- |
| table_change_control_v11 | Change control table - document version v11.0 | 6 | change_control | chunk_table_change_control_v11 |
| table_change_control_historical_v10_to_v1 | Change control tables - document versions v10.0 to v1.0 | 7-8 | change_control | chunk_table_change_control_historical_v10_to_v1 |
| table_errata_summary | Errata summary table | 9-10 | summary | chunk_table_errata_summary |
| table_product_status | Product and document information status blocks | 63 | status_information | chunk_table_product_status |

## 11. Topic Route Index

| topic_id | errata_ids | page_ranges | retrieval_keys | chunk_id |
| --- | --- | --- | --- | --- |
| data_corruption_cache_write_through | 1259864, 565285, 1267980, 1313001, 1315869 | 11-12, 19-20, 53, 54-55, 56-57 | data corruption, cache, write-through, write-back, ECC, Store-Exclusive, DMB | chunk_topic_data_corruption_cache_write_through |
| trace_tpiu_itm_etm_dwt | 412512, 408519, 505438, 1518990 | 13-14, 29-30, 45-46, 58 | TPIU, ITM, ETM, DWT, GTS, DSYNC, trace, DWT_COMPn | chunk_topic_trace_tpiu_itm_etm_dwt |
| exception_priority_masking_faultmask_basepri | 426115, 440977, 431216 | 15-16, 17-18, 39-40 | FAULTMASK, BASEPRI, BASEPRI_MAX, PRIMASK, MSR, priority | chunk_topic_exception_priority_masking_faultmask_basepri |
| mpu_memmanage_pld_fetch_attributes | 426115, 1013783, 422825 | 15-16, 21-22, 35-36 | MPU, MemManage, PLD, fetch attributes, exception return | chunk_topic_mpu_memmanage_pld_fetch_attributes |
| axi_ahbs_tcm_bus_faults_deadlock | 565285, 2328489, 443753 | 19-20, 23-24, 25-26 | AXI, AHBS, TCM, bus fault, deadlock, wait states | chunk_topic_axi_ahbs_tcm_bus_faults_deadlock |
| fault_status_lockup_far_hfsr | 399743, 416915 | 27-28, 31-32 | FAR, BFHFNMIGN, HFSR.FORCED, LOCKUP, HardFault | chunk_topic_fault_status_lockup_far_hfsr |
| fpu_fp_context_fpccr_exception_stacking | 423541, 449383 | 37-38, 41-42 | FPU, VFP, FPCCR.ASPEN, FP MAC, exception stacking | chunk_topic_fpu_fp_context_fpccr_exception_stacking |
| debugger_single_step_halt_breakpoint | 702596, 3092511 | 51-52, 59-60 | debugger, single step, breakpoint, halt, DHCSR, C_MASKINTS | chunk_topic_debugger_single_step_halt_breakpoint |
| coresight_lock_status_registers | 513195 | 47-48 | FPB_LSR, DWT_LSR, ITM_LSR, FPB_LAR, DWT_LAR, ITM_LAR | chunk_topic_coresight_lock_status_registers |
| mbist_icache_error_reporting | 636315 | 49-50 | MBIST, I-Cache, software programming errors | chunk_topic_mbist_icache_error_reporting |
| profiling_counters | 486321 | 43-44 | profiling counters, event counters | chunk_topic_profiling_counters |
| software_barrier_sequences | 440977, 1313001, 449383 | 17-18, 54-55, 41-42 | DMB, DSB, ISB, CPSID, CPSIE, barrier | chunk_topic_software_barrier_sequences |

## 12. Full Page Coverage Index

| page | regions | sections | categories | errata | tables | change_control_versions | fallback_chunk_id | text_sha256 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | region_cover | COVER |  |  |  |  | chunk_page_fallback_001 | a2114a82f1b8a528be24d561672cdd9cb081b82feb9f3008ea16b6190eaef14e |
| 2 | region_legal_feedback | LEGAL_FEEDBACK |  |  |  |  | chunk_page_fallback_002 | a465dd34369879de94aa0d55e88b7ca252337d299a7a0e0f32c15480273642e2 |
| 3 | region_contents | CONTENTS |  |  |  |  | chunk_page_fallback_003 | 05e2cab51099cc1cebfa8ec82cb225787d90a00b3dfac2877b4d8ce343ce2493 |
| 4 | region_contents | CONTENTS |  |  |  |  | chunk_page_fallback_004 | 6c7db74807da3c98e5acbb85d601c05f391dbb190d45c2e11adfeb65917c4598 |
| 5 | region_introduction | INTRODUCTION, SCOPE, CATEGORIZATION_OF_ERRATA |  |  |  |  | chunk_page_fallback_005 | cd3ec8f818ac568023ac88d645e86e5eabd9f35c6602b16e5abecca877d8a4e6 |
| 6 | region_change_control | CHANGE_CONTROL |  |  | table_change_control_v11 | v11.0 | chunk_page_fallback_006 | 4372cf4a6daa4e223d1683cf22df1248605b23f8cda1ce7816e37dd94b756250 |
| 7 | region_change_control | CHANGE_CONTROL |  |  | table_change_control_historical_v10_to_v1 | v10.0, v9.0, v8.0, v7.0, v6.0, v5.0 | chunk_page_fallback_007 | 59560c372e1b54bb1bb33be421d6362200d1997cdb92eaace6d5a9bdf8102695 |
| 8 | region_change_control | CHANGE_CONTROL |  |  | table_change_control_historical_v10_to_v1 | v4.0, v3.0, v2.0, v1.0 | chunk_page_fallback_008 | f621463e674434a32b7356dad2ae90bcccbf1cc7a82975e797026d50a9014957 |
| 9 | region_errata_summary | ERRATA_SUMMARY_TABLE |  |  | table_errata_summary |  | chunk_page_fallback_009 | 2c22403e92cb55a75cc9441456a76249cf88ce93ae0a285d4047d88f7a41ca59 |
| 10 | region_errata_summary | ERRATA_SUMMARY_TABLE |  |  | table_errata_summary |  | chunk_page_fallback_010 | 9bc5501ae05c1402d0f0b4734d3277e6f7315ffa2435d87426caee3006c619a6 |
| 11 | region_errata_descriptions | ERRATA_DESCRIPTIONS, CATEGORY_A, ERRATUM_1259864 | CATEGORY_A | 1259864 |  |  | chunk_page_fallback_011 | ecd6567a74d0dfb0c8bc89297084e82586fca634432602bc4cf59221f79f4a07 |
| 12 | region_errata_descriptions | ERRATA_DESCRIPTIONS, CATEGORY_A, CATEGORY_A_RARE, ERRATUM_1259864 | CATEGORY_A, CATEGORY_A_RARE | 1259864 |  |  | chunk_page_fallback_012 | 0506de838b91e907cafdefbad1fe00c44637299bf625f60a4e5c1e4fb803d5b6 |
| 13 | region_errata_descriptions | ERRATA_DESCRIPTIONS, CATEGORY_B, ERRATUM_412512 | CATEGORY_B | 412512 |  |  | chunk_page_fallback_013 | 485af35542948ee0e2db0e57d574f5bde9537267e056e9c9332786183dcf67e8 |
| 14 | region_errata_descriptions | ERRATA_DESCRIPTIONS, CATEGORY_B, ERRATUM_412512 | CATEGORY_B | 412512 |  |  | chunk_page_fallback_014 | 7cccfdd9c9135a324218240b7a353499457d76c2dc583a781e41afd2da92720a |
| 15 | region_errata_descriptions | ERRATA_DESCRIPTIONS, CATEGORY_B, ERRATUM_426115 | CATEGORY_B | 426115 |  |  | chunk_page_fallback_015 | bf4a2e551c2083f1cf8c51de2b36b9e3092e7b8a6913cc8ac478ccfe1321ccb5 |
| 16 | region_errata_descriptions | ERRATA_DESCRIPTIONS, CATEGORY_B, ERRATUM_426115 | CATEGORY_B | 426115 |  |  | chunk_page_fallback_016 | 2fd0afe1b195e35f5a73c4fdd34890c0eb6798486a796f7706daf2fb89843c0b |
| 17 | region_errata_descriptions | ERRATA_DESCRIPTIONS, CATEGORY_B, ERRATUM_440977 | CATEGORY_B | 440977 |  |  | chunk_page_fallback_017 | 8a761310737a969254be3a0310c4e4fb192d784c956ac69a6efb95b765dd1577 |
| 18 | region_errata_descriptions | ERRATA_DESCRIPTIONS, CATEGORY_B, ERRATUM_440977 | CATEGORY_B | 440977 |  |  | chunk_page_fallback_018 | 2c721dc3ccfeff5ef8303a60080546f8231824fd4de4f8c3f4c7a0bcf139f37a |
| 19 | region_errata_descriptions | ERRATA_DESCRIPTIONS, CATEGORY_B, ERRATUM_565285 | CATEGORY_B | 565285 |  |  | chunk_page_fallback_019 | 92ffb4a1577f3ee2a043f2ee3bf11351d2f4e6622fefb2ba80a29e9c763a7d72 |
| 20 | region_errata_descriptions | ERRATA_DESCRIPTIONS, CATEGORY_B, ERRATUM_565285 | CATEGORY_B | 565285 |  |  | chunk_page_fallback_020 | 321ac0b21f3875687ef686d7bc11b16542672a733783aa37fc29b6f7a206257f |
| 21 | region_errata_descriptions | ERRATA_DESCRIPTIONS, CATEGORY_B, ERRATUM_1013783 | CATEGORY_B | 1013783 |  |  | chunk_page_fallback_021 | c81407125048c40686491d3708c76292a54435804556cebf31282ab0445ff4c1 |
| 22 | region_errata_descriptions | ERRATA_DESCRIPTIONS, CATEGORY_B, ERRATUM_1013783 | CATEGORY_B | 1013783 |  |  | chunk_page_fallback_022 | 64d6c5dfd30499ed84b0858e4ef52e209adffaeeefc9e95d30390e1ea8cab341 |
| 23 | region_errata_descriptions | ERRATA_DESCRIPTIONS, CATEGORY_B, ERRATUM_2328489 | CATEGORY_B | 2328489 |  |  | chunk_page_fallback_023 | be8de6acda935f5e73413f87e992405830bcf9ee7dcef81e6e21938ce3610f92 |
| 24 | region_errata_descriptions | ERRATA_DESCRIPTIONS, CATEGORY_B, ERRATUM_2328489 | CATEGORY_B | 2328489 |  |  | chunk_page_fallback_024 | a93a175b6a87b06f59c6045e02c5b7c5c9286222eb68f1557245ca966b585ed8 |
| 25 | region_errata_descriptions | ERRATA_DESCRIPTIONS, CATEGORY_B_RARE, ERRATUM_443753 | CATEGORY_B_RARE | 443753 |  |  | chunk_page_fallback_025 | f10e373e727fa9f712a0d2309aa390e55050a76909587760b384af70330779ab |
| 26 | region_errata_descriptions | ERRATA_DESCRIPTIONS, CATEGORY_B_RARE, ERRATUM_443753 | CATEGORY_B_RARE | 443753 |  |  | chunk_page_fallback_026 | e2a4a39b7ac3a95a2b42c33f45ca6a7cc552ceb64732eba483844eff5b86461c |
| 27 | region_errata_descriptions | ERRATA_DESCRIPTIONS, CATEGORY_C, ERRATUM_399743 | CATEGORY_C | 399743 |  |  | chunk_page_fallback_027 | e05d50008bfc110338f3d0485c0c3478d1724666c271a884aa80d1bc1999ca2f |
| 28 | region_errata_descriptions | ERRATA_DESCRIPTIONS, CATEGORY_C, ERRATUM_399743 | CATEGORY_C | 399743 |  |  | chunk_page_fallback_028 | e66e4915926459141cfe46d43ebd3672aaad52e521452bcab29e071a414c8f68 |
| 29 | region_errata_descriptions | ERRATA_DESCRIPTIONS, CATEGORY_C, ERRATUM_408519 | CATEGORY_C | 408519 |  |  | chunk_page_fallback_029 | 141b2aabfb97f5efffa043e72f2cba5aa08787c02aaf406fe0618f306914744a |
| 30 | region_errata_descriptions | ERRATA_DESCRIPTIONS, CATEGORY_C, ERRATUM_408519 | CATEGORY_C | 408519 |  |  | chunk_page_fallback_030 | 2cf08ec4891889de4665d0f97292f34588df2b37ef77c3076bfb4ff4b95a7674 |
| 31 | region_errata_descriptions | ERRATA_DESCRIPTIONS, CATEGORY_C, ERRATUM_416915 | CATEGORY_C | 416915 |  |  | chunk_page_fallback_031 | 2b1173663a03e1d0e70db30b708c90e64704d0416a57dbaa93b913ab3d257e2c |
| 32 | region_errata_descriptions | ERRATA_DESCRIPTIONS, CATEGORY_C, ERRATUM_416915 | CATEGORY_C | 416915 |  |  | chunk_page_fallback_032 | bd8452fb196cbeb1cd9d488671f7771b4e250f802d21fe717d183e8a03674248 |
| 33 | region_errata_descriptions | ERRATA_DESCRIPTIONS, CATEGORY_C, ERRATUM_421025 | CATEGORY_C | 421025 |  |  | chunk_page_fallback_033 | 5c3a9a9e448e69ff00dffc85fcc455ba7a3ebff006a46463038dec74fd05ff84 |
| 34 | region_errata_descriptions | ERRATA_DESCRIPTIONS, CATEGORY_C, ERRATUM_421025 | CATEGORY_C | 421025 |  |  | chunk_page_fallback_034 | e221bc88d60181ce509be4a6f7cc2a04eae54d346cd9d8c1e426857d3b79ac46 |
| 35 | region_errata_descriptions | ERRATA_DESCRIPTIONS, CATEGORY_C, ERRATUM_422825 | CATEGORY_C | 422825 |  |  | chunk_page_fallback_035 | 12a1549acdccd3873b44f30e286852c6e7113dc6d0e945d2a95654910171f78d |
| 36 | region_errata_descriptions | ERRATA_DESCRIPTIONS, CATEGORY_C, ERRATUM_422825 | CATEGORY_C | 422825 |  |  | chunk_page_fallback_036 | 3c7a6cac951b9d1790d4446d289e285e0e7e03b86fa992db4c3043c41e222f46 |
| 37 | region_errata_descriptions | ERRATA_DESCRIPTIONS, CATEGORY_C, ERRATUM_423541 | CATEGORY_C | 423541 |  |  | chunk_page_fallback_037 | 72a78b3b0ee2c15a0cf57b6039656f0f573f033946ab5ad062eb614ed618398e |
| 38 | region_errata_descriptions | ERRATA_DESCRIPTIONS, CATEGORY_C, ERRATUM_423541 | CATEGORY_C | 423541 |  |  | chunk_page_fallback_038 | ebeba714f04021069b3c064eb989ca8780331bc71e0cdef0cca325bba5933640 |
| 39 | region_errata_descriptions | ERRATA_DESCRIPTIONS, CATEGORY_C, ERRATUM_431216 | CATEGORY_C | 431216 |  |  | chunk_page_fallback_039 | 2ac3973dfa04ec364be21b59f78b8e71c0e1b81bf63f12d5be439db4184e0201 |
| 40 | region_errata_descriptions | ERRATA_DESCRIPTIONS, CATEGORY_C, ERRATUM_431216 | CATEGORY_C | 431216 |  |  | chunk_page_fallback_040 | 72fa213f8cd45ee89fe091c64b6494c8d9e203a7a7e5ce3acd3b2b31bf6c9663 |
| 41 | region_errata_descriptions | ERRATA_DESCRIPTIONS, CATEGORY_C, ERRATUM_449383 | CATEGORY_C | 449383 |  |  | chunk_page_fallback_041 | 29aa09982938c0ab4849327a0d9138361112d9b54231bb5513b2dcd4a4018ff6 |
| 42 | region_errata_descriptions | ERRATA_DESCRIPTIONS, CATEGORY_C, ERRATUM_449383 | CATEGORY_C | 449383 |  |  | chunk_page_fallback_042 | 69f9935728c28ede34771d6085d7785d7a97eaf17d657dff257c178624f7ac7a |
| 43 | region_errata_descriptions | ERRATA_DESCRIPTIONS, CATEGORY_C, ERRATUM_486321 | CATEGORY_C | 486321 |  |  | chunk_page_fallback_043 | d81c8794c17aa83dfb9046ee7c414d39008a4cb4792a157a9b250ebc1dac82e4 |
| 44 | region_errata_descriptions | ERRATA_DESCRIPTIONS, CATEGORY_C, ERRATUM_486321 | CATEGORY_C | 486321 |  |  | chunk_page_fallback_044 | af9976bad493e84a760148893c5c21ad8547c923ddfd8d9d9639053e3c580024 |
| 45 | region_errata_descriptions | ERRATA_DESCRIPTIONS, CATEGORY_C, ERRATUM_505438 | CATEGORY_C | 505438 |  |  | chunk_page_fallback_045 | 28d1b34cfc253707931b3be3eb2501e53f19498445098d7d6f3dfc9de2b9b27a |
| 46 | region_errata_descriptions | ERRATA_DESCRIPTIONS, CATEGORY_C, ERRATUM_505438 | CATEGORY_C | 505438 |  |  | chunk_page_fallback_046 | bddcf1cd0aaf6f3432ed6d5cab10aac6672549a46ec44654065a77d08c040a24 |
| 47 | region_errata_descriptions | ERRATA_DESCRIPTIONS, CATEGORY_C, ERRATUM_513195 | CATEGORY_C | 513195 |  |  | chunk_page_fallback_047 | 8678d371c1c56a1d0da68f4e1238ed39b193651291562e05e4b27da3b2c9740b |
| 48 | region_errata_descriptions | ERRATA_DESCRIPTIONS, CATEGORY_C, ERRATUM_513195 | CATEGORY_C | 513195 |  |  | chunk_page_fallback_048 | e2f5b1cbc956dd3ff98aabe050c5f160c97c5c707808a195ce48b4f6b5509674 |
| 49 | region_errata_descriptions | ERRATA_DESCRIPTIONS, CATEGORY_C, ERRATUM_636315 | CATEGORY_C | 636315 |  |  | chunk_page_fallback_049 | e03e414b9d8c849d5b9529457988a1b00a9dc920378c0285e5b18779befcd6bb |
| 50 | region_errata_descriptions | ERRATA_DESCRIPTIONS, CATEGORY_C, ERRATUM_636315 | CATEGORY_C | 636315 |  |  | chunk_page_fallback_050 | 3e4b497ed6e8b59739af5d5f8a9a7caf7214626da26fdf62c35939f713c1a139 |
| 51 | region_errata_descriptions | ERRATA_DESCRIPTIONS, CATEGORY_C, ERRATUM_702596 | CATEGORY_C | 702596 |  |  | chunk_page_fallback_051 | 923a0fd6494af9be2ce6567af2a9f76255733847c849f83fbdabf1e93eec2d48 |
| 52 | region_errata_descriptions | ERRATA_DESCRIPTIONS, CATEGORY_C, ERRATUM_702596 | CATEGORY_C | 702596 |  |  | chunk_page_fallback_052 | 1290051aaf2633c8bb7f89d1e32b73e1b7673a2039977c6b6b314c4edeb21cbf |
| 53 | region_errata_descriptions | ERRATA_DESCRIPTIONS, CATEGORY_C, ERRATUM_1267980 | CATEGORY_C | 1267980 |  |  | chunk_page_fallback_053 | 8f5d509101cc7cb2ef9a26a5a968273811cd51057edf92012319874db4f1914a |
| 54 | region_errata_descriptions | ERRATA_DESCRIPTIONS, CATEGORY_C, ERRATUM_1313001 | CATEGORY_C | 1313001 |  |  | chunk_page_fallback_054 | 6e1d77d33ec06435295ea251ff052e5f2490cb5745cf1312ea2515216f4698e4 |
| 55 | region_errata_descriptions | ERRATA_DESCRIPTIONS, CATEGORY_C, ERRATUM_1313001 | CATEGORY_C | 1313001 |  |  | chunk_page_fallback_055 | 1e7e7a13f509f7514f274680889707aa4cdd8e0d9a3f60504ccb67d9768e8dfd |
| 56 | region_errata_descriptions | ERRATA_DESCRIPTIONS, CATEGORY_C, ERRATUM_1315869 | CATEGORY_C | 1315869 |  |  | chunk_page_fallback_056 | 6f6c19803b77a3fc27928c30bb608870c0e69141353b715ba0e0bfd65d2201f8 |
| 57 | region_errata_descriptions | ERRATA_DESCRIPTIONS, CATEGORY_C, ERRATUM_1315869 | CATEGORY_C | 1315869 |  |  | chunk_page_fallback_057 | 51d1142ad629c9da15871eefd661351867f85ae0c31fc3bc309abbbf0786f650 |
| 58 | region_errata_descriptions | ERRATA_DESCRIPTIONS, CATEGORY_C, ERRATUM_1518990 | CATEGORY_C | 1518990 |  |  | chunk_page_fallback_058 | fbd02cb74c00c8798849c03905c8507887dbcf679bfbe18ec30175573ae32ecf |
| 59 | region_errata_descriptions | ERRATA_DESCRIPTIONS, CATEGORY_C, ERRATUM_3092511 | CATEGORY_C | 3092511 |  |  | chunk_page_fallback_059 | f8392ae0c4768b467e37fc769a0f09cf0ffd6676ee4833257cdfbf745a98ead4 |
| 60 | region_errata_descriptions | ERRATA_DESCRIPTIONS, CATEGORY_C, ERRATUM_3092511 | CATEGORY_C | 3092511 |  |  | chunk_page_fallback_060 | b1e6567db60e9fc32d53dc41879135dc98cad6a6f4ec1125a00a57803c1f392a |
| 61 | region_proprietary_notice | PROPRIETARY_NOTICE |  |  |  |  | chunk_page_fallback_061 | bcdf0b5f721f0d5170e5952642cbe51516167c849855ef3d4d55c4d29b6c7f64 |
| 62 | region_proprietary_notice | PROPRIETARY_NOTICE |  |  |  |  | chunk_page_fallback_062 | 9bf224399d143b8c6ae2961a1937226e0fdbb4c783b5407171ccf59f5d017a1f |
| 63 | region_product_document_info | PRODUCT_DOCUMENT_INFORMATION, PRODUCT_STATUS, PRODUCT_COMPLETENESS_STATUS, PRODUCT_REVISION_STATUS |  |  | table_product_status |  | chunk_page_fallback_063 | e1347b2a46a808c9702e329734e4b60de611c785f21059b581c13cfe96c2ecef |

## 13. Page Fallback Chunk Index

| chunk_id | page_range | retrieval_use | text_sha256 |
| --- | --- | --- | --- |
| chunk_page_fallback_001 | 1 | fallback route to the exact PDF page if structured indexes do not resolve the query | a2114a82f1b8a528be24d561672cdd9cb081b82feb9f3008ea16b6190eaef14e |
| chunk_page_fallback_002 | 2 | fallback route to the exact PDF page if structured indexes do not resolve the query | a465dd34369879de94aa0d55e88b7ca252337d299a7a0e0f32c15480273642e2 |
| chunk_page_fallback_003 | 3 | fallback route to the exact PDF page if structured indexes do not resolve the query | 05e2cab51099cc1cebfa8ec82cb225787d90a00b3dfac2877b4d8ce343ce2493 |
| chunk_page_fallback_004 | 4 | fallback route to the exact PDF page if structured indexes do not resolve the query | 6c7db74807da3c98e5acbb85d601c05f391dbb190d45c2e11adfeb65917c4598 |
| chunk_page_fallback_005 | 5 | fallback route to the exact PDF page if structured indexes do not resolve the query | cd3ec8f818ac568023ac88d645e86e5eabd9f35c6602b16e5abecca877d8a4e6 |
| chunk_page_fallback_006 | 6 | fallback route to the exact PDF page if structured indexes do not resolve the query | 4372cf4a6daa4e223d1683cf22df1248605b23f8cda1ce7816e37dd94b756250 |
| chunk_page_fallback_007 | 7 | fallback route to the exact PDF page if structured indexes do not resolve the query | 59560c372e1b54bb1bb33be421d6362200d1997cdb92eaace6d5a9bdf8102695 |
| chunk_page_fallback_008 | 8 | fallback route to the exact PDF page if structured indexes do not resolve the query | f621463e674434a32b7356dad2ae90bcccbf1cc7a82975e797026d50a9014957 |
| chunk_page_fallback_009 | 9 | fallback route to the exact PDF page if structured indexes do not resolve the query | 2c22403e92cb55a75cc9441456a76249cf88ce93ae0a285d4047d88f7a41ca59 |
| chunk_page_fallback_010 | 10 | fallback route to the exact PDF page if structured indexes do not resolve the query | 9bc5501ae05c1402d0f0b4734d3277e6f7315ffa2435d87426caee3006c619a6 |
| chunk_page_fallback_011 | 11 | fallback route to the exact PDF page if structured indexes do not resolve the query | ecd6567a74d0dfb0c8bc89297084e82586fca634432602bc4cf59221f79f4a07 |
| chunk_page_fallback_012 | 12 | fallback route to the exact PDF page if structured indexes do not resolve the query | 0506de838b91e907cafdefbad1fe00c44637299bf625f60a4e5c1e4fb803d5b6 |
| chunk_page_fallback_013 | 13 | fallback route to the exact PDF page if structured indexes do not resolve the query | 485af35542948ee0e2db0e57d574f5bde9537267e056e9c9332786183dcf67e8 |
| chunk_page_fallback_014 | 14 | fallback route to the exact PDF page if structured indexes do not resolve the query | 7cccfdd9c9135a324218240b7a353499457d76c2dc583a781e41afd2da92720a |
| chunk_page_fallback_015 | 15 | fallback route to the exact PDF page if structured indexes do not resolve the query | bf4a2e551c2083f1cf8c51de2b36b9e3092e7b8a6913cc8ac478ccfe1321ccb5 |
| chunk_page_fallback_016 | 16 | fallback route to the exact PDF page if structured indexes do not resolve the query | 2fd0afe1b195e35f5a73c4fdd34890c0eb6798486a796f7706daf2fb89843c0b |
| chunk_page_fallback_017 | 17 | fallback route to the exact PDF page if structured indexes do not resolve the query | 8a761310737a969254be3a0310c4e4fb192d784c956ac69a6efb95b765dd1577 |
| chunk_page_fallback_018 | 18 | fallback route to the exact PDF page if structured indexes do not resolve the query | 2c721dc3ccfeff5ef8303a60080546f8231824fd4de4f8c3f4c7a0bcf139f37a |
| chunk_page_fallback_019 | 19 | fallback route to the exact PDF page if structured indexes do not resolve the query | 92ffb4a1577f3ee2a043f2ee3bf11351d2f4e6622fefb2ba80a29e9c763a7d72 |
| chunk_page_fallback_020 | 20 | fallback route to the exact PDF page if structured indexes do not resolve the query | 321ac0b21f3875687ef686d7bc11b16542672a733783aa37fc29b6f7a206257f |
| chunk_page_fallback_021 | 21 | fallback route to the exact PDF page if structured indexes do not resolve the query | c81407125048c40686491d3708c76292a54435804556cebf31282ab0445ff4c1 |
| chunk_page_fallback_022 | 22 | fallback route to the exact PDF page if structured indexes do not resolve the query | 64d6c5dfd30499ed84b0858e4ef52e209adffaeeefc9e95d30390e1ea8cab341 |
| chunk_page_fallback_023 | 23 | fallback route to the exact PDF page if structured indexes do not resolve the query | be8de6acda935f5e73413f87e992405830bcf9ee7dcef81e6e21938ce3610f92 |
| chunk_page_fallback_024 | 24 | fallback route to the exact PDF page if structured indexes do not resolve the query | a93a175b6a87b06f59c6045e02c5b7c5c9286222eb68f1557245ca966b585ed8 |
| chunk_page_fallback_025 | 25 | fallback route to the exact PDF page if structured indexes do not resolve the query | f10e373e727fa9f712a0d2309aa390e55050a76909587760b384af70330779ab |
| chunk_page_fallback_026 | 26 | fallback route to the exact PDF page if structured indexes do not resolve the query | e2a4a39b7ac3a95a2b42c33f45ca6a7cc552ceb64732eba483844eff5b86461c |
| chunk_page_fallback_027 | 27 | fallback route to the exact PDF page if structured indexes do not resolve the query | e05d50008bfc110338f3d0485c0c3478d1724666c271a884aa80d1bc1999ca2f |
| chunk_page_fallback_028 | 28 | fallback route to the exact PDF page if structured indexes do not resolve the query | e66e4915926459141cfe46d43ebd3672aaad52e521452bcab29e071a414c8f68 |
| chunk_page_fallback_029 | 29 | fallback route to the exact PDF page if structured indexes do not resolve the query | 141b2aabfb97f5efffa043e72f2cba5aa08787c02aaf406fe0618f306914744a |
| chunk_page_fallback_030 | 30 | fallback route to the exact PDF page if structured indexes do not resolve the query | 2cf08ec4891889de4665d0f97292f34588df2b37ef77c3076bfb4ff4b95a7674 |
| chunk_page_fallback_031 | 31 | fallback route to the exact PDF page if structured indexes do not resolve the query | 2b1173663a03e1d0e70db30b708c90e64704d0416a57dbaa93b913ab3d257e2c |
| chunk_page_fallback_032 | 32 | fallback route to the exact PDF page if structured indexes do not resolve the query | bd8452fb196cbeb1cd9d488671f7771b4e250f802d21fe717d183e8a03674248 |
| chunk_page_fallback_033 | 33 | fallback route to the exact PDF page if structured indexes do not resolve the query | 5c3a9a9e448e69ff00dffc85fcc455ba7a3ebff006a46463038dec74fd05ff84 |
| chunk_page_fallback_034 | 34 | fallback route to the exact PDF page if structured indexes do not resolve the query | e221bc88d60181ce509be4a6f7cc2a04eae54d346cd9d8c1e426857d3b79ac46 |
| chunk_page_fallback_035 | 35 | fallback route to the exact PDF page if structured indexes do not resolve the query | 12a1549acdccd3873b44f30e286852c6e7113dc6d0e945d2a95654910171f78d |
| chunk_page_fallback_036 | 36 | fallback route to the exact PDF page if structured indexes do not resolve the query | 3c7a6cac951b9d1790d4446d289e285e0e7e03b86fa992db4c3043c41e222f46 |
| chunk_page_fallback_037 | 37 | fallback route to the exact PDF page if structured indexes do not resolve the query | 72a78b3b0ee2c15a0cf57b6039656f0f573f033946ab5ad062eb614ed618398e |
| chunk_page_fallback_038 | 38 | fallback route to the exact PDF page if structured indexes do not resolve the query | ebeba714f04021069b3c064eb989ca8780331bc71e0cdef0cca325bba5933640 |
| chunk_page_fallback_039 | 39 | fallback route to the exact PDF page if structured indexes do not resolve the query | 2ac3973dfa04ec364be21b59f78b8e71c0e1b81bf63f12d5be439db4184e0201 |
| chunk_page_fallback_040 | 40 | fallback route to the exact PDF page if structured indexes do not resolve the query | 72fa213f8cd45ee89fe091c64b6494c8d9e203a7a7e5ce3acd3b2b31bf6c9663 |
| chunk_page_fallback_041 | 41 | fallback route to the exact PDF page if structured indexes do not resolve the query | 29aa09982938c0ab4849327a0d9138361112d9b54231bb5513b2dcd4a4018ff6 |
| chunk_page_fallback_042 | 42 | fallback route to the exact PDF page if structured indexes do not resolve the query | 69f9935728c28ede34771d6085d7785d7a97eaf17d657dff257c178624f7ac7a |
| chunk_page_fallback_043 | 43 | fallback route to the exact PDF page if structured indexes do not resolve the query | d81c8794c17aa83dfb9046ee7c414d39008a4cb4792a157a9b250ebc1dac82e4 |
| chunk_page_fallback_044 | 44 | fallback route to the exact PDF page if structured indexes do not resolve the query | af9976bad493e84a760148893c5c21ad8547c923ddfd8d9d9639053e3c580024 |
| chunk_page_fallback_045 | 45 | fallback route to the exact PDF page if structured indexes do not resolve the query | 28d1b34cfc253707931b3be3eb2501e53f19498445098d7d6f3dfc9de2b9b27a |
| chunk_page_fallback_046 | 46 | fallback route to the exact PDF page if structured indexes do not resolve the query | bddcf1cd0aaf6f3432ed6d5cab10aac6672549a46ec44654065a77d08c040a24 |
| chunk_page_fallback_047 | 47 | fallback route to the exact PDF page if structured indexes do not resolve the query | 8678d371c1c56a1d0da68f4e1238ed39b193651291562e05e4b27da3b2c9740b |
| chunk_page_fallback_048 | 48 | fallback route to the exact PDF page if structured indexes do not resolve the query | e2f5b1cbc956dd3ff98aabe050c5f160c97c5c707808a195ce48b4f6b5509674 |
| chunk_page_fallback_049 | 49 | fallback route to the exact PDF page if structured indexes do not resolve the query | e03e414b9d8c849d5b9529457988a1b00a9dc920378c0285e5b18779befcd6bb |
| chunk_page_fallback_050 | 50 | fallback route to the exact PDF page if structured indexes do not resolve the query | 3e4b497ed6e8b59739af5d5f8a9a7caf7214626da26fdf62c35939f713c1a139 |
| chunk_page_fallback_051 | 51 | fallback route to the exact PDF page if structured indexes do not resolve the query | 923a0fd6494af9be2ce6567af2a9f76255733847c849f83fbdabf1e93eec2d48 |
| chunk_page_fallback_052 | 52 | fallback route to the exact PDF page if structured indexes do not resolve the query | 1290051aaf2633c8bb7f89d1e32b73e1b7673a2039977c6b6b314c4edeb21cbf |
| chunk_page_fallback_053 | 53 | fallback route to the exact PDF page if structured indexes do not resolve the query | 8f5d509101cc7cb2ef9a26a5a968273811cd51057edf92012319874db4f1914a |
| chunk_page_fallback_054 | 54 | fallback route to the exact PDF page if structured indexes do not resolve the query | 6e1d77d33ec06435295ea251ff052e5f2490cb5745cf1312ea2515216f4698e4 |
| chunk_page_fallback_055 | 55 | fallback route to the exact PDF page if structured indexes do not resolve the query | 1e7e7a13f509f7514f274680889707aa4cdd8e0d9a3f60504ccb67d9768e8dfd |
| chunk_page_fallback_056 | 56 | fallback route to the exact PDF page if structured indexes do not resolve the query | 6f6c19803b77a3fc27928c30bb608870c0e69141353b715ba0e0bfd65d2201f8 |
| chunk_page_fallback_057 | 57 | fallback route to the exact PDF page if structured indexes do not resolve the query | 51d1142ad629c9da15871eefd661351867f85ae0c31fc3bc309abbbf0786f650 |
| chunk_page_fallback_058 | 58 | fallback route to the exact PDF page if structured indexes do not resolve the query | fbd02cb74c00c8798849c03905c8507887dbcf679bfbe18ec30175573ae32ecf |
| chunk_page_fallback_059 | 59 | fallback route to the exact PDF page if structured indexes do not resolve the query | f8392ae0c4768b467e37fc769a0f09cf0ffd6676ee4833257cdfbf745a98ead4 |
| chunk_page_fallback_060 | 60 | fallback route to the exact PDF page if structured indexes do not resolve the query | b1e6567db60e9fc32d53dc41879135dc98cad6a6f4ec1125a00a57803c1f392a |
| chunk_page_fallback_061 | 61 | fallback route to the exact PDF page if structured indexes do not resolve the query | bcdf0b5f721f0d5170e5952642cbe51516167c849855ef3d4d55c4d29b6c7f64 |
| chunk_page_fallback_062 | 62 | fallback route to the exact PDF page if structured indexes do not resolve the query | 9bf224399d143b8c6ae2961a1937226e0fdbb4c783b5407171ccf59f5d017a1f |
| chunk_page_fallback_063 | 63 | fallback route to the exact PDF page if structured indexes do not resolve the query | e1347b2a46a808c9702e329734e4b60de611c785f21059b581c13cfe96c2ecef |

## 14. Validation

| Check | Result |
| --- | --- |
| all_pages_indexed | True |
| all_pages_have_fallback_chunk | True |
| document_regions_cover_all_pages | True |
| sections_cover_all_pages | True |
| errata_detail_pages_covered | True |
| expected_errata_item_count | 26 |
| actual_errata_item_count | 26 |
| category_counts | {'Category A': 1, 'Category A (rare)': 0, 'Category B': 6, 'Category B (rare)': 1, 'Category C': 18} |
| complete_page_coverage | True |
| complete_retrieval_coverage | True |

## 15. Notes

- This manifest intentionally does not copy the full PDF body. It provides routing metadata, chunk IDs, page ranges and hashes.
- Errata item page ranges are intentionally overlapping where source content transitions on the same page.
- For status decisions, use both the errata summary table route and the detailed errata item route.
- The uploaded source PDF page 2 notes that a later issue might exist at Arm documentation path SDEN-1068427; the official URL is preserved in the Source Document section.