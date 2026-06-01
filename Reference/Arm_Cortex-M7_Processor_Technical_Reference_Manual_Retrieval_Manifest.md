# ARM Cortex-M7 Processor Technical Reference Manual - Engineering Retrieval Manifest

> Purpose: routing map for ChatGPT / RAG / Agent / engineering QA over the uploaded source PDF. The manifest stores page ranges, indexes, hashes, chunk IDs and retrieval keys; it does not replace the source PDF text.

## 1. Source Document

| Field | Value |
| --- | --- |
| doc_id | ARM_CORTEX_M7_TRM_DDI0489B_R0P2 |
| file_name | Arm_Cortex-M7_Processor_Technical_Reference_Manual.pdf |
| title | ARM Cortex-M7 Processor Technical Reference Manual |
| document_number | ARM DDI 0489B |
| issue | B |
| processor_revision | r0p2 |
| release_id | ID120914 |
| release_date | 05 December 2014 |
| confidentiality | Non-Confidential |
| product_status | Final / developed product |
| page_count | 145 |
| file_size_bytes | 1038821 |
| file_sha256 | 50b1c3e84dd1b75c7f40d528c5fd44927579788ae9f46a0b06b564718f43cb46 |
| official_documentation_url | https://developer.arm.com/documentation/ddi0489/b/ |
| manifest_json_sha256_excluding_self_field | 49efe55f880f69e34a047c8580ffb1d811072ad8c9724af7f752756eba9e0c8d |
| delivered_manifest_json_sha256 | d5e10b66cc2fd861a08b4eda935aa14064664a90d8800a09a748fab18079401a |

## 2. Coverage Summary

| Metric | Value |
| --- | --- |
| coverage_level | document-region/outline-section/page/table/figure/register/interface/implementation-option/topic/chunk-routing |
| complete_page_coverage | True |
| complete_retrieval_coverage | True |
| page_count | 145 |
| document_region_count | 18 |
| outline_entry_count | 174 |
| chapter_or_appendix_count | 14 |
| section_count | 157 |
| figure_count | 20 |
| table_count | 75 |
| register_route_count | 228 |
| implementation_option_count | 19 |
| interface_route_count | 9 |
| topic_route_count | 22 |
| page_index_count | 145 |
| page_fallback_chunk_count | 145 |
| chunk_count | 710 |
| pages_with_raster_images | 0 |
| pages_with_indexed_figures | 18 |
| pages_with_indexed_tables | 65 |
| missing_pages_from_page_index | [] |
| missing_pages_from_page_fallback_chunks | [] |
| pages_without_region_route | [] |
| pages_without_outline_route | [] |
| pages_without_nonfallback_route | [] |
| range_model | overlapping page ranges allowed; each page can map to multiple outline sections/tables/figures/registers/topics |

## 3. Retrieval Policy

1. Processor implementation/integration questions route to this TRM first, then cross-check the Armv7-M Architecture Reference Manual for architectural semantics.
2. User-level programming questions should cross-check the Cortex-M7 Devices Generic User Guide when usage examples or CMSIS-level APIs are needed.
3. Register questions route to register_index first, then retrieve the related table span and outline section page_range.
4. Memory interface questions must retrieve the complete AXIM/AHBP/AHBS/TCM section span and any referenced transaction tables.
5. Table and figure questions must retrieve the full table_span or figure_span page_range, including continuation pages.
6. Every page has a page_fallback chunk so unanswered or cross-boundary queries can always fall back to the original PDF page.

## 4. Document Region Index

| id | region | page_range | retrieval_use | chunk_id |
| --- | --- | --- | --- | --- |
| region_cover | Cover / Document Identity | 1 | title, document number, revision, release ID | chunk_region_region_cover |
| region_release_information | Release Information / Legal / Change History | 2 | issue history, confidentiality, product status | chunk_region_region_release_information |
| region_contents | Contents | 3-4 | table of contents and chapter routing | chunk_region_region_contents |
| region_preface | Preface | 5-10 | scope, audience, conventions, additional reading, feedback | chunk_region_region_preface |
| region_chapter_1 | Chapter 1 Introduction | 11-25 | processor overview, features, interfaces, configuration options, design process | chunk_region_region_chapter_1 |
| region_chapter_2 | Chapter 2 Programmers Model | 26-34 | programmers model, execution modes, instruction summary, memory map, exceptions | chunk_region_region_chapter_2 |
| region_chapter_3 | Chapter 3 System Control | 35-54 | system control register summary and register descriptions | chunk_region_region_chapter_3 |
| region_chapter_4 | Chapter 4 Initialization | 55-60 | TCM, cache and FPU initialization flow | chunk_region_region_chapter_4 |
| region_chapter_5 | Chapter 5 Memory System | 61-98 | memory system, fault handling, AXIM/AHBP/AHBS/TCM interfaces, L1 caches | chunk_region_region_chapter_5 |
| region_chapter_6 | Chapter 6 Memory Protection Unit | 99-102 | MPU description and MPU register routing | chunk_region_region_chapter_6 |
| region_chapter_7 | Chapter 7 Nested Vectored Interrupt Controller | 103-107 | NVIC functional description and ICTR | chunk_region_region_chapter_7 |
| region_chapter_8 | Chapter 8 Floating Point Unit | 108-112 | FPU functional description and floating-point system registers | chunk_region_region_chapter_8 |
| region_chapter_9 | Chapter 9 Debug | 113-121 | debug, AHBD, CoreSight discovery, ROM tables, FPB | chunk_region_region_chapter_9 |
| region_chapter_10 | Chapter 10 Cross Trigger Interface | 122-127 | CTI triggers and register summary | chunk_region_region_chapter_10 |
| region_chapter_11 | Chapter 11 Data Watchpoint and Trace Unit | 128-132 | DWT functional description and registers | chunk_region_region_chapter_11 |
| region_chapter_12 | Chapter 12 Instrumentation Trace Macrocell Unit | 133-137 | ITM functional description and registers | chunk_region_region_chapter_12 |
| region_chapter_13 | Chapter 13 Fault detection and handling | 138-143 | cache RAM protection, ECC behavior, logic protection | chunk_region_region_chapter_13 |
| region_appendix_a | Appendix A Revisions | 144-145 | technical changes between issues A and B | chunk_region_region_appendix_a |

## 5. Outline / Section Index

| level | section | title | page_range | tags | chunk_id |
| --- | --- | --- | --- | --- | --- |
| 1 |  | ARM Cortex-M7 Processor Technical Reference Manual | 1-2 | general | chunk_outline_ARM_Cortex_M7_Processor_Technical_Reference_Manual |
| 1 |  | Contents | 3-4 | general | chunk_outline_Contents |
| 1 |  | Preface | 5-10 | general | chunk_outline_Preface |
| 2 |  | About this book | 6-9 | general | chunk_outline_About_this_book |
| 3 |  | Product revision status | 6 | revision | chunk_outline_Product_revision_status |
| 3 |  | Intended audience | 6 | general | chunk_outline_Intended_audience |
| 3 |  | Using this book | 6 | general | chunk_outline_Using_this_book |
| 3 |  | Glossary | 7 | general | chunk_outline_Glossary |
| 3 |  | Conventions | 7-8 | general | chunk_outline_Conventions |
| 3 |  | Additional reading | 9 | general | chunk_outline_Additional_reading |
| 2 |  | Feedback | 10 | general | chunk_outline_Feedback |
| 3 |  | Feedback on this product | 10 | general | chunk_outline_Feedback_on_this_product |
| 3 |  | Feedback on content | 10 | general | chunk_outline_Feedback_on_content |
| 1 | 1 | Introduction | 11-25 | overview, cti | chunk_outline_outline_1 |
| 2 | 1.1 | About the Cortex-M7 processor | 12-15 | general | chunk_outline_outline_1_1 |
| 3 | 1.1.1 | Features | 12 | features | chunk_outline_outline_1_1_1 |
| 3 | 1.1.2 | Interfaces | 13 | interface | chunk_outline_outline_1_1_2 |
| 3 | 1.1.3 | Configuration options | 14-15 | configuration | chunk_outline_outline_1_1_3 |
| 2 | 1.2 | Component blocks | 16-19 | component | chunk_outline_outline_1_2 |
| 3 | 1.2.1 | Data Processing Unit | 17 | general | chunk_outline_outline_1_2_1 |
| 3 | 1.2.2 | Prefetch Unit | 17 | general | chunk_outline_outline_1_2_2 |
| 3 | 1.2.3 | Load Store Unit | 17 | general | chunk_outline_outline_1_2_3 |
| 3 | 1.2.4 | Floating Point Unit | 18 | fpu | chunk_outline_outline_1_2_4 |
| 3 | 1.2.5 | Nested Vectored Interrupt Controller | 18 | interrupt | chunk_outline_outline_1_2_5 |
| 3 | 1.2.6 | Wake-up Interrupt Controller | 18 | interrupt, power | chunk_outline_outline_1_2_6 |
| 3 | 1.2.7 | Memory System | 18 | memory_system | chunk_outline_outline_1_2_7 |
| 3 | 1.2.8 | Memory Protection Unit | 19 | protection, cti | chunk_outline_outline_1_2_8 |
| 3 | 1.2.9 | Cortex-M7 Processor and PPB ROM tables | 19 | rom_table | chunk_outline_outline_1_2_9 |
| 3 | 1.2.10 | Cross Trigger Interface Unit | 19 | interface, cti | chunk_outline_outline_1_2_10 |
| 3 | 1.2.11 | ETM | 19 | etm | chunk_outline_outline_1_2_11 |
| 3 | 1.2.12 | Debug and trace components | 19 | component, debug, trace | chunk_outline_outline_1_2_12 |
| 2 | 1.3 | Interfaces | 20-21 | interface | chunk_outline_outline_1_3 |
| 3 | 1.3.1 | AHBP interface | 20 | interface, ahb, ahbp | chunk_outline_outline_1_3_1 |
| 3 | 1.3.2 | AHBS interface | 20 | interface, ahb, ahbs | chunk_outline_outline_1_3_2 |
| 3 | 1.3.3 | AHBD interface | 20 | interface, ahb, ahbd | chunk_outline_outline_1_3_3 |
| 3 | 1.3.4 | External Private Peripheral Bus | 20 | general | chunk_outline_outline_1_3_4 |
| 3 | 1.3.5 | ATB interfaces | 20 | interface | chunk_outline_outline_1_3_5 |
| 3 | 1.3.6 | TCM interface | 20 | interface, tcm | chunk_outline_outline_1_3_6 |
| 3 | 1.3.7 | Cross Trigger interface | 21 | interface, cti | chunk_outline_outline_1_3_7 |
| 3 | 1.3.8 | MBIST interface | 21 | interface, mbist | chunk_outline_outline_1_3_8 |
| 3 | 1.3.9 | AXIM interface | 21 | interface, axi | chunk_outline_outline_1_3_9 |
| 2 | 1.4 | Supported standards | 22 | standard | chunk_outline_outline_1_4 |
| 3 | 1.4.1 | ARM architecture | 22 | general | chunk_outline_outline_1_4_1 |
| 3 | 1.4.2 | Bus architecture | 22 | general | chunk_outline_outline_1_4_2 |
| 3 | 1.4.3 | Debug | 22 | debug | chunk_outline_outline_1_4_3 |
| 3 | 1.4.4 | Embedded Trace Macrocell | 22 | trace | chunk_outline_outline_1_4_4 |
| 3 | 1.4.5 | Floating Point Unit | 22 | fpu | chunk_outline_outline_1_4_5 |
| 2 | 1.5 | Design process | 23 | design_flow | chunk_outline_outline_1_5 |
| 2 | 1.6 | Documentation | 24 | documentation | chunk_outline_outline_1_6 |
| 2 | 1.7 | Product revisions | 25 | revision | chunk_outline_outline_1_7 |
| 1 | 2 | Programmers Model | 26-34 | programmers_model, execution_mode | chunk_outline_outline_2 |
| 2 | 2.1 | About the programmers model | 27 | programmers_model, execution_mode | chunk_outline_outline_2_1 |
| 2 | 2.2 | Modes of operation and execution | 28 | execution_mode | chunk_outline_outline_2_2 |
| 3 | 2.2.1 | Operating modes | 28 | execution_mode | chunk_outline_outline_2_2_1 |
| 3 | 2.2.2 | Operating states | 28 | general | chunk_outline_outline_2_2_2 |
| 3 | 2.2.3 | Privileged access and unprivileged User access | 28 | general | chunk_outline_outline_2_2_3 |
| 2 | 2.3 | Instruction set summary | 29 | instruction, cti | chunk_outline_outline_2_3 |
| 3 | 2.3.1 | Binary compatibility with other Cortex processors | 29 | general | chunk_outline_outline_2_3_1 |
| 2 | 2.4 | System address map | 30-31 | address_map | chunk_outline_outline_2_4 |
| 3 | 2.4.1 | Private peripheral bus | 31 | general | chunk_outline_outline_2_4_1 |
| 3 | 2.4.2 | Unaligned accesses that cross regions | 31 | general | chunk_outline_outline_2_4_2 |
| 2 | 2.5 | Exclusive monitor | 32 | exclusive_monitor | chunk_outline_outline_2_5 |
| 2 | 2.6 | Processor core registers | 33 | register | chunk_outline_outline_2_6 |
| 2 | 2.7 | Exceptions | 34 | exception | chunk_outline_outline_2_7 |
| 3 | 2.7.1 | Exception handling | 34 | exception | chunk_outline_outline_2_7_1 |
| 1 | 3 | System Control | 35-54 | system_control | chunk_outline_outline_3 |
| 2 | 3.1 | About system control | 36 | system_control | chunk_outline_outline_3_1 |
| 2 | 3.2 | Register summary | 37-39 | register | chunk_outline_outline_3_2 |
| 2 | 3.3 | Register descriptions | 40-54 | register | chunk_outline_outline_3_3 |
| 3 | 3.3.1 | Auxiliary Control Register | 40-41 | register | chunk_outline_outline_3_3_1 |
| 3 | 3.3.2 | CPUID Base Register | 42 | register | chunk_outline_outline_3_3_2 |
| 3 | 3.3.3 | Cache Level ID Register | 43 | register, cache | chunk_outline_outline_3_3_3 |
| 3 | 3.3.4 | Cache Size ID Register | 44 | register, cache | chunk_outline_outline_3_3_4 |
| 3 | 3.3.5 | Cache Size Selection Register | 45 | register, cache, cti | chunk_outline_outline_3_3_5 |
| 3 | 3.3.6 | Instruction and Data Tightly-Coupled Memory Control Registers | 46 | instruction, register, cti | chunk_outline_outline_3_3_6 |
| 3 | 3.3.7 | AHBP Control Register | 47 | register, ahb, ahbp | chunk_outline_outline_3_3_7 |
| 3 | 3.3.8 | L1 Cache Control Register | 48 | register, cache | chunk_outline_outline_3_3_8 |
| 3 | 3.3.9 | Auxiliary Bus Fault Status Register | 49 | register, fault | chunk_outline_outline_3_3_9 |
| 3 | 3.3.10 | Instruction Error bank Register 0-1 | 50 | instruction, register, cti | chunk_outline_outline_3_3_10 |
| 3 | 3.3.11 | Data Error bank Register 0-1 | 51-52 | register | chunk_outline_outline_3_3_11 |
| 3 | 3.3.12 | AHB Slave Control Register | 53-54 | register, ahb | chunk_outline_outline_3_3_12 |
| 1 | 4 | Initialization | 55-60 | initialization | chunk_outline_outline_4 |
| 2 | 4.1 | About Initialization | 56-60 | initialization | chunk_outline_outline_4_1 |
| 3 | 4.1.1 | Initializing the MPU | 56 | mpu | chunk_outline_outline_4_1_1 |
| 3 | 4.1.2 | Initializing the FPU | 56 | fpu | chunk_outline_outline_4_1_2 |
| 3 | 4.1.3 | Initializing and enabling the L1 cache | 57 | cache | chunk_outline_outline_4_1_3 |
| 3 | 4.1.4 | Disabling cache error checking and correction | 58 | cache, cti | chunk_outline_outline_4_1_4 |
| 3 | 4.1.5 | Enabling the TCM | 58 | tcm | chunk_outline_outline_4_1_5 |
| 3 | 4.1.6 | Preloading TCM | 59 | tcm | chunk_outline_outline_4_1_6 |
| 3 | 4.1.7 | Enabling the TCM retry and read-modify-write | 59 | tcm | chunk_outline_outline_4_1_7 |
| 3 | 4.1.8 | Enabling the AHBP interface | 60 | interface, ahb, ahbp | chunk_outline_outline_4_1_8 |
| 1 | 5 | Memory System | 61-98 | memory_system | chunk_outline_outline_5 |
| 2 | 5.1 | About the memory system | 62 | memory_system | chunk_outline_outline_5_1 |
| 2 | 5.2 | Fault handling | 63-64 | fault | chunk_outline_outline_5_2 |
| 3 | 5.2.1 | Faults | 63 | fault | chunk_outline_outline_5_2_1 |
| 3 | 5.2.2 | Usage models | 64 | execution_mode | chunk_outline_outline_5_2_2 |
| 2 | 5.3 | Memory types and memory system behavior | 65 | memory_system | chunk_outline_outline_5_3 |
| 2 | 5.4 | AXIM interface | 66-81 | interface, axi | chunk_outline_outline_5_4 |
| 3 | 5.4.1 | AXI attributes and transactions | 66-68 | axi, cti | chunk_outline_outline_5_4_1 |
| 3 | 5.4.2 | Identifiers for AXIM interface accesses | 69 | interface, axi | chunk_outline_outline_5_4_2 |
| 3 | 5.4.3 | AXI privilege information | 69 | axi | chunk_outline_outline_5_4_3 |
| 3 | 5.4.4 | Write response | 69 | general | chunk_outline_outline_5_4_4 |
| 3 | 5.4.5 | AXI extensions | 70 | axi | chunk_outline_outline_5_4_5 |
| 3 | 5.4.6 | Memory system implications for AXI accesses | 70 | memory_system, axi | chunk_outline_outline_5_4_6 |
| 3 | 5.4.7 | AXIM interface transfers | 71-81 | interface, axi | chunk_outline_outline_5_4_7 |
| 2 | 5.5 | AHB peripheral interface | 82-89 | interface, ahb | chunk_outline_outline_5_5 |
| 3 | 5.5.1 | AHBP interface transfers | 82-87 | interface, ahb, ahbp | chunk_outline_outline_5_5_1 |
| 3 | 5.5.2 | AHBP semaphores | 88-89 | ahb, ahbp | chunk_outline_outline_5_5_2 |
| 2 | 5.6 | AHB slave interface | 90-92 | interface, ahb | chunk_outline_outline_5_6 |
| 3 | 5.6.1 | Restrictions on AHBS transactions | 90 | ahb, ahbs, cti | chunk_outline_outline_5_6_1 |
| 3 | 5.6.2 | AHBS interface arbitration | 91-92 | interface, ahb, ahbs | chunk_outline_outline_5_6_2 |
| 2 | 5.7 | TCM interfaces | 93-94 | interface, tcm | chunk_outline_outline_5_7 |
| 3 | 5.7.1 | TCM attributes and permissions | 93 | tcm | chunk_outline_outline_5_7_1 |
| 3 | 5.7.2 | ITCM and D0TCM and D1TCM configuration | 93 | configuration, tcm | chunk_outline_outline_5_7_2 |
| 3 | 5.7.3 | TCM arbitration | 94 | tcm | chunk_outline_outline_5_7_3 |
| 3 | 5.7.4 | TCM interface protocol | 94 | interface, tcm | chunk_outline_outline_5_7_4 |
| 2 | 5.8 | L1 caches | 95-98 | cache | chunk_outline_outline_5_8 |
| 3 | 5.8.1 | Dynamic read allocate mode | 96 | execution_mode | chunk_outline_outline_5_8_1 |
| 3 | 5.8.2 | Store buffer | 96 | general | chunk_outline_outline_5_8_2 |
| 3 | 5.8.3 | Cache maintenance operations | 97 | cache | chunk_outline_outline_5_8_3 |
| 3 | 5.8.4 | Cache interaction with memory system | 97-98 | memory_system, cache, cti | chunk_outline_outline_5_8_4 |
| 1 | 6 | Memory Protection Unit | 99-102 | protection, cti | chunk_outline_outline_6 |
| 2 | 6.1 | About the MPU | 100 | mpu | chunk_outline_outline_6_1 |
| 2 | 6.2 | MPU functional description | 101 | mpu, cti | chunk_outline_outline_6_2 |
| 2 | 6.3 | MPU programmers model | 102 | programmers_model, execution_mode, mpu | chunk_outline_outline_6_3 |
| 1 | 7 | Nested Vectored Interrupt Controller | 103-107 | interrupt | chunk_outline_outline_7 |
| 2 | 7.1 | About the NVIC | 104 | nvic | chunk_outline_outline_7_1 |
| 2 | 7.2 | NVIC functional description | 105 | nvic, cti | chunk_outline_outline_7_2 |
| 3 | 7.2.1 | Low power modes | 105 | execution_mode, power | chunk_outline_outline_7_2_1 |
| 3 | 7.2.2 | Level versus pulse interrupts | 105 | interrupt | chunk_outline_outline_7_2_2 |
| 2 | 7.3 | NVIC programmers model | 106-107 | programmers_model, execution_mode, nvic | chunk_outline_outline_7_3 |
| 3 | 7.3.1 | Interrupt Controller Type Register | 106-107 | interrupt, register | chunk_outline_outline_7_3_1 |
| 1 | 8 | Floating Point Unit | 108-112 | fpu | chunk_outline_outline_8 |
| 2 | 8.1 | About the FPU | 109 | fpu | chunk_outline_outline_8_1 |
| 2 | 8.2 | FPU functional description | 110-111 | fpu, cti | chunk_outline_outline_8_2 |
| 3 | 8.2.1 | Modes of operation | 110 | execution_mode | chunk_outline_outline_8_2_1 |
| 3 | 8.2.2 | Compliance with the IEEE 754 standard | 111 | standard | chunk_outline_outline_8_2_2 |
| 3 | 8.2.3 | Exceptions | 111 | exception | chunk_outline_outline_8_2_3 |
| 2 | 8.3 | FPU programmers model | 112 | programmers_model, execution_mode, fpu | chunk_outline_outline_8_3 |
| 1 | 9 | Debug | 113-121 | debug | chunk_outline_outline_9 |
| 2 | 9.1 | About debug | 114-118 | debug | chunk_outline_outline_9_1 |
| 3 | 9.1.1 | Cortex-M7 Processor ROM table identification and entries | 115 | rom_table | chunk_outline_outline_9_1_1 |
| 3 | 9.1.2 | Cortex-M7 PPB ROM table identification and entries | 116 | rom_table | chunk_outline_outline_9_1_2 |
| 3 | 9.1.3 | System Control Space | 117 | system_control | chunk_outline_outline_9_1_3 |
| 3 | 9.1.4 | Debug register summary | 118 | register, debug | chunk_outline_outline_9_1_4 |
| 2 | 9.2 | About the AHBD interface | 119 | interface, ahb, ahbd | chunk_outline_outline_9_2 |
| 2 | 9.3 | About the FPB | 120-121 | fpb | chunk_outline_outline_9_3 |
| 3 | 9.3.1 | FPB functional description | 120 | fpb, cti | chunk_outline_outline_9_3_1 |
| 3 | 9.3.2 | FPB programmers model | 120-121 | programmers_model, execution_mode, fpb | chunk_outline_outline_9_3_2 |
| 1 | 10 | Cross Trigger Interface | 122-127 | interface, cti | chunk_outline_outline_10 |
| 2 | 10.1 | About the CTI | 123 | cti | chunk_outline_outline_10_1 |
| 2 | 10.2 | Cortex-M7 CTI functional description | 124-125 | cti | chunk_outline_outline_10_2 |
| 2 | 10.3 | CTI programmers model | 126-127 | programmers_model, execution_mode, cti | chunk_outline_outline_10_3 |
| 1 | 11 | Data Watchpoint and Trace Unit | 128-132 | dwt, trace | chunk_outline_outline_11 |
| 2 | 11.1 | About the DWT | 129 | dwt | chunk_outline_outline_11_1 |
| 2 | 11.2 | DWT functional description | 130 | cti, dwt | chunk_outline_outline_11_2 |
| 2 | 11.3 | DWT programmers model | 131-132 | programmers_model, execution_mode, dwt | chunk_outline_outline_11_3 |
| 1 | 12 | Instrumentation Trace Macrocell Unit | 133-137 | trace | chunk_outline_outline_12 |
| 2 | 12.1 | About the ITM | 134 | itm | chunk_outline_outline_12_1 |
| 2 | 12.2 | ITM functional description | 135 | cti, itm | chunk_outline_outline_12_2 |
| 2 | 12.3 | ITM programmers model | 136-137 | programmers_model, execution_mode, itm | chunk_outline_outline_12_3 |
| 3 | 12.3.1 | ITM Trace Privilege Register | 137 | register, itm, trace | chunk_outline_outline_12_3_1 |
| 1 | 13 | Fault detection and handling | 138-143 | fault, cti, fault_detection | chunk_outline_outline_13 |
| 2 | 13.1 | About fault detection and handling | 139 | fault, cti, fault_detection | chunk_outline_outline_13_1 |
| 3 | 13.1.1 | RAM and logic protection | 139 | protection, cti, logic_protection | chunk_outline_outline_13_1_1 |
| 3 | 13.1.2 | Analysis of errors | 139 | general | chunk_outline_outline_13_1_2 |
| 2 | 13.2 | Cache RAM protection | 140-142 | cache, protection, cti, ram_protection | chunk_outline_outline_13_2 |
| 3 | 13.2.1 | Protection method | 140 | protection, cti | chunk_outline_outline_13_2_1 |
| 3 | 13.2.2 | RAM protection summary | 141 | protection, cti, ram_protection | chunk_outline_outline_13_2_2 |
| 3 | 13.2.3 | ECC codes | 141 | ecc | chunk_outline_outline_13_2_3 |
| 3 | 13.2.4 | RAM configuration | 142 | configuration | chunk_outline_outline_13_2_4 |
| 3 | 13.2.5 | Performance impact | 142 | general | chunk_outline_outline_13_2_5 |
| 2 | 13.3 | Logic protection | 143 | protection, cti, logic_protection | chunk_outline_outline_13_3 |
| 1 | A | Revisions | 144-145 | revision | chunk_outline_A |

## 6. Figure Index

| figure | title | page_range | tags | chunk_id |
| --- | --- | --- | --- | --- |
| Figure 1-1 | Example Cortex-M7 system | 12 | general | chunk_figure_Figure_1_1 |
| Figure 1-2 | Cortex-M7 processor interfaces | 13 | interface | chunk_figure_Figure_1_2 |
| Figure 1-3 | Cortex-M7 functional diagram | 16 | cti | chunk_figure_Figure_1_3 |
| Figure 2-1 | System address map | 30 | address_map | chunk_figure_Figure_2_1 |
| Figure 3-1 | ACTLR bit assignments | 40 | general | chunk_figure_Figure_3_1 |
| Figure 3-2 | CPUID bit assignments | 42 | general | chunk_figure_Figure_3_2 |
| Figure 3-3 | CLIDR bit assignments | 43 | general | chunk_figure_Figure_3_3 |
| Figure 3-4 | CCSIDR bit assignments | 44 | general | chunk_figure_Figure_3_4 |
| Figure 3-5 | CSSELR bit assignments | 46 | general | chunk_figure_Figure_3_5 |
| Figure 3-6 | CM7_ITCMCR and CM7_DTCMCR bit assignments | 46 | tcm | chunk_figure_Figure_3_6 |
| Figure 3-7 | CM7_AHBPCR bit assignments | 48 | ahb, ahbp | chunk_figure_Figure_3_7 |
| Figure 3-8 | CM7_CACR bit assignments | 48 | general | chunk_figure_Figure_3_8 |
| Figure 3-9 | CM7_ABFSR bit assignments | 50 | general | chunk_figure_Figure_3_9 |
| Figure 3-10 | IEBR0-1 bit assignments | 51 | general | chunk_figure_Figure_3_10 |
| Figure 3-11 | DEBR0-1 | 52 | general | chunk_figure_Figure_3_11 |
| Figure 3-12 | CM7_AHBSCR bit assignments | 53 | ahb, ahbs | chunk_figure_Figure_3_12 |
| Figure 7-1 | ICTR bit assignments | 106 | general | chunk_figure_Figure_7_1 |
| Figure 9-1 | CoreSight discovery | 114 | coresight | chunk_figure_Figure_9_1 |
| Figure 10-1 | Debug system components | 124 | component, debug | chunk_figure_Figure_10_1 |
| Figure 12-1 | ITM_TPR bit assignments | 137 | itm | chunk_figure_Figure_12_1 |

## 7. Table Index

| table | title | page_range | tags | chunk_id |
| --- | --- | --- | --- | --- |
| Table 1-1 | Implementation options | 14-15 | configuration | chunk_table_Table_1_1 |
| Table 2-1 | Memory regions | 30-31 | general | chunk_table_Table_2_1 |
| Table 3-1 | System control registers | 37-39 | register, system_control | chunk_table_Table_3_1 |
| Table 3-2 | SYST_CALIB inputs | 39 | general | chunk_table_Table_3_2 |
| Table 3-3 | ACTLR bit assignments | 41-42 | general | chunk_table_Table_3_3 |
| Table 3-4 | CPUID bit assignments | 42 | general | chunk_table_Table_3_4 |
| Table 3-5 | CLIDR bit assignments | 43 | general | chunk_table_Table_3_5 |
| Table 3-6 | CCSIDR bit assignments | 44-45 | general | chunk_table_Table_3_6 |
| Table 3-7 | CCSIDR encodings | 45 | general | chunk_table_Table_3_7 |
| Table 3-8 | CSSELR bit assignments | 46 | general | chunk_table_Table_3_8 |
| Table 3-9 | CM7_ITCMCR and CM7_DTCMCR bit assignments | 47 | tcm | chunk_table_Table_3_9 |
| Table 3-10 | CM7_AHBPCR bit assignments | 48 | ahb, ahbp | chunk_table_Table_3_10 |
| Table 3-11 | CM7_CACR bit assignments | 49 | general | chunk_table_Table_3_11 |
| Table 3-12 | CM7_ABFSR bit assignments | 50 | general | chunk_table_Table_3_12 |
| Table 3-13 | IEBR0-1 bit assignments | 51 | general | chunk_table_Table_3_13 |
| Table 3-14 | DEBR0-1 bit assignments | 52 | general | chunk_table_Table_3_14 |
| Table 3-15 | CM7_AHBSCR bit assignments | 54 | ahb, ahbs | chunk_table_Table_3_15 |
| Table 5-1 | Types of faults | 64 | fault | chunk_table_Table_5_1 |
| Table 5-2 | Memory types and associated behavior | 65 | general | chunk_table_Table_5_2 |
| Table 5-3 | High performance AXIM attributes and transactions | 66-67 | axi, cti | chunk_table_Table_5_3 |
| Table 5-4 | Area optimized AXIM attributes and transactions | 68 | axi, cti | chunk_table_Table_5_4 |
| Table 5-5 | Cortex-M7 mode and APROT values | 69 | execution_mode | chunk_table_Table_5_5 |
| Table 5-6 | LDRB from Strongly-ordered or Device | 72-73 | general | chunk_table_Table_5_6 |
| Table 5-7 | LDRH from Strongly-ordered or Device memory | 73 | general | chunk_table_Table_5_7 |
| Table 5-8 | LDR or LDM1 from Strongly-ordered or Device memory | 73 | general | chunk_table_Table_5_8 |
| Table 5-9 | LDM2, Strongly-ordered or Device memory | 74 | general | chunk_table_Table_5_9 |
| Table 5-10 | STRB to Strongly-ordered or Device memory | 74 | general | chunk_table_Table_5_10 |
| Table 5-11 | STRH to Strongly-ordered or Device memory | 75 | general | chunk_table_Table_5_11 |
| Table 5-12 | STR or STM1 to Strongly-ordered or Device memory | 75 | general | chunk_table_Table_5_12 |
| Table 5-13 | STM5 to Strongly-ordered or Device memory to word 0 or 1 | 75-76 | general | chunk_table_Table_5_13 |
| Table 5-14 | Linefill behavior on the AXI interface | 77 | interface, axi | chunk_table_Table_5_14 |
| Table 5-15 | Cache line write-back | 77 | cache | chunk_table_Table_5_15 |
| Table 5-16 | STRH to Cacheable write-through or Non-cacheable Normal memory | 78 | cache | chunk_table_Table_5_16 |
| Table 5-17 | STR to Cacheable write-through or Non-cacheable Normal memory | 78 | cache | chunk_table_Table_5_17 |
| Table 5-18 | AXI transaction splitting, all six words in same cache line | 79 | axi, cache, cti | chunk_table_Table_5_18 |
| Table 5-19 | AXI transaction splitting, data in two cache lines | 79 | axi, cache, cti | chunk_table_Table_5_19 |
| Table 5-20 | Non-cacheable LDR or LDM1 crossing a cache line boundary | 79 | cache | chunk_table_Table_5_20 |
| Table 5-21 | Non-cacheable STRH crossing a cache line boundary | 79 | cache | chunk_table_Table_5_21 |
| Table 5-22 | AXI transactions for Strongly-ordered or Device type memory | 80 | axi, cti | chunk_table_Table_5_22 |
| Table 5-23 | AXI transactions for Non-cacheable Normal or Write-Through Cacheable | 80 | axi, cache, cti | chunk_table_Table_5_23 |
| Table 5-24 | LDRB transfers | 83 | general | chunk_table_Table_5_24 |
| Table 5-25 | LDRH transfers | 83 | general | chunk_table_Table_5_25 |
| Table 5-26 | LDR or LDM of one register | 83 | register | chunk_table_Table_5_26 |
| Table 5-27 | LDM that transfers five registers | 84 | register | chunk_table_Table_5_27 |
| Table 5-28 | STRB transfers | 84 | general | chunk_table_Table_5_28 |
| Table 5-29 | STRH transfers | 85 | general | chunk_table_Table_5_29 |
| Table 5-30 | STR of one register | 85 | register | chunk_table_Table_5_30 |
| Table 5-31 | STM of five registers | 85-86 | register | chunk_table_Table_5_31 |
| Table 5-32 | LDRH transfers in Normal memory | 86 | general | chunk_table_Table_5_32 |
| Table 5-33 | LDR transfers in Normal memory | 87 | general | chunk_table_Table_5_33 |
| Table 5-34 | STRH transfers in Normal memory | 87 | general | chunk_table_Table_5_34 |
| Table 5-35 | STR transfers in Normal memory | 88 | general | chunk_table_Table_5_35 |
| Table 5-36 | Transaction properties | 89 | cti | chunk_table_Table_5_36 |
| Table 6-1 | MPU registers | 102 | register, mpu | chunk_table_Table_6_1 |
| Table 7-1 | NVIC registers | 106 | register, nvic | chunk_table_Table_7_1 |
| Table 7-2 | ICTR bit assignments | 107 | general | chunk_table_Table_7_2 |
| Table 8-1 | Cortex-M7 ISA Support | 109 | general | chunk_table_Table_8_1 |
| Table 8-2 | Floating-point system registers | 112 | register, fpu | chunk_table_Table_8_2 |
| Table 9-1 | Cortex-M7 Processor ROM table identification values | 115 | rom_table | chunk_table_Table_9_1 |
| Table 9-2 | Cortex-M7 Processor ROM table components | 116 | component, rom_table | chunk_table_Table_9_2 |
| Table 9-3 | Cortex-M7 PPB ROM table identification values | 116 | rom_table | chunk_table_Table_9_3 |
| Table 9-4 | Cortex-M7 PPB ROM table components | 117 | component, rom_table | chunk_table_Table_9_4 |
| Table 9-5 | SCS identification values | 118 | general | chunk_table_Table_9_5 |
| Table 9-6 | Debug registers | 118 | register, debug | chunk_table_Table_9_6 |
| Table 9-7 | FPB register summary | 120-121 | register, fpb | chunk_table_Table_9_7 |
| Table 10-1 | Trigger signals to the CTI | 124 | cti | chunk_table_Table_10_1 |
| Table 10-2 | Trigger signals from the CTI | 124-125 | cti | chunk_table_Table_10_2 |
| Table 10-3 | CTI register summary | 126-127 | register, cti | chunk_table_Table_10_3 |
| Table 11-1 | DWT register summary | 131-132 | register, dwt | chunk_table_Table_11_1 |
| Table 12-1 | ITM register summary | 136 | register, itm | chunk_table_Table_12_1 |
| Table 12-2 | ITM_TPR bit assignments | 137 | itm | chunk_table_Table_12_2 |
| Table 13-1 | RAM protection summary | 141 | protection, cti, ram_protection | chunk_table_Table_13_1 |
| Table 13-2 | RAM configuration with or without ECC | 142 | configuration, ecc | chunk_table_Table_13_2 |
| Table A-1 | Issue A | 144 | general | chunk_table_Table_A_1 |
| Table A-2 | Differences between issue A and issue B | 144-145 | general | chunk_table_Table_A_2 |

## 8. Register Route Index

| name | address_or_offset | module | page | source_table | chunk_id |
| --- | --- | --- | --- | --- | --- |
| ACTLR | 0xE000E008 | System Control | 37 | Table 3-1 | chunk_register_ACTLR_0xE000E008_37 |
| SYST_CSR | 0xE000E010 | System Control | 37 | Table 3-1 | chunk_register_SYST_CSR_0xE000E010_37 |
| SYST_RVR | 0xE000E014 | System Control | 37 | Table 3-1 | chunk_register_SYST_RVR_0xE000E014_37 |
| SYST_CVR | 0xE000E018 | System Control | 37 | Table 3-1 | chunk_register_SYST_CVR_0xE000E018_37 |
| SYST_CALIB | 0xE000E01C | System Control | 37 | Table 3-1 | chunk_register_SYST_CALIB_0xE000E01C_37 |
| CPUID | 0xE000ED00 | System Control | 37 | Table 3-1 | chunk_register_CPUID_0xE000ED00_37 |
| ICSR | 0xE000ED04 | System Control | 37 | Table 3-1 | chunk_register_ICSR_0xE000ED04_37 |
| VTOR | 0xE000ED08 | System Control | 37 | Table 3-1 | chunk_register_VTOR_0xE000ED08_37 |
| AIRCR | 0xE000ED0C | System Control | 37 | Table 3-1 | chunk_register_AIRCR_0xE000ED0C_37 |
| SCR | 0xE000ED10 | System Control | 37 | Table 3-1 | chunk_register_SCR_0xE000ED10_37 |
| CCR | 0xE000ED14 | System Control | 37 | Table 3-1 | chunk_register_CCR_0xE000ED14_37 |
| SHPR1 | 0xE000ED18 | System Control | 37 | Table 3-1 | chunk_register_SHPR1_0xE000ED18_37 |
| SHPR2 | 0xE000ED1C | System Control | 37 | Table 3-1 | chunk_register_SHPR2_0xE000ED1C_37 |
| SHPR3 | 0xE000ED20 | System Control | 37 | Table 3-1 | chunk_register_SHPR3_0xE000ED20_37 |
| SHCSR | 0xE000ED24 | System Control | 37 | Table 3-1 | chunk_register_SHCSR_0xE000ED24_37 |
| CFSR | 0xE000ED28 | System Control | 37 | Table 3-1 | chunk_register_CFSR_0xE000ED28_37 |
| HFSR | 0xE000ED2C | System Control | 37 | Table 3-1 | chunk_register_HFSR_0xE000ED2C_37 |
| DFSR | 0xE000ED30 | System Control | 37 | Table 3-1 | chunk_register_DFSR_0xE000ED30_37 |
| MMFAR | 0xE000ED34 | System Control | 37 | Table 3-1 | chunk_register_MMFAR_0xE000ED34_37 |
| BFAR | 0xE000ED38 | System Control | 37 | Table 3-1 | chunk_register_BFAR_0xE000ED38_37 |
| ID_PFR0 | 0xE000ED40 | System Control | 37 | Table 3-1 | chunk_register_ID_PFR0_0xE000ED40_37 |
| ID_PFR1 | 0xE000ED44 | System Control | 37 | Table 3-1 | chunk_register_ID_PFR1_0xE000ED44_37 |
| ID_DFR0 | 0xE000ED48 | System Control | 37 | Table 3-1 | chunk_register_ID_DFR0_0xE000ED48_37 |
| ID_AFR0 | 0xE000ED4C | System Control | 37 | Table 3-1 | chunk_register_ID_AFR0_0xE000ED4C_37 |
| ID_MMFR0 | 0xE000ED50 | System Control | 37 | Table 3-1 | chunk_register_ID_MMFR0_0xE000ED50_37 |
| ID_MMFR1 | 0xE000ED54 | System Control | 37 | Table 3-1 | chunk_register_ID_MMFR1_0xE000ED54_37 |
| ID_MMFR2 | 0xE000ED58 | System Control | 37 | Table 3-1 | chunk_register_ID_MMFR2_0xE000ED58_37 |
| ID_MMFR3 | 0xE000ED5C | System Control | 37 | Table 3-1 | chunk_register_ID_MMFR3_0xE000ED5C_37 |
| ID_ISAR0 | 0xE000ED60 | System Control | 38 | Table 3-1 | chunk_register_ID_ISAR0_0xE000ED60_38 |
| ID_ISAR1 | 0xE000ED64 | System Control | 38 | Table 3-1 | chunk_register_ID_ISAR1_0xE000ED64_38 |
| ID_ISAR2 | 0xE000ED68 | System Control | 38 | Table 3-1 | chunk_register_ID_ISAR2_0xE000ED68_38 |
| ID_ISAR3 | 0xE000ED6C | System Control | 38 | Table 3-1 | chunk_register_ID_ISAR3_0xE000ED6C_38 |
| ID_ISAR4 | 0xE000ED70 | System Control | 38 | Table 3-1 | chunk_register_ID_ISAR4_0xE000ED70_38 |
| CLIDR | 0xE000ED78 | System Control | 38 | Table 3-1 | chunk_register_CLIDR_0xE000ED78_38 |
| CTR | 0xE000ED7C | System Control | 38 | Table 3-1 | chunk_register_CTR_0xE000ED7C_38 |
| CCSIDR | 0xE000ED80 | System Control | 38 | Table 3-1 | chunk_register_CCSIDR_0xE000ED80_38 |
| CSSELR | 0xE000ED84 | System Control | 38 | Table 3-1 | chunk_register_CSSELR_0xE000ED84_38 |
| CPACR | 0xE000ED88 | System Control | 38 | Table 3-1 | chunk_register_CPACR_0xE000ED88_38 |
| STIR | 0xE000EF00 | System Control | 38 | Table 3-1 | chunk_register_STIR_0xE000EF00_38 |
| ICIALLU | 0xE000EF50 | System Control | 38 | Table 3-1 | chunk_register_ICIALLU_0xE000EF50_38 |
| ICIMVAU | 0xE000EF58 | System Control | 38 | Table 3-1 | chunk_register_ICIMVAU_0xE000EF58_38 |
| DCIMVAC | 0xE000EF5C | System Control | 38 | Table 3-1 | chunk_register_DCIMVAC_0xE000EF5C_38 |
| DCISW | 0xE000EF60 | System Control | 38 | Table 3-1 | chunk_register_DCISW_0xE000EF60_38 |
| DCCMVAU | 0xE000EF64 | System Control | 38 | Table 3-1 | chunk_register_DCCMVAU_0xE000EF64_38 |
| DCCMVAC | 0xE000EF68 | System Control | 38 | Table 3-1 | chunk_register_DCCMVAC_0xE000EF68_38 |
| DCCSW | 0xE000EF6C | System Control | 38 | Table 3-1 | chunk_register_DCCSW_0xE000EF6C_38 |
| DCCIMVAC | 0xE000EF70 | System Control | 38 | Table 3-1 | chunk_register_DCCIMVAC_0xE000EF70_38 |
| DCCISW | 0xE000EF74 | System Control | 38 | Table 3-1 | chunk_register_DCCISW_0xE000EF74_38 |
| BPIALL | 0xE000EF78 | System Control | 38 | Table 3-1 | chunk_register_BPIALL_0xE000EF78_38 |
| CM7_ITCMCR | 0xE000EF90 | System Control | 38 | Table 3-1 | chunk_register_CM7_ITCMCR_0xE000EF90_38 |
| CM7_DTCMCR | 0xE000EF94 | System Control | 38 | Table 3-1 | chunk_register_CM7_DTCMCR_0xE000EF94_38 |
| CM7_AHBPCR | 0xE000EF98 | System Control | 38 | Table 3-1 | chunk_register_CM7_AHBPCR_0xE000EF98_38 |
| CM7_CACR | 0xE000EF9C | System Control | 38 | Table 3-1 | chunk_register_CM7_CACR_0xE000EF9C_38 |
| CM7_AHBSCR | 0xE000EFA0 | System Control | 38 | Table 3-1 | chunk_register_CM7_AHBSCR_0xE000EFA0_38 |
| CM7_ABFSR | 0xE000EFA8 | System Control | 38 | Table 3-1 | chunk_register_CM7_ABFSR_0xE000EFA8_38 |
| IEBR0 | 0xE000EFB0 | System Control | 39 | Table 3-1 | chunk_register_IEBR0_0xE000EFB0_39 |
| IEBR1 | 0xE000EFB4 | System Control | 39 | Table 3-1 | chunk_register_IEBR1_0xE000EFB4_39 |
| DEBR0 | 0xE000EFB8 | System Control | 39 | Table 3-1 | chunk_register_DEBR0_0xE000EFB8_39 |
| DEBR1 | 0xE000EFBC | System Control | 39 | Table 3-1 | chunk_register_DEBR1_0xE000EFBC_39 |
| PID4 | 0xE000EFD0 | System Control | 39 | Table 3-1 | chunk_register_PID4_0xE000EFD0_39 |
| PID5 | 0xE000EFD4 | System Control | 39 | Table 3-1 | chunk_register_PID5_0xE000EFD4_39 |
| PID6 | 0xE000EFD8 | System Control | 39 | Table 3-1 | chunk_register_PID6_0xE000EFD8_39 |
| PID7 | 0xE000EFDC | System Control | 39 | Table 3-1 | chunk_register_PID7_0xE000EFDC_39 |
| PID0 | 0xE000EFE0 | System Control | 39 | Table 3-1 | chunk_register_PID0_0xE000EFE0_39 |
| PID1 | 0xE000EFE4 | System Control | 39 | Table 3-1 | chunk_register_PID1_0xE000EFE4_39 |
| PID2 | 0xE000EFE8 | System Control | 39 | Table 3-1 | chunk_register_PID2_0xE000EFE8_39 |
| PID3 | 0xE000EFEC | System Control | 39 | Table 3-1 | chunk_register_PID3_0xE000EFEC_39 |
| CID0 | 0xE000EFF0 | System Control | 39 | Table 3-1 | chunk_register_CID0_0xE000EFF0_39 |
| CID1 | 0xE000EFF4 | System Control | 39 | Table 3-1 | chunk_register_CID1_0xE000EFF4_39 |
| CID2 | 0xE000EFF8 | System Control | 39 | Table 3-1 | chunk_register_CID2_0xE000EFF8_39 |
| CID3 | 0xE000EFFC | System Control | 39 | Table 3-1 | chunk_register_CID3_0xE000EFFC_39 |
| MPU_TYPE | 0xE000ED90 | MPU | 102 | Table 6-1 | chunk_register_MPU_TYPE_0xE000ED90_102 |
| MPU_CTRL | 0xE000ED94 | MPU | 102 | Table 6-1 | chunk_register_MPU_CTRL_0xE000ED94_102 |
| MPU_RNR | 0xE000ED98 | MPU | 102 | Table 6-1 | chunk_register_MPU_RNR_0xE000ED98_102 |
| MPU_RBAR | 0xE000ED9C | MPU | 102 | Table 6-1 | chunk_register_MPU_RBAR_0xE000ED9C_102 |
| MPU_RASR | 0xE000EDA0 | MPU | 102 | Table 6-1 | chunk_register_MPU_RASR_0xE000EDA0_102 |
| MPU_RBAR_A1 | 0xE000EDA4 | MPU | 102 | Table 6-1 | chunk_register_MPU_RBAR_A1_0xE000EDA4_102 |
| MPU_RASR_A1 | 0xE000EDA8 | MPU | 102 | Table 6-1 | chunk_register_MPU_RASR_A1_0xE000EDA8_102 |
| MPU_RBAR_A2 | 0xE000EDAC | MPU | 102 | Table 6-1 | chunk_register_MPU_RBAR_A2_0xE000EDAC_102 |
| MPU_RASR_A2 | 0xE000EDB0 | MPU | 102 | Table 6-1 | chunk_register_MPU_RASR_A2_0xE000EDB0_102 |
| MPU_RBAR_A3 | 0xE000EDB4 | MPU | 102 | Table 6-1 | chunk_register_MPU_RBAR_A3_0xE000EDB4_102 |
| MPU_RASR_A3 | 0xE000EDB8 | MPU | 102 | Table 6-1 | chunk_register_MPU_RASR_A3_0xE000EDB8_102 |
| ICTR | 0xE000E004 | NVIC | 106 | Table 7-1 | chunk_register_ICTR_0xE000E004_106 |
| NVIC_ISER0 - NVIC_ISER7 | 0xE000E100 - 0xE000E11C | NVIC | 106 | Table 7-1 | chunk_register_NVIC_ISER0_NVIC_ISER7_0xE000E100_0xE000E11C_106 |
| NVIC_ICER0 - NVIC_ICER7 | 0xE000E180 - 0xE000E19C | NVIC | 106 | Table 7-1 | chunk_register_NVIC_ICER0_NVIC_ICER7_0xE000E180_0xE000E19C_106 |
| NVIC_ISPR0 - NVIC_ISPR7 | 0xE000E200 - 0xE000E21C | NVIC | 106 | Table 7-1 | chunk_register_NVIC_ISPR0_NVIC_ISPR7_0xE000E200_0xE000E21C_106 |
| NVIC_ICPR0 - NVIC_ICPR7 | 0xE000E280 - 0xE000E29C | NVIC | 106 | Table 7-1 | chunk_register_NVIC_ICPR0_NVIC_ICPR7_0xE000E280_0xE000E29C_106 |
| NVIC_IABR0 - NVIC_IABR7 | 0xE000E300 - 0xE000E31C | NVIC | 106 | Table 7-1 | chunk_register_NVIC_IABR0_NVIC_IABR7_0xE000E300_0xE000E31C_106 |
| NVIC_IPR0 - NVIC_IPR59 | 0xE000E400 - 0xE000E4EC | NVIC | 106 | Table 7-1 | chunk_register_NVIC_IPR0_NVIC_IPR59_0xE000E400_0xE000E4EC_106 |
| FPCCR | 0xE000EF34 | FPU | 112 | Table 8-2 | chunk_register_FPCCR_0xE000EF34_112 |
| FPCAR | 0xE000EF38 | FPU | 112 | Table 8-2 | chunk_register_FPCAR_0xE000EF38_112 |
| FPDSCR | 0xE000EF3C | FPU | 112 | Table 8-2 | chunk_register_FPDSCR_0xE000EF3C_112 |
| MVFR0 | 0xE000EF40 | FPU | 112 | Table 8-2 | chunk_register_MVFR0_0xE000EF40_112 |
| MVFR1 | 0xE000EF44 | FPU | 112 | Table 8-2 | chunk_register_MVFR1_0xE000EF44_112 |
| MVFR2 | 0xE000EF48 | FPU | 112 | Table 8-2 | chunk_register_MVFR2_0xE000EF48_112 |
| Peripheral ID4 | 0xE000EFD0 | Debug / FPB | 118 | Table 9-6 | chunk_register_Peripheral_ID4_0xE000EFD0_118 |
| Peripheral ID5 | 0xE000EFD4 | Debug / FPB | 118 | Table 9-6 | chunk_register_Peripheral_ID5_0xE000EFD4_118 |
| Peripheral ID6 | 0xE000EFD8 | Debug / FPB | 118 | Table 9-6 | chunk_register_Peripheral_ID6_0xE000EFD8_118 |
| Peripheral ID7 | 0xE000EFDC | Debug / FPB | 118 | Table 9-6 | chunk_register_Peripheral_ID7_0xE000EFDC_118 |
| Peripheral ID0 | 0xE000EFE0 | Debug / FPB | 118 | Table 9-6 | chunk_register_Peripheral_ID0_0xE000EFE0_118 |
| Peripheral ID1 | 0xE000EFE4 | Debug / FPB | 118 | Table 9-6 | chunk_register_Peripheral_ID1_0xE000EFE4_118 |
| Peripheral ID2 | 0xE000EFE8 | Debug / FPB | 118 | Table 9-6 | chunk_register_Peripheral_ID2_0xE000EFE8_118 |
| Peripheral ID3 | 0xE000EFEC | Debug / FPB | 118 | Table 9-6 | chunk_register_Peripheral_ID3_0xE000EFEC_118 |
| Component ID0 | 0xE000EFF0 | Debug / FPB | 118 | Table 9-6 | chunk_register_Component_ID0_0xE000EFF0_118 |
| Component ID1 | 0xE000EFF4 | Debug / FPB | 118 | Table 9-6 | chunk_register_Component_ID1_0xE000EFF4_118 |
| Component ID2 | 0xE000EFF8 | Debug / FPB | 118 | Table 9-6 | chunk_register_Component_ID2_0xE000EFF8_118 |
| Component ID3 | 0xE000EFFC | Debug / FPB | 118 | Table 9-6 | chunk_register_Component_ID3_0xE000EFFC_118 |
| DFSR | 0xE000ED30 | Debug / FPB | 118 | Table 9-6 | chunk_register_DFSR_0xE000ED30_118 |
| DHCSR | 0xE000EDF0 | Debug / FPB | 118 | Table 9-6 | chunk_register_DHCSR_0xE000EDF0_118 |
| DCRSR | 0xE000EDF4 | Debug / FPB | 118 | Table 9-6 | chunk_register_DCRSR_0xE000EDF4_118 |
| DCRDR | 0xE000EDF8 | Debug / FPB | 118 | Table 9-6 | chunk_register_DCRDR_0xE000EDF8_118 |
| DEMCR | 0xE000EDFC | Debug / FPB | 118 | Table 9-6 | chunk_register_DEMCR_0xE000EDFC_118 |
| FP_CTRL | 0xE0002000 | Debug / FPB | 120 | Table 9-7 | chunk_register_FP_CTRL_0xE0002000_120 |
| FP_REMAP | 0xE0002004 | Debug / FPB | 120 | Table 9-7 | chunk_register_FP_REMAP_0xE0002004_120 |
| FP_COMP0 | 0xE0002008 | Debug / FPB | 120 | Table 9-7 | chunk_register_FP_COMP0_0xE0002008_120 |
| FP_COMP1 | 0xE000200C | Debug / FPB | 120 | Table 9-7 | chunk_register_FP_COMP1_0xE000200C_120 |
| FP_COMP2 | 0xE0002010 | Debug / FPB | 120 | Table 9-7 | chunk_register_FP_COMP2_0xE0002010_120 |
| FP_COMP3 | 0xE0002014 | Debug / FPB | 120 | Table 9-7 | chunk_register_FP_COMP3_0xE0002014_120 |
| FP_COMP4 | 0xE0002018 | Debug / FPB | 120 | Table 9-7 | chunk_register_FP_COMP4_0xE0002018_120 |
| FP_COMP5 | 0xE000201C | Debug / FPB | 120 | Table 9-7 | chunk_register_FP_COMP5_0xE000201C_120 |
| FP_COMP6 | 0xE0002020 | Debug / FPB | 120 | Table 9-7 | chunk_register_FP_COMP6_0xE0002020_120 |
| FP_COMP7 | 0xE0002024 | Debug / FPB | 120 | Table 9-7 | chunk_register_FP_COMP7_0xE0002024_120 |
| FP_LAR | 0xE0000FB0 | Debug / FPB | 120 | Table 9-7 | chunk_register_FP_LAR_0xE0000FB0_120 |
| FP_LSR | 0xE0000FB4 | Debug / FPB | 120 | Table 9-7 | chunk_register_FP_LSR_0xE0000FB4_120 |
| PID4 | 0xE0002FD0 | Debug / FPB | 121 | Table 9-7 | chunk_register_PID4_0xE0002FD0_121 |
| PID5 | 0xE0002FD4 | Debug / FPB | 121 | Table 9-7 | chunk_register_PID5_0xE0002FD4_121 |
| PID6 | 0xE0002FD8 | Debug / FPB | 121 | Table 9-7 | chunk_register_PID6_0xE0002FD8_121 |
| PID7 | 0xE0002FDC | Debug / FPB | 121 | Table 9-7 | chunk_register_PID7_0xE0002FDC_121 |
| PID0 | 0xE0002FE0 | Debug / FPB | 121 | Table 9-7 | chunk_register_PID0_0xE0002FE0_121 |
| PID1 | 0xE0002FE4 | Debug / FPB | 121 | Table 9-7 | chunk_register_PID1_0xE0002FE4_121 |
| PID2 | 0xE0002FE8 | Debug / FPB | 121 | Table 9-7 | chunk_register_PID2_0xE0002FE8_121 |
| PID3 | 0xE0002FEC | Debug / FPB | 121 | Table 9-7 | chunk_register_PID3_0xE0002FEC_121 |
| CID0 | 0xE0002FF0 | Debug / FPB | 121 | Table 9-7 | chunk_register_CID0_0xE0002FF0_121 |
| CID1 | 0xE0002FF4 | Debug / FPB | 121 | Table 9-7 | chunk_register_CID1_0xE0002FF4_121 |
| CID2 | 0xE0002FF8 | Debug / FPB | 121 | Table 9-7 | chunk_register_CID2_0xE0002FF8_121 |
| CID3 | 0xE0002FFC | Debug / FPB | 121 | Table 9-7 | chunk_register_CID3_0xE0002FFC_121 |
| CTICONTROL | 0x000 | CTI | 126 | Table 10-3 | chunk_register_CTICONTROL_0x000_126 |
| CTIINTACK | 0x010 | CTI | 126 | Table 10-3 | chunk_register_CTIINTACK_0x010_126 |
| CTIAPPSET | 0x014 | CTI | 126 | Table 10-3 | chunk_register_CTIAPPSET_0x014_126 |
| CTIAPPCLEAR | 0x018 | CTI | 126 | Table 10-3 | chunk_register_CTIAPPCLEAR_0x018_126 |
| CTIAPPPULSE | 0x01C | CTI | 126 | Table 10-3 | chunk_register_CTIAPPPULSE_0x01C_126 |
| CTIINEN[7:0] | 0x020-0x03C | CTI | 126 | Table 10-3 | chunk_register_CTIINEN_7_0_0x020_0x03C_126 |
| CTIOUTEN[7:0] | 0x0A0-0x0BC | CTI | 126 | Table 10-3 | chunk_register_CTIOUTEN_7_0_0x0A0_0x0BC_126 |
| CTITRIGINSTATUS | 0x130 | CTI | 126 | Table 10-3 | chunk_register_CTITRIGINSTATUS_0x130_126 |
| CTITRIGOUTSTATUS | 0x134 | CTI | 126 | Table 10-3 | chunk_register_CTITRIGOUTSTATUS_0x134_126 |
| CTICHINSTATUS | 0x138 | CTI | 126 | Table 10-3 | chunk_register_CTICHINSTATUS_0x138_126 |
| CTIGATE | 0x140 | CTI | 126 | Table 10-3 | chunk_register_CTIGATE_0x140_126 |
| ASICCTL | 0x144 | CTI | 126 | Table 10-3 | chunk_register_ASICCTL_0x144_126 |
| ITCHINACK | 0xEDC | CTI | 126 | Table 10-3 | chunk_register_ITCHINACK_0xEDC_126 |
| ITTRIGINACK | 0xEE0 | CTI | 126 | Table 10-3 | chunk_register_ITTRIGINACK_0xEE0_126 |
| ITCHOUT | 0xEE4 | CTI | 126 | Table 10-3 | chunk_register_ITCHOUT_0xEE4_126 |
| ITTRIGOUT | 0xEE8 | CTI | 126 | Table 10-3 | chunk_register_ITTRIGOUT_0xEE8_126 |
| ITCHOUTACK | 0xEEC | CTI | 126 | Table 10-3 | chunk_register_ITCHOUTACK_0xEEC_126 |
| ITTRIGOUTACK | 0xEF0 | CTI | 126 | Table 10-3 | chunk_register_ITTRIGOUTACK_0xEF0_126 |
| ITCHIN | 0xEF4 | CTI | 126 | Table 10-3 | chunk_register_ITCHIN_0xEF4_126 |
| ITTRIGIN | 0xEF8 | CTI | 126 | Table 10-3 | chunk_register_ITTRIGIN_0xEF8_126 |
| ITCTRL | 0xF00 | CTI | 126 | Table 10-3 | chunk_register_ITCTRL_0xF00_126 |
| CLAIMSET | 0xFA0 | CTI | 126 | Table 10-3 | chunk_register_CLAIMSET_0xFA0_126 |
| CLAIMCLR | 0xFA4 | CTI | 126 | Table 10-3 | chunk_register_CLAIMCLR_0xFA4_126 |
| LAR | 0xFB0 | CTI | 126 | Table 10-3 | chunk_register_LAR_0xFB0_126 |
| LSR | 0xFB4 | CTI | 126 | Table 10-3 | chunk_register_LSR_0xFB4_126 |
| AUTHSTATUS | 0xFB8 | CTI | 126 | Table 10-3 | chunk_register_AUTHSTATUS_0xFB8_126 |
| DEVID | 0xFC8 | CTI | 126 | Table 10-3 | chunk_register_DEVID_0xFC8_126 |
| DEVTYPE | 0xFCC | CTI | 127 | Table 10-3 | chunk_register_DEVTYPE_0xFCC_127 |
| PIDR4 | 0xFD0 | CTI | 127 | Table 10-3 | chunk_register_PIDR4_0xFD0_127 |
| PIDR0 | 0xFE0 | CTI | 127 | Table 10-3 | chunk_register_PIDR0_0xFE0_127 |
| PIDR1 | 0xFE4 | CTI | 127 | Table 10-3 | chunk_register_PIDR1_0xFE4_127 |
| PIDR2 | 0xFE8 | CTI | 127 | Table 10-3 | chunk_register_PIDR2_0xFE8_127 |
| PIDR3 | 0xFEC | CTI | 127 | Table 10-3 | chunk_register_PIDR3_0xFEC_127 |
| CIDR0 | 0xFF0 | CTI | 127 | Table 10-3 | chunk_register_CIDR0_0xFF0_127 |
| CIDR1 | 0xFF4 | CTI | 127 | Table 10-3 | chunk_register_CIDR1_0xFF4_127 |
| CIDR2 | 0xFF8 | CTI | 127 | Table 10-3 | chunk_register_CIDR2_0xFF8_127 |
| CIDR3 | 0xFFC | CTI | 127 | Table 10-3 | chunk_register_CIDR3_0xFFC_127 |
| DWT_CTRL | 0xE0001000 | DWT | 131 | Table 11-1 | chunk_register_DWT_CTRL_0xE0001000_131 |
| DWT_CYCCNT | 0xE0001004 | DWT | 131 | Table 11-1 | chunk_register_DWT_CYCCNT_0xE0001004_131 |
| DWT_CPICNT | 0xE0001008 | DWT | 131 | Table 11-1 | chunk_register_DWT_CPICNT_0xE0001008_131 |
| DWT_EXCCNT | 0xE000100C | DWT | 131 | Table 11-1 | chunk_register_DWT_EXCCNT_0xE000100C_131 |
| DWT_SLEEPCNT | 0xE0001010 | DWT | 131 | Table 11-1 | chunk_register_DWT_SLEEPCNT_0xE0001010_131 |
| DWT_LSUCNT | 0xE0001014 | DWT | 131 | Table 11-1 | chunk_register_DWT_LSUCNT_0xE0001014_131 |
| DWT_FOLDCNT | 0xE0001018 | DWT | 131 | Table 11-1 | chunk_register_DWT_FOLDCNT_0xE0001018_131 |
| DWT_PCSR | 0xE000101C | DWT | 131 | Table 11-1 | chunk_register_DWT_PCSR_0xE000101C_131 |
| DWT_COMP0 | 0xE0001020 | DWT | 131 | Table 11-1 | chunk_register_DWT_COMP0_0xE0001020_131 |
| DWT_MASK0 | 0xE0001024 | DWT | 131 | Table 11-1 | chunk_register_DWT_MASK0_0xE0001024_131 |
| DWT_FUNCTION0 | 0xE0001028 | DWT | 131 | Table 11-1 | chunk_register_DWT_FUNCTION0_0xE0001028_131 |
| DWT_COMP1 | 0xE0001030 | DWT | 131 | Table 11-1 | chunk_register_DWT_COMP1_0xE0001030_131 |
| DWT_MASK1 | 0xE0001034 | DWT | 131 | Table 11-1 | chunk_register_DWT_MASK1_0xE0001034_131 |
| DWT_FUNCTION1 | 0xE0001038 | DWT | 131 | Table 11-1 | chunk_register_DWT_FUNCTION1_0xE0001038_131 |
| DWT_COMP2 | 0xE0001040 | DWT | 131 | Table 11-1 | chunk_register_DWT_COMP2_0xE0001040_131 |
| DWT_MASK2 | 0xE0001044 | DWT | 131 | Table 11-1 | chunk_register_DWT_MASK2_0xE0001044_131 |
| DWT_FUNCTION2 | 0xE0001048 | DWT | 131 | Table 11-1 | chunk_register_DWT_FUNCTION2_0xE0001048_131 |
| DWT_COMP3 | 0xE0001050 | DWT | 131 | Table 11-1 | chunk_register_DWT_COMP3_0xE0001050_131 |
| DWT_MASK3 | 0xE0001054 | DWT | 131 | Table 11-1 | chunk_register_DWT_MASK3_0xE0001054_131 |
| DWT_FUNCTION3 | 0xE0001058 | DWT | 131 | Table 11-1 | chunk_register_DWT_FUNCTION3_0xE0001058_131 |
| DWT_LAR | 0xE0000FB0 | DWT | 131 | Table 11-1 | chunk_register_DWT_LAR_0xE0000FB0_131 |
| DWT_LSR | 0xE0000FB4 | DWT | 131 | Table 11-1 | chunk_register_DWT_LSR_0xE0000FB4_131 |
| PID4 | 0xE0001FD0 | DWT | 132 | Table 11-1 | chunk_register_PID4_0xE0001FD0_132 |
| PID5 | 0xE0001FD4 | DWT | 132 | Table 11-1 | chunk_register_PID5_0xE0001FD4_132 |
| PID6 | 0xE0001FD8 | DWT | 132 | Table 11-1 | chunk_register_PID6_0xE0001FD8_132 |
| PID7 | 0xE0001FDC | DWT | 132 | Table 11-1 | chunk_register_PID7_0xE0001FDC_132 |
| PID0 | 0xE0001FE0 | DWT | 132 | Table 11-1 | chunk_register_PID0_0xE0001FE0_132 |
| PID1 | 0xE0001FE4 | DWT | 132 | Table 11-1 | chunk_register_PID1_0xE0001FE4_132 |
| PID2 | 0xE0001FE8 | DWT | 132 | Table 11-1 | chunk_register_PID2_0xE0001FE8_132 |
| PID3 | 0xE0001FEC | DWT | 132 | Table 11-1 | chunk_register_PID3_0xE0001FEC_132 |
| CID0 | 0xE0001FF0 | DWT | 132 | Table 11-1 | chunk_register_CID0_0xE0001FF0_132 |
| CID1 | 0xE0001FF4 | DWT | 132 | Table 11-1 | chunk_register_CID1_0xE0001FF4_132 |
| CID2 | 0xE0001FF8 | DWT | 132 | Table 11-1 | chunk_register_CID2_0xE0001FF8_132 |
| CID3 | 0xE0001FFC | DWT | 132 | Table 11-1 | chunk_register_CID3_0xE0001FFC_132 |
| ITM_STIM0- ITM_STIM31 | 0xE0000000-0xE000007C | ITM | 136 | Table 12-1 | chunk_register_ITM_STIM0_ITM_STIM31_0xE0000000_0xE000007C_136 |
| ITM_TER | 0xE0000E00 | ITM | 136 | Table 12-1 | chunk_register_ITM_TER_0xE0000E00_136 |
| ITM_TPR | 0xE0000E40 | ITM | 136 | Table 12-1 | chunk_register_ITM_TPR_0xE0000E40_136 |
| ITM_TCR | 0xE0000E80 | ITM | 136 | Table 12-1 | chunk_register_ITM_TCR_0xE0000E80_136 |
| ITM_ITATRDY | 0xE0000EF0 | ITM | 136 | Table 12-1 | chunk_register_ITM_ITATRDY_0xE0000EF0_136 |
| ITM_ITATVAL | 0xE0000EF8 | ITM | 136 | Table 12-1 | chunk_register_ITM_ITATVAL_0xE0000EF8_136 |
| ITM_TCTRL | 0xE0000F00 | ITM | 136 | Table 12-1 | chunk_register_ITM_TCTRL_0xE0000F00_136 |
| ITM_LAR | 0xE0000FB0 | ITM | 136 | Table 12-1 | chunk_register_ITM_LAR_0xE0000FB0_136 |
| ITM_LSR | 0xE0000FB4 | ITM | 136 | Table 12-1 | chunk_register_ITM_LSR_0xE0000FB4_136 |
| PID4 | 0xE0000FD0 | ITM | 136 | Table 12-1 | chunk_register_PID4_0xE0000FD0_136 |
| PID5 | 0xE0000FD4 | ITM | 136 | Table 12-1 | chunk_register_PID5_0xE0000FD4_136 |
| PID6 | 0xE0000FD8 | ITM | 136 | Table 12-1 | chunk_register_PID6_0xE0000FD8_136 |
| PID7 | 0xE0000FDC | ITM | 136 | Table 12-1 | chunk_register_PID7_0xE0000FDC_136 |
| PID0 | 0xE0000FE0 | ITM | 136 | Table 12-1 | chunk_register_PID0_0xE0000FE0_136 |
| PID1 | 0xE0000FE4 | ITM | 136 | Table 12-1 | chunk_register_PID1_0xE0000FE4_136 |
| PID2 | 0xE0000FE8 | ITM | 136 | Table 12-1 | chunk_register_PID2_0xE0000FE8_136 |
| PID3 | 0xE0000FEC | ITM | 136 | Table 12-1 | chunk_register_PID3_0xE0000FEC_136 |
| CID0 | 0xE0000FF0 | ITM | 136 | Table 12-1 | chunk_register_CID0_0xE0000FF0_136 |
| CID1 | 0xE0000FF4 | ITM | 136 | Table 12-1 | chunk_register_CID1_0xE0000FF4_136 |
| CID2 | 0xE0000FF8 | ITM | 136 | Table 12-1 | chunk_register_CID2_0xE0000FF8_136 |
| CID3 | 0xE0000FFC | ITM | 136 | Table 12-1 | chunk_register_CID3_0xE0000FFC_136 |

## 9. Interface Index

| interface | description | page_range | section_refs | chunk_id |
| --- | --- | --- | --- | --- |
| AHBP | AHB-Lite peripheral interface for low-latency system peripherals | 20,82-89 | 1.3.1, 5.5 | chunk_interface_AHBP |
| AHBS | AHB-Lite slave interface enabling system access to TCMs | 20,90-92 | 1.3.2, 5.6 | chunk_interface_AHBS |
| AHBD | AHB-Lite Debug interface for debug access to processor and memory map | 20,119 | 1.3.3, 9.2 | chunk_interface_AHBD |
| External PPB | APB External Private Peripheral Bus for CoreSight-compatible debug and trace components | 20 | 1.3.4 | chunk_interface_External_PPB |
| ATB | Trace output interface compatible with CoreSight architecture | 20 | 1.3.5 | chunk_interface_ATB |
| TCM | ITCM and DTCM interfaces with configurable 4KB-16MB instances | 20,93-94 | 1.3.6, 5.7 | chunk_interface_TCM |
| Cross Trigger Interface | Optional CTI connection to external CoreSight components | 21,122-127 | 1.3.7, 10 | chunk_interface_Cross_Trigger_Interface |
| MBIST | RAM testing interface, including online MBIST use | 21 | 1.3.8 | chunk_interface_MBIST |
| AXIM | AXI master interface for high-performance external memory access | 21,66-81 | 1.3.9, 5.4 | chunk_interface_AXIM |

## 10. Implementation Option Index

| feature | options_summary | configuration_stage | page_range | source_table | chunk_id |
| --- | --- | --- | --- | --- | --- |
| Floating-point | No FP, single-precision FP, or single+double precision FP | implementation | 14-15 | Table 1-1 | chunk_impl_option_Floating_point |
| Instruction TCM | No ITCM or 4KB-16MB ITCM | integration | 14-15 | Table 1-1 | chunk_impl_option_Instruction_TCM |
| Data TCM | No DTCM or 4KB-16MB DTCM split into D0TCM/D1TCM | integration | 14-15 | Table 1-1 | chunk_impl_option_Data_TCM |
| Instruction cache | Included or not included | implementation | 14-15 | Table 1-1 | chunk_impl_option_Instruction_cache |
| Data cache | Area optimized AXIM/no data cache or performance optimized/data cache included | implementation | 14-15 | Table 1-1 | chunk_impl_option_Data_cache |
| Instruction cache size | 4KB, 8KB, 16KB, 32KB, 64KB | integration | 14-15 | Table 1-1 | chunk_impl_option_Instruction_cache_size |
| Data cache size | 4KB, 8KB, 16KB, 32KB, 64KB | integration | 14-15 | Table 1-1 | chunk_impl_option_Data_cache_size |
| AHB peripheral size | 64KB, 128KB, 256KB, 512MB | integration | 14-15 | Table 1-1 | chunk_impl_option_AHB_peripheral_size |
| ECC support on caches | No ECC or ECC on all implemented caches | implementation | 14-15 | Table 1-1 | chunk_impl_option_ECC_support_on_caches |
| Protected memory regions | 0, 8, or 16 regions | implementation | 14-15 | Table 1-1 | chunk_impl_option_Protected_memory_regions |
| Interrupts | 1-240 interrupts | implementation | 14-15 | Table 1-1 | chunk_impl_option_Interrupts |
| Number bits of interrupt priority | 3-8 priority bits, 8-256 priority levels | implementation | 14-15 | Table 1-1 | chunk_impl_option_Number_bits_of_interrupt_priority |
| Debug watchpoints and breakpoints | Reduced or full comparator set | implementation | 14-15 | Table 1-1 | chunk_impl_option_Debug_watchpoints_and_breakpoints |
| ITM and DWT trace functionality | No trace or complete ITM/DWT trace | implementation | 14-15 | Table 1-1 | chunk_impl_option_ITM_and_DWT_trace_functionality |
| ETM | No ETM, instruction trace, or instruction+data trace | implementation | 14-15 | Table 1-1 | chunk_impl_option_ETM |
| Dual-redundant processor | Optional dual-redundant processor | implementation | 14-15 | Table 1-1 | chunk_impl_option_Dual_redundant_processor |
| Reset All Registers | Only required, all excluding ETM, or all including ETM | implementation | 14-15 | Table 1-1 | chunk_impl_option_Reset_All_Registers |
| Cross Trigger Interface (CTI) | No CTI or CTI included | implementation | 14-15 | Table 1-1 | chunk_impl_option_Cross_Trigger_Interface_CTI |
| Wake-up Interrupt Controller (WIC) | No WIC or WIC included | implementation | 14-15 | Table 1-1 | chunk_impl_option_Wake_up_Interrupt_Controller_WIC |

## 11. Topic Route Index

| id | title | page_range | retrieval_keys | chunk_id |
| --- | --- | --- | --- | --- |
| processor_overview | Cortex-M7 features, pipeline, interfaces, optional units | 12-15 | processor, features, dual issue, FPU, MPU, TCM, cache | chunk_topic_processor_overview |
| component_blocks | DPU, PFU, LSU, FPU, NVIC, WIC, memory system, MPU, ROM tables | 16-19 | DPU, PFU, LSU, NVIC, WIC, ROM table | chunk_topic_component_blocks |
| external_interfaces | AHBP/AHBS/AHBD/EPPB/ATB/TCM/CTI/MBIST/AXIM interfaces | 20-21 | interfaces, AHBP, AHBS, AHBD, AXIM, TCM, MBIST | chunk_topic_external_interfaces |
| standards | Supported Arm, CoreSight, AMBA, IEEE standards | 22 | standards, CoreSight, AMBA, IEEE754, JTAG | chunk_topic_standards |
| programmers_model | execution modes, instruction set summary, memory map, exclusive monitor, core registers, exceptions | 26-34 | programmers model, Thumb, exclusive monitor, exceptions | chunk_topic_programmers_model |
| system_control | System control registers and bit assignments | 35-54 | system control, ACTLR, CPUID, CLIDR, CCSIDR, CACR, ABFSR | chunk_topic_system_control |
| initialization | TCM/cache/FPU initialization, enabling and preloading TCM, cache maintenance | 55-60 | initialization, TCM, cache, FPU | chunk_topic_initialization |
| memory_system | memory types, fault handling, memory interfaces and L1 caches | 61-98 | memory system, fault, AXIM, AHBP, AHBS, TCM, cache | chunk_topic_memory_system |
| axim_interface | high-performance and area-optimized AXIM attributes and transactions | 66-81 | AXIM, AXI, transactions, cache line | chunk_topic_axim_interface |
| ahbp_interface | AHB peripheral interface transaction behavior | 82-89 | AHBP, AHB-Lite, transfer | chunk_topic_ahbp_interface |
| ahbs_interface | AHB slave interface transaction behavior | 90-92 | AHBS, AHB-Lite, TCM | chunk_topic_ahbs_interface |
| tcm_interfaces | TCM access, attributes, permissions and error handling | 93-94 | TCM, ITCM, DTCM, permissions | chunk_topic_tcm_interfaces |
| l1_caches | L1 cache policy, store buffer, ECC and maintenance considerations | 95-98 | cache, store buffer, ECC | chunk_topic_l1_caches |
| mpu | Memory Protection Unit functional description and registers | 99-102 | MPU, memory protection, regions | chunk_topic_mpu |
| nvic | NVIC functional description and ICTR | 103-107 | NVIC, interrupt, ICTR | chunk_topic_nvic |
| fpu | Floating Point Unit, ISA support and system registers | 108-112 | FPU, floating point, FPCCR, FPCAR, FPDSCR | chunk_topic_fpu |
| debug | Debug system, AHBD, ROM tables, FPB and debug registers | 113-121 | debug, AHBD, CoreSight, FPB, ROM table | chunk_topic_debug |
| cti | Cross Trigger Interface triggers and registers | 122-127 | CTI, cross trigger, trigger signals | chunk_topic_cti |
| dwt | Data Watchpoint and Trace unit features and registers | 128-132 | DWT, watchpoint, trace, profiling | chunk_topic_dwt |
| itm | Instrumentation Trace Macrocell features and registers | 133-137 | ITM, trace, stimulus ports | chunk_topic_itm |
| fault_detection | Fault detection and handling, cache RAM protection and logic protection | 138-143 | fault detection, ECC, lockstep, RAM protection | chunk_topic_fault_detection |
| revisions | Issue A and issue B technical changes | 144-145 | revisions, change history, issue B | chunk_topic_revisions |

## 12. Full Page Coverage Index

Each page has a fallback chunk. Page-level routes are multi-value to preserve overlap between regions, outline sections, tables, figures, registers and topics.

| page | regions | outline_sections | tables | figures | register_count | topics | fallback_chunk_id | text_sha256 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | region_cover | ARM_Cortex_M7_Processor_Technical_Reference_Manual |  |  | 0 |  | chunk_page_001 | f38dd66cf4aafafca5f56916ddc667a84afe74d1ce1b31d9189998a7967d9792 |
| 2 | region_release_information | ARM_Cortex_M7_Processor_Technical_Reference_Manual |  |  | 0 |  | chunk_page_002 | 06456035e0ed08a5f2d599c0c91aeeb239a0d4b7dab2825bdffb158a1171aa6a |
| 3 | region_contents | Contents |  |  | 0 |  | chunk_page_003 | 6db6ac1241771130978eea5f71629bc5ad81adbe876283c5ce6aa90494fe0307 |
| 4 | region_contents | Contents |  |  | 0 |  | chunk_page_004 | 3234e61cada7de904b2408e22ab10f955385d52f44dfdcf892b294c6d7f883ed |
| 5 | region_preface | Preface |  |  | 0 |  | chunk_page_005 | 75edcba680577a6bcaa1cbafd2e8ea0f6825d2d898cd6573962aa21d9127e157 |
| 6 | region_preface | Preface, About_this_book, Product_revision_status, Intended_audience, Using_this_book |  |  | 0 |  | chunk_page_006 | dec460864c13b8c629ec3a57179358df40744b0861b449af7c78088bedd409cc |
| 7 | region_preface | Preface, About_this_book, Glossary, Conventions |  |  | 0 |  | chunk_page_007 | f8745cfe09cec198dab481bfb60bd471d3458b44f18f7ed039895f0976f423fc |
| 8 | region_preface | Preface, About_this_book, Conventions |  |  | 0 |  | chunk_page_008 | 439916d16f2b010da0315716b81000a47a533284202d0de14262c534f5203918 |
| 9 | region_preface | Preface, About_this_book, Additional_reading |  |  | 0 |  | chunk_page_009 | 3a2fcb2949b5cce3eb670b0c9ae5e6a8f30fc6351ca819fb67ea48873f3c8024 |
| 10 | region_preface | Preface, Feedback, Feedback_on_this_product, Feedback_on_content |  |  | 0 |  | chunk_page_010 | 30fb55ccce4605446c5ad8a231d1187111d41cc8a47b6160ab03c9d1d408cc3b |
| 11 | region_chapter_1 | outline_1 |  |  | 0 |  | chunk_page_011 | 704484b095ea90f1f331ec52b5581e68161c77624ca010512dfb91e954550c08 |
| 12 | region_chapter_1 | outline_1, outline_1_1, outline_1_1_1 |  | Figure_1_1 | 0 | processor_overview | chunk_page_012 | cd234d3abaf1a0197221c0b0036f14a83d566aa1b74da9625fb2a113e9727b07 |
| 13 | region_chapter_1 | outline_1, outline_1_1, outline_1_1_2 |  | Figure_1_2 | 0 | processor_overview | chunk_page_013 | 7222b2d15c3f5f37532ec1c1411aa39d31e8b369ee7d0f6de94098095992d1a9 |
| 14 | region_chapter_1 | outline_1, outline_1_1, outline_1_1_3 | Table_1_1 |  | 0 | processor_overview | chunk_page_014 | 16b748119cdb7fb8d90dacc0850fa18ef77c5fae6d4fb2fead9aaf2afd2d3261 |
| 15 | region_chapter_1 | outline_1, outline_1_1, outline_1_1_3 | Table_1_1 |  | 0 | processor_overview | chunk_page_015 | aac86f1884ae1e6639da4687df2a8ccc695e1ce357d80181bdb499090187205c |
| 16 | region_chapter_1 | outline_1, outline_1_2 |  | Figure_1_3 | 0 | component_blocks | chunk_page_016 | ec02b511263deef1eb7981094300daf7516241eae321f508f48b319d5842c27d |
| 17 | region_chapter_1 | outline_1, outline_1_2, outline_1_2_1, outline_1_2_2, outline_1_2_3 |  |  | 0 | component_blocks | chunk_page_017 | 1d234199ec5c18dc8b87ca9a71e405bfe878c0c1c3b63f94228b06940c95e5f0 |
| 18 | region_chapter_1 | outline_1, outline_1_2, outline_1_2_4, outline_1_2_5, outline_1_2_6, outline_1_2_7 |  |  | 0 | component_blocks | chunk_page_018 | bb3a0d8400e42a5e46da358b64450ffd11772f84837b45dd7b2f4e960259c865 |
| 19 | region_chapter_1 | outline_1, outline_1_2, outline_1_2_8, outline_1_2_9, outline_1_2_10, outline_1_2_11... |  |  | 0 | component_blocks | chunk_page_019 | 8da2668d6b53abfa20a8e6c07a1948b7ef2b1a5516a40c6fcc913cb7554287d7 |
| 20 | region_chapter_1 | outline_1, outline_1_3, outline_1_3_1, outline_1_3_2, outline_1_3_3, outline_1_3_4... |  |  | 0 | external_interfaces | chunk_page_020 | 3d9d8e6da93bbcf75abb6f4bda0110820b5f9626226e240017ed87c85e9ae3fe |
| 21 | region_chapter_1 | outline_1, outline_1_3, outline_1_3_7, outline_1_3_8, outline_1_3_9 |  |  | 0 | external_interfaces | chunk_page_021 | ca742626d47347f56363847fffbaa48c0cf78145eecec0a4fe91694532321031 |
| 22 | region_chapter_1 | outline_1, outline_1_4, outline_1_4_1, outline_1_4_2, outline_1_4_3, outline_1_4_4... |  |  | 0 | standards | chunk_page_022 | 571744755c39e9f51c2b3a5348d872ed11da2ee5ba7bf1aa80b10c11d25e395b |
| 23 | region_chapter_1 | outline_1, outline_1_5 |  |  | 0 |  | chunk_page_023 | aa00cab969b2679128783ca35218119ebff6a357b87dba5e2045ae429c131b30 |
| 24 | region_chapter_1 | outline_1, outline_1_6 |  |  | 0 |  | chunk_page_024 | c1675e0610a7476daf8cb809a2ae9688698244de797d4452a2f7eabea357091f |
| 25 | region_chapter_1 | outline_1, outline_1_7 |  |  | 0 |  | chunk_page_025 | cdec9ab396c01fa9520c0252bab6f164429ec39dc4cfe16ab21bbb447918823a |
| 26 | region_chapter_2 | outline_2 |  |  | 0 | programmers_model | chunk_page_026 | 2325ca96583ab180db1205021fd64724487b40f6764c4eb7a5e1cb5ec0808844 |
| 27 | region_chapter_2 | outline_2, outline_2_1 |  |  | 0 | programmers_model | chunk_page_027 | a7f8fbf11828c462501243453d3c0e20385efc11bb2848b64f1f33c01cfd538f |
| 28 | region_chapter_2 | outline_2, outline_2_2, outline_2_2_1, outline_2_2_2, outline_2_2_3 |  |  | 0 | programmers_model | chunk_page_028 | 455c7d269c2198d91486e81f60592db2555d027c53ee3b7f5042d6f51d4fe5d5 |
| 29 | region_chapter_2 | outline_2, outline_2_3, outline_2_3_1 |  |  | 0 | programmers_model | chunk_page_029 | 4b5e86f2d50c028f299da902c691b4cda938ee5d6fed61f3784ddd54171a2397 |
| 30 | region_chapter_2 | outline_2, outline_2_4 | Table_2_1 | Figure_2_1 | 0 | programmers_model | chunk_page_030 | 0dd2384eec7599b4863d7826a6954ff70f19846875ca61f45b81f3aab5047c5a |
| 31 | region_chapter_2 | outline_2, outline_2_4, outline_2_4_1, outline_2_4_2 | Table_2_1 |  | 0 | programmers_model | chunk_page_031 | 3d41058880eefd16d60a171e8e528550ed608f3bb685fe71a43cbd9431600be1 |
| 32 | region_chapter_2 | outline_2, outline_2_5 |  |  | 0 | programmers_model | chunk_page_032 | 65a03cd6b5f92cfe267a571c2fb77825aebe6b37bb6eac5db893000ca37e6374 |
| 33 | region_chapter_2 | outline_2, outline_2_6 |  |  | 0 | programmers_model | chunk_page_033 | 11dc9e9ba23c33e478a8991dc46e2203d07124590057e5fc9afcfd0d238b1bbf |
| 34 | region_chapter_2 | outline_2, outline_2_7, outline_2_7_1 |  |  | 0 | programmers_model | chunk_page_034 | f64864e8dd2e026ee00e889db1472db6731f7451b90d3bd2700beec4a898e64d |
| 35 | region_chapter_3 | outline_3 |  |  | 0 | system_control | chunk_page_035 | 537195f0d0cf6a76fd86b8c8f6352cda40d4a6a96b9eb4c81475423e452ba178 |
| 36 | region_chapter_3 | outline_3, outline_3_1 |  |  | 0 | system_control | chunk_page_036 | 2074d6995fdaa39c5ef77d35c61e9f7446d0e5d76c9a72f1f54995d9fd11d543 |
| 37 | region_chapter_3 | outline_3, outline_3_2 | Table_3_1 |  | 28 | system_control | chunk_page_037 | 3ba78bc4e872e5b226539f07d24623968351297f92863c489aaf5f21525f6b08 |
| 38 | region_chapter_3 | outline_3, outline_3_2 | Table_3_1 |  | 27 | system_control | chunk_page_038 | 22805aa1c4487054939e3041d8216fa60250b6bfa44c23d587c9b42edab35182 |
| 39 | region_chapter_3 | outline_3, outline_3_2 | Table_3_1, Table_3_2 |  | 16 | system_control | chunk_page_039 | a4b97bc6355f3e37a636e1e08e0a7bb5ad36e929c9be5ad1444426162ec624c2 |
| 40 | region_chapter_3 | outline_3, outline_3_3, outline_3_3_1 |  | Figure_3_1 | 0 | system_control | chunk_page_040 | 78e64c5577ed533c3dfc41ecc3ee80aff1de9e94e05bca78cca2a4ffb842ecc3 |
| 41 | region_chapter_3 | outline_3, outline_3_3, outline_3_3_1 | Table_3_3 |  | 0 | system_control | chunk_page_041 | 1a855d08ca059d0eeb108d60440cd7468edfd12c6c5ab2cf2d031e2dc3390116 |
| 42 | region_chapter_3 | outline_3, outline_3_3, outline_3_3_2 | Table_3_3, Table_3_4 | Figure_3_2 | 0 | system_control | chunk_page_042 | e8eeee9915f03346faf24ed21bc246d79d2b4a30f625d322769b94a1855dd672 |
| 43 | region_chapter_3 | outline_3, outline_3_3, outline_3_3_3 | Table_3_5 | Figure_3_3 | 0 | system_control | chunk_page_043 | d80d5991ac5f5877dbee369af23e1163132ecefaba618c571ad0fa16838094ae |
| 44 | region_chapter_3 | outline_3, outline_3_3, outline_3_3_4 | Table_3_6 | Figure_3_4 | 0 | system_control | chunk_page_044 | 03ad4ed8acba844ffbea990d2a1534037dbcce59dbfdce443f6a88296fb593fc |
| 45 | region_chapter_3 | outline_3, outline_3_3, outline_3_3_5 | Table_3_6, Table_3_7 |  | 0 | system_control | chunk_page_045 | eb5a016774ade9885ddc6df01e07202e7ad3181f2b3180314eaa22621f10ddba |
| 46 | region_chapter_3 | outline_3, outline_3_3, outline_3_3_6 | Table_3_8 | Figure_3_5, Figure_3_6 | 0 | system_control | chunk_page_046 | e9141b1b8b874c8c12d4c2e98f41951001f68e12a5a87723d1a8403368c6c37c |
| 47 | region_chapter_3 | outline_3, outline_3_3, outline_3_3_7 | Table_3_9 |  | 0 | system_control | chunk_page_047 | c0fb6c0b77dc9fb582283978c10992af94079cb95a199f80021516ce8105db70 |
| 48 | region_chapter_3 | outline_3, outline_3_3, outline_3_3_8 | Table_3_10 | Figure_3_7, Figure_3_8 | 0 | system_control | chunk_page_048 | 55255b75199f936fb870ab1f4d975b832ae1006f6209948a29c958f99c65f81e |
| 49 | region_chapter_3 | outline_3, outline_3_3, outline_3_3_9 | Table_3_11 |  | 0 | system_control | chunk_page_049 | 3cffcedf15d9ecb23a2e82eb8e8b924af259f7eb2e2f7b8d6bbab64852aa85d9 |
| 50 | region_chapter_3 | outline_3, outline_3_3, outline_3_3_10 | Table_3_12 | Figure_3_9 | 0 | system_control | chunk_page_050 | b51d86390d83b2feccd64ab6512d000146e9f19239f4cf7362abc8ec97544715 |
| 51 | region_chapter_3 | outline_3, outline_3_3, outline_3_3_11 | Table_3_13 | Figure_3_10 | 0 | system_control | chunk_page_051 | d4d33dc392b55e95854a7ed94c794bf759e43b75f065d26e2e6f7fea121375a5 |
| 52 | region_chapter_3 | outline_3, outline_3_3, outline_3_3_11 | Table_3_14 | Figure_3_11 | 0 | system_control | chunk_page_052 | 134b2154c7107c5e8aa6943e4127c22bca933042b9fea8884e1bc1910ea3082c |
| 53 | region_chapter_3 | outline_3, outline_3_3, outline_3_3_12 |  | Figure_3_12 | 0 | system_control | chunk_page_053 | 6d0fb96ef6e228e827a4de0bc01c5b935d33aecdfa12a25699803f4aedfb54c0 |
| 54 | region_chapter_3 | outline_3, outline_3_3, outline_3_3_12 | Table_3_15 |  | 0 | system_control | chunk_page_054 | 5e1f7ed286156433a44735540a6b02a3f3a79f3eea0234752b16bee1474f3340 |
| 55 | region_chapter_4 | outline_4 |  |  | 0 | initialization | chunk_page_055 | af83aff05eb2231316eb846081588c09f450392820e2a7eff6b29365642a8d95 |
| 56 | region_chapter_4 | outline_4, outline_4_1, outline_4_1_1, outline_4_1_2 |  |  | 0 | initialization | chunk_page_056 | 423cb005d870033f906b4961f083b654475d8ac8d2a0a8a19a98193550650c60 |
| 57 | region_chapter_4 | outline_4, outline_4_1, outline_4_1_3 |  |  | 0 | initialization | chunk_page_057 | ff1473892e18a92d7178840ff3dda9a5546724e7954c7419c80e9c844770d930 |
| 58 | region_chapter_4 | outline_4, outline_4_1, outline_4_1_4, outline_4_1_5 |  |  | 0 | initialization | chunk_page_058 | ad47efcd710f302f8976c0824ce99e72a195648952f0855428eddda0516d9418 |
| 59 | region_chapter_4 | outline_4, outline_4_1, outline_4_1_6, outline_4_1_7 |  |  | 0 | initialization | chunk_page_059 | 93652aac76eeb151f8a3a2293b508f70e882f59abfa957bffa70c8197307f5f4 |
| 60 | region_chapter_4 | outline_4, outline_4_1, outline_4_1_8 |  |  | 0 | initialization | chunk_page_060 | 02c7f690a64dfc2db428eef547bfa758c5ff66e71132d76b7deec0b78f523b1a |
| 61 | region_chapter_5 | outline_5 |  |  | 0 | memory_system | chunk_page_061 | 940ec59eff24381ca8923a6fdc3959eddac5bf5953be8d9eddbc36805dfc8b28 |
| 62 | region_chapter_5 | outline_5, outline_5_1 |  |  | 0 | memory_system | chunk_page_062 | bfd298b09cf1b18d4ae7672dd117c87da413b16bcd36b41cda593b3938a964c8 |
| 63 | region_chapter_5 | outline_5, outline_5_2, outline_5_2_1 |  |  | 0 | memory_system | chunk_page_063 | 2c9d3623d16dacece4f36e12f09d03e0db5c7b81fa1e4fc5ca57ec55f419be0d |
| 64 | region_chapter_5 | outline_5, outline_5_2, outline_5_2_2 | Table_5_1 |  | 0 | memory_system | chunk_page_064 | a7e2537f458204d2d93b92d523b90ec7049dbc8007bf0b8572bdedaf89c2373d |
| 65 | region_chapter_5 | outline_5, outline_5_3 | Table_5_2 |  | 0 | memory_system | chunk_page_065 | cf0a2b274b0256a8183859e2501d7e6ddde36359f1c471026fdd8c24bbf23bec |
| 66 | region_chapter_5 | outline_5, outline_5_4, outline_5_4_1 | Table_5_3 |  | 0 | memory_system, axim_interface | chunk_page_066 | f09f45c79d476f44b2a9b2ab696829231e9ea5c313d813396d594da7152d565c |
| 67 | region_chapter_5 | outline_5, outline_5_4, outline_5_4_1 | Table_5_3 |  | 0 | memory_system, axim_interface | chunk_page_067 | 6fdc846839ed29282a8c4a391e83add4b23a810dcfa33a48b9bba57e4172320b |
| 68 | region_chapter_5 | outline_5, outline_5_4, outline_5_4_1 | Table_5_4 |  | 0 | memory_system, axim_interface | chunk_page_068 | 40d23057bb982b691d2fc9058756c682fa63b8af5167180b9688faa6dab9ac51 |
| 69 | region_chapter_5 | outline_5, outline_5_4, outline_5_4_2, outline_5_4_3, outline_5_4_4 | Table_5_5 |  | 0 | memory_system, axim_interface | chunk_page_069 | 57a98330aea1c8de24c5d2dd2d52d6e7c7f9d61caa421764f734ad647dd79ce2 |
| 70 | region_chapter_5 | outline_5, outline_5_4, outline_5_4_5, outline_5_4_6 |  |  | 0 | memory_system, axim_interface | chunk_page_070 | 25b4b2cdecbc7bf521175fc72b078122ae187b4ae892df81a410ebf86c4a6b8c |
| 71 | region_chapter_5 | outline_5, outline_5_4, outline_5_4_7 |  |  | 0 | memory_system, axim_interface | chunk_page_071 | 64b97a3471fd2bfa2c89af426958f7de5e31471270c5557051c74c41a25368bc |
| 72 | region_chapter_5 | outline_5, outline_5_4, outline_5_4_7 | Table_5_6 |  | 0 | memory_system, axim_interface | chunk_page_072 | 1946beaf91193c8334782dfdeddfd208ebf83f0157400401e1b30141868966ad |
| 73 | region_chapter_5 | outline_5, outline_5_4, outline_5_4_7 | Table_5_6, Table_5_7, Table_5_8 |  | 0 | memory_system, axim_interface | chunk_page_073 | 4cd08826ea2c1659e890293e5ef4d33b7a7b3ccceff4a614fa448d29d9040a7a |
| 74 | region_chapter_5 | outline_5, outline_5_4, outline_5_4_7 | Table_5_9, Table_5_10 |  | 0 | memory_system, axim_interface | chunk_page_074 | cf364ae79f69d0854b50dc1f0486a402f8fe09e2bbfb5d794b8894f8811656f9 |
| 75 | region_chapter_5 | outline_5, outline_5_4, outline_5_4_7 | Table_5_11, Table_5_12, Table_5_13 |  | 0 | memory_system, axim_interface | chunk_page_075 | 3dc1dce69d656757eaf90516ee2c85c900b9ad816ac758a09b2baa433731a764 |
| 76 | region_chapter_5 | outline_5, outline_5_4, outline_5_4_7 | Table_5_13 |  | 0 | memory_system, axim_interface | chunk_page_076 | f2e7e0f4bb71b881723661874b946c1f92ad8f7d54a6cd46c6a15d0b386b7bf2 |
| 77 | region_chapter_5 | outline_5, outline_5_4, outline_5_4_7 | Table_5_14, Table_5_15 |  | 0 | memory_system, axim_interface | chunk_page_077 | c60c405029f3d5ae9f6889126ba7d513627b0cb9e6844093df7d29cb6ef406b3 |
| 78 | region_chapter_5 | outline_5, outline_5_4, outline_5_4_7 | Table_5_16, Table_5_17 |  | 0 | memory_system, axim_interface | chunk_page_078 | 166df07b1134ad51797dcf3da6995997c0c264255d3b12671fd9a6268a121089 |
| 79 | region_chapter_5 | outline_5, outline_5_4, outline_5_4_7 | Table_5_18, Table_5_19, Table_5_20, Table_5_21 |  | 0 | memory_system, axim_interface | chunk_page_079 | 5f21367abb747a9e1f478189ee5ff2c3ad4198decc5c605d7b94641df35a7fbc |
| 80 | region_chapter_5 | outline_5, outline_5_4, outline_5_4_7 | Table_5_22, Table_5_23 |  | 0 | memory_system, axim_interface | chunk_page_080 | 3e10ee4446e33417648fd2f7f53697424d8ed39f505cff8452feb96e5cb4a205 |
| 81 | region_chapter_5 | outline_5, outline_5_4, outline_5_4_7 |  |  | 0 | memory_system, axim_interface | chunk_page_081 | 0c4c575e9f4081e44a678fc980f82b1d1d36df1e9b9d33875b44fcdab564a795 |
| 82 | region_chapter_5 | outline_5, outline_5_5, outline_5_5_1 |  |  | 0 | memory_system, ahbp_interface | chunk_page_082 | 66b2f4c83e27def20c740d98a49077cd06eec7dfe7c5ff73ca10c1846611eb17 |
| 83 | region_chapter_5 | outline_5, outline_5_5, outline_5_5_1 | Table_5_24, Table_5_25, Table_5_26 |  | 0 | memory_system, ahbp_interface | chunk_page_083 | 654259fabb36c16993ee13792ea6879c0a5d7f69477d67e905bfbe5dddcd94e0 |
| 84 | region_chapter_5 | outline_5, outline_5_5, outline_5_5_1 | Table_5_27, Table_5_28 |  | 0 | memory_system, ahbp_interface | chunk_page_084 | 62d9a3c24d71ff3b44d12b70831e71bef46609dee02506314448462188e1cbbf |
| 85 | region_chapter_5 | outline_5, outline_5_5, outline_5_5_1 | Table_5_29, Table_5_30, Table_5_31 |  | 0 | memory_system, ahbp_interface | chunk_page_085 | 181fdc2eca0a13760e520e7fa919902a482887934e860ab9e1f4f1cf90a3f22d |
| 86 | region_chapter_5 | outline_5, outline_5_5, outline_5_5_1 | Table_5_31, Table_5_32 |  | 0 | memory_system, ahbp_interface | chunk_page_086 | 36bbbf33e4b61b1fafd279fa57445a25e675ec0cee871e5c6f82203382dcf360 |
| 87 | region_chapter_5 | outline_5, outline_5_5, outline_5_5_1 | Table_5_33, Table_5_34 |  | 0 | memory_system, ahbp_interface | chunk_page_087 | c66c006de06ce7e39345debc933ed4abe7accb04a894494cda4379e26f7d8d23 |
| 88 | region_chapter_5 | outline_5, outline_5_5, outline_5_5_2 | Table_5_35 |  | 0 | memory_system, ahbp_interface | chunk_page_088 | 5b1db79b28504960237aeb8ae404a2d497d18779453b869d88349479d33bcc5a |
| 89 | region_chapter_5 | outline_5, outline_5_5, outline_5_5_2 | Table_5_36 |  | 0 | memory_system, ahbp_interface | chunk_page_089 | b50188ef90a54763d4f6fac7a7723f99062d7c95d83022cdd0de2333456d9817 |
| 90 | region_chapter_5 | outline_5, outline_5_6, outline_5_6_1 |  |  | 0 | memory_system, ahbs_interface | chunk_page_090 | bb19e4330a7d2948f5faa07e24264ff980608c8dce164846c7f6fe03abc52d63 |
| 91 | region_chapter_5 | outline_5, outline_5_6, outline_5_6_2 |  |  | 0 | memory_system, ahbs_interface | chunk_page_091 | fd53d1d66deadf2bb8bbd80098efc54ae55224f0b3fe1652f716fafd4929802c |
| 92 | region_chapter_5 | outline_5, outline_5_6, outline_5_6_2 |  |  | 0 | memory_system, ahbs_interface | chunk_page_092 | 02491cd27d1d797e2f371d5bfd9d9ff3685bd3340b0e8ba1d7c1ff60b90f2b75 |
| 93 | region_chapter_5 | outline_5, outline_5_7, outline_5_7_1, outline_5_7_2 |  |  | 0 | memory_system, tcm_interfaces | chunk_page_093 | 6f20d2fb7d1cf10ed44d44fa0900457beed5d48f76aecab695cc4e76d2102bc4 |
| 94 | region_chapter_5 | outline_5, outline_5_7, outline_5_7_3, outline_5_7_4 |  |  | 0 | memory_system, tcm_interfaces | chunk_page_094 | 218ccdf94f0a1ba6eebf8b2ba5ca478861d941ecf5962363f245d956e8af574d |
| 95 | region_chapter_5 | outline_5, outline_5_8 |  |  | 0 | memory_system, l1_caches | chunk_page_095 | 3a7bf4b7d6f825249ae107fa9122f50a1abf04757e2ec30f1b98a71bc46789b3 |
| 96 | region_chapter_5 | outline_5, outline_5_8, outline_5_8_1, outline_5_8_2 |  |  | 0 | memory_system, l1_caches | chunk_page_096 | 68146b2c75fae5c4666c496949800d66e6d6ed0c3093d6e091ca14e7fa53105e |
| 97 | region_chapter_5 | outline_5, outline_5_8, outline_5_8_3, outline_5_8_4 |  |  | 0 | memory_system, l1_caches | chunk_page_097 | cfac31bf7e5066a1908a263d33dfea1e157de03a2554b765ff6df04562b00b9b |
| 98 | region_chapter_5 | outline_5, outline_5_8, outline_5_8_4 |  |  | 0 | memory_system, l1_caches | chunk_page_098 | 4da9c2d3576f2c8442095364042a4ae3086deea62057c0df75d6f9dd62ed38b0 |
| 99 | region_chapter_6 | outline_6 |  |  | 0 | mpu | chunk_page_099 | 170e555eba98516739afd1ffc4d4adccbdc9a95a6dd902d8da98b1afe04fb3a4 |
| 100 | region_chapter_6 | outline_6, outline_6_1 |  |  | 0 | mpu | chunk_page_100 | 29cd1824c875a6df98caab9807887dd88926c827fd770dde19074dba65e2e7f2 |
| 101 | region_chapter_6 | outline_6, outline_6_2 |  |  | 0 | mpu | chunk_page_101 | 2b4475ac13623e0178425d5c4bdb14ec03e1278e6adda2b9c6f29219a2558b63 |
| 102 | region_chapter_6 | outline_6, outline_6_3 | Table_6_1 |  | 11 | mpu | chunk_page_102 | 275ab19a711170bd879b6d5caedc417cb8ace3d67380126be4ecae5a85791c4f |
| 103 | region_chapter_7 | outline_7 |  |  | 0 | nvic | chunk_page_103 | a17925f954867c2a9b43b3a6d60d979153b7cef89c1d6083dfeb94b95aeec8e5 |
| 104 | region_chapter_7 | outline_7, outline_7_1 |  |  | 0 | nvic | chunk_page_104 | 584592da1e528f7b2d11174b60c7e42686fc301a48f2b0cf0c14f3ae294e55ad |
| 105 | region_chapter_7 | outline_7, outline_7_2, outline_7_2_1, outline_7_2_2 |  |  | 0 | nvic | chunk_page_105 | 4b95ae4326793507d77e7f1be293d05759816a9937cbddbb4fef122012d7ebe0 |
| 106 | region_chapter_7 | outline_7, outline_7_3, outline_7_3_1 | Table_7_1 | Figure_7_1 | 7 | nvic | chunk_page_106 | 8c43f74585d41636075a5ddef4644998e0107c3ec8bb1120c12cef2c4e994cc1 |
| 107 | region_chapter_7 | outline_7, outline_7_3, outline_7_3_1 | Table_7_2 |  | 0 | nvic | chunk_page_107 | f82364ad9f26cf98a95a4d9f2593537e717b6ca4b07df695f087ca01691c06ca |
| 108 | region_chapter_8 | outline_8 |  |  | 0 | fpu | chunk_page_108 | d5551b93ef1dfafb56c6e66ebb5f2cb5f6dd7794a202adea025d711f756bec09 |
| 109 | region_chapter_8 | outline_8, outline_8_1 | Table_8_1 |  | 0 | fpu | chunk_page_109 | baf308e3defc85142ce1db3bc1bbbad00e2f9ef70ae58dc7933917dcd3ddfe1b |
| 110 | region_chapter_8 | outline_8, outline_8_2, outline_8_2_1 |  |  | 0 | fpu | chunk_page_110 | da89f59db06a5be1256b82b0d9696518172ff17fa3d5ebc570362cd20a8d1e67 |
| 111 | region_chapter_8 | outline_8, outline_8_2, outline_8_2_2, outline_8_2_3 |  |  | 0 | fpu | chunk_page_111 | 62cb1b0d8d79300a4f8943b7bddba51ce4cf69f7f7535da10b25d46277261f11 |
| 112 | region_chapter_8 | outline_8, outline_8_3 | Table_8_2 |  | 6 | fpu | chunk_page_112 | b19d942760b98b39347e16665bab77fb6e12a64ef9f7d5d458a7849f08fdf6e0 |
| 113 | region_chapter_9 | outline_9 |  |  | 0 | debug | chunk_page_113 | ae97e89e739dddec4fa99280ed8c7d2fb072b1663afa398323dbd4631ae5239a |
| 114 | region_chapter_9 | outline_9, outline_9_1 |  | Figure_9_1 | 0 | debug | chunk_page_114 | 4cdcccc98be2a69cd5c9a9f86668ba85512828ed1410dbb3df1f53eda9d09f55 |
| 115 | region_chapter_9 | outline_9, outline_9_1, outline_9_1_1 | Table_9_1 |  | 0 | debug | chunk_page_115 | b38c7a76570218d20ff52dd4cada47f3749ffce40a474c12d5abae4b7594e7d1 |
| 116 | region_chapter_9 | outline_9, outline_9_1, outline_9_1_2 | Table_9_2, Table_9_3 |  | 0 | debug | chunk_page_116 | 84a65f26e1951770d97a59d1233ee32f7840dfbb125cc05f12c720a35094e404 |
| 117 | region_chapter_9 | outline_9, outline_9_1, outline_9_1_3 | Table_9_4 |  | 0 | debug | chunk_page_117 | 2a0e8af09a62d5a77b54787597bdbe350d4c33984a27a4737861de3f55906089 |
| 118 | region_chapter_9 | outline_9, outline_9_1, outline_9_1_4 | Table_9_5, Table_9_6 |  | 17 | debug | chunk_page_118 | d8e86d53aef9b5414454927975130a175af95a5a23233f7192ea42347a3e515a |
| 119 | region_chapter_9 | outline_9, outline_9_2 |  |  | 0 | debug | chunk_page_119 | 34695de7f9952de2212478ad59d2d8fa0e9ca2b91ec761b8306ea14faba17e43 |
| 120 | region_chapter_9 | outline_9, outline_9_3, outline_9_3_1, outline_9_3_2 | Table_9_7 |  | 12 | debug | chunk_page_120 | f18b07178c690d3ee8dddba7b0b719e4f9cdeafcb662098f4600f0faf536e86a |
| 121 | region_chapter_9 | outline_9, outline_9_3, outline_9_3_2 | Table_9_7 |  | 12 | debug | chunk_page_121 | d5cbb59cf6be046e0128209ad7f3658ef9900e7bd3bf5423fe5106f49573cff3 |
| 122 | region_chapter_10 | outline_10 |  |  | 0 | cti | chunk_page_122 | 7a1ad2f3f0eb73c06a0a123ff4ffafb59b14dd9400d343abe591144699f16e4b |
| 123 | region_chapter_10 | outline_10, outline_10_1 |  |  | 0 | cti | chunk_page_123 | ad262aeb9ed042705c5072b9c7d9dd860293d9262211908118519586d2330e2c |
| 124 | region_chapter_10 | outline_10, outline_10_2 | Table_10_1, Table_10_2 | Figure_10_1 | 0 | cti | chunk_page_124 | 65c6c2aa6fbbfeb73d9d1308ea3b7f66afc0e8f8b04d53a74a785798c0c76146 |
| 125 | region_chapter_10 | outline_10, outline_10_2 | Table_10_2 |  | 0 | cti | chunk_page_125 | 77ad2166b891415f1d880d957c3d1737e7958e75db4bbcf9af5b8c48940b17e0 |
| 126 | region_chapter_10 | outline_10, outline_10_3 | Table_10_3 |  | 27 | cti | chunk_page_126 | f638f175c4e71a0664a2aa823516985af5dafe3b42208a07a686e495be0dd76e |
| 127 | region_chapter_10 | outline_10, outline_10_3 | Table_10_3 |  | 10 | cti | chunk_page_127 | 69de1020dd8f945347fef616898bb9e368fde85279cc75357f8bbc7e8a8469e3 |
| 128 | region_chapter_11 | outline_11 |  |  | 0 | dwt | chunk_page_128 | 01288c1c49aa3b8b825fabe0004f95859c2926f2a1df2ce0f251f31d8d5ae20e |
| 129 | region_chapter_11 | outline_11, outline_11_1 |  |  | 0 | dwt | chunk_page_129 | 2e0b8646d8e0493c068a82aad4cf87433dcb6b63c644bef9569745bec48ba460 |
| 130 | region_chapter_11 | outline_11, outline_11_2 |  |  | 0 | dwt | chunk_page_130 | 01964079c82fa46617a5118e6fe66ec65fdcb734dd57967cd8f51fbf1a30d8c1 |
| 131 | region_chapter_11 | outline_11, outline_11_3 | Table_11_1 |  | 22 | dwt | chunk_page_131 | 7ead162b91c78ef807d895d58a96562740f091a4fce93501e3eb33dca1d315c3 |
| 132 | region_chapter_11 | outline_11, outline_11_3 | Table_11_1 |  | 12 | dwt | chunk_page_132 | e68faf36e60cd5d89595dcbf83d4a27c9bc28b2c788fd8842101e7ff2734cccd |
| 133 | region_chapter_12 | outline_12 |  |  | 0 | itm | chunk_page_133 | 16fae8150583918a348acecbbd2c2a623e8f7419ef7ef768f1e3118653a4816c |
| 134 | region_chapter_12 | outline_12, outline_12_1 |  |  | 0 | itm | chunk_page_134 | 49dc42cd5227c0a328bdd98cc913aebb2cd1c57869c6bc89c34fe5227cbea062 |
| 135 | region_chapter_12 | outline_12, outline_12_2 |  |  | 0 | itm | chunk_page_135 | b3d6ba38669537cacacbebf05c4b6021b589cacd2944342b06c746f9050749e6 |
| 136 | region_chapter_12 | outline_12, outline_12_3 | Table_12_1 |  | 21 | itm | chunk_page_136 | 3b0b2af03500f57585e669638329731b079bc4ddb86661032b47d871b37d136e |
| 137 | region_chapter_12 | outline_12, outline_12_3, outline_12_3_1 | Table_12_2 | Figure_12_1 | 0 | itm | chunk_page_137 | 3b76ee69c9a4e69294e27b6f270312353ce31b861f402b454a5d81a258b98ade |
| 138 | region_chapter_13 | outline_13 |  |  | 0 | fault_detection | chunk_page_138 | 9810ed163f23707636639efa1d9db72e07b9ba1d3732ecdbfaf73f55d6a8c527 |
| 139 | region_chapter_13 | outline_13, outline_13_1, outline_13_1_1, outline_13_1_2 |  |  | 0 | fault_detection | chunk_page_139 | cb1291c4796de8ab07b82eade043b9e1f6a66cc8fc94f14407f0c2fdfb24f814 |
| 140 | region_chapter_13 | outline_13, outline_13_2, outline_13_2_1 |  |  | 0 | fault_detection | chunk_page_140 | 59141a86e515dc2f37606ef362a3a0a1a29b2e2f63a3fba03f5bd774455bdac5 |
| 141 | region_chapter_13 | outline_13, outline_13_2, outline_13_2_2, outline_13_2_3 | Table_13_1 |  | 0 | fault_detection | chunk_page_141 | 5770ac078159b6abfc969f8bf5ce2c330bf96389ea37e76adae351989c9bcda7 |
| 142 | region_chapter_13 | outline_13, outline_13_2, outline_13_2_4, outline_13_2_5 | Table_13_2 |  | 0 | fault_detection | chunk_page_142 | 48ef48c63812bec6b33ec52c369bef43d98ffdd1c9b112956281b969ca9bc0ef |
| 143 | region_chapter_13 | outline_13, outline_13_3 |  |  | 0 | fault_detection | chunk_page_143 | 347c31dad83cd3497d7132462ec93a23e85d704c57b1a8d15cb4ce4caa3affd2 |
| 144 | region_appendix_a | A | Table_A_1, Table_A_2 |  | 0 | revisions | chunk_page_144 | 93252bc823fe53c534d794901e466a53053eec4fd74b55895d72a400a35476da |
| 145 | region_appendix_a | A | Table_A_2 |  | 0 | revisions | chunk_page_145 | d50d0ada84d004da5d801f90bf3677995613999af2cc942391c5c08de4bb4163 |

## 13. Page Fallback Chunk Index

| chunk_id | kind | source_pdf_page | page_range | text_sha256 | text_char_count |
| --- | --- | --- | --- | --- | --- |
| chunk_page_001 | page_fallback | 1 | 1 | f38dd66cf4aafafca5f56916ddc667a84afe74d1ce1b31d9189998a7967d9792 | 136 |
| chunk_page_002 | page_fallback | 2 | 2 | 06456035e0ed08a5f2d599c0c91aeeb239a0d4b7dab2825bdffb158a1171aa6a | 2004 |
| chunk_page_003 | page_fallback | 3 | 3 | 6db6ac1241771130978eea5f71629bc5ad81adbe876283c5ce6aa90494fe0307 | 2606 |
| chunk_page_004 | page_fallback | 4 | 4 | 3234e61cada7de904b2408e22ab10f955385d52f44dfdcf892b294c6d7f883ed | 4539 |
| chunk_page_005 | page_fallback | 5 | 5 | 75edcba680577a6bcaa1cbafd2e8ea0f6825d2d898cd6573962aa21d9127e157 | 262 |
| chunk_page_006 | page_fallback | 6 | 6 | dec460864c13b8c629ec3a57179358df40744b0861b449af7c78088bedd409cc | 1764 |
| chunk_page_007 | page_fallback | 7 | 7 | f8745cfe09cec198dab481bfb60bd471d3458b44f18f7ed039895f0976f423fc | 2209 |
| chunk_page_008 | page_fallback | 8 | 8 | 439916d16f2b010da0315716b81000a47a533284202d0de14262c534f5203918 | 1269 |
| chunk_page_009 | page_fallback | 9 | 9 | 3a2fcb2949b5cce3eb670b0c9ae5e6a8f30fc6351ca819fb67ea48873f3c8024 | 1678 |
| chunk_page_010 | page_fallback | 10 | 10 | 30fb55ccce4605446c5ad8a231d1187111d41cc8a47b6160ab03c9d1d408cc3b | 918 |
| chunk_page_011 | page_fallback | 11 | 11 | 704484b095ea90f1f331ec52b5581e68161c77624ca010512dfb91e954550c08 | 419 |
| chunk_page_012 | page_fallback | 12 | 12 | cd234d3abaf1a0197221c0b0036f14a83d566aa1b74da9625fb2a113e9727b07 | 2051 |
| chunk_page_013 | page_fallback | 13 | 13 | 7222b2d15c3f5f37532ec1c1411aa39d31e8b369ee7d0f6de94098095992d1a9 | 1563 |
| chunk_page_014 | page_fallback | 14 | 14 | 16b748119cdb7fb8d90dacc0850fa18ef77c5fae6d4fb2fead9aaf2afd2d3261 | 1960 |
| chunk_page_015 | page_fallback | 15 | 15 | aac86f1884ae1e6639da4687df2a8ccc695e1ce357d80181bdb499090187205c | 759 |
| chunk_page_016 | page_fallback | 16 | 16 | ec02b511263deef1eb7981094300daf7516241eae321f508f48b319d5842c27d | 1369 |
| chunk_page_017 | page_fallback | 17 | 17 | 1d234199ec5c18dc8b87ca9a71e405bfe878c0c1c3b63f94228b06940c95e5f0 | 1681 |
| chunk_page_018 | page_fallback | 18 | 18 | bb3a0d8400e42a5e46da358b64450ffd11772f84837b45dd7b2f4e960259c865 | 2369 |
| chunk_page_019 | page_fallback | 19 | 19 | 8da2668d6b53abfa20a8e6c07a1948b7ef2b1a5516a40c6fcc913cb7554287d7 | 1947 |
| chunk_page_020 | page_fallback | 20 | 20 | 3d9d8e6da93bbcf75abb6f4bda0110820b5f9626226e240017ed87c85e9ae3fe | 2029 |
| chunk_page_021 | page_fallback | 21 | 21 | ca742626d47347f56363847fffbaa48c0cf78145eecec0a4fe91694532321031 | 1014 |
| chunk_page_022 | page_fallback | 22 | 22 | 571744755c39e9f51c2b3a5348d872ed11da2ee5ba7bf1aa80b10c11d25e395b | 2071 |
| chunk_page_023 | page_fallback | 23 | 23 | aa00cab969b2679128783ca35218119ebff6a357b87dba5e2045ae429c131b30 | 2187 |
| chunk_page_024 | page_fallback | 24 | 24 | c1675e0610a7476daf8cb809a2ae9688698244de797d4452a2f7eabea357091f | 2693 |
| chunk_page_025 | page_fallback | 25 | 25 | cdec9ab396c01fa9520c0252bab6f164429ec39dc4cfe16ab21bbb447918823a | 495 |
| chunk_page_026 | page_fallback | 26 | 26 | 2325ca96583ab180db1205021fd64724487b40f6764c4eb7a5e1cb5ec0808844 | 459 |
| chunk_page_027 | page_fallback | 27 | 27 | a7f8fbf11828c462501243453d3c0e20385efc11bb2848b64f1f33c01cfd538f | 821 |
| chunk_page_028 | page_fallback | 28 | 28 | 455c7d269c2198d91486e81f60592db2555d027c53ee3b7f5042d6f51d4fe5d5 | 1209 |
| chunk_page_029 | page_fallback | 29 | 29 | 4b5e86f2d50c028f299da902c691b4cda938ee5d6fed61f3784ddd54171a2397 | 1615 |
| chunk_page_030 | page_fallback | 30 | 30 | 0dd2384eec7599b4863d7826a6954ff70f19846875ca61f45b81f3aab5047c5a | 1452 |
| chunk_page_031 | page_fallback | 31 | 31 | 3d41058880eefd16d60a171e8e528550ed608f3bb685fe71a43cbd9431600be1 | 2232 |
| chunk_page_032 | page_fallback | 32 | 32 | 65a03cd6b5f92cfe267a571c2fb77825aebe6b37bb6eac5db893000ca37e6374 | 600 |
| chunk_page_033 | page_fallback | 33 | 33 | 11dc9e9ba23c33e478a8991dc46e2203d07124590057e5fc9afcfd0d238b1bbf | 510 |
| chunk_page_034 | page_fallback | 34 | 34 | f64864e8dd2e026ee00e889db1472db6731f7451b90d3bd2700beec4a898e64d | 3279 |
| chunk_page_035 | page_fallback | 35 | 35 | 537195f0d0cf6a76fd86b8c8f6352cda40d4a6a96b9eb4c81475423e452ba178 | 317 |
| chunk_page_036 | page_fallback | 36 | 36 | 2074d6995fdaa39c5ef77d35c61e9f7446d0e5d76c9a72f1f54995d9fd11d543 | 339 |
| chunk_page_037 | page_fallback | 37 | 37 | 3ba78bc4e872e5b226539f07d24623968351297f92863c489aaf5f21525f6b08 | 2156 |
| chunk_page_038 | page_fallback | 38 | 38 | 22805aa1c4487054939e3041d8216fa60250b6bfa44c23d587c9b42edab35182 | 2157 |
| chunk_page_039 | page_fallback | 39 | 39 | a4b97bc6355f3e37a636e1e08e0a7bb5ad36e929c9be5ad1444426162ec624c2 | 2260 |
| chunk_page_040 | page_fallback | 40 | 40 | 78e64c5577ed533c3dfc41ecc3ee80aff1de9e94e05bca78cca2a4ffb842ecc3 | 1358 |
| chunk_page_041 | page_fallback | 41 | 41 | 1a855d08ca059d0eeb108d60440cd7468edfd12c6c5ab2cf2d031e2dc3390116 | 1888 |
| chunk_page_042 | page_fallback | 42 | 42 | e8eeee9915f03346faf24ed21bc246d79d2b4a30f625d322769b94a1855dd672 | 1260 |
| chunk_page_043 | page_fallback | 43 | 43 | d80d5991ac5f5877dbee369af23e1163132ecefaba618c571ad0fa16838094ae | 1384 |
| chunk_page_044 | page_fallback | 44 | 44 | 03ad4ed8acba844ffbea990d2a1534037dbcce59dbfdce443f6a88296fb593fc | 1339 |
| chunk_page_045 | page_fallback | 45 | 45 | eb5a016774ade9885ddc6df01e07202e7ad3181f2b3180314eaa22621f10ddba | 1715 |
| chunk_page_046 | page_fallback | 46 | 46 | e9141b1b8b874c8c12d4c2e98f41951001f68e12a5a87723d1a8403368c6c37c | 1163 |
| chunk_page_047 | page_fallback | 47 | 47 | c0fb6c0b77dc9fb582283978c10992af94079cb95a199f80021516ce8105db70 | 1824 |
| chunk_page_048 | page_fallback | 48 | 48 | 55255b75199f936fb870ab1f4d975b832ae1006f6209948a29c958f99c65f81e | 1061 |
| chunk_page_049 | page_fallback | 49 | 49 | 3cffcedf15d9ecb23a2e82eb8e8b924af259f7eb2e2f7b8d6bbab64852aa85d9 | 2377 |
| chunk_page_050 | page_fallback | 50 | 50 | b51d86390d83b2feccd64ab6512d000146e9f19239f4cf7362abc8ec97544715 | 1312 |
| chunk_page_051 | page_fallback | 51 | 51 | d4d33dc392b55e95854a7ed94c794bf759e43b75f065d26e2e6f7fea121375a5 | 1755 |
| chunk_page_052 | page_fallback | 52 | 52 | 134b2154c7107c5e8aa6943e4127c22bca933042b9fea8884e1bc1910ea3082c | 1317 |
| chunk_page_053 | page_fallback | 53 | 53 | 6d0fb96ef6e228e827a4de0bc01c5b935d33aecdfa12a25699803f4aedfb54c0 | 596 |
| chunk_page_054 | page_fallback | 54 | 54 | 5e1f7ed286156433a44735540a6b02a3f3a79f3eea0234752b16bee1474f3340 | 1818 |
| chunk_page_055 | page_fallback | 55 | 55 | af83aff05eb2231316eb846081588c09f450392820e2a7eff6b29365642a8d95 | 328 |
| chunk_page_056 | page_fallback | 56 | 56 | 423cb005d870033f906b4961f083b654475d8ac8d2a0a8a19a98193550650c60 | 2036 |
| chunk_page_057 | page_fallback | 57 | 57 | ff1473892e18a92d7178840ff3dda9a5546724e7954c7419c80e9c844770d930 | 1378 |
| chunk_page_058 | page_fallback | 58 | 58 | ad47efcd710f302f8976c0824ce99e72a195648952f0855428eddda0516d9418 | 1974 |
| chunk_page_059 | page_fallback | 59 | 59 | 93652aac76eeb151f8a3a2293b508f70e882f59abfa957bffa70c8197307f5f4 | 2293 |
| chunk_page_060 | page_fallback | 60 | 60 | 02c7f690a64dfc2db428eef547bfa758c5ff66e71132d76b7deec0b78f523b1a | 783 |
| chunk_page_061 | page_fallback | 61 | 61 | 940ec59eff24381ca8923a6fdc3959eddac5bf5953be8d9eddbc36805dfc8b28 | 496 |
| chunk_page_062 | page_fallback | 62 | 62 | bfd298b09cf1b18d4ae7672dd117c87da413b16bcd36b41cda593b3938a964c8 | 3047 |
| chunk_page_063 | page_fallback | 63 | 63 | 2c9d3623d16dacece4f36e12f09d03e0db5c7b81fa1e4fc5ca57ec55f419be0d | 1884 |
| chunk_page_064 | page_fallback | 64 | 64 | a7e2537f458204d2d93b92d523b90ec7049dbc8007bf0b8572bdedaf89c2373d | 2839 |
| chunk_page_065 | page_fallback | 65 | 65 | cf0a2b274b0256a8183859e2501d7e6ddde36359f1c471026fdd8c24bbf23bec | 1966 |
| chunk_page_066 | page_fallback | 66 | 66 | f09f45c79d476f44b2a9b2ab696829231e9ea5c313d813396d594da7152d565c | 2154 |
| chunk_page_067 | page_fallback | 67 | 67 | 6fdc846839ed29282a8c4a391e83add4b23a810dcfa33a48b9bba57e4172320b | 2405 |
| chunk_page_068 | page_fallback | 68 | 68 | 40d23057bb982b691d2fc9058756c682fa63b8af5167180b9688faa6dab9ac51 | 2396 |
| chunk_page_069 | page_fallback | 69 | 69 | 57a98330aea1c8de24c5d2dd2d52d6e7c7f9d61caa421764f734ad647dd79ce2 | 1999 |
| chunk_page_070 | page_fallback | 70 | 70 | 25b4b2cdecbc7bf521175fc72b078122ae187b4ae892df81a410ebf86c4a6b8c | 2555 |
| chunk_page_071 | page_fallback | 71 | 71 | 64b97a3471fd2bfa2c89af426958f7de5e31471270c5557051c74c41a25368bc | 2573 |
| chunk_page_072 | page_fallback | 72 | 72 | 1946beaf91193c8334782dfdeddfd208ebf83f0157400401e1b30141868966ad | 2382 |
| chunk_page_073 | page_fallback | 73 | 73 | 4cd08826ea2c1659e890293e5ef4d33b7a7b3ccceff4a614fa448d29d9040a7a | 1478 |
| chunk_page_074 | page_fallback | 74 | 74 | cf364ae79f69d0854b50dc1f0486a402f8fe09e2bbfb5d794b8894f8811656f9 | 1524 |
| chunk_page_075 | page_fallback | 75 | 75 | 3dc1dce69d656757eaf90516ee2c85c900b9ad816ac758a09b2baa433731a764 | 1787 |
| chunk_page_076 | page_fallback | 76 | 76 | f2e7e0f4bb71b881723661874b946c1f92ad8f7d54a6cd46c6a15d0b386b7bf2 | 483 |
| chunk_page_077 | page_fallback | 77 | 77 | c60c405029f3d5ae9f6889126ba7d513627b0cb9e6844093df7d29cb6ef406b3 | 2447 |
| chunk_page_078 | page_fallback | 78 | 78 | 166df07b1134ad51797dcf3da6995997c0c264255d3b12671fd9a6268a121089 | 2319 |
| chunk_page_079 | page_fallback | 79 | 79 | 5f21367abb747a9e1f478189ee5ff2c3ad4198decc5c605d7b94641df35a7fbc | 2170 |
| chunk_page_080 | page_fallback | 80 | 80 | 3e10ee4446e33417648fd2f7f53697424d8ed39f505cff8452feb96e5cb4a205 | 2040 |
| chunk_page_081 | page_fallback | 81 | 81 | 0c4c575e9f4081e44a678fc980f82b1d1d36df1e9b9d33875b44fcdab564a795 | 1195 |
| chunk_page_082 | page_fallback | 82 | 82 | 66b2f4c83e27def20c740d98a49077cd06eec7dfe7c5ff73ca10c1846611eb17 | 2625 |
| chunk_page_083 | page_fallback | 83 | 83 | 654259fabb36c16993ee13792ea6879c0a5d7f69477d67e905bfbe5dddcd94e0 | 1577 |
| chunk_page_084 | page_fallback | 84 | 84 | 62d9a3c24d71ff3b44d12b70831e71bef46609dee02506314448462188e1cbbf | 1036 |
| chunk_page_085 | page_fallback | 85 | 85 | 181fdc2eca0a13760e520e7fa919902a482887934e860ab9e1f4f1cf90a3f22d | 1263 |
| chunk_page_086 | page_fallback | 86 | 86 | 36bbbf33e4b61b1fafd279fa57445a25e675ec0cee871e5c6f82203382dcf360 | 1262 |
| chunk_page_087 | page_fallback | 87 | 87 | c66c006de06ce7e39345debc933ed4abe7accb04a894494cda4379e26f7d8d23 | 1243 |
| chunk_page_088 | page_fallback | 88 | 88 | 5b1db79b28504960237aeb8ae404a2d497d18779453b869d88349479d33bcc5a | 2043 |
| chunk_page_089 | page_fallback | 89 | 89 | b50188ef90a54763d4f6fac7a7723f99062d7c95d83022cdd0de2333456d9817 | 1265 |
| chunk_page_090 | page_fallback | 90 | 90 | bb19e4330a7d2948f5faa07e24264ff980608c8dce164846c7f6fe03abc52d63 | 3404 |
| chunk_page_091 | page_fallback | 91 | 91 | fd53d1d66deadf2bb8bbd80098efc54ae55224f0b3fe1652f716fafd4929802c | 2938 |
| chunk_page_092 | page_fallback | 92 | 92 | 02491cd27d1d797e2f371d5bfd9d9ff3685bd3340b0e8ba1d7c1ff60b90f2b75 | 484 |
| chunk_page_093 | page_fallback | 93 | 93 | 6f20d2fb7d1cf10ed44d44fa0900457beed5d48f76aecab695cc4e76d2102bc4 | 3064 |
| chunk_page_094 | page_fallback | 94 | 94 | 218ccdf94f0a1ba6eebf8b2ba5ca478861d941ecf5962363f245d956e8af574d | 2030 |
| chunk_page_095 | page_fallback | 95 | 95 | 3a7bf4b7d6f825249ae107fa9122f50a1abf04757e2ec30f1b98a71bc46789b3 | 3872 |
| chunk_page_096 | page_fallback | 96 | 96 | 68146b2c75fae5c4666c496949800d66e6d6ed0c3093d6e091ca14e7fa53105e | 2977 |
| chunk_page_097 | page_fallback | 97 | 97 | cfac31bf7e5066a1908a263d33dfea1e157de03a2554b765ff6df04562b00b9b | 2199 |
| chunk_page_098 | page_fallback | 98 | 98 | 4da9c2d3576f2c8442095364042a4ae3086deea62057c0df75d6f9dd62ed38b0 | 526 |
| chunk_page_099 | page_fallback | 99 | 99 | 170e555eba98516739afd1ffc4d4adccbdc9a95a6dd902d8da98b1afe04fb3a4 | 320 |
| chunk_page_100 | page_fallback | 100 | 100 | 29cd1824c875a6df98caab9807887dd88926c827fd770dde19074dba65e2e7f2 | 866 |
| chunk_page_101 | page_fallback | 101 | 101 | 2b4475ac13623e0178425d5c4bdb14ec03e1278e6adda2b9c6f29219a2558b63 | 471 |
| chunk_page_102 | page_fallback | 102 | 102 | 275ab19a711170bd879b6d5caedc417cb8ace3d67380126be4ecae5a85791c4f | 1067 |
| chunk_page_103 | page_fallback | 103 | 103 | a17925f954867c2a9b43b3a6d60d979153b7cef89c1d6083dfeb94b95aeec8e5 | 352 |
| chunk_page_104 | page_fallback | 104 | 104 | 584592da1e528f7b2d11174b60c7e42686fc301a48f2b0cf0c14f3ae294e55ad | 313 |
| chunk_page_105 | page_fallback | 105 | 105 | 4b95ae4326793507d77e7f1be293d05759816a9937cbddbb4fef122012d7ebe0 | 2812 |
| chunk_page_106 | page_fallback | 106 | 106 | 8c43f74585d41636075a5ddef4644998e0107c3ec8bb1120c12cef2c4e994cc1 | 1425 |
| chunk_page_107 | page_fallback | 107 | 107 | f82364ad9f26cf98a95a4d9f2593537e717b6ca4b07df695f087ca01691c06ca | 486 |
| chunk_page_108 | page_fallback | 108 | 108 | d5551b93ef1dfafb56c6e66ebb5f2cb5f6dd7794a202adea025d711f756bec09 | 314 |
| chunk_page_109 | page_fallback | 109 | 109 | baf308e3defc85142ce1db3bc1bbbad00e2f9ef70ae58dc7933917dcd3ddfe1b | 1487 |
| chunk_page_110 | page_fallback | 110 | 110 | da89f59db06a5be1256b82b0d9696518172ff17fa3d5ebc570362cd20a8d1e67 | 2537 |
| chunk_page_111 | page_fallback | 111 | 111 | 62cb1b0d8d79300a4f8943b7bddba51ce4cf69f7f7535da10b25d46277261f11 | 1132 |
| chunk_page_112 | page_fallback | 112 | 112 | b19d942760b98b39347e16665bab77fb6e12a64ef9f7d5d458a7849f08fdf6e0 | 855 |
| chunk_page_113 | page_fallback | 113 | 113 | ae97e89e739dddec4fa99280ed8c7d2fb072b1663afa398323dbd4631ae5239a | 314 |
| chunk_page_114 | page_fallback | 114 | 114 | 4cdcccc98be2a69cd5c9a9f86668ba85512828ed1410dbb3df1f53eda9d09f55 | 1842 |
| chunk_page_115 | page_fallback | 115 | 115 | b38c7a76570218d20ff52dd4cada47f3749ffce40a474c12d5abae4b7594e7d1 | 2054 |
| chunk_page_116 | page_fallback | 116 | 116 | 84a65f26e1951770d97a59d1233ee32f7840dfbb125cc05f12c720a35094e404 | 2027 |
| chunk_page_117 | page_fallback | 117 | 117 | 2a0e8af09a62d5a77b54787597bdbe350d4c33984a27a4737861de3f55906089 | 1792 |
| chunk_page_118 | page_fallback | 118 | 118 | d8e86d53aef9b5414454927975130a175af95a5a23233f7192ea42347a3e515a | 1818 |
| chunk_page_119 | page_fallback | 119 | 119 | 34695de7f9952de2212478ad59d2d8fa0e9ca2b91ec761b8306ea14faba17e43 | 1163 |
| chunk_page_120 | page_fallback | 120 | 120 | f18b07178c690d3ee8dddba7b0b719e4f9cdeafcb662098f4600f0faf536e86a | 1928 |
| chunk_page_121 | page_fallback | 121 | 121 | d5cbb59cf6be046e0128209ad7f3658ef9900e7bd3bf5423fe5106f49573cff3 | 881 |
| chunk_page_122 | page_fallback | 122 | 122 | 7a1ad2f3f0eb73c06a0a123ff4ffafb59b14dd9400d343abe591144699f16e4b | 347 |
| chunk_page_123 | page_fallback | 123 | 123 | ad262aeb9ed042705c5072b9c7d9dd860293d9262211908118519586d2330e2c | 383 |
| chunk_page_124 | page_fallback | 124 | 124 | 65c6c2aa6fbbfeb73d9d1308ea3b7f66afc0e8f8b04d53a74a785798c0c76146 | 1456 |
| chunk_page_125 | page_fallback | 125 | 125 | 77ad2166b891415f1d880d957c3d1737e7958e75db4bbcf9af5b8c48940b17e0 | 883 |
| chunk_page_126 | page_fallback | 126 | 126 | f638f175c4e71a0664a2aa823516985af5dafe3b42208a07a686e495be0dd76e | 2155 |
| chunk_page_127 | page_fallback | 127 | 127 | 69de1020dd8f945347fef616898bb9e368fde85279cc75357f8bbc7e8a8469e3 | 782 |
| chunk_page_128 | page_fallback | 128 | 128 | 01288c1c49aa3b8b825fabe0004f95859c2926f2a1df2ce0f251f31d8d5ae20e | 341 |
| chunk_page_129 | page_fallback | 129 | 129 | 2e0b8646d8e0493c068a82aad4cf87433dcb6b63c644bef9569745bec48ba460 | 399 |
| chunk_page_130 | page_fallback | 130 | 130 | 01964079c82fa46617a5118e6fe66ec65fdcb734dd57967cd8f51fbf1a30d8c1 | 1098 |
| chunk_page_131 | page_fallback | 131 | 131 | 7ead162b91c78ef807d895d58a96562740f091a4fce93501e3eb33dca1d315c3 | 1526 |
| chunk_page_132 | page_fallback | 132 | 132 | e68faf36e60cd5d89595dcbf83d4a27c9bc28b2c788fd8842101e7ff2734cccd | 1901 |
| chunk_page_133 | page_fallback | 133 | 133 | 16fae8150583918a348acecbbd2c2a623e8f7419ef7ef768f1e3118653a4816c | 353 |
| chunk_page_134 | page_fallback | 134 | 134 | 49dc42cd5227c0a328bdd98cc913aebb2cd1c57869c6bc89c34fe5227cbea062 | 334 |
| chunk_page_135 | page_fallback | 135 | 135 | b3d6ba38669537cacacbebf05c4b6021b589cacd2944342b06c746f9050749e6 | 975 |
| chunk_page_136 | page_fallback | 136 | 136 | 3b0b2af03500f57585e669638329731b079bc4ddb86661032b47d871b37d136e | 1760 |
| chunk_page_137 | page_fallback | 137 | 137 | 3b76ee69c9a4e69294e27b6f270312353ce31b861f402b454a5d81a258b98ade | 1219 |
| chunk_page_138 | page_fallback | 138 | 138 | 9810ed163f23707636639efa1d9db72e07b9ba1d3732ecdbfaf73f55d6a8c527 | 377 |
| chunk_page_139 | page_fallback | 139 | 139 | cb1291c4796de8ab07b82eade043b9e1f6a66cc8fc94f14407f0c2fdfb24f814 | 1610 |
| chunk_page_140 | page_fallback | 140 | 140 | 59141a86e515dc2f37606ef362a3a0a1a29b2e2f63a3fba03f5bd774455bdac5 | 2408 |
| chunk_page_141 | page_fallback | 141 | 141 | 5770ac078159b6abfc969f8bf5ce2c330bf96389ea37e76adae351989c9bcda7 | 2375 |
| chunk_page_142 | page_fallback | 142 | 142 | 48ef48c63812bec6b33ec52c369bef43d98ffdd1c9b112956281b969ca9bc0ef | 1487 |
| chunk_page_143 | page_fallback | 143 | 143 | 347c31dad83cd3497d7132462ec93a23e85d704c57b1a8d15cb4ce4caa3affd2 | 1112 |
| chunk_page_144 | page_fallback | 144 | 144 | 93252bc823fe53c534d794901e466a53053eec4fd74b55895d72a400a35476da | 1120 |
| chunk_page_145 | page_fallback | 145 | 145 | d50d0ada84d004da5d801f90bf3677995613999af2cc942391c5c08de4bb4163 | 2400 |

## 14. Validation

| Check | Value |
| --- | --- |
| all_pages_indexed | True |
| all_pages_have_fallback_chunk | True |
| document_regions_cover_all_pages | True |
| outline_ranges_cover_all_pages | True |
| all_tables_have_chunk | True |
| all_figures_have_chunk | True |
| all_registers_have_chunk | True |
| complete_page_coverage | True |
| complete_retrieval_coverage | True |

## 15. Notes

- This Manifest intentionally stores routing metadata, not the full PDF body text.
- Retrieve the source PDF text/diagram/table through `page_range` or `chunk_id` when answering engineering questions.
- The JSON file is the preferred machine-readable index; this Markdown file is a human-reviewable view with full page coverage and fallback routes.