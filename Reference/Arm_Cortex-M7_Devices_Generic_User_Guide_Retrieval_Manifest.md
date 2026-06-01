# ARM Cortex-M7 Devices Generic User Guide - Engineering Retrieval Manifest

> Purpose: routing map for ChatGPT / RAG / Agent / engineering QA over the uploaded source PDF. The manifest stores page ranges, indexes, hashes, chunk IDs and retrieval keys; it does not replace the source PDF text.

## 1. Source Document

| Field | Value |
| --- | --- |
| doc_id | ARM_CORTEX_M7_DEVICES_GUG_DUI0646B |
| file_name | Arm_Cortex-M7_Devices_Generic_User_Guide.pdf |
| title | ARM Cortex-M7 Devices Generic User Guide |
| document_number | ARM DUI 0646B |
| issue | B |
| release_id | ID082615 |
| release_date | 07-July-2015 |
| confidentiality | Non-Confidential |
| product_status | Final / developed product |
| page_count | 315 |
| file_size_bytes | 2016314 |
| file_sha256 | 4b474102e4dc490fdb759dde329715b1f348ebe433e97830f585bb92481f463a |
| official_documentation_url | https://developer.arm.com/documentation/dui0646/b/ |
| delivered_manifest_json_sha256 | 90c48f561231714de2807acc687966467373c6c3f2cfd916e1f04758538d8cb4 |

## 2. Coverage Summary

| Metric | Value |
| --- | --- |
| coverage_level | document-region/outline-section/page/table/figure/instruction/register/cmsis/topic/chunk-routing |
| complete_page_coverage | True |
| complete_retrieval_coverage | True |
| page_count | 315 |
| document_region_count | 11 |
| outline_entry_count | 264 |
| figure_count | 10 |
| table_count | 109 |
| instruction_group_count | 112 |
| instruction_mnemonic_route_count | 189 |
| register_section_route_count | 57 |
| register_table_route_count | 60 |
| cmsis_symbol_count | 33 |
| topic_route_count | 25 |
| revision_history_entry_count | 2 |
| page_index_count | 315 |
| page_fallback_chunk_count | 315 |
| chunk_count | 936 |
| pages_with_image_objects | 0 |
| missing_pages_from_page_index | [] |
| missing_pages_from_page_fallback_chunks | [] |
| pages_without_region_route | [] |
| pages_without_nonfallback_route | [] |
| range_model | overlapping page ranges allowed; each page may map to multiple outline sections, tables, figures, instruction groups, register routes and CMSIS symbols |

## 3. Retrieval Policy

1. Use page_fallback_chunks as the guaranteed last-resort route: every PDF page has exactly one fallback chunk.
2. Use outline_section chunks for chapter/section questions; parent and child outline ranges intentionally overlap.
3. Use instruction_group_index and instruction_mnemonic_route_index first for instruction questions; use section 3.1 summary tables for broad instruction-set coverage.
4. Use register_section_index and register_table_index first for NVIC, SCB, SysTick, MPU, FPU, cache and access-control register questions.
5. Use table_span_index and figure_span_index for table/diagram queries; retrieve the entire page_range, not just the caption line.
6. Use cmsis_symbol_index for CMSIS intrinsic/helper lookup; cross-check related instruction/register sections before answering.
7. This manifest stores routing metadata and hashes, not the source PDF body text; final answers should retrieve the source PDF page_range.

## 4. Document Region Index

| id | region | page_range | retrieval_use | chunk_id |
| --- | --- | --- | --- | --- |
| region_cover | Cover / Document Identity | 1 | title, document number, issue, release id | chunk_region_region_cover |
| region_release_information | Release Information / Copyright / Product Status | 2-3 | change history, proprietary notice, confidentiality, product status | chunk_region_region_release_information |
| region_contents | Contents | 4-5 | table of contents and top-level routing | chunk_region_region_contents |
| region_preface | Preface | 6-10 | book scope, audience, conventions, feedback, additional reading | chunk_region_region_preface |
| region_chapter_1 | Chapter 1 Introduction | 11-14 | processor overview, system interface, debug overview, core peripherals | chunk_region_region_chapter_1 |
| region_chapter_2 | Chapter 2 The Cortex-M7 Processor | 15-46 | programmers model, memory model, exception/fault handling, power management | chunk_region_region_chapter_2 |
| region_chapter_3 | Chapter 3 The Cortex-M7 Instruction Set | 47-231 | instruction set summary, instruction groups, CMSIS functions | chunk_region_region_chapter_3 |
| region_chapter_4 | Chapter 4 Cortex-M7 Peripherals | 232-304 | NVIC, SCB, SysTick, MPU, FPU, cache, access control registers | chunk_region_region_chapter_4 |
| region_appendix_a | Appendix A Cortex-M7 Options | 305-308 | implementation options and configuration choices | chunk_region_region_appendix_a |
| region_appendix_b | Appendix B Revisions | 309-310 | technical change list between issues | chunk_region_region_appendix_b |
| region_glossary | Glossary | 311-315 | terminology | chunk_region_region_glossary |

## 5. Outline Section Index

| id | level | section | title | page_range | tags | chunk_id |
| --- | --- | --- | --- | --- | --- | --- |
| ARM_Cortex_M7_Devices_Generic_User_Guide | 1 |  | ARM Cortex-M7 Devices Generic User Guide | 1-3 | general | chunk_outline_ARM_Cortex_M7_Devices_Generic_User_Guide |
| Contents | 1 |  | Contents | 4-5 | general | chunk_outline_Contents |
| Preface | 1 |  | Preface | 6-10 | general | chunk_outline_Preface |
| About_this_book | 2 |  | About this book | 7-9 | general | chunk_outline_About_this_book |
| Product_revision_status | 3 |  | Product revision status | 7 | revision | chunk_outline_Product_revision_status |
| Intended_audience | 3 |  | Intended audience | 7 | general | chunk_outline_Intended_audience |
| Using_this_book | 3 |  | Using this book | 7 | general | chunk_outline_Using_this_book |
| Typographical_conventions | 3 |  | Typographical conventions | 8 | general | chunk_outline_Typographical_conventions |
| Additional_reading | 3 |  | Additional reading | 9 | general | chunk_outline_Additional_reading |
| Feedback | 2 |  | Feedback | 10 | general | chunk_outline_Feedback |
| Feedback_on_content | 3 |  | Feedback on content | 10 | general | chunk_outline_Feedback_on_content |
| 1 | 1 | 1 | Introduction | 11-14 | overview | chunk_outline_1 |
| 1_1 | 2 | 1.1 | About the Cortex-M7 processor and core peripherals | 12-14 | general | chunk_outline_1_1 |
| 1_1_1 | 3 | 1.1.1 | System level interface | 13 | general | chunk_outline_1_1_1 |
| 1_1_2 | 3 | 1.1.2 | Integrated configurable debug | 13 | debug | chunk_outline_1_1_2 |
| 1_1_3 | 3 | 1.1.3 | Cortex-M7 processor features and benefits summary | 14 | general | chunk_outline_1_1_3 |
| 1_1_4 | 3 | 1.1.4 | Cortex-M7 processor core peripherals | 14 | general | chunk_outline_1_1_4 |
| 2 | 1 | 2 | The Cortex-M7 Processor | 15-46 | general | chunk_outline_2 |
| 2_1 | 2 | 2.1 | Programmers model | 16-25 | programmers_model | chunk_outline_2_1 |
| 2_1_1 | 3 | 2.1.1 | Processor mode and privilege levels for software execution | 16 | general | chunk_outline_2_1_1 |
| 2_1_2 | 3 | 2.1.2 | Stacks | 16 | stack | chunk_outline_2_1_2 |
| 2_1_3 | 3 | 2.1.3 | Core registers | 17-23 | register | chunk_outline_2_1_3 |
| 2_1_4 | 3 | 2.1.4 | Exceptions and interrupts | 24 | exception, interrupt | chunk_outline_2_1_4 |
| 2_1_5 | 3 | 2.1.5 | Data types | 24 | general | chunk_outline_2_1_5 |
| 2_1_6 | 3 | 2.1.6 | The Cortex Microcontroller Software Interface Standard | 24-25 | control | chunk_outline_2_1_6 |
| 2_2 | 2 | 2.2 | Memory model | 26-32 | memory | chunk_outline_2_2 |
| 2_2_1 | 3 | 2.2.1 | Memory regions, types and attributes | 26 | memory | chunk_outline_2_2_1 |
| 2_2_2 | 3 | 2.2.2 | Memory system ordering of memory accesses | 27 | memory | chunk_outline_2_2_2 |
| 2_2_3 | 3 | 2.2.3 | Behavior of memory accesses | 28 | memory | chunk_outline_2_2_3 |
| 2_2_4 | 3 | 2.2.4 | Software ordering of memory accesses | 29 | memory | chunk_outline_2_2_4 |
| 2_2_5 | 3 | 2.2.5 | Memory endianness | 29 | memory | chunk_outline_2_2_5 |
| 2_2_6 | 3 | 2.2.6 | Synchronization primitives | 30-31 | synchronization | chunk_outline_2_2_6 |
| 2_2_7 | 3 | 2.2.7 | Programming hints for the synchronization primitives | 32 | synchronization | chunk_outline_2_2_7 |
| 2_2_8 | 3 | 2.2.8 | Dynamic read allocate mode | 32 | general | chunk_outline_2_2_8 |
| 2_3 | 2 | 2.3 | Exception model | 33-40 | exception | chunk_outline_2_3 |
| 2_3_1 | 3 | 2.3.1 | Exception states | 33 | exception | chunk_outline_2_3_1 |
| 2_3_2 | 3 | 2.3.2 | Exception types | 33-34 | exception | chunk_outline_2_3_2 |
| 2_3_3 | 3 | 2.3.3 | Exception handlers | 35 | exception | chunk_outline_2_3_3 |
| 2_3_4 | 3 | 2.3.4 | Vector table | 35-36 | table | chunk_outline_2_3_4 |
| 2_3_5 | 3 | 2.3.5 | Exception priorities | 37 | exception | chunk_outline_2_3_5 |
| 2_3_6 | 3 | 2.3.6 | Interrupt priority grouping | 37 | interrupt | chunk_outline_2_3_6 |
| 2_3_7 | 3 | 2.3.7 | Exception entry and return | 37-40 | exception | chunk_outline_2_3_7 |
| 2_4 | 2 | 2.4 | Fault handling | 41-43 | fault | chunk_outline_2_4 |
| 2_4_1 | 3 | 2.4.1 | Fault types | 41 | fault | chunk_outline_2_4_1 |
| 2_4_2 | 3 | 2.4.2 | Fault escalation and hard faults | 42 | fault | chunk_outline_2_4_2 |
| 2_4_3 | 3 | 2.4.3 | Synchronous and Asynchronous bus faults | 43 | fault | chunk_outline_2_4_3 |
| 2_4_4 | 3 | 2.4.4 | Fault status registers and fault address registers | 43 | register, fault | chunk_outline_2_4_4 |
| 2_4_5 | 3 | 2.4.5 | Lockup | 43 | general | chunk_outline_2_4_5 |
| 2_5 | 2 | 2.5 | Power management | 44-46 | power | chunk_outline_2_5 |
| 2_5_1 | 3 | 2.5.1 | Entering sleep mode | 44 | power | chunk_outline_2_5_1 |
| 2_5_2 | 3 | 2.5.2 | Wakeup from sleep mode | 45 | power | chunk_outline_2_5_2 |
| 2_5_3 | 3 | 2.5.3 | The optional Wakeup Interrupt Controller | 45 | interrupt, power, control, options | chunk_outline_2_5_3 |
| 2_5_4 | 3 | 2.5.4 | The optional external event input | 45 | options | chunk_outline_2_5_4 |
| 2_5_5 | 3 | 2.5.5 | Power management programming hints | 46 | power | chunk_outline_2_5_5 |
| 3 | 1 | 3 | The Cortex-M7 Instruction Set | 47-231 | instruction | chunk_outline_3 |
| 3_1 | 2 | 3.1 | Instruction set summary | 48-57 | instruction | chunk_outline_3_1 |
| 3_1_1 | 3 | 3.1.1 | Binary compatibility with other Cortex processors | 57 | general | chunk_outline_3_1_1 |
| 3_2 | 2 | 3.2 | CMSIS functions | 58-59 | cmsis | chunk_outline_3_2 |
| 3_3 | 2 | 3.3 | About the instruction descriptions | 60-69 | instruction | chunk_outline_3_3 |
| 3_3_1 | 3 | 3.3.1 | Operands | 61 | general | chunk_outline_3_3_1 |
| 3_3_2 | 3 | 3.3.2 | Restrictions when using PC or SP | 61 | general | chunk_outline_3_3_2 |
| 3_3_3 | 3 | 3.3.3 | Flexible second operand | 61 | general | chunk_outline_3_3_3 |
| 3_3_4 | 3 | 3.3.4 | Shift Operations | 62-64 | general | chunk_outline_3_3_4 |
| 3_3_5 | 3 | 3.3.5 | Address alignment | 65 | general | chunk_outline_3_3_5 |
| 3_3_6 | 3 | 3.3.6 | PC-relative expressions | 65 | general | chunk_outline_3_3_6 |
| 3_3_7 | 3 | 3.3.7 | Conditional execution | 66-68 | general | chunk_outline_3_3_7 |
| 3_3_8 | 3 | 3.3.8 | Instruction width selection | 69 | instruction | chunk_outline_3_3_8 |
| 3_4 | 2 | 3.4 | Memory access instructions | 70-87 | memory, instruction | chunk_outline_3_4 |
| 3_4_1 | 3 | 3.4.1 | ADR | 71 | general | chunk_outline_3_4_1 |
| 3_4_2 | 3 | 3.4.2 | LDR and STR, immediate offset | 72-74 | general | chunk_outline_3_4_2 |
| 3_4_3 | 3 | 3.4.3 | LDR and STR, register offset | 75-76 | register | chunk_outline_3_4_3 |
| 3_4_4 | 3 | 3.4.4 | LDR and STR, unprivileged | 77 | general | chunk_outline_3_4_4 |
| 3_4_5 | 3 | 3.4.5 | LDR, PC-relative | 78-79 | general | chunk_outline_3_4_5 |
| 3_4_6 | 3 | 3.4.6 | LDM and STM | 80-81 | general | chunk_outline_3_4_6 |
| 3_4_7 | 3 | 3.4.7 | PLD | 82 | general | chunk_outline_3_4_7 |
| 3_4_8 | 3 | 3.4.8 | PUSH and POP | 83-84 | general | chunk_outline_3_4_8 |
| 3_4_9 | 3 | 3.4.9 | LDREX and STREX | 85-86 | general | chunk_outline_3_4_9 |
| 3_4_10 | 3 | 3.4.10 | CLREX | 87 | general | chunk_outline_3_4_10 |
| 3_5 | 2 | 3.5 | General data processing instructions | 88-127 | instruction, data_processing | chunk_outline_3_5 |
| 3_5_1 | 3 | 3.5.1 | ADD, ADC, SUB, SBC, and RSB | 90-92 | general | chunk_outline_3_5_1 |
| 3_5_2 | 3 | 3.5.2 | AND, ORR, EOR, BIC, and ORN | 93-94 | general | chunk_outline_3_5_2 |
| 3_5_3 | 3 | 3.5.3 | ASR, LSL, LSR, ROR, and RRX | 95-96 | general | chunk_outline_3_5_3 |
| 3_5_4 | 3 | 3.5.4 | CLZ | 97 | general | chunk_outline_3_5_4 |
| 3_5_5 | 3 | 3.5.5 | CMP and CMN | 98 | general | chunk_outline_3_5_5 |
| 3_5_6 | 3 | 3.5.6 | MOV and MVN | 99-100 | general | chunk_outline_3_5_6 |
| 3_5_7 | 3 | 3.5.7 | MOVT | 101 | general | chunk_outline_3_5_7 |
| 3_5_8 | 3 | 3.5.8 | REV, REV16, REVSH, and RBIT | 102 | general | chunk_outline_3_5_8 |
| 3_5_9 | 3 | 3.5.9 | SADD16 and SADD8 | 103-104 | general | chunk_outline_3_5_9 |
| 3_5_10 | 3 | 3.5.10 | SHADD16 and SHADD8 | 105 | general | chunk_outline_3_5_10 |
| 3_5_11 | 3 | 3.5.11 | SHASX and SHSAX | 106-107 | general | chunk_outline_3_5_11 |
| 3_5_12 | 3 | 3.5.12 | SHSUB16 and SHSUB8 | 108 | general | chunk_outline_3_5_12 |
| 3_5_13 | 3 | 3.5.13 | SSUB16 and SSUB8 | 109-110 | general | chunk_outline_3_5_13 |
| 3_5_14 | 3 | 3.5.14 | SASX and SSAX | 111-112 | general | chunk_outline_3_5_14 |
| 3_5_15 | 3 | 3.5.15 | TST and TEQ | 113 | general | chunk_outline_3_5_15 |
| 3_5_16 | 3 | 3.5.16 | UADD16 and UADD8 | 114-115 | general | chunk_outline_3_5_16 |
| 3_5_17 | 3 | 3.5.17 | UASX and USAX | 116-118 | general | chunk_outline_3_5_17 |
| 3_5_18 | 3 | 3.5.18 | UHADD16 and UHADD8 | 119 | general | chunk_outline_3_5_18 |
| 3_5_19 | 3 | 3.5.19 | UHASX and UHSAX | 120-121 | general | chunk_outline_3_5_19 |
| 3_5_20 | 3 | 3.5.20 | UHSUB16 and UHSUB8 | 122 | general | chunk_outline_3_5_20 |
| 3_5_21 | 3 | 3.5.21 | SEL | 123 | general | chunk_outline_3_5_21 |
| 3_5_22 | 3 | 3.5.22 | USAD8 | 124 | general | chunk_outline_3_5_22 |
| 3_5_23 | 3 | 3.5.23 | USADA8 | 125 | general | chunk_outline_3_5_23 |
| 3_5_24 | 3 | 3.5.24 | USUB16 and USUB8 | 126-127 | general | chunk_outline_3_5_24 |
| 3_6 | 2 | 3.6 | Multiply and divide instructions | 128-149 | instruction, multiply_divide | chunk_outline_3_6 |
| 3_6_1 | 3 | 3.6.1 | MUL, MLA, and MLS | 129-130 | general | chunk_outline_3_6_1 |
| 3_6_2 | 3 | 3.6.2 | UMULL, UMAAL, UMLAL | 131-132 | general | chunk_outline_3_6_2 |
| 3_6_3 | 3 | 3.6.3 | SMLAWB, SMLAWT, SMLABB, SMLABT, SMLATB, and SMLATT | 133-134 | general | chunk_outline_3_6_3 |
| 3_6_4 | 3 | 3.6.4 | SMLAD and SMLADX | 135-136 | general | chunk_outline_3_6_4 |
| 3_6_5 | 3 | 3.6.5 | SMLALD, SMLALDX, SMLALBB, SMLALBT, SMLALTB, and SMLALTT | 137-138 | general | chunk_outline_3_6_5 |
| 3_6_6 | 3 | 3.6.6 | SMLSD and SMLSLD | 139-140 | general | chunk_outline_3_6_6 |
| 3_6_7 | 3 | 3.6.7 | SMMLA and SMMLS | 141-142 | general | chunk_outline_3_6_7 |
| 3_6_8 | 3 | 3.6.8 | SMMUL | 143 | general | chunk_outline_3_6_8 |
| 3_6_9 | 3 | 3.6.9 | SMUAD and SMUSD | 144-145 | general | chunk_outline_3_6_9 |
| 3_6_10 | 3 | 3.6.10 | SMUL and SMULW | 146-147 | general | chunk_outline_3_6_10 |
| 3_6_11 | 3 | 3.6.11 | UMULL, UMLAL, SMULL, and SMLAL | 148 | general | chunk_outline_3_6_11 |
| 3_6_12 | 3 | 3.6.12 | SDIV and UDIV | 149 | general | chunk_outline_3_6_12 |
| 3_7 | 2 | 3.7 | Saturating instructions | 150-161 | instruction, saturation | chunk_outline_3_7 |
| 3_7_1 | 3 | 3.7.1 | SSAT and USAT | 151 | general | chunk_outline_3_7_1 |
| 3_7_2 | 3 | 3.7.2 | SSAT16 and USAT16 | 152 | general | chunk_outline_3_7_2 |
| 3_7_3 | 3 | 3.7.3 | QADD and QSUB | 153-154 | general | chunk_outline_3_7_3 |
| 3_7_4 | 3 | 3.7.4 | QASX and QSAX | 155-156 | general | chunk_outline_3_7_4 |
| 3_7_5 | 3 | 3.7.5 | QDADD and QDSUB | 157 | general | chunk_outline_3_7_5 |
| 3_7_6 | 3 | 3.7.6 | UQASX and UQSAX | 158-159 | general | chunk_outline_3_7_6 |
| 3_7_7 | 3 | 3.7.7 | UQADD and UQSUB | 160-161 | general | chunk_outline_3_7_7 |
| 3_8 | 2 | 3.8 | Packing and unpacking instructions | 162-168 | instruction, packing_unpacking | chunk_outline_3_8 |
| 3_8_1 | 3 | 3.8.1 | PKHBT and PKHTB | 163-164 | general | chunk_outline_3_8_1 |
| 3_8_2 | 3 | 3.8.2 | SXT and UXT | 165-166 | general | chunk_outline_3_8_2 |
| 3_8_3 | 3 | 3.8.3 | SXTA and UXTA | 167-168 | general | chunk_outline_3_8_3 |
| 3_9 | 2 | 3.9 | Bit field instructions | 169-172 | instruction, bitfield | chunk_outline_3_9 |
| 3_9_1 | 3 | 3.9.1 | BFC and BFI | 170 | general | chunk_outline_3_9_1 |
| 3_9_2 | 3 | 3.9.2 | SBFX and UBFX | 171 | general | chunk_outline_3_9_2 |
| 3_9_3 | 3 | 3.9.3 | SXT and UXT | 172 | general | chunk_outline_3_9_3 |
| 3_10 | 2 | 3.10 | Branch and control instructions | 173-180 | instruction, branch_control, control | chunk_outline_3_10 |
| 3_10_1 | 3 | 3.10.1 | B, BL, BX, and BLX | 174-175 | general | chunk_outline_3_10_1 |
| 3_10_2 | 3 | 3.10.2 | CBZ and CBNZ | 176 | general | chunk_outline_3_10_2 |
| 3_10_3 | 3 | 3.10.3 | IT | 177-178 | general | chunk_outline_3_10_3 |
| 3_10_4 | 3 | 3.10.4 | TBB and TBH | 179-180 | general | chunk_outline_3_10_4 |
| 3_11 | 2 | 3.11 | Floating-point instructions | 181-217 | instruction, floating_point | chunk_outline_3_11 |
| 3_11_1 | 3 | 3.11.1 | VABS | 183 | general | chunk_outline_3_11_1 |
| 3_11_2 | 3 | 3.11.2 | VADD | 184 | general | chunk_outline_3_11_2 |
| 3_11_3 | 3 | 3.11.3 | VCMP and VCMPE | 185 | general | chunk_outline_3_11_3 |
| 3_11_4 | 3 | 3.11.4 | VCVT and VCVTR between floating-point and integer | 186 | floating_point | chunk_outline_3_11_4 |
| 3_11_5 | 3 | 3.11.5 | VCVT between floating-point and fixed-point | 187 | floating_point | chunk_outline_3_11_5 |
| 3_11_6 | 3 | 3.11.6 | VCVTB and VCVTT | 188 | general | chunk_outline_3_11_6 |
| 3_11_7 | 3 | 3.11.7 | VDIV | 189 | general | chunk_outline_3_11_7 |
| 3_11_8 | 3 | 3.11.8 | VFMA and VFMS | 190 | general | chunk_outline_3_11_8 |
| 3_11_9 | 3 | 3.11.9 | VFNMA and VFNMS | 191 | general | chunk_outline_3_11_9 |
| 3_11_10 | 3 | 3.11.10 | VLDM | 192 | general | chunk_outline_3_11_10 |
| 3_11_11 | 3 | 3.11.11 | VLDR | 193 | general | chunk_outline_3_11_11 |
| 3_11_12 | 3 | 3.11.12 | VMLA and VMLS | 194 | general | chunk_outline_3_11_12 |
| 3_11_13 | 3 | 3.11.13 | VMOV Immediate | 195 | general | chunk_outline_3_11_13 |
| 3_11_14 | 3 | 3.11.14 | VMOV Register | 196 | register | chunk_outline_3_11_14 |
| 3_11_15 | 3 | 3.11.15 | VMOV Scalar to ARM Core register | 197 | register | chunk_outline_3_11_15 |
| 3_11_16 | 3 | 3.11.16 | VMOV ARM Core register to single-precision | 198 | register | chunk_outline_3_11_16 |
| 3_11_17 | 3 | 3.11.17 | VMOV two ARM Core registers to two single-precision registers | 199 | register | chunk_outline_3_11_17 |
| 3_11_18 | 3 | 3.11.18 | VMOV two ARM core registers and a double-precision register | 200 | register | chunk_outline_3_11_18 |
| 3_11_19 | 3 | 3.11.19 | VMOV ARM Core register to scalar | 201 | register | chunk_outline_3_11_19 |
| 3_11_20 | 3 | 3.11.20 | VMRS | 202 | general | chunk_outline_3_11_20 |
| 3_11_21 | 3 | 3.11.21 | VMSR | 203 | general | chunk_outline_3_11_21 |
| 3_11_22 | 3 | 3.11.22 | VMUL | 204 | general | chunk_outline_3_11_22 |
| 3_11_23 | 3 | 3.11.23 | VNEG | 205 | general | chunk_outline_3_11_23 |
| 3_11_24 | 3 | 3.11.24 | VNMLA, VNMLS and VNMUL | 206 | general | chunk_outline_3_11_24 |
| 3_11_25 | 3 | 3.11.25 | VPOP | 207 | general | chunk_outline_3_11_25 |
| 3_11_26 | 3 | 3.11.26 | VPUSH | 208 | general | chunk_outline_3_11_26 |
| 3_11_27 | 3 | 3.11.27 | VSQRT | 209 | general | chunk_outline_3_11_27 |
| 3_11_28 | 3 | 3.11.28 | VSTM | 210 | general | chunk_outline_3_11_28 |
| 3_11_29 | 3 | 3.11.29 | VSTR | 211 | general | chunk_outline_3_11_29 |
| 3_11_30 | 3 | 3.11.30 | VSUB | 212 | general | chunk_outline_3_11_30 |
| 3_11_31 | 3 | 3.11.31 | VSEL | 213 | general | chunk_outline_3_11_31 |
| 3_11_32 | 3 | 3.11.32 | VMAXNM and VMINNM | 214 | general | chunk_outline_3_11_32 |
| 3_11_33 | 3 | 3.11.33 | VCVTA, VCVTN, VCVTP and VCVTM | 215 | general | chunk_outline_3_11_33 |
| 3_11_34 | 3 | 3.11.34 | VRINTR and VRINTX | 216 | general | chunk_outline_3_11_34 |
| 3_11_35 | 3 | 3.11.35 | VRINTA, VRINTN, VRINTP, VRINTM, and VRINTZ | 217 | general | chunk_outline_3_11_35 |
| 3_12 | 2 | 3.12 | Miscellaneous instructions | 218-231 | instruction | chunk_outline_3_12 |
| 3_12_1 | 3 | 3.12.1 | BKPT | 219 | general | chunk_outline_3_12_1 |
| 3_12_2 | 3 | 3.12.2 | CPS | 220 | general | chunk_outline_3_12_2 |
| 3_12_3 | 3 | 3.12.3 | CPY | 220 | general | chunk_outline_3_12_3 |
| 3_12_4 | 3 | 3.12.4 | DMB | 221 | general | chunk_outline_3_12_4 |
| 3_12_5 | 3 | 3.12.5 | DSB | 222 | general | chunk_outline_3_12_5 |
| 3_12_6 | 3 | 3.12.6 | ISB | 223 | general | chunk_outline_3_12_6 |
| 3_12_7 | 3 | 3.12.7 | MRS | 224 | general | chunk_outline_3_12_7 |
| 3_12_8 | 3 | 3.12.8 | MSR | 225 | general | chunk_outline_3_12_8 |
| 3_12_9 | 3 | 3.12.9 | NEG | 226 | general | chunk_outline_3_12_9 |
| 3_12_10 | 3 | 3.12.10 | NOP | 227 | general | chunk_outline_3_12_10 |
| 3_12_11 | 3 | 3.12.11 | SEV | 228 | general | chunk_outline_3_12_11 |
| 3_12_12 | 3 | 3.12.12 | SVC | 229 | general | chunk_outline_3_12_12 |
| 3_12_13 | 3 | 3.12.13 | WFE | 230 | general | chunk_outline_3_12_13 |
| 3_12_14 | 3 | 3.12.14 | WFI | 231 | general | chunk_outline_3_12_14 |
| 4 | 1 | 4 | Cortex-M7 Peripherals | 232-304 | general | chunk_outline_4 |
| 4_1 | 2 | 4.1 | About the Cortex-M7 peripherals | 233 | general | chunk_outline_4_1 |
| 4_2 | 2 | 4.2 | Nested Vectored Interrupt Controller | 234-241 | interrupt, control | chunk_outline_4_2 |
| 4_2_1 | 3 | 4.2.1 | Accessing the Cortex-M7 NVIC registers using CMSIS | 235 | register, cmsis, nvic | chunk_outline_4_2_1 |
| 4_2_2 | 3 | 4.2.2 | Interrupt Set-enable Registers | 235 | register, interrupt | chunk_outline_4_2_2 |
| 4_2_3 | 3 | 4.2.3 | Interrupt Clear-enable Registers | 236 | register, interrupt | chunk_outline_4_2_3 |
| 4_2_4 | 3 | 4.2.4 | Interrupt Set-pending Registers | 236 | register, interrupt | chunk_outline_4_2_4 |
| 4_2_5 | 3 | 4.2.5 | Interrupt Clear-pending Registers | 237 | register, interrupt | chunk_outline_4_2_5 |
| 4_2_6 | 3 | 4.2.6 | Interrupt Active Bit Registers | 238 | register, interrupt | chunk_outline_4_2_6 |
| 4_2_7 | 3 | 4.2.7 | Interrupt Priority Registers | 238 | register, interrupt | chunk_outline_4_2_7 |
| 4_2_8 | 3 | 4.2.8 | Software Trigger Interrupt Register | 239 | register, interrupt | chunk_outline_4_2_8 |
| 4_2_9 | 3 | 4.2.9 | Level-sensitive and pulse interrupts | 239 | interrupt | chunk_outline_4_2_9 |
| 4_2_10 | 3 | 4.2.10 | NVIC design hints and tips | 240-241 | nvic | chunk_outline_4_2_10 |
| 4_3 | 2 | 4.3 | System control block | 242-263 | control, scb | chunk_outline_4_3 |
| 4_3_1 | 3 | 4.3.1 | Auxiliary Control Register | 242-243 | register, control | chunk_outline_4_3_1 |
| 4_3_2 | 3 | 4.3.2 | CPUID Base Register | 244 | register | chunk_outline_4_3_2 |
| 4_3_3 | 3 | 4.3.3 | Interrupt Control and State Register | 245-247 | register, interrupt, control | chunk_outline_4_3_3 |
| 4_3_4 | 3 | 4.3.4 | Vector Table Offset Register | 248 | register, table | chunk_outline_4_3_4 |
| 4_3_5 | 3 | 4.3.5 | Application Interrupt and Reset Control Register | 248-250 | register, interrupt, control | chunk_outline_4_3_5 |
| 4_3_6 | 3 | 4.3.6 | System Control Register | 251 | register, control, scb | chunk_outline_4_3_6 |
| 4_3_7 | 3 | 4.3.7 | Configuration and Control Register | 251-252 | register, control | chunk_outline_4_3_7 |
| 4_3_8 | 3 | 4.3.8 | System Handler Priority Registers | 253-254 | register | chunk_outline_4_3_8 |
| 4_3_9 | 3 | 4.3.9 | System Handler Control and State Register | 255 | register, control | chunk_outline_4_3_9 |
| 4_3_10 | 3 | 4.3.10 | Configurable Fault Status Register | 256-261 | register, fault | chunk_outline_4_3_10 |
| 4_3_11 | 3 | 4.3.11 | HardFault Status Register | 262 | register, fault | chunk_outline_4_3_11 |
| 4_3_12 | 3 | 4.3.12 | MemManage Fault Address Register | 262 | register, fault | chunk_outline_4_3_12 |
| 4_3_13 | 3 | 4.3.13 | BusFault Address Register | 263 | register, fault | chunk_outline_4_3_13 |
| 4_3_14 | 3 | 4.3.14 | System control block design hints and tips | 263 | control, scb | chunk_outline_4_3_14 |
| 4_4 | 2 | 4.4 | System timer, SysTick | 264-267 | systick | chunk_outline_4_4 |
| 4_4_1 | 3 | 4.4.1 | SysTick Control and Status Register | 264 | register, control, systick | chunk_outline_4_4_1 |
| 4_4_2 | 3 | 4.4.2 | SysTick Reload Value Register | 265 | register, load_store, systick | chunk_outline_4_4_2 |
| 4_4_3 | 3 | 4.4.3 | SysTick Current Value Register | 266 | register, systick | chunk_outline_4_4_3 |
| 4_4_4 | 3 | 4.4.4 | SysTick Calibration Value Register | 266 | register, systick | chunk_outline_4_4_4 |
| 4_4_5 | 3 | 4.4.5 | SysTick design hints and tips | 267 | systick | chunk_outline_4_4_5 |
| 4_5 | 2 | 4.5 | Processor features | 268-273 | general | chunk_outline_4_5 |
| 4_5_1 | 3 | 4.5.1 | Cache Level ID Register | 268 | register, cache | chunk_outline_4_5_1 |
| 4_5_2 | 3 | 4.5.2 | Cache Type Register | 269 | register, cache | chunk_outline_4_5_2 |
| 4_5_3 | 3 | 4.5.3 | Cache Size ID Register | 270 | register, cache | chunk_outline_4_5_3 |
| 4_5_4 | 3 | 4.5.4 | Cache Size Selection Register | 271 | register, cache | chunk_outline_4_5_4 |
| 4_5_5 | 3 | 4.5.5 | Instruction Error bank Register 0-1 | 271-272 | register, instruction | chunk_outline_4_5_5 |
| 4_5_6 | 3 | 4.5.6 | Data Error bank Register 0-1 | 273 | register | chunk_outline_4_5_6 |
| 4_6 | 2 | 4.6 | Optional Memory Protection Unit | 274-285 | memory, options | chunk_outline_4_6 |
| 4_6_1 | 3 | 4.6.1 | MPU Type Register | 275 | register, mpu | chunk_outline_4_6_1 |
| 4_6_2 | 3 | 4.6.2 | MPU Control Register | 276-277 | register, mpu, control | chunk_outline_4_6_2 |
| 4_6_3 | 3 | 4.6.3 | MPU Region Number Register | 278 | register, mpu | chunk_outline_4_6_3 |
| 4_6_4 | 3 | 4.6.4 | MPU Region Base Address Register | 278 | register, mpu | chunk_outline_4_6_4 |
| 4_6_5 | 3 | 4.6.5 | MPU Region Attribute and Size Register | 279-280 | register, mpu | chunk_outline_4_6_5 |
| 4_6_6 | 3 | 4.6.6 | MPU access permission attributes | 281 | mpu | chunk_outline_4_6_6 |
| 4_6_7 | 3 | 4.6.7 | MPU mismatch | 282 | mpu | chunk_outline_4_6_7 |
| 4_6_8 | 3 | 4.6.8 | Updating an MPU region | 283-284 | mpu | chunk_outline_4_6_8 |
| 4_6_9 | 3 | 4.6.9 | MPU design hints and tips | 285 | mpu | chunk_outline_4_6_9 |
| 4_7 | 2 | 4.7 | Floating Point Unit | 286-291 | floating_point | chunk_outline_4_7 |
| 4_7_1 | 3 | 4.7.1 | Coprocessor Access Control Register | 287 | register, control, access_control | chunk_outline_4_7_1 |
| 4_7_2 | 3 | 4.7.2 | Floating-point Context Control Register | 287 | register, control, floating_point | chunk_outline_4_7_2 |
| 4_7_3 | 3 | 4.7.3 | Floating-point Context Address Register | 288 | register, floating_point | chunk_outline_4_7_3 |
| 4_7_4 | 3 | 4.7.4 | Floating-point Status Control Register | 289 | register, control, floating_point | chunk_outline_4_7_4 |
| 4_7_5 | 3 | 4.7.5 | Floating-point Default Status Control Register | 290 | register, fault, control, floating_point | chunk_outline_4_7_5 |
| 4_7_6 | 3 | 4.7.6 | Enabling the FPU | 290-291 | floating_point | chunk_outline_4_7_6 |
| 4_8 | 2 | 4.8 | Cache maintenance operations | 292-296 | cache | chunk_outline_4_8 |
| 4_8_1 | 3 | 4.8.1 | Full instruction cache operation | 292 | instruction, cache | chunk_outline_4_8_1 |
| 4_8_2 | 3 | 4.8.2 | Instruction and data cache operations by address | 293 | instruction, cache | chunk_outline_4_8_2 |
| 4_8_3 | 3 | 4.8.3 | Data cache operations by set-way | 293 | cache | chunk_outline_4_8_3 |
| 4_8_4 | 3 | 4.8.4 | Accessing the Cortex-M7 NVIC cache maintenance operations using CMSIS | 293 | cmsis, nvic, cache | chunk_outline_4_8_4 |
| 4_8_5 | 3 | 4.8.5 | Initializing and enabling the L1 cache | 294-295 | cache | chunk_outline_4_8_5 |
| 4_8_6 | 3 | 4.8.6 | Faults handling considerations | 296 | fault | chunk_outline_4_8_6 |
| 4_8_7 | 3 | 4.8.7 | Cache maintenance design hints and tips | 296 | cache | chunk_outline_4_8_7 |
| 4_9 | 2 | 4.9 | Access control | 297-304 | control, access_control | chunk_outline_4_9 |
| 4_9_1 | 3 | 4.9.1 | Instruction and Data Tightly-Coupled Memory Control Registers | 298-299 | register, memory, instruction, control, tcm | chunk_outline_4_9_1 |
| 4_9_2 | 3 | 4.9.2 | AHBP Control Register | 300 | register, control | chunk_outline_4_9_2 |
| 4_9_3 | 3 | 4.9.3 | L1 Cache Control Register | 301-302 | register, control, cache | chunk_outline_4_9_3 |
| 4_9_4 | 3 | 4.9.4 | AHB Slave Control Register | 303 | register, control | chunk_outline_4_9_4 |
| 4_9_5 | 3 | 4.9.5 | Auxiliary Bus Fault Status register | 304 | register, fault | chunk_outline_4_9_5 |
| A | 1 | A | Cortex-M7 Options | 305-308 | options | chunk_outline_A |
| A_1 | 2 | A.1 | Cortex-M7 processor options | 306-308 | options | chunk_outline_A_1 |
| B | 1 | B | Revisions | 309-310 | revision | chunk_outline_B |
| Glossary | 1 |  | Glossary | 311-315 | glossary | chunk_outline_Glossary |

## 6. Instruction Group Index

| section | mnemonics | category | title | page_range | chunk_id |
| --- | --- | --- | --- | --- | --- |
| 3.4.1 | ADR | memory_access_instruction | ADR | 71 | chunk_instruction_3_4_1_ADR |
| 3.4.2 | LDR, STR | memory_access_instruction | LDR and STR, immediate offset | 72-74 | chunk_instruction_3_4_2_LDR_and_STR_immediate_offset |
| 3.4.3 | LDR, STR | memory_access_instruction | LDR and STR, register offset | 75-76 | chunk_instruction_3_4_3_LDR_and_STR_register_offset |
| 3.4.4 | LDR, STR | memory_access_instruction | LDR and STR, unprivileged | 77 | chunk_instruction_3_4_4_LDR_and_STR_unprivileged |
| 3.4.5 | LDR | memory_access_instruction | LDR, PC-relative | 78-79 | chunk_instruction_3_4_5_LDR_PC_relative |
| 3.4.6 | LDM, STM | memory_access_instruction | LDM and STM | 80-81 | chunk_instruction_3_4_6_LDM_and_STM |
| 3.4.7 | PLD | memory_access_instruction | PLD | 82 | chunk_instruction_3_4_7_PLD |
| 3.4.8 | PUSH, POP | memory_access_instruction | PUSH and POP | 83-84 | chunk_instruction_3_4_8_PUSH_and_POP |
| 3.4.9 | LDREX, STREX | memory_access_instruction | LDREX and STREX | 85-86 | chunk_instruction_3_4_9_LDREX_and_STREX |
| 3.4.10 | CLREX | memory_access_instruction | CLREX | 87 | chunk_instruction_3_4_10_CLREX |
| 3.5.1 | ADD, ADC, SUB, SBC, RSB | data_processing_instruction | ADD, ADC, SUB, SBC, and RSB | 90-92 | chunk_instruction_3_5_1_ADD_ADC_SUB_SBC_and_RSB |
| 3.5.2 | AND, ORR, EOR, BIC, ORN | data_processing_instruction | AND, ORR, EOR, BIC, and ORN | 93-94 | chunk_instruction_3_5_2_AND_ORR_EOR_BIC_and_ORN |
| 3.5.3 | ASR, LSL, LSR, ROR, RRX | data_processing_instruction | ASR, LSL, LSR, ROR, and RRX | 95-96 | chunk_instruction_3_5_3_ASR_LSL_LSR_ROR_and_RRX |
| 3.5.4 | CLZ | data_processing_instruction | CLZ | 97 | chunk_instruction_3_5_4_CLZ |
| 3.5.5 | CMP, CMN | data_processing_instruction | CMP and CMN | 98 | chunk_instruction_3_5_5_CMP_and_CMN |
| 3.5.6 | MOV, MVN | data_processing_instruction | MOV and MVN | 99-100 | chunk_instruction_3_5_6_MOV_and_MVN |
| 3.5.7 | MOVT | data_processing_instruction | MOVT | 101 | chunk_instruction_3_5_7_MOVT |
| 3.5.8 | REV, REV16, REVSH, RBIT | data_processing_instruction | REV, REV16, REVSH, and RBIT | 102 | chunk_instruction_3_5_8_REV_REV16_REVSH_and_RBIT |
| 3.5.9 | SADD16, SADD8 | data_processing_instruction | SADD16 and SADD8 | 103-104 | chunk_instruction_3_5_9_SADD16_and_SADD8 |
| 3.5.10 | SHADD16, SHADD8 | data_processing_instruction | SHADD16 and SHADD8 | 105 | chunk_instruction_3_5_10_SHADD16_and_SHADD8 |
| 3.5.11 | SHASX, SHSAX | data_processing_instruction | SHASX and SHSAX | 106-107 | chunk_instruction_3_5_11_SHASX_and_SHSAX |
| 3.5.12 | SHSUB16, SHSUB8 | data_processing_instruction | SHSUB16 and SHSUB8 | 108 | chunk_instruction_3_5_12_SHSUB16_and_SHSUB8 |
| 3.5.13 | SSUB16, SSUB8 | data_processing_instruction | SSUB16 and SSUB8 | 109-110 | chunk_instruction_3_5_13_SSUB16_and_SSUB8 |
| 3.5.14 | SASX, SSAX | data_processing_instruction | SASX and SSAX | 111-112 | chunk_instruction_3_5_14_SASX_and_SSAX |
| 3.5.15 | TST, TEQ | data_processing_instruction | TST and TEQ | 113 | chunk_instruction_3_5_15_TST_and_TEQ |
| 3.5.16 | UADD16, UADD8 | data_processing_instruction | UADD16 and UADD8 | 114-115 | chunk_instruction_3_5_16_UADD16_and_UADD8 |
| 3.5.17 | UASX, USAX | data_processing_instruction | UASX and USAX | 116-118 | chunk_instruction_3_5_17_UASX_and_USAX |
| 3.5.18 | UHADD16, UHADD8 | data_processing_instruction | UHADD16 and UHADD8 | 119 | chunk_instruction_3_5_18_UHADD16_and_UHADD8 |
| 3.5.19 | UHASX, UHSAX | data_processing_instruction | UHASX and UHSAX | 120-121 | chunk_instruction_3_5_19_UHASX_and_UHSAX |
| 3.5.20 | UHSUB16, UHSUB8 | data_processing_instruction | UHSUB16 and UHSUB8 | 122 | chunk_instruction_3_5_20_UHSUB16_and_UHSUB8 |
| 3.5.21 | SEL | data_processing_instruction | SEL | 123 | chunk_instruction_3_5_21_SEL |
| 3.5.22 | USAD8 | data_processing_instruction | USAD8 | 124 | chunk_instruction_3_5_22_USAD8 |
| 3.5.23 | USADA8 | data_processing_instruction | USADA8 | 125 | chunk_instruction_3_5_23_USADA8 |
| 3.5.24 | USUB16, USUB8 | data_processing_instruction | USUB16 and USUB8 | 126-127 | chunk_instruction_3_5_24_USUB16_and_USUB8 |
| 3.6.1 | MUL, MLA, MLS | multiply_divide_instruction | MUL, MLA, and MLS | 129-130 | chunk_instruction_3_6_1_MUL_MLA_and_MLS |
| 3.6.2 | UMULL, UMAAL, UMLAL | multiply_divide_instruction | UMULL, UMAAL, UMLAL | 131-132 | chunk_instruction_3_6_2_UMULL_UMAAL_UMLAL |
| 3.6.3 | SMLAWB, SMLAWT, SMLABB, SMLABT, SMLATB, SMLATT | multiply_divide_instruction | SMLAWB, SMLAWT, SMLABB, SMLABT, SMLATB, and SMLATT | 133-134 | chunk_instruction_3_6_3_SMLAWB_SMLAWT_SMLABB_SMLABT_SMLATB_and_SMLATT |
| 3.6.4 | SMLAD, SMLADX | multiply_divide_instruction | SMLAD and SMLADX | 135-136 | chunk_instruction_3_6_4_SMLAD_and_SMLADX |
| 3.6.5 | SMLALD, SMLALDX, SMLALBB, SMLALBT, SMLALTB, SMLALTT | multiply_divide_instruction | SMLALD, SMLALDX, SMLALBB, SMLALBT, SMLALTB, and SMLALTT | 137-138 | chunk_instruction_3_6_5_SMLALD_SMLALDX_SMLALBB_SMLALBT_SMLALTB_and_SMLALTT |
| 3.6.6 | SMLSD, SMLSLD | multiply_divide_instruction | SMLSD and SMLSLD | 139-140 | chunk_instruction_3_6_6_SMLSD_and_SMLSLD |
| 3.6.7 | SMMLA, SMMLS | multiply_divide_instruction | SMMLA and SMMLS | 141-142 | chunk_instruction_3_6_7_SMMLA_and_SMMLS |
| 3.6.8 | SMMUL | multiply_divide_instruction | SMMUL | 143 | chunk_instruction_3_6_8_SMMUL |
| 3.6.9 | SMUAD, SMUSD | multiply_divide_instruction | SMUAD and SMUSD | 144-145 | chunk_instruction_3_6_9_SMUAD_and_SMUSD |
| 3.6.10 | SMUL, SMULW | multiply_divide_instruction | SMUL and SMULW | 146-147 | chunk_instruction_3_6_10_SMUL_and_SMULW |
| 3.6.11 | UMULL, UMLAL, SMULL, SMLAL | multiply_divide_instruction | UMULL, UMLAL, SMULL, and SMLAL | 148 | chunk_instruction_3_6_11_UMULL_UMLAL_SMULL_and_SMLAL |
| 3.6.12 | SDIV, UDIV | multiply_divide_instruction | SDIV and UDIV | 149 | chunk_instruction_3_6_12_SDIV_and_UDIV |
| 3.7.1 | SSAT, USAT | saturating_instruction | SSAT and USAT | 151 | chunk_instruction_3_7_1_SSAT_and_USAT |
| 3.7.2 | SSAT16, USAT16 | saturating_instruction | SSAT16 and USAT16 | 152 | chunk_instruction_3_7_2_SSAT16_and_USAT16 |
| 3.7.3 | QADD, QSUB | saturating_instruction | QADD and QSUB | 153-154 | chunk_instruction_3_7_3_QADD_and_QSUB |
| 3.7.4 | QASX, QSAX | saturating_instruction | QASX and QSAX | 155-156 | chunk_instruction_3_7_4_QASX_and_QSAX |
| 3.7.5 | QDADD, QDSUB | saturating_instruction | QDADD and QDSUB | 157 | chunk_instruction_3_7_5_QDADD_and_QDSUB |
| 3.7.6 | UQASX, UQSAX | saturating_instruction | UQASX and UQSAX | 158-159 | chunk_instruction_3_7_6_UQASX_and_UQSAX |
| 3.7.7 | UQADD, UQSUB | saturating_instruction | UQADD and UQSUB | 160-161 | chunk_instruction_3_7_7_UQADD_and_UQSUB |
| 3.8.1 | PKHBT, PKHTB | packing_unpacking_instruction | PKHBT and PKHTB | 163-164 | chunk_instruction_3_8_1_PKHBT_and_PKHTB |
| 3.8.2 | SXT, UXT | packing_unpacking_instruction | SXT and UXT | 165-166 | chunk_instruction_3_8_2_SXT_and_UXT |
| 3.8.3 | SXTA, UXTA | packing_unpacking_instruction | SXTA and UXTA | 167-168 | chunk_instruction_3_8_3_SXTA_and_UXTA |
| 3.9.1 | BFC, BFI | bitfield_instruction | BFC and BFI | 170 | chunk_instruction_3_9_1_BFC_and_BFI |
| 3.9.2 | SBFX, UBFX | bitfield_instruction | SBFX and UBFX | 171 | chunk_instruction_3_9_2_SBFX_and_UBFX |
| 3.9.3 | SXT, UXT | bitfield_instruction | SXT and UXT | 172 | chunk_instruction_3_9_3_SXT_and_UXT |
| 3.10.1 | BL, BX, BLX | branch_control_instruction | B, BL, BX, and BLX | 174-175 | chunk_instruction_3_10_1_B_BL_BX_and_BLX |
| 3.10.2 | CBZ, CBNZ | branch_control_instruction | CBZ and CBNZ | 176 | chunk_instruction_3_10_2_CBZ_and_CBNZ |
| 3.10.3 | IT | branch_control_instruction | IT | 177-178 | chunk_instruction_3_10_3_IT |
| 3.10.4 | TBB, TBH | branch_control_instruction | TBB and TBH | 179-180 | chunk_instruction_3_10_4_TBB_and_TBH |
| 3.11.1 | VABS | floating_point_instruction | VABS | 183 | chunk_instruction_3_11_1_VABS |
| 3.11.2 | VADD | floating_point_instruction | VADD | 184 | chunk_instruction_3_11_2_VADD |
| 3.11.3 | VCMP, VCMPE | floating_point_instruction | VCMP and VCMPE | 185 | chunk_instruction_3_11_3_VCMP_and_VCMPE |
| 3.11.4 | VCVT, VCVTR | floating_point_instruction | VCVT and VCVTR between floating-point and integer | 186 | chunk_instruction_3_11_4_VCVT_and_VCVTR_between_floating_point_and_integer |
| 3.11.5 | VCVT | floating_point_instruction | VCVT between floating-point and fixed-point | 187 | chunk_instruction_3_11_5_VCVT_between_floating_point_and_fixed_point |
| 3.11.6 | VCVTB, VCVTT | floating_point_instruction | VCVTB and VCVTT | 188 | chunk_instruction_3_11_6_VCVTB_and_VCVTT |
| 3.11.7 | VDIV | floating_point_instruction | VDIV | 189 | chunk_instruction_3_11_7_VDIV |
| 3.11.8 | VFMA, VFMS | floating_point_instruction | VFMA and VFMS | 190 | chunk_instruction_3_11_8_VFMA_and_VFMS |
| 3.11.9 | VFNMA, VFNMS | floating_point_instruction | VFNMA and VFNMS | 191 | chunk_instruction_3_11_9_VFNMA_and_VFNMS |
| 3.11.10 | VLDM | floating_point_instruction | VLDM | 192 | chunk_instruction_3_11_10_VLDM |
| 3.11.11 | VLDR | floating_point_instruction | VLDR | 193 | chunk_instruction_3_11_11_VLDR |
| 3.11.12 | VMLA, VMLS | floating_point_instruction | VMLA and VMLS | 194 | chunk_instruction_3_11_12_VMLA_and_VMLS |
| 3.11.13 | VMOV | floating_point_instruction | VMOV Immediate | 195 | chunk_instruction_3_11_13_VMOV_Immediate |
| 3.11.14 | VMOV | floating_point_instruction | VMOV Register | 196 | chunk_instruction_3_11_14_VMOV_Register |
| 3.11.15 | VMOV | floating_point_instruction | VMOV Scalar to ARM Core register | 197 | chunk_instruction_3_11_15_VMOV_Scalar_to_ARM_Core_register |
| 3.11.16 | VMOV | floating_point_instruction | VMOV ARM Core register to single-precision | 198 | chunk_instruction_3_11_16_VMOV_ARM_Core_register_to_single_precision |
| 3.11.17 | VMOV | floating_point_instruction | VMOV two ARM Core registers to two single-precision registers | 199 | chunk_instruction_3_11_17_VMOV_two_ARM_Core_registers_to_two_single_precision_registers |
| 3.11.18 | VMOV | floating_point_instruction | VMOV two ARM core registers and a double-precision register | 200 | chunk_instruction_3_11_18_VMOV_two_ARM_core_registers_and_a_double_precision_register |
| 3.11.19 | VMOV | floating_point_instruction | VMOV ARM Core register to scalar | 201 | chunk_instruction_3_11_19_VMOV_ARM_Core_register_to_scalar |
| 3.11.20 | VMRS | floating_point_instruction | VMRS | 202 | chunk_instruction_3_11_20_VMRS |
| 3.11.21 | VMSR | floating_point_instruction | VMSR | 203 | chunk_instruction_3_11_21_VMSR |
| 3.11.22 | VMUL | floating_point_instruction | VMUL | 204 | chunk_instruction_3_11_22_VMUL |
| 3.11.23 | VNEG | floating_point_instruction | VNEG | 205 | chunk_instruction_3_11_23_VNEG |
| 3.11.24 | VNMLA, VNMLS, VNMUL | floating_point_instruction | VNMLA, VNMLS and VNMUL | 206 | chunk_instruction_3_11_24_VNMLA_VNMLS_and_VNMUL |
| 3.11.25 | VPOP | floating_point_instruction | VPOP | 207 | chunk_instruction_3_11_25_VPOP |
| 3.11.26 | VPUSH | floating_point_instruction | VPUSH | 208 | chunk_instruction_3_11_26_VPUSH |
| 3.11.27 | VSQRT | floating_point_instruction | VSQRT | 209 | chunk_instruction_3_11_27_VSQRT |
| 3.11.28 | VSTM | floating_point_instruction | VSTM | 210 | chunk_instruction_3_11_28_VSTM |
| 3.11.29 | VSTR | floating_point_instruction | VSTR | 211 | chunk_instruction_3_11_29_VSTR |
| 3.11.30 | VSUB | floating_point_instruction | VSUB | 212 | chunk_instruction_3_11_30_VSUB |
| 3.11.31 | VSEL | floating_point_instruction | VSEL | 213 | chunk_instruction_3_11_31_VSEL |
| 3.11.32 | VMAXNM, VMINNM | floating_point_instruction | VMAXNM and VMINNM | 214 | chunk_instruction_3_11_32_VMAXNM_and_VMINNM |
| 3.11.33 | VCVTA, VCVTN, VCVTP, VCVTM | floating_point_instruction | VCVTA, VCVTN, VCVTP and VCVTM | 215 | chunk_instruction_3_11_33_VCVTA_VCVTN_VCVTP_and_VCVTM |
| 3.11.34 | VRINTR, VRINTX | floating_point_instruction | VRINTR and VRINTX | 216 | chunk_instruction_3_11_34_VRINTR_and_VRINTX |
| 3.11.35 | VRINTA, VRINTN, VRINTP, VRINTM, VRINTZ | floating_point_instruction | VRINTA, VRINTN, VRINTP, VRINTM, and VRINTZ | 217 | chunk_instruction_3_11_35_VRINTA_VRINTN_VRINTP_VRINTM_and_VRINTZ |
| 3.12.1 | BKPT | miscellaneous_instruction | BKPT | 219 | chunk_instruction_3_12_1_BKPT |
| 3.12.2 | CPS | miscellaneous_instruction | CPS | 220 | chunk_instruction_3_12_2_CPS |
| 3.12.3 | CPY | miscellaneous_instruction | CPY | 220 | chunk_instruction_3_12_3_CPY |
| 3.12.4 | DMB | miscellaneous_instruction | DMB | 221 | chunk_instruction_3_12_4_DMB |
| 3.12.5 | DSB | miscellaneous_instruction | DSB | 222 | chunk_instruction_3_12_5_DSB |
| 3.12.6 | ISB | miscellaneous_instruction | ISB | 223 | chunk_instruction_3_12_6_ISB |
| 3.12.7 | MRS | miscellaneous_instruction | MRS | 224 | chunk_instruction_3_12_7_MRS |
| 3.12.8 | MSR | miscellaneous_instruction | MSR | 225 | chunk_instruction_3_12_8_MSR |
| 3.12.9 | NEG | miscellaneous_instruction | NEG | 226 | chunk_instruction_3_12_9_NEG |
| 3.12.10 | NOP | miscellaneous_instruction | NOP | 227 | chunk_instruction_3_12_10_NOP |
| 3.12.11 | SEV | miscellaneous_instruction | SEV | 228 | chunk_instruction_3_12_11_SEV |
| 3.12.12 | SVC | miscellaneous_instruction | SVC | 229 | chunk_instruction_3_12_12_SVC |
| 3.12.13 | WFE | miscellaneous_instruction | WFE | 230 | chunk_instruction_3_12_13_WFE |
| 3.12.14 | WFI | miscellaneous_instruction | WFI | 231 | chunk_instruction_3_12_14_WFI |

## 7. Instruction Mnemonic Route Index

| mnemonic | instruction_group_ids | page_range | categories |
| --- | --- | --- | --- |
| ADC | 3_5_1 | 90-92 | data_processing_instruction |
| ADD | 3_5_1 | 90-92 | data_processing_instruction |
| ADR | 3_4_1 | 71 | memory_access_instruction |
| AND | 3_5_2 | 93-94 | data_processing_instruction |
| ASR | 3_5_3 | 95-96 | data_processing_instruction |
| BFC | 3_9_1 | 170 | bitfield_instruction |
| BFI | 3_9_1 | 170 | bitfield_instruction |
| BIC | 3_5_2 | 93-94 | data_processing_instruction |
| BKPT | 3_12_1 | 219 | miscellaneous_instruction |
| BL | 3_10_1 | 174-175 | branch_control_instruction |
| BLX | 3_10_1 | 174-175 | branch_control_instruction |
| BX | 3_10_1 | 174-175 | branch_control_instruction |
| CBNZ | 3_10_2 | 176 | branch_control_instruction |
| CBZ | 3_10_2 | 176 | branch_control_instruction |
| CLREX | 3_4_10 | 87 | memory_access_instruction |
| CLZ | 3_5_4 | 97 | data_processing_instruction |
| CMN | 3_5_5 | 98 | data_processing_instruction |
| CMP | 3_5_5 | 98 | data_processing_instruction |
| CPS | 3_12_2 | 220 | miscellaneous_instruction |
| CPY | 3_12_3 | 220 | miscellaneous_instruction |
| DMB | 3_12_4 | 221 | miscellaneous_instruction |
| DSB | 3_12_5 | 222 | miscellaneous_instruction |
| EOR | 3_5_2 | 93-94 | data_processing_instruction |
| ISB | 3_12_6 | 223 | miscellaneous_instruction |
| IT | 3_10_3 | 177-178 | branch_control_instruction |
| LDM | 3_4_6 | 80-81 | memory_access_instruction |
| LDR | 3_4_2, 3_4_3, 3_4_4, 3_4_5 | 72-79 | memory_access_instruction |
| LDREX | 3_4_9 | 85-86 | memory_access_instruction |
| LSL | 3_5_3 | 95-96 | data_processing_instruction |
| LSR | 3_5_3 | 95-96 | data_processing_instruction |
| MLA | 3_6_1 | 129-130 | multiply_divide_instruction |
| MLS | 3_6_1 | 129-130 | multiply_divide_instruction |
| MOV | 3_5_6 | 99-100 | data_processing_instruction |
| MOVT | 3_5_7 | 101 | data_processing_instruction |
| MRS | 3_12_7 | 224 | miscellaneous_instruction |
| MSR | 3_12_8 | 225 | miscellaneous_instruction |
| MUL | 3_6_1 | 129-130 | multiply_divide_instruction |
| MVN | 3_5_6 | 99-100 | data_processing_instruction |
| NEG | 3_12_9 | 226 | miscellaneous_instruction |
| NOP | 3_12_10 | 227 | miscellaneous_instruction |
| ORN | 3_5_2 | 93-94 | data_processing_instruction |
| ORR | 3_5_2 | 93-94 | data_processing_instruction |
| PKHBT | 3_8_1 | 163-164 | packing_unpacking_instruction |
| PKHTB | 3_8_1 | 163-164 | packing_unpacking_instruction |
| PLD | 3_4_7 | 82 | memory_access_instruction |
| POP | 3_4_8 | 83-84 | memory_access_instruction |
| PUSH | 3_4_8 | 83-84 | memory_access_instruction |
| QADD | 3_7_3 | 153-154 | saturating_instruction |
| QASX | 3_7_4 | 155-156 | saturating_instruction |
| QDADD | 3_7_5 | 157 | saturating_instruction |
| QDSUB | 3_7_5 | 157 | saturating_instruction |
| QSAX | 3_7_4 | 155-156 | saturating_instruction |
| QSUB | 3_7_3 | 153-154 | saturating_instruction |
| RBIT | 3_5_8 | 102 | data_processing_instruction |
| REV | 3_5_8 | 102 | data_processing_instruction |
| REV16 | 3_5_8 | 102 | data_processing_instruction |
| REVSH | 3_5_8 | 102 | data_processing_instruction |
| ROR | 3_5_3 | 95-96 | data_processing_instruction |
| RRX | 3_5_3 | 95-96 | data_processing_instruction |
| RSB | 3_5_1 | 90-92 | data_processing_instruction |
| SADD16 | 3_5_9 | 103-104 | data_processing_instruction |
| SADD8 | 3_5_9 | 103-104 | data_processing_instruction |
| SASX | 3_5_14 | 111-112 | data_processing_instruction |
| SBC | 3_5_1 | 90-92 | data_processing_instruction |
| SBFX | 3_9_2 | 171 | bitfield_instruction |
| SDIV | 3_6_12 | 149 | multiply_divide_instruction |
| SEL | 3_5_21 | 123 | data_processing_instruction |
| SEV | 3_12_11 | 228 | miscellaneous_instruction |
| SHADD16 | 3_5_10 | 105 | data_processing_instruction |
| SHADD8 | 3_5_10 | 105 | data_processing_instruction |
| SHASX | 3_5_11 | 106-107 | data_processing_instruction |
| SHSAX | 3_5_11 | 106-107 | data_processing_instruction |
| SHSUB16 | 3_5_12 | 108 | data_processing_instruction |
| SHSUB8 | 3_5_12 | 108 | data_processing_instruction |
| SMLABB | 3_6_3 | 133-134 | multiply_divide_instruction |
| SMLABT | 3_6_3 | 133-134 | multiply_divide_instruction |
| SMLAD | 3_6_4 | 135-136 | multiply_divide_instruction |
| SMLADX | 3_6_4 | 135-136 | multiply_divide_instruction |
| SMLAL | 3_6_11 | 148 | multiply_divide_instruction |
| SMLALBB | 3_6_5 | 137-138 | multiply_divide_instruction |
| SMLALBT | 3_6_5 | 137-138 | multiply_divide_instruction |
| SMLALD | 3_6_5 | 137-138 | multiply_divide_instruction |
| SMLALDX | 3_6_5 | 137-138 | multiply_divide_instruction |
| SMLALTB | 3_6_5 | 137-138 | multiply_divide_instruction |
| SMLALTT | 3_6_5 | 137-138 | multiply_divide_instruction |
| SMLATB | 3_6_3 | 133-134 | multiply_divide_instruction |
| SMLATT | 3_6_3 | 133-134 | multiply_divide_instruction |
| SMLAWB | 3_6_3 | 133-134 | multiply_divide_instruction |
| SMLAWT | 3_6_3 | 133-134 | multiply_divide_instruction |
| SMLSD | 3_6_6 | 139-140 | multiply_divide_instruction |
| SMLSLD | 3_6_6 | 139-140 | multiply_divide_instruction |
| SMMLA | 3_6_7 | 141-142 | multiply_divide_instruction |
| SMMLS | 3_6_7 | 141-142 | multiply_divide_instruction |
| SMMUL | 3_6_8 | 143 | multiply_divide_instruction |
| SMUAD | 3_6_9 | 144-145 | multiply_divide_instruction |
| SMUL | 3_6_10 | 146-147 | multiply_divide_instruction |
| SMULL | 3_6_11 | 148 | multiply_divide_instruction |
| SMULW | 3_6_10 | 146-147 | multiply_divide_instruction |
| SMUSD | 3_6_9 | 144-145 | multiply_divide_instruction |
| SSAT | 3_7_1 | 151 | saturating_instruction |
| SSAT16 | 3_7_2 | 152 | saturating_instruction |
| SSAX | 3_5_14 | 111-112 | data_processing_instruction |
| SSUB16 | 3_5_13 | 109-110 | data_processing_instruction |
| SSUB8 | 3_5_13 | 109-110 | data_processing_instruction |
| STM | 3_4_6 | 80-81 | memory_access_instruction |
| STR | 3_4_2, 3_4_3, 3_4_4 | 72-77 | memory_access_instruction |
| STREX | 3_4_9 | 85-86 | memory_access_instruction |
| SUB | 3_5_1 | 90-92 | data_processing_instruction |
| SVC | 3_12_12 | 229 | miscellaneous_instruction |
| SXT | 3_8_2, 3_9_3 | 165-172 | bitfield_instruction, packing_unpacking_instruction |
| SXTA | 3_8_3 | 167-168 | packing_unpacking_instruction |
| TBB | 3_10_4 | 179-180 | branch_control_instruction |
| TBH | 3_10_4 | 179-180 | branch_control_instruction |
| TEQ | 3_5_15 | 113 | data_processing_instruction |
| TST | 3_5_15 | 113 | data_processing_instruction |
| UADD16 | 3_5_16 | 114-115 | data_processing_instruction |
| UADD8 | 3_5_16 | 114-115 | data_processing_instruction |
| UASX | 3_5_17 | 116-118 | data_processing_instruction |
| UBFX | 3_9_2 | 171 | bitfield_instruction |
| UDIV | 3_6_12 | 149 | multiply_divide_instruction |
| UHADD16 | 3_5_18 | 119 | data_processing_instruction |
| UHADD8 | 3_5_18 | 119 | data_processing_instruction |
| UHASX | 3_5_19 | 120-121 | data_processing_instruction |
| UHSAX | 3_5_19 | 120-121 | data_processing_instruction |
| UHSUB16 | 3_5_20 | 122 | data_processing_instruction |
| UHSUB8 | 3_5_20 | 122 | data_processing_instruction |
| UMAAL | 3_6_2 | 131-132 | multiply_divide_instruction |
| UMLAL | 3_6_2, 3_6_11 | 131-148 | multiply_divide_instruction |
| UMULL | 3_6_2, 3_6_11 | 131-148 | multiply_divide_instruction |
| UQADD | 3_7_7 | 160-161 | saturating_instruction |
| UQASX | 3_7_6 | 158-159 | saturating_instruction |
| UQSAX | 3_7_6 | 158-159 | saturating_instruction |
| UQSUB | 3_7_7 | 160-161 | saturating_instruction |
| USAD8 | 3_5_22 | 124 | data_processing_instruction |
| USADA8 | 3_5_23 | 125 | data_processing_instruction |
| USAT | 3_7_1 | 151 | saturating_instruction |
| USAT16 | 3_7_2 | 152 | saturating_instruction |
| USAX | 3_5_17 | 116-118 | data_processing_instruction |
| USUB16 | 3_5_24 | 126-127 | data_processing_instruction |
| USUB8 | 3_5_24 | 126-127 | data_processing_instruction |
| UXT | 3_8_2, 3_9_3 | 165-172 | bitfield_instruction, packing_unpacking_instruction |
| UXTA | 3_8_3 | 167-168 | packing_unpacking_instruction |
| VABS | 3_11_1 | 183 | floating_point_instruction |
| VADD | 3_11_2 | 184 | floating_point_instruction |
| VCMP | 3_11_3 | 185 | floating_point_instruction |
| VCMPE | 3_11_3 | 185 | floating_point_instruction |
| VCVT | 3_11_4, 3_11_5 | 186-187 | floating_point_instruction |
| VCVTA | 3_11_33 | 215 | floating_point_instruction |
| VCVTB | 3_11_6 | 188 | floating_point_instruction |
| VCVTM | 3_11_33 | 215 | floating_point_instruction |
| VCVTN | 3_11_33 | 215 | floating_point_instruction |
| VCVTP | 3_11_33 | 215 | floating_point_instruction |
| VCVTR | 3_11_4 | 186 | floating_point_instruction |
| VCVTT | 3_11_6 | 188 | floating_point_instruction |
| VDIV | 3_11_7 | 189 | floating_point_instruction |
| VFMA | 3_11_8 | 190 | floating_point_instruction |
| VFMS | 3_11_8 | 190 | floating_point_instruction |
| VFNMA | 3_11_9 | 191 | floating_point_instruction |
| VFNMS | 3_11_9 | 191 | floating_point_instruction |
| VLDM | 3_11_10 | 192 | floating_point_instruction |
| VLDR | 3_11_11 | 193 | floating_point_instruction |
| VMAXNM | 3_11_32 | 214 | floating_point_instruction |
| VMINNM | 3_11_32 | 214 | floating_point_instruction |
| VMLA | 3_11_12 | 194 | floating_point_instruction |
| VMLS | 3_11_12 | 194 | floating_point_instruction |
| VMOV | 3_11_13, 3_11_14, 3_11_15, 3_11_16, 3_11_17, 3_11_18, 3_11_19 | 195-201 | floating_point_instruction |
| VMRS | 3_11_20 | 202 | floating_point_instruction |
| VMSR | 3_11_21 | 203 | floating_point_instruction |
| VMUL | 3_11_22 | 204 | floating_point_instruction |
| VNEG | 3_11_23 | 205 | floating_point_instruction |
| VNMLA | 3_11_24 | 206 | floating_point_instruction |
| VNMLS | 3_11_24 | 206 | floating_point_instruction |
| VNMUL | 3_11_24 | 206 | floating_point_instruction |
| VPOP | 3_11_25 | 207 | floating_point_instruction |
| VPUSH | 3_11_26 | 208 | floating_point_instruction |
| VRINTA | 3_11_35 | 217 | floating_point_instruction |
| VRINTM | 3_11_35 | 217 | floating_point_instruction |
| VRINTN | 3_11_35 | 217 | floating_point_instruction |
| VRINTP | 3_11_35 | 217 | floating_point_instruction |
| VRINTR | 3_11_34 | 216 | floating_point_instruction |
| VRINTX | 3_11_34 | 216 | floating_point_instruction |
| VRINTZ | 3_11_35 | 217 | floating_point_instruction |
| VSEL | 3_11_31 | 213 | floating_point_instruction |
| VSQRT | 3_11_27 | 209 | floating_point_instruction |
| VSTM | 3_11_28 | 210 | floating_point_instruction |
| VSTR | 3_11_29 | 211 | floating_point_instruction |
| VSUB | 3_11_30 | 212 | floating_point_instruction |
| WFE | 3_12_13 | 230 | miscellaneous_instruction |
| WFI | 3_12_14 | 231 | miscellaneous_instruction |

## 8. Register Section Index

| section | title | page_range | register_aliases | chunk_id |
| --- | --- | --- | --- | --- |
| 4.2.1 | Accessing the Cortex-M7 NVIC registers using CMSIS | 235 | M7, CMSIS | chunk_register_section_4_2_1_Accessing_the_Cortex_M7_NVIC_registers_using_CMSIS |
| 4.2.2 | Interrupt Set-enable Registers | 235 |  | chunk_register_section_4_2_2_Interrupt_Set_enable_Registers |
| 4.2.3 | Interrupt Clear-enable Registers | 236 |  | chunk_register_section_4_2_3_Interrupt_Clear_enable_Registers |
| 4.2.4 | Interrupt Set-pending Registers | 236 |  | chunk_register_section_4_2_4_Interrupt_Set_pending_Registers |
| 4.2.5 | Interrupt Clear-pending Registers | 237 |  | chunk_register_section_4_2_5_Interrupt_Clear_pending_Registers |
| 4.2.6 | Interrupt Active Bit Registers | 238 |  | chunk_register_section_4_2_6_Interrupt_Active_Bit_Registers |
| 4.2.7 | Interrupt Priority Registers | 238 |  | chunk_register_section_4_2_7_Interrupt_Priority_Registers |
| 4.2.8 | Software Trigger Interrupt Register | 239 |  | chunk_register_section_4_2_8_Software_Trigger_Interrupt_Register |
| 4.2.10 | NVIC design hints and tips | 240-241 |  | chunk_register_section_4_2_10_NVIC_design_hints_and_tips |
| 4.3.1 | Auxiliary Control Register | 242-243 |  | chunk_register_section_4_3_1_Auxiliary_Control_Register |
| 4.3.2 | CPUID Base Register | 244 | CPUID | chunk_register_section_4_3_2_CPUID_Base_Register |
| 4.3.3 | Interrupt Control and State Register | 245-247 |  | chunk_register_section_4_3_3_Interrupt_Control_and_State_Register |
| 4.3.4 | Vector Table Offset Register | 248 |  | chunk_register_section_4_3_4_Vector_Table_Offset_Register |
| 4.3.5 | Application Interrupt and Reset Control Register | 248-250 |  | chunk_register_section_4_3_5_Application_Interrupt_and_Reset_Control_Register |
| 4.3.6 | System Control Register | 251 |  | chunk_register_section_4_3_6_System_Control_Register |
| 4.3.7 | Configuration and Control Register | 251-252 |  | chunk_register_section_4_3_7_Configuration_and_Control_Register |
| 4.3.8 | System Handler Priority Registers | 253-254 |  | chunk_register_section_4_3_8_System_Handler_Priority_Registers |
| 4.3.9 | System Handler Control and State Register | 255 |  | chunk_register_section_4_3_9_System_Handler_Control_and_State_Register |
| 4.3.10 | Configurable Fault Status Register | 256-261 |  | chunk_register_section_4_3_10_Configurable_Fault_Status_Register |
| 4.3.11 | HardFault Status Register | 262 |  | chunk_register_section_4_3_11_HardFault_Status_Register |
| 4.3.12 | MemManage Fault Address Register | 262 |  | chunk_register_section_4_3_12_MemManage_Fault_Address_Register |
| 4.3.13 | BusFault Address Register | 263 |  | chunk_register_section_4_3_13_BusFault_Address_Register |
| 4.4 | System timer, SysTick | 264-267 |  | chunk_register_section_4_4_System_timer_SysTick |
| 4.4.1 | SysTick Control and Status Register | 264 |  | chunk_register_section_4_4_1_SysTick_Control_and_Status_Register |
| 4.4.2 | SysTick Reload Value Register | 265 |  | chunk_register_section_4_4_2_SysTick_Reload_Value_Register |
| 4.4.3 | SysTick Current Value Register | 266 |  | chunk_register_section_4_4_3_SysTick_Current_Value_Register |
| 4.4.4 | SysTick Calibration Value Register | 266 |  | chunk_register_section_4_4_4_SysTick_Calibration_Value_Register |
| 4.4.5 | SysTick design hints and tips | 267 |  | chunk_register_section_4_4_5_SysTick_design_hints_and_tips |
| 4.5.1 | Cache Level ID Register | 268 | ID | chunk_register_section_4_5_1_Cache_Level_ID_Register |
| 4.5.2 | Cache Type Register | 269 |  | chunk_register_section_4_5_2_Cache_Type_Register |
| 4.5.3 | Cache Size ID Register | 270 | ID | chunk_register_section_4_5_3_Cache_Size_ID_Register |
| 4.5.4 | Cache Size Selection Register | 271 |  | chunk_register_section_4_5_4_Cache_Size_Selection_Register |
| 4.5.5 | Instruction Error bank Register 0-1 | 271-272 |  | chunk_register_section_4_5_5_Instruction_Error_bank_Register_0_1 |
| 4.5.6 | Data Error bank Register 0-1 | 273 |  | chunk_register_section_4_5_6_Data_Error_bank_Register_0_1 |
| 4.6.1 | MPU Type Register | 275 |  | chunk_register_section_4_6_1_MPU_Type_Register |
| 4.6.2 | MPU Control Register | 276-277 |  | chunk_register_section_4_6_2_MPU_Control_Register |
| 4.6.3 | MPU Region Number Register | 278 |  | chunk_register_section_4_6_3_MPU_Region_Number_Register |
| 4.6.4 | MPU Region Base Address Register | 278 |  | chunk_register_section_4_6_4_MPU_Region_Base_Address_Register |
| 4.6.5 | MPU Region Attribute and Size Register | 279-280 |  | chunk_register_section_4_6_5_MPU_Region_Attribute_and_Size_Register |
| 4.6.6 | MPU access permission attributes | 281 |  | chunk_register_section_4_6_6_MPU_access_permission_attributes |
| 4.6.7 | MPU mismatch | 282 |  | chunk_register_section_4_6_7_MPU_mismatch |
| 4.6.8 | Updating an MPU region | 283-284 |  | chunk_register_section_4_6_8_Updating_an_MPU_region |
| 4.6.9 | MPU design hints and tips | 285 |  | chunk_register_section_4_6_9_MPU_design_hints_and_tips |
| 4.7.1 | Coprocessor Access Control Register | 287 |  | chunk_register_section_4_7_1_Coprocessor_Access_Control_Register |
| 4.7.2 | Floating-point Context Control Register | 287 |  | chunk_register_section_4_7_2_Floating_point_Context_Control_Register |
| 4.7.3 | Floating-point Context Address Register | 288 |  | chunk_register_section_4_7_3_Floating_point_Context_Address_Register |
| 4.7.4 | Floating-point Status Control Register | 289 |  | chunk_register_section_4_7_4_Floating_point_Status_Control_Register |
| 4.7.5 | Floating-point Default Status Control Register | 290 |  | chunk_register_section_4_7_5_Floating_point_Default_Status_Control_Register |
| 4.7.6 | Enabling the FPU | 290-291 |  | chunk_register_section_4_7_6_Enabling_the_FPU |
| 4.8 | Cache maintenance operations | 292-296 |  | chunk_register_section_4_8_Cache_maintenance_operations |
| 4.8.4 | Accessing the Cortex-M7 NVIC cache maintenance operations using CMSIS | 293 | M7, CMSIS | chunk_register_section_4_8_4_Accessing_the_Cortex_M7_NVIC_cache_maintenance_operations_using_CMSIS |
| 4.8.7 | Cache maintenance design hints and tips | 296 |  | chunk_register_section_4_8_7_Cache_maintenance_design_hints_and_tips |
| 4.9.1 | Instruction and Data Tightly-Coupled Memory Control Registers | 298-299 |  | chunk_register_section_4_9_1_Instruction_and_Data_Tightly_Coupled_Memory_Control_Registers |
| 4.9.2 | AHBP Control Register | 300 | AHBP | chunk_register_section_4_9_2_AHBP_Control_Register |
| 4.9.3 | L1 Cache Control Register | 301-302 | L1 | chunk_register_section_4_9_3_L1_Cache_Control_Register |
| 4.9.4 | AHB Slave Control Register | 303 | AHB | chunk_register_section_4_9_4_AHB_Slave_Control_Register |
| 4.9.5 | Auxiliary Bus Fault Status register | 304 |  | chunk_register_section_4_9_5_Auxiliary_Bus_Fault_Status_register |

## 9. Register Table Index

| table | title | page_range | register_aliases | chunk_id |
| --- | --- | --- | --- | --- |
| Table 4-2 | NVIC register summary | 234 | NVIC | chunk_table_Table_4_2 |
| Table 4-4 | ISER bit assignments | 235 | ISER | chunk_table_Table_4_4 |
| Table 4-5 | ICER bit assignments | 236 | ICER | chunk_table_Table_4_5 |
| Table 4-6 | ISPR bit assignments | 236 | ISPR | chunk_table_Table_4_6 |
| Table 4-7 | ICPR bit assignments | 237 | ICPR | chunk_table_Table_4_7 |
| Table 4-8 | IABR bit assignments | 238 | IABR | chunk_table_Table_4_8 |
| Table 4-9 | IPR bit assignments | 238 | IPR | chunk_table_Table_4_9 |
| Table 4-10 | STIR bit assignments | 239 | STIR | chunk_table_Table_4_10 |
| Table 4-13 | ACTLR bit assignments | 243-244 | ACTLR | chunk_table_Table_4_13 |
| Table 4-14 | CPUID bit assignments | 244-245 | CPUID | chunk_table_Table_4_14 |
| Table 4-15 | ICSR bit assignments | 246-247 | ICSR | chunk_table_Table_4_15 |
| Table 4-16 | VTOR bit assignments | 248 | VTOR | chunk_table_Table_4_16 |
| Table 4-17 | AIRCR bit assignments | 249 | AIRCR | chunk_table_Table_4_17 |
| Table 4-18 | Priority grouping | 250 |  | chunk_table_Table_4_18 |
| Table 4-19 | SCR bit assignments | 251 | SCR | chunk_table_Table_4_19 |
| Table 4-20 | CCR bit assignments | 252-253 | CCR | chunk_table_Table_4_20 |
| Table 4-21 | System fault handler priority fields | 253 |  | chunk_table_Table_4_21 |
| Table 4-22 | SHPR1 register bit assignments | 254 | SHPR1 | chunk_table_Table_4_22 |
| Table 4-23 | SHPR2 register bit assignments | 254 | SHPR2 | chunk_table_Table_4_23 |
| Table 4-24 | SHPR3 register bit assignments | 254 | SHPR3 | chunk_table_Table_4_24 |
| Table 4-25 | SHCSR bit assignments | 255-256 | SHCSR | chunk_table_Table_4_25 |
| Table 4-26 | MMFSR bit assignments | 257 | MMFSR | chunk_table_Table_4_26 |
| Table 4-27 | BFSR bit assignments | 258-259 | BFSR | chunk_table_Table_4_27 |
| Table 4-28 | UFSR bit assignments | 260-261 | UFSR | chunk_table_Table_4_28 |
| Table 4-29 | HFSR bit assignments | 262 | HFSR | chunk_table_Table_4_29 |
| Table 4-30 | MMFAR bit assignments | 262 | MMFAR | chunk_table_Table_4_30 |
| Table 4-31 | BFAR bit assignments | 263 | BFAR | chunk_table_Table_4_31 |
| Table 4-33 | System timer registers summary | 264 |  | chunk_table_Table_4_33 |
| Table 4-34 | SysTick SYST_CSR bit assignments | 264-265 | SYST_CSR | chunk_table_Table_4_34 |
| Table 4-35 | SYST_RVR bit assignments | 265 | SYST_RVR | chunk_table_Table_4_35 |
| Table 4-36 | SYST_CVR bit assignments | 266 | SYST_CVR | chunk_table_Table_4_36 |
| Table 4-37 | SYST_CALIB bit assignments | 266 | SYST_CALIB | chunk_table_Table_4_37 |
| Table 4-40 | CLIDR bit assignments | 268-269 | CLIDR | chunk_table_Table_4_40 |
| Table 4-41 | CTR bit assignments | 269 | CTR | chunk_table_Table_4_41 |
| Table 4-42 | CCSIDR bit assignments | 270 | CCSIDR | chunk_table_Table_4_42 |
| Table 4-43 | CCSIDR encodings | 271 | CCSIDR | chunk_table_Table_4_43 |
| Table 4-44 | CSSELR bit assignments | 271 | CSSELR | chunk_table_Table_4_44 |
| Table 4-45 | IEBR0-1 bit assignments | 272 | IEBR0 | chunk_table_Table_4_45 |
| Table 4-46 | DEBR0-1 bit assignments | 273 | DEBR0 | chunk_table_Table_4_46 |
| Table 4-47 | Memory attributes summary | 274 |  | chunk_table_Table_4_47 |
| Table 4-48 | MPU registers summary | 275 | MPU | chunk_table_Table_4_48 |
| Table 4-49 | TYPE bit assignments | 276 | TYPE | chunk_table_Table_4_49 |
| Table 4-50 | MPU_CTRL bit assignments | 277 | MPU_CTRL | chunk_table_Table_4_50 |
| Table 4-51 | MPU_RNR bit assignments | 278 | MPU_RNR | chunk_table_Table_4_51 |
| Table 4-52 | MPU_RBAR bit assignments | 279 | MPU_RBAR | chunk_table_Table_4_52 |
| Table 4-53 | MPU_RASR bit assignments | 280 | MPU_RASR | chunk_table_Table_4_53 |
| Table 4-59 | CPACR bit assignments | 287 | CPACR | chunk_table_Table_4_59 |
| Table 4-60 | FPCCR bit assignments | 287-288 | FPCCR | chunk_table_Table_4_60 |
| Table 4-61 | FPCAR bit assignments | 288 | FPCAR | chunk_table_Table_4_61 |
| Table 4-62 | FPSCR bit assignments | 289-290 | FPSCR | chunk_table_Table_4_62 |
| Table 4-63 | FPDSCR bit assignments | 290 | FPDSCR | chunk_table_Table_4_63 |
| Table 4-64 | Cache Maintenance Space register summary | 292 |  | chunk_table_Table_4_64 |
| Table 4-65 | Cache operations registers bit assignments | 293 |  | chunk_table_Table_4_65 |
| Table 4-66 | Cache operations by set-way bit assignments | 293 |  | chunk_table_Table_4_66 |
| Table 4-68 | Access control register summary | 297 |  | chunk_table_Table_4_68 |
| Table 4-69 | ITCMCR and DTCMCR bit assignments | 298 | ITCMCR, DTCMCR | chunk_table_Table_4_69 |
| Table 4-70 | AHBPCR bit assignments | 300 | AHBPCR | chunk_table_Table_4_70 |
| Table 4-71 | CACR bit assignments | 301 | CACR | chunk_table_Table_4_71 |
| Table 4-72 | AHBSCR bit assignments | 303 | AHBSCR | chunk_table_Table_4_72 |
| Table 4-73 | ABFSR bit assignments | 304 | ABFSR | chunk_table_Table_4_73 |

## 10. Table Span Index

| table | id | title | page_range | tags | chunk_id |
| --- | --- | --- | --- | --- | --- |
| Table 2-1 | Table_2_1 | Summary of processor mode, execution privilege level, and stack use options | 16 | stack, options | chunk_table_Table_2_1 |
| Table 2-2 | Table_2_2 | Core register set summary | 17 | register | chunk_table_Table_2_2 |
| Table 2-3 | Table_2_3 | PSR register combinations | 19 | register | chunk_table_Table_2_3 |
| Table 2-4 | Table_2_4 | APSR bit assignments | 19 | general | chunk_table_Table_2_4 |
| Table 2-5 | Table_2_5 | IPSR bit assignments | 20 | general | chunk_table_Table_2_5 |
| Table 2-6 | Table_2_6 | EPSR bit assignments | 20-21 | general | chunk_table_Table_2_6 |
| Table 2-7 | Table_2_7 | PRIMASK register bit assignments | 22 | register | chunk_table_Table_2_7 |
| Table 2-8 | Table_2_8 | FAULTMASK register bit assignments | 22 | register, fault | chunk_table_Table_2_8 |
| Table 2-10 | Table_2_10 | CONTROL register bit assignments | 23 | register, control | chunk_table_Table_2_10 |
| Table 2-9 | Table_2_9 | BASEPRI register bit assignments | 23 | register | chunk_table_Table_2_9 |
| Table 2-11 | Table_2_11 | Memory access behavior | 28 | memory | chunk_table_Table_2_11 |
| Table 2-12 | Table_2_12 | Memory region shareability and cache policies | 28 | memory, cache | chunk_table_Table_2_12 |
| Table 2-13 | Table_2_13 | CMSIS functions for exclusive access instructions | 32 | synchronization, cmsis, instruction | chunk_table_Table_2_13 |
| Table 2-14 | Table_2_14 | Properties of the different exception types | 34-35 | exception | chunk_table_Table_2_14 |
| Table 2-15 | Table_2_15 | Exception return behavior | 40 | exception | chunk_table_Table_2_15 |
| Table 2-16 | Table_2_16 | Faults | 41-42 | fault | chunk_table_Table_2_16 |
| Table 2-17 | Table_2_17 | Fault status and fault address registers | 43 | register, fault | chunk_table_Table_2_17 |
| Table 3-1 | Table_3_1 | Cortex-M7 instructions | 48-57 | instruction | chunk_table_Table_3_1 |
| Table 3-2 | Table_3_2 | CMSIS functions to generate some Cortex-M7 processor instructions | 58 | cmsis, instruction | chunk_table_Table_3_2 |
| Table 3-3 | Table_3_3 | CMSIS functions to access the special registers | 58-59 | register, cmsis | chunk_table_Table_3_3 |
| Table 3-4 | Table_3_4 | Condition code suffixes | 67-68 | general | chunk_table_Table_3_4 |
| Table 3-5 | Table_3_5 | Memory access instructions | 70 | memory, instruction | chunk_table_Table_3_5 |
| Table 3-6 | Table_3_6 | Offset ranges | 73 | general | chunk_table_Table_3_6 |
| Table 3-7 | Table_3_7 | Offset ranges | 78 | general | chunk_table_Table_3_7 |
| Table 3-8 | Table_3_8 | Data processing instructions | 88-89 | instruction, data_processing | chunk_table_Table_3_8 |
| Table 3-9 | Table_3_9 | Multiply and divide instructions | 128 | instruction, multiply_divide | chunk_table_Table_3_9 |
| Table 3-10 | Table_3_10 | Saturating instructions | 150 | instruction, saturation | chunk_table_Table_3_10 |
| Table 3-11 | Table_3_11 | Packing and unpacking instructions | 162 | instruction, packing_unpacking | chunk_table_Table_3_11 |
| Table 3-12 | Table_3_12 | Bit field instructions | 169 | instruction, bitfield | chunk_table_Table_3_12 |
| Table 3-13 | Table_3_13 | Branch and control instructions | 173 | instruction, branch_control, control | chunk_table_Table_3_13 |
| Table 3-14 | Table_3_14 | Branch ranges | 174 | branch_control | chunk_table_Table_3_14 |
| Table 3-15 | Table_3_15 | Floating-point instructions | 181-182 | instruction, floating_point | chunk_table_Table_3_15 |
| Table 3-16 | Table_3_16 | Miscellaneous instructions | 218 | instruction | chunk_table_Table_3_16 |
| Table 4-1 | Table_4_1 | Core peripheral register regions | 233 | register | chunk_table_Table_4_1 |
| Table 4-2 | Table_4_2 | NVIC register summary | 234 | register, nvic | chunk_table_Table_4_2 |
| Table 4-3 | Table_4_3 | CMSIS access NVIC functions | 235 | cmsis, nvic | chunk_table_Table_4_3 |
| Table 4-4 | Table_4_4 | ISER bit assignments | 235 | general | chunk_table_Table_4_4 |
| Table 4-5 | Table_4_5 | ICER bit assignments | 236 | general | chunk_table_Table_4_5 |
| Table 4-6 | Table_4_6 | ISPR bit assignments | 236 | general | chunk_table_Table_4_6 |
| Table 4-7 | Table_4_7 | ICPR bit assignments | 237 | general | chunk_table_Table_4_7 |
| Table 4-8 | Table_4_8 | IABR bit assignments | 238 | general | chunk_table_Table_4_8 |
| Table 4-9 | Table_4_9 | IPR bit assignments | 238 | general | chunk_table_Table_4_9 |
| Table 4-10 | Table_4_10 | STIR bit assignments | 239 | general | chunk_table_Table_4_10 |
| Table 4-11 | Table_4_11 | CMSIS functions for NVIC control | 241 | cmsis, control, nvic | chunk_table_Table_4_11 |
| Table 4-12 | Table_4_12 | Summary of the system control block registers | 242 | register, control, scb | chunk_table_Table_4_12 |
| Table 4-13 | Table_4_13 | ACTLR bit assignments | 243-244 | general | chunk_table_Table_4_13 |
| Table 4-14 | Table_4_14 | CPUID bit assignments | 244-245 | general | chunk_table_Table_4_14 |
| Table 4-15 | Table_4_15 | ICSR bit assignments | 246-247 | general | chunk_table_Table_4_15 |
| Table 4-16 | Table_4_16 | VTOR bit assignments | 248 | general | chunk_table_Table_4_16 |
| Table 4-17 | Table_4_17 | AIRCR bit assignments | 249 | general | chunk_table_Table_4_17 |
| Table 4-18 | Table_4_18 | Priority grouping | 250 | general | chunk_table_Table_4_18 |
| Table 4-19 | Table_4_19 | SCR bit assignments | 251 | general | chunk_table_Table_4_19 |
| Table 4-20 | Table_4_20 | CCR bit assignments | 252-253 | general | chunk_table_Table_4_20 |
| Table 4-21 | Table_4_21 | System fault handler priority fields | 253 | fault | chunk_table_Table_4_21 |
| Table 4-22 | Table_4_22 | SHPR1 register bit assignments | 254 | register | chunk_table_Table_4_22 |
| Table 4-23 | Table_4_23 | SHPR2 register bit assignments | 254 | register | chunk_table_Table_4_23 |
| Table 4-24 | Table_4_24 | SHPR3 register bit assignments | 254 | register | chunk_table_Table_4_24 |
| Table 4-25 | Table_4_25 | SHCSR bit assignments | 255-256 | general | chunk_table_Table_4_25 |
| Table 4-26 | Table_4_26 | MMFSR bit assignments | 257 | general | chunk_table_Table_4_26 |
| Table 4-27 | Table_4_27 | BFSR bit assignments | 258-259 | general | chunk_table_Table_4_27 |
| Table 4-28 | Table_4_28 | UFSR bit assignments | 260-261 | general | chunk_table_Table_4_28 |
| Table 4-29 | Table_4_29 | HFSR bit assignments | 262 | general | chunk_table_Table_4_29 |
| Table 4-30 | Table_4_30 | MMFAR bit assignments | 262 | general | chunk_table_Table_4_30 |
| Table 4-31 | Table_4_31 | BFAR bit assignments | 263 | general | chunk_table_Table_4_31 |
| Table 4-32 | Table_4_32 | CMSIS function for system control | 263 | cmsis, control, scb | chunk_table_Table_4_32 |
| Table 4-33 | Table_4_33 | System timer registers summary | 264 | register | chunk_table_Table_4_33 |
| Table 4-34 | Table_4_34 | SysTick SYST_CSR bit assignments | 264-265 | systick | chunk_table_Table_4_34 |
| Table 4-35 | Table_4_35 | SYST_RVR bit assignments | 265 | general | chunk_table_Table_4_35 |
| Table 4-36 | Table_4_36 | SYST_CVR bit assignments | 266 | general | chunk_table_Table_4_36 |
| Table 4-37 | Table_4_37 | SYST_CALIB bit assignments | 266 | general | chunk_table_Table_4_37 |
| Table 4-38 | Table_4_38 | CMSIS functions for SysTick control | 267 | cmsis, control, systick | chunk_table_Table_4_38 |
| Table 4-39 | Table_4_39 | Identification space summary | 268 | general | chunk_table_Table_4_39 |
| Table 4-40 | Table_4_40 | CLIDR bit assignments | 268-269 | general | chunk_table_Table_4_40 |
| Table 4-41 | Table_4_41 | CTR bit assignments | 269 | general | chunk_table_Table_4_41 |
| Table 4-42 | Table_4_42 | CCSIDR bit assignments | 270 | general | chunk_table_Table_4_42 |
| Table 4-43 | Table_4_43 | CCSIDR encodings | 271 | general | chunk_table_Table_4_43 |
| Table 4-44 | Table_4_44 | CSSELR bit assignments | 271 | general | chunk_table_Table_4_44 |
| Table 4-45 | Table_4_45 | IEBR0-1 bit assignments | 272 | general | chunk_table_Table_4_45 |
| Table 4-46 | Table_4_46 | DEBR0-1 bit assignments | 273 | general | chunk_table_Table_4_46 |
| Table 4-47 | Table_4_47 | Memory attributes summary | 274 | memory | chunk_table_Table_4_47 |
| Table 4-48 | Table_4_48 | MPU registers summary | 275 | register, mpu | chunk_table_Table_4_48 |
| Table 4-49 | Table_4_49 | TYPE bit assignments | 276 | general | chunk_table_Table_4_49 |
| Table 4-50 | Table_4_50 | MPU_CTRL bit assignments | 277 | mpu | chunk_table_Table_4_50 |
| Table 4-51 | Table_4_51 | MPU_RNR bit assignments | 278 | mpu | chunk_table_Table_4_51 |
| Table 4-52 | Table_4_52 | MPU_RBAR bit assignments | 279 | mpu | chunk_table_Table_4_52 |
| Table 4-53 | Table_4_53 | MPU_RASR bit assignments | 280 | mpu | chunk_table_Table_4_53 |
| Table 4-54 | Table_4_54 | Example SIZE field values | 281 | general | chunk_table_Table_4_54 |
| Table 4-55 | Table_4_55 | TEX, C, B, and S encoding | 281-282 | general | chunk_table_Table_4_55 |
| Table 4-56 | Table_4_56 | Cache policy for memory attribute encoding | 282 | memory, cache | chunk_table_Table_4_56 |
| Table 4-57 | Table_4_57 | AP encoding | 282 | general | chunk_table_Table_4_57 |
| Table 4-58 | Table_4_58 | Cortex-M7 floating-point system registers | 286 | register, floating_point | chunk_table_Table_4_58 |
| Table 4-59 | Table_4_59 | CPACR bit assignments | 287 | general | chunk_table_Table_4_59 |
| Table 4-60 | Table_4_60 | FPCCR bit assignments | 287-288 | general | chunk_table_Table_4_60 |
| Table 4-61 | Table_4_61 | FPCAR bit assignments | 288 | general | chunk_table_Table_4_61 |
| Table 4-62 | Table_4_62 | FPSCR bit assignments | 289-290 | general | chunk_table_Table_4_62 |
| Table 4-63 | Table_4_63 | FPDSCR bit assignments | 290 | general | chunk_table_Table_4_63 |
| Table 4-64 | Table_4_64 | Cache Maintenance Space register summary | 292 | register, cache | chunk_table_Table_4_64 |
| Table 4-65 | Table_4_65 | Cache operations registers bit assignments | 293 | register, cache | chunk_table_Table_4_65 |
| Table 4-66 | Table_4_66 | Cache operations by set-way bit assignments | 293 | cache | chunk_table_Table_4_66 |
| Table 4-67 | Table_4_67 | CMSIS access cache maintenance operations | 293-294 | cmsis, cache | chunk_table_Table_4_67 |
| Table 4-68 | Table_4_68 | Access control register summary | 297 | register, control, access_control | chunk_table_Table_4_68 |
| Table 4-69 | Table_4_69 | ITCMCR and DTCMCR bit assignments | 298 | tcm | chunk_table_Table_4_69 |
| Table 4-70 | Table_4_70 | AHBPCR bit assignments | 300 | general | chunk_table_Table_4_70 |
| Table 4-71 | Table_4_71 | CACR bit assignments | 301 | general | chunk_table_Table_4_71 |
| Table 4-72 | Table_4_72 | AHBSCR bit assignments | 303 | general | chunk_table_Table_4_72 |
| Table 4-73 | Table_4_73 | ABFSR bit assignments | 304 | general | chunk_table_Table_4_73 |
| Table A-1 | Table_A_1 | Effects of the Cortex-M7 processor implementation options | 306-308 | options | chunk_table_Table_A_1 |
| Table B-1 | Table_B_1 | Issue A | 309 | general | chunk_table_Table_B_1 |
| Table B-2 | Table_B_2 | Differences between issue A and issue B | 309-310 | general | chunk_table_Table_B_2 |

## 11. Figure Span Index

| figure | id | title | page_range | tags | chunk_id |
| --- | --- | --- | --- | --- | --- |
| Figure 1-1 | Figure_1_1 | Cortex-M7 processor implementation | 12 | general | chunk_figure_Figure_1_1 |
| Figure 2-1 | Figure_2_1 | Vector table | 36 | table | chunk_figure_Figure_2_1 |
| Figure 2-2 | Figure_2_2 | Exception stack frame | 39 | stack, exception | chunk_figure_Figure_2_2 |
| Figure 3-1 | Figure_3_1 | ASR #3 | 63 | general | chunk_figure_Figure_3_1 |
| Figure 3-2 | Figure_3_2 | LSR #3 | 63 | general | chunk_figure_Figure_3_2 |
| Figure 3-3 | Figure_3_3 | LSL #3 | 64 | general | chunk_figure_Figure_3_3 |
| Figure 3-4 | Figure_3_4 | ROR #3 | 64 | general | chunk_figure_Figure_3_4 |
| Figure 3-5 | Figure_3_5 | RRX | 65 | general | chunk_figure_Figure_3_5 |
| Figure 4-1 | Figure_4_1 | IEBR0-1 bit assignments | 272 | general | chunk_figure_Figure_4_1 |
| Figure 4-2 | Figure_4_2 | DEBR0-1 | 273 | general | chunk_figure_Figure_4_2 |

## 12. CMSIS Symbol Index

| symbol | pages | page_range | chunk_id |
| --- | --- | --- | --- |
| __CLREX | 32 | 32 | chunk_cmsis_symbol_CLREX |
| __DMB | 58 | 58 | chunk_cmsis_symbol_DMB |
| __DSB | 58 | 58 | chunk_cmsis_symbol_DSB |
| __ISB | 58 | 58 | chunk_cmsis_symbol_ISB |
| __LDREXB | 32 | 32 | chunk_cmsis_symbol_LDREXB |
| __LDREXH | 32 | 32 | chunk_cmsis_symbol_LDREXH |
| __LDREXW | 32 | 32 | chunk_cmsis_symbol_LDREXW |
| __RBIT | 58 | 58 | chunk_cmsis_symbol_RBIT |
| __REV | 58 | 58 | chunk_cmsis_symbol_REV |
| __REV16 | 58 | 58 | chunk_cmsis_symbol_REV16 |
| __REVSH | 58 | 58 | chunk_cmsis_symbol_REVSH |
| __SEV | 58 | 58 | chunk_cmsis_symbol_SEV |
| __STREXB | 32 | 32 | chunk_cmsis_symbol_STREXB |
| __STREXH | 32 | 32 | chunk_cmsis_symbol_STREXH |
| __STREXW | 32 | 32 | chunk_cmsis_symbol_STREXW |
| __WFE | 46, 58 | 46-58 | chunk_cmsis_symbol_WFE |
| __WFI | 46, 58 | 46-58 | chunk_cmsis_symbol_WFI |
| __disable_fault_irq | 58 | 58 | chunk_cmsis_symbol_disable_fault_irq |
| __disable_irq | 58, 240 | 58-240 | chunk_cmsis_symbol_disable_irq |
| __enable_fault_irq | 58 | 58 | chunk_cmsis_symbol_enable_fault_irq |
| __enable_irq | 58, 240 | 58-240 | chunk_cmsis_symbol_enable_irq |
| __get_BASEPRI | 58 | 58 | chunk_cmsis_symbol_get_BASEPRI |
| __get_CONTROL | 58 | 58 | chunk_cmsis_symbol_get_CONTROL |
| __get_FAULTMASK | 58 | 58 | chunk_cmsis_symbol_get_FAULTMASK |
| __get_MSP | 59 | 59 | chunk_cmsis_symbol_get_MSP |
| __get_PRIMASK | 58 | 58 | chunk_cmsis_symbol_get_PRIMASK |
| __get_PSP | 59 | 59 | chunk_cmsis_symbol_get_PSP |
| __set_BASEPRI | 58 | 58 | chunk_cmsis_symbol_set_BASEPRI |
| __set_CONTROL | 58 | 58 | chunk_cmsis_symbol_set_CONTROL |
| __set_FAULTMASK | 58 | 58 | chunk_cmsis_symbol_set_FAULTMASK |
| __set_MSP | 59 | 59 | chunk_cmsis_symbol_set_MSP |
| __set_PRIMASK | 58 | 58 | chunk_cmsis_symbol_set_PRIMASK |
| __set_PSP | 59 | 59 | chunk_cmsis_symbol_set_PSP |

## 13. Topic Route Index

| topic_id | description | page_range | outline_ids |
| --- | --- | --- | --- |
| processor_overview | Cortex-M7 processor implementation and core peripherals | 12-14 | 1_1, 1_1_1, 1_1_2, 1_1_3, 1_1_4 |
| programmers_model | processor modes, privilege levels, stacks, core registers, CMSIS | 16-25 | 2_1, 2_1_1, 2_1_2, 2_1_3, 2_1_6 |
| memory_model | memory regions, ordering, synchronization primitives, endianness | 26-32 | 2_2, 2_2_1, 2_2_2, 2_2_3, 2_2_4, 2_2_5, 2_2_6, 2_2_7, 2_2_8 |
| exception_model | exception states, types, handlers, vector table, priorities, entry/return | 33-40 | 2_3, 2_3_1, 2_3_2, 2_3_3, 2_3_4, 2_3_5, 2_3_6, 2_3_7 |
| fault_handling | fault types, escalation, bus faults, fault status, lockup | 41-43 | 2_4, 2_4_1, 2_4_2, 2_4_3, 2_4_4, 2_4_5 |
| power_management | sleep mode, wakeup, WIC, external event input, programming hints | 44-46 | 2_5, 2_5_1, 2_5_2, 2_5_3, 2_5_4, 2_5_5 |
| instruction_set_summary | instruction summary, binary compatibility, CMSIS functions | 48-69 | 3_1, 3_2, 3_3 |
| memory_access_instructions | ADR, LDR, STR, LDM, STM, PLD, PUSH, POP, LDREX, STREX, CLREX | 70-87 | 3_4 |
| data_processing_instructions | ADD, SUB, logical, shifts, comparison, SIMD, selection, USAD | 88-127 | 3_5 |
| multiply_divide_instructions | MUL, MLA, MLS, UMULL, SMLA*, SMMUL, SDIV, UDIV | 128-149 | 3_6 |
| saturating_instructions | SSAT, USAT, QADD/QSUB and saturating SIMD instructions | 150-161 | 3_7 |
| packing_bitfield_branch | packing/unpacking, bit field, branch and control instructions | 162-180 | 3_8, 3_9, 3_10 |
| floating_point_instructions | VABS, VADD, VCVT, VMOV, VMRS, VMSR, VSEL, VMAXNM, VRINT* | 181-217 | 3_11 |
| miscellaneous_instructions | BKPT, CPS, DMB, DSB, ISB, MRS, MSR, SEV, SVC, WFE, WFI | 218-231 | 3_12 |
| nvic | Nested Vectored Interrupt Controller registers and design hints | 234-241 | 4_2 |
| system_control_block | SCB registers, fault status registers, AIRCR/ICSR/CCR/SHCSR | 242-263 | 4_3 |
| systick | system timer SysTick registers and CMSIS functions | 264-267 | 4_4 |
| processor_feature_registers | cache identification and error bank registers | 268-273 | 4_5 |
| mpu | optional Memory Protection Unit registers, permissions and region update | 274-285 | 4_6 |
| fpu | Floating Point Unit registers and enabling FPU | 286-291 | 4_7 |
| cache_maintenance | cache maintenance operations and CMSIS cache functions | 292-296 | 4_8 |
| access_control_tcm | TCM control, AHBP, cache control, AHB slave, auxiliary bus fault status | 297-304 | 4_9 |
| implementation_options | Cortex-M7 processor implementation options | 306-308 | A_1 |
| revisions | technical changes and release history | 309-310 | B |
| glossary | terms and definitions | 311-315 | Glossary |

## 14. Revision History Index

| issue | date | confidentiality | change | page_range | chunk_id |
| --- | --- | --- | --- | --- | --- |
| A | 19-March-2015 | Non-Confidential | First release for r1p0 | 2 | chunk_revision_issue_A |
| B | 07-July-2015 | Non-Confidential | First release for r1p1 | 2 | chunk_revision_issue_B |

## 15. Full Page Coverage Index

Each PDF page has one fallback chunk and may have multiple region, outline, table, figure, instruction, register and CMSIS routes.

| page | regions | outline_sections | tables | figures | instruction_groups | register_routes | cmsis_symbols | fallback_chunk_id | text_sha256 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | region_cover | ARM_Cortex_M7_Devices_Generic_User_Guide |  |  |  |  |  | chunk_page_001_fallback | c3731eb73174c40f0c581d8281957c261a1ec55dfc6e2b75357d81f255771f15 |
| 2 | region_release_information | ARM_Cortex_M7_Devices_Generic_User_Guide |  |  |  |  |  | chunk_page_002_fallback | b39047609ead888f02c03a9c361dfbac38a0e72cbccf0f8d40f05c7a8f54c017 |
| 3 | region_release_information | ARM_Cortex_M7_Devices_Generic_User_Guide |  |  |  |  |  | chunk_page_003_fallback | 5515558d2662a88508c7fbe08882277560e7bb444d7daeebe847d7853205d8f0 |
| 4 | region_contents | Contents |  |  |  |  |  | chunk_page_004_fallback | fa88a1b2f60d1bfac02bccbd61aaee6b0bd3880d67c97c924f6ab7e21b539460 |
| 5 | region_contents | Contents |  |  |  |  |  | chunk_page_005_fallback | ba523fc6902c4f1ee4f64aca58c04fa563d54b4f406b867a9fd9b72e129d530d |
| 6 | region_preface | Preface |  |  |  |  |  | chunk_page_006_fallback | 76c7edee703e6c48e3a72a4c594b8b8c0e54115898ce3c72a441d51ab5e80143 |
| 7 | region_preface | Preface, About_this_book, Product_revision_status, Intended_audience, Using_this_book |  |  |  |  |  | chunk_page_007_fallback | 31db390f3525659807cd33364f198051dfaed9cc73a00eb7888b696b0c02eff8 |
| 8 | region_preface | Preface, About_this_book, Typographical_conventions |  |  |  |  |  | chunk_page_008_fallback | a7da6d5f00b25cb02d0a94451588c04b423937865b22f5e1977a95824ddf16e6 |
| 9 | region_preface | Preface, About_this_book, Additional_reading |  |  |  |  |  | chunk_page_009_fallback | 7b7d82297db8206a3f9206acd8a61c5d07dd466a2855309c09fbff00b9871c4f |
| 10 | region_preface | Preface, Feedback, Feedback_on_content |  |  |  |  |  | chunk_page_010_fallback | 9040c9d043f3ff6b90c6c5eb20b34ce408a219fddbaaeb5ac76b216809660b25 |
| 11 | region_chapter_1 | 1 |  |  |  |  |  | chunk_page_011_fallback | 8694c4d9dadf3a0dc4caac38e3cda09031869f216dae8e2e69e6ae6394376030 |
| 12 | region_chapter_1 | 1, 1_1 |  | Figure_1_1 |  |  |  | chunk_page_012_fallback | cfe9e18496faf56013edbe5cbcb5cb95c2eb1797fdc39464c0e66480eb42ae73 |
| 13 | region_chapter_1 | 1, 1_1, 1_1_1, 1_1_2 |  |  |  |  |  | chunk_page_013_fallback | 15a44a5364d528bdaaaffac88b027d33cdd993a17cdb132ba1831fcb98d72729 |
| 14 | region_chapter_1 | 1, 1_1, 1_1_3, 1_1_4 |  |  |  |  |  | chunk_page_014_fallback | f3275bd6c2985e330e70e71c1b3a16d05c2f000a87077ea7e1c26a51d715b406 |
| 15 | region_chapter_2 | 2 |  |  |  |  |  | chunk_page_015_fallback | 6bb37c9ddf2bf50994bec8f54145627dfb3d264baa5597a36697bbfdf14a3486 |
| 16 | region_chapter_2 | 2, 2_1, 2_1_1, 2_1_2 | Table_2_1 |  |  |  |  | chunk_page_016_fallback | 4968ea5c7bec292352618900c20cf6b1f04636661376b7d1f3eb4bd9c7969139 |
| 17 | region_chapter_2 | 2, 2_1, 2_1_3 | Table_2_2 |  |  |  |  | chunk_page_017_fallback | ccb8c334a9844e2dea33fcca7fa1c60db3064a8e6a8b2d526dd4b69499ec5de4 |
| 18 | region_chapter_2 | 2, 2_1, 2_1_3 |  |  |  |  |  | chunk_page_018_fallback | e5a2da25e85248f5c9615fc6f352ac343301c423841f6241cce338f0bb424e7a |
| 19 | region_chapter_2 | 2, 2_1, 2_1_3 | Table_2_3, Table_2_4 |  |  |  |  | chunk_page_019_fallback | 3f4cc2ba06c9538b2e12aaedfcc38b6e5617353a714462a39e09d582a65b38e0 |
| 20 | region_chapter_2 | 2, 2_1, 2_1_3 | Table_2_5, Table_2_6 |  |  |  |  | chunk_page_020_fallback | cc160f4b04c7c46bc1049c295edaa258c1ccab1d318ca6574a5a70791038f184 |
| 21 | region_chapter_2 | 2, 2_1, 2_1_3 | Table_2_6 |  |  |  |  | chunk_page_021_fallback | 65ec31e1ffafcacdeea3ecb0d7585c5334907612ba0854c8ec7d76c853bafd32 |
| 22 | region_chapter_2 | 2, 2_1, 2_1_3 | Table_2_7, Table_2_8 |  |  |  |  | chunk_page_022_fallback | 3b62a4d5086c3b967c69fdf524f7a4eb3af75a396cd86a10c66a6d0228035a4b |
| 23 | region_chapter_2 | 2, 2_1, 2_1_3 | Table_2_10, Table_2_9 |  |  |  |  | chunk_page_023_fallback | ac8b1bc22ce08f4b0a8fca01d4c22d26f4cd721c77e371ac967841baf613e6db |
| 24 | region_chapter_2 | 2, 2_1, 2_1_4, 2_1_5, 2_1_6 |  |  |  |  |  | chunk_page_024_fallback | 746667dbb2044060f2a0644bc7c51bd48bf79b356aa2cff981b84dddf8ef1423 |
| 25 | region_chapter_2 | 2, 2_1, 2_1_6 |  |  |  |  |  | chunk_page_025_fallback | e2e93559dcdd6f61bbdd9af02f121b829b586e42ee24c2c42b4550b8982a82db |
| 26 | region_chapter_2 | 2, 2_2, 2_2_1 |  |  |  |  |  | chunk_page_026_fallback | 8760df90a2247673b02c610a760e29db40da0af29f93c56c0d94fb9d1531a8f9 |
| 27 | region_chapter_2 | 2, 2_2, 2_2_2 |  |  |  |  |  | chunk_page_027_fallback | a16dfda601d463dc077658c7f20ce4490bbb2ebc1bd4a6bd52fa8e6fdd7cf7ee |
| 28 | region_chapter_2 | 2, 2_2, 2_2_3 | Table_2_11, Table_2_12 |  |  |  |  | chunk_page_028_fallback | 07ab1b31651e47fdba6c09072458147b79656080b5d0ee4a7300ea58675e188e |
| 29 | region_chapter_2 | 2, 2_2, 2_2_4, 2_2_5 |  |  |  |  |  | chunk_page_029_fallback | fa5c43058b720e2b9ccb02dfa56231107ce389d1ffc80c53989dfd4863b53f8d |
| 30 | region_chapter_2 | 2, 2_2, 2_2_6 |  |  |  |  |  | chunk_page_030_fallback | 65e1279575fc5a6cf72b3bd13ddf781793f83887fdef3f85100ac7330a544610 |
| 31 | region_chapter_2 | 2, 2_2, 2_2_6 |  |  |  |  |  | chunk_page_031_fallback | dda4a652af881e99c0832b1701b8ac5dced17e50fc06f1fd8696454d8a8a0211 |
| 32 | region_chapter_2 | 2, 2_2, 2_2_7, 2_2_8 | Table_2_13 |  |  |  | __CLREX, __LDREXB, __LDREXH, __LDREXW, __STREXB, __STREXH, __STREXW | chunk_page_032_fallback | 42841a3d9a2a997599dc63f582c9d658be1b2a78d7df6e6a11840f4f336d20fa |
| 33 | region_chapter_2 | 2, 2_3, 2_3_1, 2_3_2 |  |  |  |  |  | chunk_page_033_fallback | e770a26b726405619f36fb5e98fd205f6fd69e064e1c3bba9056bc07a1c564fa |
| 34 | region_chapter_2 | 2, 2_3, 2_3_2 | Table_2_14 |  |  |  |  | chunk_page_034_fallback | 2627a484f3db4c2253b1effbd9b78a0b86f221b343f3b973320a6cdb5e424abb |
| 35 | region_chapter_2 | 2, 2_3, 2_3_3, 2_3_4 | Table_2_14 |  |  |  |  | chunk_page_035_fallback | f79a27b20727f56c7e3cb8f3cc9474781d6975c6ed6f9404780905a2f4314198 |
| 36 | region_chapter_2 | 2, 2_3, 2_3_4 |  | Figure_2_1 |  |  |  | chunk_page_036_fallback | 44aac6876cfce74d1900838d0e9e086887f4a4ae5b8aa67986f0b93aa54dbe39 |
| 37 | region_chapter_2 | 2, 2_3, 2_3_5, 2_3_6, 2_3_7 |  |  |  |  |  | chunk_page_037_fallback | d19f90710fb8cab7b28dd08be47924d4f45dc8e76c654cb78aadad196c721fd9 |
| 38 | region_chapter_2 | 2, 2_3, 2_3_7 |  |  |  |  |  | chunk_page_038_fallback | 9020d3de490cee9caf25c0653125e1a15ef1297a1e603dd26959a20c23a205e1 |
| 39 | region_chapter_2 | 2, 2_3, 2_3_7 |  | Figure_2_2 |  |  |  | chunk_page_039_fallback | 375c981eb8d66dfb8015214ca7208a4870ff1b4f483b07416ab8a81111923b0b |
| 40 | region_chapter_2 | 2, 2_3, 2_3_7 | Table_2_15 |  |  |  |  | chunk_page_040_fallback | f78a3e60a36439a2a01f6f59a76a4728bde9f77de24cef40dff3b90779ccbe61 |
| 41 | region_chapter_2 | 2, 2_4, 2_4_1 | Table_2_16 |  |  |  |  | chunk_page_041_fallback | c8e9b62b1e3e0808400ac8ac416aca2d621f49104fc67106b9c249ff6855b48d |
| 42 | region_chapter_2 | 2, 2_4, 2_4_2 | Table_2_16 |  |  |  |  | chunk_page_042_fallback | b808290b5065266ee5a74840c76b7f8ef36945a8ddefa7765ad2c9167a173d3d |
| 43 | region_chapter_2 | 2, 2_4, 2_4_3, 2_4_4, 2_4_5 | Table_2_17 |  |  |  |  | chunk_page_043_fallback | 9776c92857bca4409a35b34605a820c5cfcd0b531fa7ba9f83bef015bf12642b |
| 44 | region_chapter_2 | 2, 2_5, 2_5_1 |  |  |  |  |  | chunk_page_044_fallback | c1ffabac5d0b1e31fc4e6e12b2b2f4f9cdaab4a6cad5bbb291b29d0ea712c450 |
| 45 | region_chapter_2 | 2, 2_5, 2_5_2, 2_5_3, 2_5_4 |  |  |  |  |  | chunk_page_045_fallback | 1f4b0981aa842ec5053857692da2faafa15a77a10ef10445e84f9736e9ce0fe1 |
| 46 | region_chapter_2 | 2, 2_5, 2_5_5 |  |  |  |  | __WFE, __WFI | chunk_page_046_fallback | 55c07190a7b994ec5c58c5700e98d9d1f5ce83763b5a9004d7e06e44b2635bdd |
| 47 | region_chapter_3 | 3 |  |  |  |  |  | chunk_page_047_fallback | c7abaf189d8ae7e3e722725aedf802e7df1ea525cdba05867791f0f2eee2d3e7 |
| 48 | region_chapter_3 | 3, 3_1 | Table_3_1 |  |  |  |  | chunk_page_048_fallback | 7a456a4011ed20cea3256418c1f56cd45e2cd2c9db66e51704945c236e2912ef |
| 49 | region_chapter_3 | 3, 3_1 | Table_3_1 |  |  |  |  | chunk_page_049_fallback | 6e48c21cc6d72ef7381dd60a5ff0b74a13f8838d726172b435c4f3145a8e6e96 |
| 50 | region_chapter_3 | 3, 3_1 | Table_3_1 |  |  |  |  | chunk_page_050_fallback | c48b0105446b1e05e9af238380f87c19868c9aa7efb9660e594fabfda9c59b34 |
| 51 | region_chapter_3 | 3, 3_1 | Table_3_1 |  |  |  |  | chunk_page_051_fallback | 33af523c8d42fc2ce32bc42f0b507141489c27b9cf8af32c6cb4b39d0f4c9005 |
| 52 | region_chapter_3 | 3, 3_1 | Table_3_1 |  |  |  |  | chunk_page_052_fallback | 75b05bd44ec8d32d9c0bac8de3feeb389a988525ea2bd9129ca03f6811f6557f |
| 53 | region_chapter_3 | 3, 3_1 | Table_3_1 |  |  |  |  | chunk_page_053_fallback | c252b21466cb8aaa38089c9c07c54e4ac201ac38d6ecaccd2c06e4b1a772dfa3 |
| 54 | region_chapter_3 | 3, 3_1 | Table_3_1 |  |  |  |  | chunk_page_054_fallback | 57d8f411c39e1c13d82421c8437c61e99a0a84fdf1040d7b4a401d8e811b31ea |
| 55 | region_chapter_3 | 3, 3_1 | Table_3_1 |  |  |  |  | chunk_page_055_fallback | 5dcada05c26bd2f7cde548cd4b9841926f04e03f039cc6a61bed92368a9194e3 |
| 56 | region_chapter_3 | 3, 3_1 | Table_3_1 |  |  |  |  | chunk_page_056_fallback | 09fdede3a7d217af80cd5d285b7b2ce6b0a3cc033383697ae2ff2a915e04ebf1 |
| 57 | region_chapter_3 | 3, 3_1, 3_1_1 | Table_3_1 |  |  |  |  | chunk_page_057_fallback | d2d49a2020ab898927aa5a7eb856f0aa8d4b52f12345bbf1242848f0625a9e35 |
| 58 | region_chapter_3 | 3, 3_2 | Table_3_2, Table_3_3 |  |  |  | __DMB, __DSB, __ISB, __RBIT, __REV, __REV16, __REVSH, __SEV, __WFE, __WFI, __disable_fault_irq, __disable_irq, __enable_fault_irq, __enable_irq, __get_BASEPRI, __get_CONTROL, __get_FAULTMASK, __get_PRIMASK, __set_BASEPRI, __set_CONTROL, __set_FAULTMASK, __set_PRIMASK | chunk_page_058_fallback | 3256190d85f83273ed798589efb70edf189dc782098b42d49a276cea0b37fddc |
| 59 | region_chapter_3 | 3, 3_2 | Table_3_3 |  |  |  | __get_MSP, __get_PSP, __set_MSP, __set_PSP | chunk_page_059_fallback | 8d2f44689e34e989444466f18dfe0c2d6777b63300da809a9dc45461e7a84c72 |
| 60 | region_chapter_3 | 3, 3_3 |  |  |  |  |  | chunk_page_060_fallback | 43846cb12db56185fb843fc431ce432246bfdf07c07c55809f16a3acd51a2050 |
| 61 | region_chapter_3 | 3, 3_3, 3_3_1, 3_3_2, 3_3_3 |  |  |  |  |  | chunk_page_061_fallback | 0f188aae63755eecb8c335d32cafcb9e44208796aa405cac8c94bd84df5a51e8 |
| 62 | region_chapter_3 | 3, 3_3, 3_3_4 |  |  |  |  |  | chunk_page_062_fallback | b8e8cf34a4578db7ba549d4a98bc199b62a7b9bf0bd33decf0d9c600035edd74 |
| 63 | region_chapter_3 | 3, 3_3, 3_3_4 |  | Figure_3_1, Figure_3_2 |  |  |  | chunk_page_063_fallback | e1f91094c225a4b29a06f92d51bdc1c75324a9d90473f821f0fdd811db15a700 |
| 64 | region_chapter_3 | 3, 3_3, 3_3_4 |  | Figure_3_3, Figure_3_4 |  |  |  | chunk_page_064_fallback | 8a9eb2c36bdec2c2173c3effe51ad6b5226f6990bcc96d3285333373d2397448 |
| 65 | region_chapter_3 | 3, 3_3, 3_3_5, 3_3_6 |  | Figure_3_5 |  |  |  | chunk_page_065_fallback | 4c273e4bc14d86e6709a56b4d5cec7d88ff90bdb376224019fd5e0c4158cfafb |
| 66 | region_chapter_3 | 3, 3_3, 3_3_7 |  |  |  |  |  | chunk_page_066_fallback | 95f821afa9f88b81db6886cffeff99ae8e2349c8a44236a571523cdd74b7b5bf |
| 67 | region_chapter_3 | 3, 3_3, 3_3_7 | Table_3_4 |  |  |  |  | chunk_page_067_fallback | 95bd6e8cd089e9c302f998279a602a5ce8613035c71eef159b3ebf1da8422407 |
| 68 | region_chapter_3 | 3, 3_3, 3_3_7 | Table_3_4 |  |  |  |  | chunk_page_068_fallback | 02449238475b3fa6df0624b85694a795d40044c8ce1c4e7bfe497897b2168970 |
| 69 | region_chapter_3 | 3, 3_3, 3_3_8 |  |  |  |  |  | chunk_page_069_fallback | 722f578e308c51e659fca3996c93444ce640fa9ba66af750a6cb3f4dd6a40255 |
| 70 | region_chapter_3 | 3, 3_4 | Table_3_5 |  |  |  |  | chunk_page_070_fallback | 9fb8dba0aa9f2df8fa203af636c03d548f5670d2a2ce93f2b7e8b687f23850a0 |
| 71 | region_chapter_3 | 3, 3_4, 3_4_1 |  |  | 3_4_1 |  |  | chunk_page_071_fallback | af6b121746eeab11c0c143ef75b35b37f5b0ede67f2c1aa8cfcd596c462f2b89 |
| 72 | region_chapter_3 | 3, 3_4, 3_4_2 |  |  | 3_4_2 |  |  | chunk_page_072_fallback | e233157d03bd0a9057c926771442b5e885af548ea4a0561c24e5d89459f141a0 |
| 73 | region_chapter_3 | 3, 3_4, 3_4_2 | Table_3_6 |  | 3_4_2 |  |  | chunk_page_073_fallback | d01f97f9a1a1080e9b7941dee599736f6981716cc2231421f72056ac786b32c4 |
| 74 | region_chapter_3 | 3, 3_4, 3_4_2 |  |  | 3_4_2 |  |  | chunk_page_074_fallback | a318ee01f48be074dd6eae2bb3c3357ef4059a4ba2c7aa8a93fd4f9042b2ac7e |
| 75 | region_chapter_3 | 3, 3_4, 3_4_3 |  |  | 3_4_3 |  |  | chunk_page_075_fallback | 93c6bb03802dc0af31a242bfa6f397c870cc63898bf8684d034261987cb15c94 |
| 76 | region_chapter_3 | 3, 3_4, 3_4_3 |  |  | 3_4_3 |  |  | chunk_page_076_fallback | 59b01c8188aaedc5450819b6a403e447313bffeb8ab3008d154738e9872f7ad9 |
| 77 | region_chapter_3 | 3, 3_4, 3_4_4 |  |  | 3_4_4 |  |  | chunk_page_077_fallback | 737afa97b9f79125034894d588f504a7cbcd4cc5b9ed30a45da81b7a926a9321 |
| 78 | region_chapter_3 | 3, 3_4, 3_4_5 | Table_3_7 |  | 3_4_5 |  |  | chunk_page_078_fallback | d5e7d1b6325553fae3ed2f782f3b577aa6c9ec13d6cdc4f2ec1e1ac60a5bf98b |
| 79 | region_chapter_3 | 3, 3_4, 3_4_5 |  |  | 3_4_5 |  |  | chunk_page_079_fallback | 575798bc1881ff8d181b61b07bd507ac244023b931d38af9a37863bd03237e68 |
| 80 | region_chapter_3 | 3, 3_4, 3_4_6 |  |  | 3_4_6 |  |  | chunk_page_080_fallback | 7d3937f280fde62242a7b02b119151e54cd9bf4011251c2d661b7179b5b4dcc3 |
| 81 | region_chapter_3 | 3, 3_4, 3_4_6 |  |  | 3_4_6 |  |  | chunk_page_081_fallback | 5653bc33e5e5ad8bb5bf180c3c35e97ad16507f47afdb9eedd1c5d30c6eb41f9 |
| 82 | region_chapter_3 | 3, 3_4, 3_4_7 |  |  | 3_4_7 |  |  | chunk_page_082_fallback | cde03c6c36e85684943672145fbdb2e64c435d7e1d664c9b5107f6ea0009ea86 |
| 83 | region_chapter_3 | 3, 3_4, 3_4_8 |  |  | 3_4_8 |  |  | chunk_page_083_fallback | 8f028ae1e72a79337fd8ec32b83e9844deb2f38ab594fc1d743be46cfa2bd285 |
| 84 | region_chapter_3 | 3, 3_4, 3_4_8 |  |  | 3_4_8 |  |  | chunk_page_084_fallback | d49fdc1673802b4c4e5c05112fc988ca0a090f34b4998fe20393159d31a2069a |
| 85 | region_chapter_3 | 3, 3_4, 3_4_9 |  |  | 3_4_9 |  |  | chunk_page_085_fallback | aeffdfaeaeb0ef73ce5ee476d0bd4c660519277b2364017bb30fedb433433ce5 |
| 86 | region_chapter_3 | 3, 3_4, 3_4_9 |  |  | 3_4_9 |  |  | chunk_page_086_fallback | 08b3bb551794b1b5109db5fe3d07ecabdf414300eaf96be0e318b4cde98b5f94 |
| 87 | region_chapter_3 | 3, 3_4, 3_4_10 |  |  | 3_4_10 |  |  | chunk_page_087_fallback | 77fdaabaa44b1f5049f4d5a5a84925e2a30c77058bfa64909f7a71c1a1c4ca46 |
| 88 | region_chapter_3 | 3, 3_5 | Table_3_8 |  |  |  |  | chunk_page_088_fallback | d4f548872dd5450f14b5ea183ae63ab7a861a4eed11f627017eca088c6c73a5a |
| 89 | region_chapter_3 | 3, 3_5 | Table_3_8 |  |  |  |  | chunk_page_089_fallback | 72ef61d7d0a0a940bcf5cd12923ec526c25695d87b55046b3d21ac8146dc8c2b |
| 90 | region_chapter_3 | 3, 3_5, 3_5_1 |  |  | 3_5_1 |  |  | chunk_page_090_fallback | ae53d99ecfd0316981beea198f6ef4dee86d11bd9206b8c4d1984e1170b392a2 |
| 91 | region_chapter_3 | 3, 3_5, 3_5_1 |  |  | 3_5_1 |  |  | chunk_page_091_fallback | 27e9c81e0d162c867ba86197b47265d225341356c13220976a8ef9e7a45afa39 |
| 92 | region_chapter_3 | 3, 3_5, 3_5_1 |  |  | 3_5_1 |  |  | chunk_page_092_fallback | cb9c2ffff8f16f88feb2ecf64aa7fdd5a28d8ac6c3543ae12afd8184f4acf325 |
| 93 | region_chapter_3 | 3, 3_5, 3_5_2 |  |  | 3_5_2 |  |  | chunk_page_093_fallback | f4ca75ffa419378c91a2d2a7ed5f8c62e9578e07e250896c9fff6ce001ba04fd |
| 94 | region_chapter_3 | 3, 3_5, 3_5_2 |  |  | 3_5_2 |  |  | chunk_page_094_fallback | e5ef322bca0e379ddb0f55c9a801f493bf580a67002766224db2399c9fb49c7c |
| 95 | region_chapter_3 | 3, 3_5, 3_5_3 |  |  | 3_5_3 |  |  | chunk_page_095_fallback | c41ff2ca1b879c2b8425ce19108eda8c4a4ec8ea62a16dc7767e38f5b5b6d8c3 |
| 96 | region_chapter_3 | 3, 3_5, 3_5_3 |  |  | 3_5_3 |  |  | chunk_page_096_fallback | e6ee060c348e7802cd787fd65392c0cc72c7ee85d17c58583ba7ef7c5315ae53 |
| 97 | region_chapter_3 | 3, 3_5, 3_5_4 |  |  | 3_5_4 |  |  | chunk_page_097_fallback | e8ff1f5775676f0ebe96e08003062f3e3d5a3efeeb120652d588046380aaa7c0 |
| 98 | region_chapter_3 | 3, 3_5, 3_5_5 |  |  | 3_5_5 |  |  | chunk_page_098_fallback | 5b70ec985c04a5b72209ea3192e43133e9de5fcce8f53adbf52a286a5fe9f7aa |
| 99 | region_chapter_3 | 3, 3_5, 3_5_6 |  |  | 3_5_6 |  |  | chunk_page_099_fallback | 6eb122ea2183a95d81ae54269900b725ca2cbdb0e1728d4434bf3c8b7d841729 |
| 100 | region_chapter_3 | 3, 3_5, 3_5_6 |  |  | 3_5_6 |  |  | chunk_page_100_fallback | 43f085f2dea554af123facc62f223950a69fd4e2f467c1374957803778c8feb8 |
| 101 | region_chapter_3 | 3, 3_5, 3_5_7 |  |  | 3_5_7 |  |  | chunk_page_101_fallback | 8dc60fe3ae8763b42c0c0562012b962598c741cb9c6da37143fde556476e8820 |
| 102 | region_chapter_3 | 3, 3_5, 3_5_8 |  |  | 3_5_8 |  |  | chunk_page_102_fallback | 0abbbf472e8376757f95e32a205b65f3754fd18db8a07a46118ca90623105374 |
| 103 | region_chapter_3 | 3, 3_5, 3_5_9 |  |  | 3_5_9 |  |  | chunk_page_103_fallback | c30499ef41880d4da81320c82cb2822f57a280a3a22263e9e3158d59662e8e20 |
| 104 | region_chapter_3 | 3, 3_5, 3_5_9 |  |  | 3_5_9 |  |  | chunk_page_104_fallback | d41863a4347741abee8b0d394083824ba26ed5c3979e869bac3eb748b1e4a899 |
| 105 | region_chapter_3 | 3, 3_5, 3_5_10 |  |  | 3_5_10 |  |  | chunk_page_105_fallback | b733affbc7e5ed2b52f58f3e15822975fa9ca99b897977eade70025810bd1ee6 |
| 106 | region_chapter_3 | 3, 3_5, 3_5_11 |  |  | 3_5_11 |  |  | chunk_page_106_fallback | 4e24692491ea017598a25add5dd1322aacb3f9d961fecc1ccf33f9ee21b5fe26 |
| 107 | region_chapter_3 | 3, 3_5, 3_5_11 |  |  | 3_5_11 |  |  | chunk_page_107_fallback | 08a61d2f0dadacfd4e547433e2d7885843499ad08f2d15a74976a3d791f5e50b |
| 108 | region_chapter_3 | 3, 3_5, 3_5_12 |  |  | 3_5_12 |  |  | chunk_page_108_fallback | 5a095693a59c5af31d26ac58e73fcb1d5f4dc7f90d0e30b097aa461f658cb0c0 |
| 109 | region_chapter_3 | 3, 3_5, 3_5_13 |  |  | 3_5_13 |  |  | chunk_page_109_fallback | 81c973543f7787c4c9e05c3add80bddc05a4fc80dc2b46953ba1ed6e6705a632 |
| 110 | region_chapter_3 | 3, 3_5, 3_5_13 |  |  | 3_5_13 |  |  | chunk_page_110_fallback | f085dab3801ee2d6fa28230a5035273296e92dd7598d3fc45e61c3abe6f2f735 |
| 111 | region_chapter_3 | 3, 3_5, 3_5_14 |  |  | 3_5_14 |  |  | chunk_page_111_fallback | 1f08b0760737025fd9aff236f77a55bac4f974023acfafcdbd0d2abdc9b80c6c |
| 112 | region_chapter_3 | 3, 3_5, 3_5_14 |  |  | 3_5_14 |  |  | chunk_page_112_fallback | 5e5c1094131560eef8113cd98b159884839aad4c8b5d72302226ee2fb79b772b |
| 113 | region_chapter_3 | 3, 3_5, 3_5_15 |  |  | 3_5_15 |  |  | chunk_page_113_fallback | 5147892c19a57ec492ca2db97cb4ff54de418d93566bb61052f9eb51600fa8fd |
| 114 | region_chapter_3 | 3, 3_5, 3_5_16 |  |  | 3_5_16 |  |  | chunk_page_114_fallback | 0af020173bea50ac48116b770a0022dd42ec3ffad3e2138309e6919b985ac32b |
| 115 | region_chapter_3 | 3, 3_5, 3_5_16 |  |  | 3_5_16 |  |  | chunk_page_115_fallback | f59be0f6137f595456f603fa4ee8ea230eb7c352ea79f42f5dba5f5970fda0cc |
| 116 | region_chapter_3 | 3, 3_5, 3_5_17 |  |  | 3_5_17 |  |  | chunk_page_116_fallback | 50270837b24bcfb7f0749800fb902dee17789ea9de80e479add755aef546d6bc |
| 117 | region_chapter_3 | 3, 3_5, 3_5_17 |  |  | 3_5_17 |  |  | chunk_page_117_fallback | ed20bbaa255c47ae6384eb2938243c5c63670d0ea35b348aa67ab4b006a3a648 |
| 118 | region_chapter_3 | 3, 3_5, 3_5_17 |  |  | 3_5_17 |  |  | chunk_page_118_fallback | 8b96fbeaa304a96d86d5c96053bfa037306894a04b79baced92ed7f6daaa994f |
| 119 | region_chapter_3 | 3, 3_5, 3_5_18 |  |  | 3_5_18 |  |  | chunk_page_119_fallback | 67f0e41641aff30958ae0aef1d3babcf14adb1d5ef488da7b510850b001843e6 |
| 120 | region_chapter_3 | 3, 3_5, 3_5_19 |  |  | 3_5_19 |  |  | chunk_page_120_fallback | 72906d69530fe6b3d65c6efb8bc9d32f5d585ef18e305cc1f101f6d64267f597 |
| 121 | region_chapter_3 | 3, 3_5, 3_5_19 |  |  | 3_5_19 |  |  | chunk_page_121_fallback | 60aa218dd28be5416607e27aa25e16c3c5e4150f7d71f0519e2fc5ee40a3618a |
| 122 | region_chapter_3 | 3, 3_5, 3_5_20 |  |  | 3_5_20 |  |  | chunk_page_122_fallback | 020eefa4ca7daee15b4785de4d924e86761702d05e4f60ecd122cb79e89a8d3d |
| 123 | region_chapter_3 | 3, 3_5, 3_5_21 |  |  | 3_5_21 |  |  | chunk_page_123_fallback | 1e071a6ce18cd52a5622eebdca487125750ff98f55b59dcb50d97e84eea020eb |
| 124 | region_chapter_3 | 3, 3_5, 3_5_22 |  |  | 3_5_22 |  |  | chunk_page_124_fallback | 749e4d6e100656dd204c2d7b59b42d78b0c2bca522f86ce6089e881cfa6e54cf |
| 125 | region_chapter_3 | 3, 3_5, 3_5_23 |  |  | 3_5_23 |  |  | chunk_page_125_fallback | 852e1849f268c9e7c07234142237a2bd27ddb2dbcbfe40f4e20e144070008ee9 |
| 126 | region_chapter_3 | 3, 3_5, 3_5_24 |  |  | 3_5_24 |  |  | chunk_page_126_fallback | d9659af243f41c372210ef4bf7c8391d44118614128b317a42357b0dd8e9e8fe |
| 127 | region_chapter_3 | 3, 3_5, 3_5_24 |  |  | 3_5_24 |  |  | chunk_page_127_fallback | 51babd315e3423c06db0946e23b49cb7e0c49d29db179f6737ed6660c41c850d |
| 128 | region_chapter_3 | 3, 3_6 | Table_3_9 |  |  |  |  | chunk_page_128_fallback | 1a135a969788b4078cab2e1a321f717cd8e941cc5dabf6ee0f4814d5d7e3b234 |
| 129 | region_chapter_3 | 3, 3_6, 3_6_1 |  |  | 3_6_1 |  |  | chunk_page_129_fallback | 707b6335b1ccae5b76ab906aa3fe7458dc1475288bf394d17610398bd6a19e0f |
| 130 | region_chapter_3 | 3, 3_6, 3_6_1 |  |  | 3_6_1 |  |  | chunk_page_130_fallback | 3541a452584a58b12d062a94e030b450a2ac13b8f39f9e6c16779a8138678c39 |
| 131 | region_chapter_3 | 3, 3_6, 3_6_2 |  |  | 3_6_2 |  |  | chunk_page_131_fallback | 6a6462d1e1c7a34b22c97a72153c7ff828f652cc9f83f15d6db8d87f5c0c3eb1 |
| 132 | region_chapter_3 | 3, 3_6, 3_6_2 |  |  | 3_6_2 |  |  | chunk_page_132_fallback | 42f14db247dd297500e281dafa85da64854f05881538c339ec2667e8a2e830ae |
| 133 | region_chapter_3 | 3, 3_6, 3_6_3 |  |  | 3_6_3 |  |  | chunk_page_133_fallback | 7214f92ba4696c96815e4edb9d095b53da289119ffb98dd25e61c761385051ad |
| 134 | region_chapter_3 | 3, 3_6, 3_6_3 |  |  | 3_6_3 |  |  | chunk_page_134_fallback | 50f75226218736279c3947b808e6cc35d9e77e13a1529cbff8434ab2258d7686 |
| 135 | region_chapter_3 | 3, 3_6, 3_6_4 |  |  | 3_6_4 |  |  | chunk_page_135_fallback | 208870490c6017ed083eb0c6370a64366fbac58125b3ed237d0ff49c7c7d171d |
| 136 | region_chapter_3 | 3, 3_6, 3_6_4 |  |  | 3_6_4 |  |  | chunk_page_136_fallback | 1b877a24efe47e8e85a9203d5da8f853601997d123459f1881d7a5820dbb747c |
| 137 | region_chapter_3 | 3, 3_6, 3_6_5 |  |  | 3_6_5 |  |  | chunk_page_137_fallback | a2a11860450166a4de4777e8589ef44091bd0f2cbc42323474f9b34babcc4af2 |
| 138 | region_chapter_3 | 3, 3_6, 3_6_5 |  |  | 3_6_5 |  |  | chunk_page_138_fallback | 65aba79f1def124eb16d7ce432c7f74060c70108ec78c4a2a454beab2d44f2f4 |
| 139 | region_chapter_3 | 3, 3_6, 3_6_6 |  |  | 3_6_6 |  |  | chunk_page_139_fallback | 09a3bf010bd7929a6fccd8b13b944957eab9073260fec2645c9988a5973e5f83 |
| 140 | region_chapter_3 | 3, 3_6, 3_6_6 |  |  | 3_6_6 |  |  | chunk_page_140_fallback | dc8cca612adaff709abfbdc4c5ad11a9611a17b25e7c44ac2ac7be30e69f84bb |
| 141 | region_chapter_3 | 3, 3_6, 3_6_7 |  |  | 3_6_7 |  |  | chunk_page_141_fallback | 204eadc8f04cd1cfab78a02d82b612992631dbc33b1d774e7dade02df12bff19 |
| 142 | region_chapter_3 | 3, 3_6, 3_6_7 |  |  | 3_6_7 |  |  | chunk_page_142_fallback | 07f078dae2225aa516077547af8eb6a1f892bfa5a3ae3fc474f67cec50ccb1c2 |
| 143 | region_chapter_3 | 3, 3_6, 3_6_8 |  |  | 3_6_8 |  |  | chunk_page_143_fallback | bb9b57014fa68be7919ec377ad4c5f87ed630f5bc388759ed496ef8a2ce9a901 |
| 144 | region_chapter_3 | 3, 3_6, 3_6_9 |  |  | 3_6_9 |  |  | chunk_page_144_fallback | 68fded96ff0bf0d823356215be201b9837cfcf3c1a4e03aef29668577857412d |
| 145 | region_chapter_3 | 3, 3_6, 3_6_9 |  |  | 3_6_9 |  |  | chunk_page_145_fallback | e1aacaae60c465910f3f2384874963c1461345e7a18de93c9d53e38ce817f44c |
| 146 | region_chapter_3 | 3, 3_6, 3_6_10 |  |  | 3_6_10 |  |  | chunk_page_146_fallback | eff52d0b432c152282d342da5c9f70394d786ecacf2630ac6e05468f441c1088 |
| 147 | region_chapter_3 | 3, 3_6, 3_6_10 |  |  | 3_6_10 |  |  | chunk_page_147_fallback | 0e7ad3fcdbd5b40172ff9db96bac13f4ac35d606efcd21d5ee8748bcc9b986f6 |
| 148 | region_chapter_3 | 3, 3_6, 3_6_11 |  |  | 3_6_11 |  |  | chunk_page_148_fallback | 2fbe23b559d7d01ba73f2594105f21ca79b7eee48e11122f361fc7558009690e |
| 149 | region_chapter_3 | 3, 3_6, 3_6_12 |  |  | 3_6_12 |  |  | chunk_page_149_fallback | 4a2666bda4ae3c2e2c2fa4c7f465ae31c9c87105ef71ad571ca55d4094231ae7 |
| 150 | region_chapter_3 | 3, 3_7 | Table_3_10 |  |  |  |  | chunk_page_150_fallback | f164bd607f342a4f1f76bbab59370e449d74e5d7c4e637f22134f8568fad391b |
| 151 | region_chapter_3 | 3, 3_7, 3_7_1 |  |  | 3_7_1 |  |  | chunk_page_151_fallback | 48ee1ce203e9e68ae2b848bd6ba70033693e510784a2556e653d74f44b6189fa |
| 152 | region_chapter_3 | 3, 3_7, 3_7_2 |  |  | 3_7_2 |  |  | chunk_page_152_fallback | cec4c4d687d51f06599121b6fa9ede91e64947e94c6a0cc877096d0d9576f9ed |
| 153 | region_chapter_3 | 3, 3_7, 3_7_3 |  |  | 3_7_3 |  |  | chunk_page_153_fallback | 771a40ce804fcd3867d7215e4b32e8b5e3c707370ac6a954f6d35a72e98178f1 |
| 154 | region_chapter_3 | 3, 3_7, 3_7_3 |  |  | 3_7_3 |  |  | chunk_page_154_fallback | 734241311ac62b7af8b863de506148460b05a8142c90168df9f798eb61320d31 |
| 155 | region_chapter_3 | 3, 3_7, 3_7_4 |  |  | 3_7_4 |  |  | chunk_page_155_fallback | 92cc79505130bdd28c8e9cf60f7f13b13f315ee3b9bed0bca20a27ee7a984a6d |
| 156 | region_chapter_3 | 3, 3_7, 3_7_4 |  |  | 3_7_4 |  |  | chunk_page_156_fallback | 6f54879f9cd6546d9ea12bc467197ae65ec9114d50c51ac474ed833461496382 |
| 157 | region_chapter_3 | 3, 3_7, 3_7_5 |  |  | 3_7_5 |  |  | chunk_page_157_fallback | 92630b53cf477866b53533a4277313050ca9a1af032bd54f0c5328e3f8c54436 |
| 158 | region_chapter_3 | 3, 3_7, 3_7_6 |  |  | 3_7_6 |  |  | chunk_page_158_fallback | bcaa9ef7383690a0ee3c93b3e315069e4c550496b5d9d8bd37fdfdff2de732c3 |
| 159 | region_chapter_3 | 3, 3_7, 3_7_6 |  |  | 3_7_6 |  |  | chunk_page_159_fallback | 23834721cccfb5de1b971ad646fa67c06ce4b30497a97c5d3099c1c30ad7d14b |
| 160 | region_chapter_3 | 3, 3_7, 3_7_7 |  |  | 3_7_7 |  |  | chunk_page_160_fallback | 440706a24f21f3a30d0155ba0b18908e49799cfe05e3c715dfa2aa47ed3a7f24 |
| 161 | region_chapter_3 | 3, 3_7, 3_7_7 |  |  | 3_7_7 |  |  | chunk_page_161_fallback | 1979cc337454a2c62706b6f3feebe8b400a79106d15ae5a752d15f354d9a4135 |
| 162 | region_chapter_3 | 3, 3_8 | Table_3_11 |  |  |  |  | chunk_page_162_fallback | 412cfd6ff807f5eb00b5155f21a3c26faae4cf1c72da58366643adebd80266c5 |
| 163 | region_chapter_3 | 3, 3_8, 3_8_1 |  |  | 3_8_1 |  |  | chunk_page_163_fallback | b4272e0c501510a63f5b589130be43ae0e9761ddbd82fb9200b74c59960b044a |
| 164 | region_chapter_3 | 3, 3_8, 3_8_1 |  |  | 3_8_1 |  |  | chunk_page_164_fallback | d0538b1d0a5ff818d71622775d24eb43f1e97347a1245925e0606391e5f0c2ce |
| 165 | region_chapter_3 | 3, 3_8, 3_8_2 |  |  | 3_8_2 |  |  | chunk_page_165_fallback | 87d4f38b644e1c0ea9df2e615feea3b7bd8b9b9c8375e0666849f6814c0e233b |
| 166 | region_chapter_3 | 3, 3_8, 3_8_2 |  |  | 3_8_2 |  |  | chunk_page_166_fallback | 4c8990e1ff9c04396b80047b6c0d417563f2d1972b6857d423fdb2f5209baa48 |
| 167 | region_chapter_3 | 3, 3_8, 3_8_3 |  |  | 3_8_3 |  |  | chunk_page_167_fallback | 37d9b6099da0872a489f9b3ded7fbef30ed62072cc1cfd93fc98185bf52a17fc |
| 168 | region_chapter_3 | 3, 3_8, 3_8_3 |  |  | 3_8_3 |  |  | chunk_page_168_fallback | 4b1d286a781b542462453b618626041719c49c7d3970b678c0b2d36f94a7552b |
| 169 | region_chapter_3 | 3, 3_9 | Table_3_12 |  |  |  |  | chunk_page_169_fallback | 6ebb4ec81bfff170f888e6992a6c3608867677b76cd75b5b1cd6eff063ebb378 |
| 170 | region_chapter_3 | 3, 3_9, 3_9_1 |  |  | 3_9_1 |  |  | chunk_page_170_fallback | 9f4eb06cce0013b8c413b922444649318d36a3396acbdf53de08cae0fe677089 |
| 171 | region_chapter_3 | 3, 3_9, 3_9_2 |  |  | 3_9_2 |  |  | chunk_page_171_fallback | 1218a2fe4e509dd1adfd4252801a57b09fa7730003c37d94771b503ce125429a |
| 172 | region_chapter_3 | 3, 3_9, 3_9_3 |  |  | 3_9_3 |  |  | chunk_page_172_fallback | c88abd6deaef63b8fad1e2d2d3396dffd72a0e1d921ff59f12cf037a741dadda |
| 173 | region_chapter_3 | 3, 3_10 | Table_3_13 |  |  |  |  | chunk_page_173_fallback | 0bba02b4d8127beac91d6077b7376025c053551f1554f7c23ced9ab9d7d902ed |
| 174 | region_chapter_3 | 3, 3_10, 3_10_1 | Table_3_14 |  | 3_10_1 |  |  | chunk_page_174_fallback | a9143e6176fa5b949d3034e5dbfd1d93334bc151d3fa9a835beaa0d5036f8818 |
| 175 | region_chapter_3 | 3, 3_10, 3_10_1 |  |  | 3_10_1 |  |  | chunk_page_175_fallback | 395f86b78c51032fde9112fdf18ac91e86ee42f8135e53c92c86f671d5ab65e2 |
| 176 | region_chapter_3 | 3, 3_10, 3_10_2 |  |  | 3_10_2 |  |  | chunk_page_176_fallback | af25f65ba59b9c9d1ec69a7e3c727966d43e722fb98d7a3697d1c4e16da83cc3 |
| 177 | region_chapter_3 | 3, 3_10, 3_10_3 |  |  | 3_10_3 |  |  | chunk_page_177_fallback | 6b8af3e06369c67c66675202ec14790e2f5afcede87d7b0235d9b71fd93254cf |
| 178 | region_chapter_3 | 3, 3_10, 3_10_3 |  |  | 3_10_3 |  |  | chunk_page_178_fallback | 9f6faad1ef1cdb11438c959972366848c9fa55d940e13813ba82f556f447316c |
| 179 | region_chapter_3 | 3, 3_10, 3_10_4 |  |  | 3_10_4 |  |  | chunk_page_179_fallback | 46fb2ebfa3db1c10a4c8103ed10bc59de3aaa2e5e835d37d89fb33bafd9afe1a |
| 180 | region_chapter_3 | 3, 3_10, 3_10_4 |  |  | 3_10_4 |  |  | chunk_page_180_fallback | 87c4ebf5675c66cc83a28e898d5258c4b7bf175a7b8a16cdf26e1468aafc534f |
| 181 | region_chapter_3 | 3, 3_11 | Table_3_15 |  |  |  |  | chunk_page_181_fallback | c3a5ce21b06223031f17e666c2b9193c67c059ad00c18a9544716a4fd6103afc |
| 182 | region_chapter_3 | 3, 3_11 | Table_3_15 |  |  |  |  | chunk_page_182_fallback | 269cf3cd04aa95f6dc4849a6cc53d6047b9bab455a056dcb37e517c826e9347c |
| 183 | region_chapter_3 | 3, 3_11, 3_11_1 |  |  | 3_11_1 |  |  | chunk_page_183_fallback | a35ea4500931c037bcc7e9183b9210a3012db0c1f829f0c77699c0c3ecacc0ef |
| 184 | region_chapter_3 | 3, 3_11, 3_11_2 |  |  | 3_11_2 |  |  | chunk_page_184_fallback | cca3d0177e390356774a1471109d1b85ab69b76dae037b4e0d6f7335beb722f8 |
| 185 | region_chapter_3 | 3, 3_11, 3_11_3 |  |  | 3_11_3 |  |  | chunk_page_185_fallback | 8c607c1a895beed86e61963ca2d3b929c0e40ad453b7ec8acc0e2adacd2230d5 |
| 186 | region_chapter_3 | 3, 3_11, 3_11_4 |  |  | 3_11_4 |  |  | chunk_page_186_fallback | d3c0db17655cfcc815777fa8050971e6d2a240ad23ba7b9a22caaeee20864e29 |
| 187 | region_chapter_3 | 3, 3_11, 3_11_5 |  |  | 3_11_5 |  |  | chunk_page_187_fallback | 8ca8a8a269760172eba8195d9128e09c4f627d1a140d6d4be94fbfb99046e6a2 |
| 188 | region_chapter_3 | 3, 3_11, 3_11_6 |  |  | 3_11_6 |  |  | chunk_page_188_fallback | 4ea4f30c859a95135e50960714aecc7e7bd0c23ce957f48b6970527e781b5269 |
| 189 | region_chapter_3 | 3, 3_11, 3_11_7 |  |  | 3_11_7 |  |  | chunk_page_189_fallback | 61a917fcb64b39c954e679b5b98b3fdbe3a61d5fa0d16d94d080e57aa53d31cc |
| 190 | region_chapter_3 | 3, 3_11, 3_11_8 |  |  | 3_11_8 |  |  | chunk_page_190_fallback | bf5aa1a5aa5ab6e624a30be5e54f36bb8e34c525e2437f289b1c5ca8bc78550d |
| 191 | region_chapter_3 | 3, 3_11, 3_11_9 |  |  | 3_11_9 |  |  | chunk_page_191_fallback | cc5551060594b60476712081e5d048fe076ca70dae535d1fa8fa67496f824995 |
| 192 | region_chapter_3 | 3, 3_11, 3_11_10 |  |  | 3_11_10 |  |  | chunk_page_192_fallback | aa9296447a9dc26802ea0e9401d95364baec79c9ee8bd41a02d4d9fd6e3d0982 |
| 193 | region_chapter_3 | 3, 3_11, 3_11_11 |  |  | 3_11_11 |  |  | chunk_page_193_fallback | 84f60daaf7d077edf4d936f7deba7e5f5128146e9c56fc64e4f770c46a0fdc64 |
| 194 | region_chapter_3 | 3, 3_11, 3_11_12 |  |  | 3_11_12 |  |  | chunk_page_194_fallback | ab344837dffde16aea501cbbc2479ac242409e670254541745c889dba5ba4bb1 |
| 195 | region_chapter_3 | 3, 3_11, 3_11_13 |  |  | 3_11_13 |  |  | chunk_page_195_fallback | 148ef725298aecc5c545d2579fe59ccf9173fdd8cc5152086d6321c3dec43b58 |
| 196 | region_chapter_3 | 3, 3_11, 3_11_14 |  |  | 3_11_14 |  |  | chunk_page_196_fallback | d061c288d031b51dbb8f33010a058f29c9f69fff824b4e867dbc27c48cf58c5f |
| 197 | region_chapter_3 | 3, 3_11, 3_11_15 |  |  | 3_11_15 |  |  | chunk_page_197_fallback | e1113a88544e2e687c5187d44cf06cb1a33b2be4ffa510264c0b535db3c03968 |
| 198 | region_chapter_3 | 3, 3_11, 3_11_16 |  |  | 3_11_16 |  |  | chunk_page_198_fallback | 5efaca1f1d07ba2725491e510ee280cb25a9b5c457ae4c1de202aee6e7559b64 |
| 199 | region_chapter_3 | 3, 3_11, 3_11_17 |  |  | 3_11_17 |  |  | chunk_page_199_fallback | a50c5bc3cf0fc52d61c7f9aecca4138cb458272aeb5bd10857ec2a701305b5b8 |
| 200 | region_chapter_3 | 3, 3_11, 3_11_18 |  |  | 3_11_18 |  |  | chunk_page_200_fallback | 2b67408ee7a10091758dba2c6f62aec5fd7e056cad9e2adf95aa78f44e19b5e0 |
| 201 | region_chapter_3 | 3, 3_11, 3_11_19 |  |  | 3_11_19 |  |  | chunk_page_201_fallback | 61ea59925ace9af6bfe8fd9f0334c1939df714ca6894e48d710ece0eb433175e |
| 202 | region_chapter_3 | 3, 3_11, 3_11_20 |  |  | 3_11_20 |  |  | chunk_page_202_fallback | bc370203656f47aae6b33730f084b1e3299ed3e5b6d709ee1a4b7596ac60840f |
| 203 | region_chapter_3 | 3, 3_11, 3_11_21 |  |  | 3_11_21 |  |  | chunk_page_203_fallback | 2204e9d5306e7fd5a31b662e2598644a0f2255bbdf1b13722fcfe5bfeda1119f |
| 204 | region_chapter_3 | 3, 3_11, 3_11_22 |  |  | 3_11_22 |  |  | chunk_page_204_fallback | 482985fcbb207b981047bd56ad19deae69ac96d6efccde92a33923dadf907e40 |
| 205 | region_chapter_3 | 3, 3_11, 3_11_23 |  |  | 3_11_23 |  |  | chunk_page_205_fallback | 383ec9d52ffe67f0eddaf615cd72e7a6b154d6955968989ba4965877a6659ea1 |
| 206 | region_chapter_3 | 3, 3_11, 3_11_24 |  |  | 3_11_24 |  |  | chunk_page_206_fallback | 775dc96124d17c384e5750972943aea2c0718cae123903b5002543bdefad3bf1 |
| 207 | region_chapter_3 | 3, 3_11, 3_11_25 |  |  | 3_11_25 |  |  | chunk_page_207_fallback | c4f2584debeeb484a1f0745fe49196fba81d3dffde16ba5c2a01279ec99ec254 |
| 208 | region_chapter_3 | 3, 3_11, 3_11_26 |  |  | 3_11_26 |  |  | chunk_page_208_fallback | 3736bc028a7d8fd568b7587facddfb25398ddd0a5743a9094812950abc0044c8 |
| 209 | region_chapter_3 | 3, 3_11, 3_11_27 |  |  | 3_11_27 |  |  | chunk_page_209_fallback | b28f9bf25d06b1d12d9be9cf87dc4d6f4823f168d5fdc5bc1d5989fb58aeb5ef |
| 210 | region_chapter_3 | 3, 3_11, 3_11_28 |  |  | 3_11_28 |  |  | chunk_page_210_fallback | 8b56bf98523f5db152e710b48a2c4cf9d0ed48f52552fd72fed50959503cc2a7 |
| 211 | region_chapter_3 | 3, 3_11, 3_11_29 |  |  | 3_11_29 |  |  | chunk_page_211_fallback | ded93a55df69d8f8d1e9c1ae44b1f5af7fcbb1eec6d698b1f1867fe2f67dfdcc |
| 212 | region_chapter_3 | 3, 3_11, 3_11_30 |  |  | 3_11_30 |  |  | chunk_page_212_fallback | 7ea00faa6e174bc3857971241d50e410bf02799a9d5f9f3c50c13b3b62bfa997 |
| 213 | region_chapter_3 | 3, 3_11, 3_11_31 |  |  | 3_11_31 |  |  | chunk_page_213_fallback | be666789ac7a726be854d1413e7d50c379f27885b0ac5c5be446a6d142510c39 |
| 214 | region_chapter_3 | 3, 3_11, 3_11_32 |  |  | 3_11_32 |  |  | chunk_page_214_fallback | 26dfb77b3def5c8413f1a67e1722563ab59b3d29c043edec32d09005c9349940 |
| 215 | region_chapter_3 | 3, 3_11, 3_11_33 |  |  | 3_11_33 |  |  | chunk_page_215_fallback | dc73993a3907b155d94dd10f490e2bc76df74819c81897aeeb6dab2c4b6b9e65 |
| 216 | region_chapter_3 | 3, 3_11, 3_11_34 |  |  | 3_11_34 |  |  | chunk_page_216_fallback | eff3bea6e9b6a6fe5d4bc6506880c0cba16b6829752db1c8e359050e1bf367f1 |
| 217 | region_chapter_3 | 3, 3_11, 3_11_35 |  |  | 3_11_35 |  |  | chunk_page_217_fallback | 8e6d3addc246df2eaf976b0f4ea20c0d627e64d9dbb30058cae49e60d201dcae |
| 218 | region_chapter_3 | 3, 3_12 | Table_3_16 |  |  |  |  | chunk_page_218_fallback | 9032e64c19dd098a52d2b8b856d0276573b3aa81ef70384e36c03afef7d057e2 |
| 219 | region_chapter_3 | 3, 3_12, 3_12_1 |  |  | 3_12_1 |  |  | chunk_page_219_fallback | 184d230471f8e79b138d3b2a1a816640e8753809667a9d4f4bbbbb4aab4b9700 |
| 220 | region_chapter_3 | 3, 3_12, 3_12_2, 3_12_3 |  |  | 3_12_2, 3_12_3 |  |  | chunk_page_220_fallback | 74f9b6096fca86c42884007a65549332dfb3215395745145bb8c9edfc2e8c7ec |
| 221 | region_chapter_3 | 3, 3_12, 3_12_4 |  |  | 3_12_4 |  |  | chunk_page_221_fallback | ab6644d0e131357f1e387efb3459772d15ba206e8c3f07640f658bb5294f16c2 |
| 222 | region_chapter_3 | 3, 3_12, 3_12_5 |  |  | 3_12_5 |  |  | chunk_page_222_fallback | 4b59f3b8ca1ffcfbda37d2cd2d750a604ef95b7e9aec122c22163824ea271399 |
| 223 | region_chapter_3 | 3, 3_12, 3_12_6 |  |  | 3_12_6 |  |  | chunk_page_223_fallback | c8694dfe2cc78120780ffb4385875ef29177324dc09601162a0f6b5ca0a4301a |
| 224 | region_chapter_3 | 3, 3_12, 3_12_7 |  |  | 3_12_7 |  |  | chunk_page_224_fallback | 5ef0ae7c4a4c8684848560f0c2bf7e01e78d3699a0e6635efc472d4f5c1ba20a |
| 225 | region_chapter_3 | 3, 3_12, 3_12_8 |  |  | 3_12_8 |  |  | chunk_page_225_fallback | 55e8b8b530a604df406976ed43762344ba5f3ca46a4777b44ad56c13f1e74d29 |
| 226 | region_chapter_3 | 3, 3_12, 3_12_9 |  |  | 3_12_9 |  |  | chunk_page_226_fallback | f552a5fa4f6b1bc79331c960804f0fc6f014a6570b3c5d7e65c612411f97e1b6 |
| 227 | region_chapter_3 | 3, 3_12, 3_12_10 |  |  | 3_12_10 |  |  | chunk_page_227_fallback | c1fab69a85f1814fd1063a8c5b371e9c1a8deb6af46edb198581879f7faf12d9 |
| 228 | region_chapter_3 | 3, 3_12, 3_12_11 |  |  | 3_12_11 |  |  | chunk_page_228_fallback | 6d87f16e980409088ba4115108b9a49fe8cc2b49b01eea4e63c5354e249af1c6 |
| 229 | region_chapter_3 | 3, 3_12, 3_12_12 |  |  | 3_12_12 |  |  | chunk_page_229_fallback | adbd5ce2232da415a93465ef7d863d4e57b2030c4d083e75393f147e5c836fa7 |
| 230 | region_chapter_3 | 3, 3_12, 3_12_13 |  |  | 3_12_13 |  |  | chunk_page_230_fallback | bcd0bc9a2e1f443d43cb00da8a46d47517c9840f917b02a9d6cf45bf3608fb5a |
| 231 | region_chapter_3 | 3, 3_12, 3_12_14 |  |  | 3_12_14 |  |  | chunk_page_231_fallback | 8210d38d3540790caac7dad8f37e337f9e201877f7cd9cdaa8aaaaf24a6ca55b |
| 232 | region_chapter_4 | 4 |  |  |  |  |  | chunk_page_232_fallback | b3c5a5cbebb84a47deccbbd616c60168e9e42c0e73f2c319ef886a37e0f32d83 |
| 233 | region_chapter_4 | 4, 4_1 | Table_4_1 |  |  |  |  | chunk_page_233_fallback | 851a21bf5a8732c8e6ef5e7f118d609852a822effc3041614e1593a1485fb275 |
| 234 | region_chapter_4 | 4, 4_2 | Table_4_2 |  |  | regtable_Table_4_2 |  | chunk_page_234_fallback | 5b029b83323c76f4a6995d3e0c3e3551d1b4fa13d99c64bd06c76ac0978da9ac |
| 235 | region_chapter_4 | 4, 4_2, 4_2_1, 4_2_2 | Table_4_3, Table_4_4 |  |  | 4_2_1, 4_2_2, regtable_Table_4_4 |  | chunk_page_235_fallback | e08c871a05608e85835a66bee7bde4234db169e9c0eb28be3c34e70b417da5d2 |
| 236 | region_chapter_4 | 4, 4_2, 4_2_3, 4_2_4 | Table_4_5, Table_4_6 |  |  | 4_2_3, 4_2_4, regtable_Table_4_5, regtable_Table_4_6 |  | chunk_page_236_fallback | 1a159281e0b2f43f575d8aaadded9e1c1f741e9c2576814c5deb7c0cd43024f2 |
| 237 | region_chapter_4 | 4, 4_2, 4_2_5 | Table_4_7 |  |  | 4_2_5, regtable_Table_4_7 |  | chunk_page_237_fallback | 3e202c3ee6242f020266bb8d6cf2ba3fb922da69cf2e363fc5a45e00d74da428 |
| 238 | region_chapter_4 | 4, 4_2, 4_2_6, 4_2_7 | Table_4_8, Table_4_9 |  |  | 4_2_6, 4_2_7, regtable_Table_4_8, regtable_Table_4_9 |  | chunk_page_238_fallback | a7a4ec168cf037cc5be18dbf871b10685d874258e4a2d4f6f3b0bb76d3ad4664 |
| 239 | region_chapter_4 | 4, 4_2, 4_2_8, 4_2_9 | Table_4_10 |  |  | 4_2_8, regtable_Table_4_10 |  | chunk_page_239_fallback | ca3a7f86b9f5cbb5197263ca8c7ee78c77fcacfa02bf202b0ce931d96ae6d700 |
| 240 | region_chapter_4 | 4, 4_2, 4_2_10 |  |  |  | 4_2_10 | __disable_irq, __enable_irq | chunk_page_240_fallback | dda4b66a18bf880cac4451f0607e345409f4dd9691e823fec154f18b37bf5ae9 |
| 241 | region_chapter_4 | 4, 4_2, 4_2_10 | Table_4_11 |  |  | 4_2_10 |  | chunk_page_241_fallback | ca7dc1b7d5fd2eabceae0c78ef6fd969668354a64d2056bb25affcf891ffab0c |
| 242 | region_chapter_4 | 4, 4_3, 4_3_1 | Table_4_12 |  |  | 4_3_1 |  | chunk_page_242_fallback | 14df580b8ad050eb760168e9e9a0b6c44b8eed3df66de7b7b3622d8fe5fb4e1e |
| 243 | region_chapter_4 | 4, 4_3, 4_3_1 | Table_4_13 |  |  | 4_3_1, regtable_Table_4_13 |  | chunk_page_243_fallback | f51437d8deed2ed48ee6ecf9c9c971291e039c391187175138bca36aa33f24f7 |
| 244 | region_chapter_4 | 4, 4_3, 4_3_2 | Table_4_13, Table_4_14 |  |  | 4_3_2, regtable_Table_4_13, regtable_Table_4_14 |  | chunk_page_244_fallback | d24cc6abbc6f375ee4de6578ed080bd03a2af62c6a2827f8cf5638a1e0b6e74a |
| 245 | region_chapter_4 | 4, 4_3, 4_3_3 | Table_4_14 |  |  | 4_3_3, regtable_Table_4_14 |  | chunk_page_245_fallback | cb1e089bd9032a8467d17e6f0232af94ea4ab98434e64a98862a165e73652886 |
| 246 | region_chapter_4 | 4, 4_3, 4_3_3 | Table_4_15 |  |  | 4_3_3, regtable_Table_4_15 |  | chunk_page_246_fallback | f357ab8c10de4af13a41cf53f73b05c7ac88de92a6977b8c408648a296652d3b |
| 247 | region_chapter_4 | 4, 4_3, 4_3_3 | Table_4_15 |  |  | 4_3_3, regtable_Table_4_15 |  | chunk_page_247_fallback | 3ccfbc9c875d48458b54278cb78f171890eedad59664e9ba44b2ec7fbf306354 |
| 248 | region_chapter_4 | 4, 4_3, 4_3_4, 4_3_5 | Table_4_16 |  |  | 4_3_4, 4_3_5, regtable_Table_4_16 |  | chunk_page_248_fallback | eabf3559348fc7847d8d47c9b82b4bc3a251d2b66cad714ca42d467e8f87985a |
| 249 | region_chapter_4 | 4, 4_3, 4_3_5 | Table_4_17 |  |  | 4_3_5, regtable_Table_4_17 |  | chunk_page_249_fallback | 81dfc366b3eb0d4be20ee5e19068af24cea33b78ccab69d33204c0cea8a10782 |
| 250 | region_chapter_4 | 4, 4_3, 4_3_5 | Table_4_18 |  |  | 4_3_5, regtable_Table_4_18 |  | chunk_page_250_fallback | 61660618bbdab10c7d2c0793fc708a0230af8ab30a2243e4cd538d1233e2704a |
| 251 | region_chapter_4 | 4, 4_3, 4_3_6, 4_3_7 | Table_4_19 |  |  | 4_3_6, 4_3_7, regtable_Table_4_19 |  | chunk_page_251_fallback | 24d25fd2749147ed89a23c08c2b7ba30735fa02b744b45051f06df1cd963f34b |
| 252 | region_chapter_4 | 4, 4_3, 4_3_7 | Table_4_20 |  |  | 4_3_7, regtable_Table_4_20 |  | chunk_page_252_fallback | b4a012b07cbbc7bffc8d2a9c93d2605814e923d0abb0d5ec1800a32d7551e95a |
| 253 | region_chapter_4 | 4, 4_3, 4_3_8 | Table_4_20, Table_4_21 |  |  | 4_3_8, regtable_Table_4_20, regtable_Table_4_21 |  | chunk_page_253_fallback | ff1f00ad2a1782ef79f24f26f8487c0f2bd2ffe0b0eb3611c47d9d17bf6d95af |
| 254 | region_chapter_4 | 4, 4_3, 4_3_8 | Table_4_22, Table_4_23, Table_4_24 |  |  | 4_3_8, regtable_Table_4_22, regtable_Table_4_23, regtable_Table_4_24 |  | chunk_page_254_fallback | a476c0938c8724f5ff791b65335492f5c4e8cf55f0d24b22768f7a8a1b5d9db3 |
| 255 | region_chapter_4 | 4, 4_3, 4_3_9 | Table_4_25 |  |  | 4_3_9, regtable_Table_4_25 |  | chunk_page_255_fallback | 6c4ed6402b27585e03b92fe8e2f5267e2c5aace48dd3faf1f85b8c06494a8feb |
| 256 | region_chapter_4 | 4, 4_3, 4_3_10 | Table_4_25 |  |  | 4_3_10, regtable_Table_4_25 |  | chunk_page_256_fallback | 460ec6511e6bf4c63abd1034687a1d16e86da7a03c3ecbde5fce70da296b2153 |
| 257 | region_chapter_4 | 4, 4_3, 4_3_10 | Table_4_26 |  |  | 4_3_10, regtable_Table_4_26 |  | chunk_page_257_fallback | 39cdd2b71e9863f5fc62eaa54cb1078e0534666112fc634b2cd3192f89c56edb |
| 258 | region_chapter_4 | 4, 4_3, 4_3_10 | Table_4_27 |  |  | 4_3_10, regtable_Table_4_27 |  | chunk_page_258_fallback | 964272d1af83d9ef92f9806fc72d6720a4d9ab38aeff0abe7139d82b2e4febb2 |
| 259 | region_chapter_4 | 4, 4_3, 4_3_10 | Table_4_27 |  |  | 4_3_10, regtable_Table_4_27 |  | chunk_page_259_fallback | 0e0c707be73ff4bbbb3139df73a8e07f1cfe24497047c68e131f6ea2779248e0 |
| 260 | region_chapter_4 | 4, 4_3, 4_3_10 | Table_4_28 |  |  | 4_3_10, regtable_Table_4_28 |  | chunk_page_260_fallback | 479bc03200e4382e845574abb8e8b9f25f45a290e589b9bc5fd75a6289fa1de2 |
| 261 | region_chapter_4 | 4, 4_3, 4_3_10 | Table_4_28 |  |  | 4_3_10, regtable_Table_4_28 |  | chunk_page_261_fallback | a5bf6e296a564bdf3804ecf10c55d74a8a6fa3fef00f5ab5da1d3bb07dffdb11 |
| 262 | region_chapter_4 | 4, 4_3, 4_3_11, 4_3_12 | Table_4_29, Table_4_30 |  |  | 4_3_11, 4_3_12, regtable_Table_4_29, regtable_Table_4_30 |  | chunk_page_262_fallback | 33348f29e7e90464ee819c4dc95ba10b6ecb2fd89ba868b7bf39c613e23dc99d |
| 263 | region_chapter_4 | 4, 4_3, 4_3_13, 4_3_14 | Table_4_31, Table_4_32 |  |  | 4_3_13, regtable_Table_4_31 |  | chunk_page_263_fallback | 93cd13f3c3cc78b79596f8f22821e6fefc26cf3fdfc2b83d4ee498c692ad6c12 |
| 264 | region_chapter_4 | 4, 4_4, 4_4_1 | Table_4_33, Table_4_34 |  |  | 4_4, 4_4_1, regtable_Table_4_33, regtable_Table_4_34 |  | chunk_page_264_fallback | 94ecb890db03ade471e8f63b1830b3a87a510214cb42e42da92c86c246c07fa6 |
| 265 | region_chapter_4 | 4, 4_4, 4_4_2 | Table_4_34, Table_4_35 |  |  | 4_4, 4_4_2, regtable_Table_4_34, regtable_Table_4_35 |  | chunk_page_265_fallback | cb3d99a6b5e3ac4fb0eb6335358bdbf275a3ea0f69b984e1629689ed4355cd65 |
| 266 | region_chapter_4 | 4, 4_4, 4_4_3, 4_4_4 | Table_4_36, Table_4_37 |  |  | 4_4, 4_4_3, 4_4_4, regtable_Table_4_36, regtable_Table_4_37 |  | chunk_page_266_fallback | 134811bcd64c2ee3067b01923ef208a099b714f6f6004e9910b406391fd0170a |
| 267 | region_chapter_4 | 4, 4_4, 4_4_5 | Table_4_38 |  |  | 4_4, 4_4_5 |  | chunk_page_267_fallback | f2fadfd2bb56dea6510fb8b799988c541363ee6681b70173577cdddcfa6d4a2c |
| 268 | region_chapter_4 | 4, 4_5, 4_5_1 | Table_4_39, Table_4_40 |  |  | 4_5_1, regtable_Table_4_40 |  | chunk_page_268_fallback | 1a4f300f3971b30e9e6c575a3e0c5da6e4674a3aa92e1874e9f0ec6f014efbc3 |
| 269 | region_chapter_4 | 4, 4_5, 4_5_2 | Table_4_40, Table_4_41 |  |  | 4_5_2, regtable_Table_4_40, regtable_Table_4_41 |  | chunk_page_269_fallback | e30105dc5ef515bdeecb904cdcee5283e3c84de4d8a8c5aa4fdd790d1410f0ed |
| 270 | region_chapter_4 | 4, 4_5, 4_5_3 | Table_4_42 |  |  | 4_5_3, regtable_Table_4_42 |  | chunk_page_270_fallback | 592001f103470ce6aaca39f0beb1b4710442ff65a33c4c8b2811fd775f0354e6 |
| 271 | region_chapter_4 | 4, 4_5, 4_5_4, 4_5_5 | Table_4_43, Table_4_44 |  |  | 4_5_4, 4_5_5, regtable_Table_4_43, regtable_Table_4_44 |  | chunk_page_271_fallback | 64b9a6787183ce01fe436ade94f98eb09edbeaaf5642d177d6d9d6b77daa2601 |
| 272 | region_chapter_4 | 4, 4_5, 4_5_5 | Table_4_45 | Figure_4_1 |  | 4_5_5, regtable_Table_4_45 |  | chunk_page_272_fallback | 6859b8f28db36b2427355516be8b0ad121de709ec2667884c61c849995f7b8f3 |
| 273 | region_chapter_4 | 4, 4_5, 4_5_6 | Table_4_46 | Figure_4_2 |  | 4_5_6, regtable_Table_4_46 |  | chunk_page_273_fallback | 59ade61f723828b41aa0ac8e123205013e1946815fca5734dc079eaa8dbaa0a0 |
| 274 | region_chapter_4 | 4, 4_6 | Table_4_47 |  |  | regtable_Table_4_47 |  | chunk_page_274_fallback | bae3c1687271a7b47a8872ecc72aaedddae646e8b77734a6b831cc75d9aed8ff |
| 275 | region_chapter_4 | 4, 4_6, 4_6_1 | Table_4_48 |  |  | 4_6_1, regtable_Table_4_48 |  | chunk_page_275_fallback | 1608d0210adb31787b9e5d9e20b395b79d61c8c0ffbfb1fac80af35406dd4c57 |
| 276 | region_chapter_4 | 4, 4_6, 4_6_2 | Table_4_49 |  |  | 4_6_2, regtable_Table_4_49 |  | chunk_page_276_fallback | d33ad5d44e53784b21bc9efab153926bb4a031c6561476e222f4c6eeeb5b68b2 |
| 277 | region_chapter_4 | 4, 4_6, 4_6_2 | Table_4_50 |  |  | 4_6_2, regtable_Table_4_50 |  | chunk_page_277_fallback | fe4015a778d8765725c81e93e7aa6fcbe38dd0b1b0bd813064e89666400e2b24 |
| 278 | region_chapter_4 | 4, 4_6, 4_6_3, 4_6_4 | Table_4_51 |  |  | 4_6_3, 4_6_4, regtable_Table_4_51 |  | chunk_page_278_fallback | ed5315454d3302e4a76644e36a4e87d40f8397dbc48ad53f9612b828844931e8 |
| 279 | region_chapter_4 | 4, 4_6, 4_6_5 | Table_4_52 |  |  | 4_6_5, regtable_Table_4_52 |  | chunk_page_279_fallback | 07f32aaf4392d2e83ee6941503932a00c6707207d2c0baf23ddb46bf8a0dc3c9 |
| 280 | region_chapter_4 | 4, 4_6, 4_6_5 | Table_4_53 |  |  | 4_6_5, regtable_Table_4_53 |  | chunk_page_280_fallback | a44ec0ac6c2d873e20a794b905cd4137eea2b56ae297f5aa2229991dd0c5c83c |
| 281 | region_chapter_4 | 4, 4_6, 4_6_6 | Table_4_54, Table_4_55 |  |  | 4_6_6 |  | chunk_page_281_fallback | 0f6df9752acbfcafdc913627c78c17d52241211029245488ba61a9e6c3e237eb |
| 282 | region_chapter_4 | 4, 4_6, 4_6_7 | Table_4_55, Table_4_56, Table_4_57 |  |  | 4_6_7 |  | chunk_page_282_fallback | c99ec63bdf40bbf4e7cec1d897497caaa4f81ac7590b4c4116edc6b449c03bb1 |
| 283 | region_chapter_4 | 4, 4_6, 4_6_8 |  |  |  | 4_6_8 |  | chunk_page_283_fallback | 5c65abcf0f91a673707bb4caff7bbbb92f22e5c6e9d10401976907b1223402e6 |
| 284 | region_chapter_4 | 4, 4_6, 4_6_8 |  |  |  | 4_6_8 |  | chunk_page_284_fallback | 388da4a372cca49ed019f5fe1fd64ebb4e513f7f6b6d70defe1a2fc5d961d848 |
| 285 | region_chapter_4 | 4, 4_6, 4_6_9 |  |  |  | 4_6_9 |  | chunk_page_285_fallback | 7bf8e39d0f1799c59fb4525c3b8b16ef8bc76abe5255e90e3a0969b208186139 |
| 286 | region_chapter_4 | 4, 4_7 | Table_4_58 |  |  |  |  | chunk_page_286_fallback | 6a8d381d8296612401455d5eb3dd068c4b3a8fbb2a54c7a3a870ba3308d02e40 |
| 287 | region_chapter_4 | 4, 4_7, 4_7_1, 4_7_2 | Table_4_59, Table_4_60 |  |  | 4_7_1, 4_7_2, regtable_Table_4_59, regtable_Table_4_60 |  | chunk_page_287_fallback | 5156ebf8ddfa3ce35d84e5282c948aca706e69fc5fb09505fe6282d72c706211 |
| 288 | region_chapter_4 | 4, 4_7, 4_7_3 | Table_4_60, Table_4_61 |  |  | 4_7_3, regtable_Table_4_60, regtable_Table_4_61 |  | chunk_page_288_fallback | 706db70fea2f71514b02e065d0daa0bdc0cb6eb1f0bbda19c20db5f23a9a7c16 |
| 289 | region_chapter_4 | 4, 4_7, 4_7_4 | Table_4_62 |  |  | 4_7_4, regtable_Table_4_62 |  | chunk_page_289_fallback | 92f4288119a7eb70315d0217772a0e8400d99e95cb84cae31bd797d5a855a21c |
| 290 | region_chapter_4 | 4, 4_7, 4_7_5, 4_7_6 | Table_4_62, Table_4_63 |  |  | 4_7_5, 4_7_6, regtable_Table_4_62, regtable_Table_4_63 |  | chunk_page_290_fallback | ff222a8188b31a5b12bf2c9e2d02105737adfbadf88c72720374a5d1b4e674de |
| 291 | region_chapter_4 | 4, 4_7, 4_7_6 |  |  |  | 4_7_6 |  | chunk_page_291_fallback | fb68114f9e044da640f565138012a95137e9a2c3265cbd3d74363c36b578e038 |
| 292 | region_chapter_4 | 4, 4_8, 4_8_1 | Table_4_64 |  |  | 4_8, regtable_Table_4_64 |  | chunk_page_292_fallback | 11c28f4d8f64fb358e4f104ea29c646e288b571ea2e2d4a4c72bfabcd9d7970f |
| 293 | region_chapter_4 | 4, 4_8, 4_8_2, 4_8_3, 4_8_4 | Table_4_65, Table_4_66, Table_4_67 |  |  | 4_8, 4_8_4, regtable_Table_4_65, regtable_Table_4_66 |  | chunk_page_293_fallback | 2912fbae10aab314a8f0edfca9fb83ff9c4ea85c9f9127aa8308074136f30143 |
| 294 | region_chapter_4 | 4, 4_8, 4_8_5 | Table_4_67 |  |  | 4_8 |  | chunk_page_294_fallback | 360e0de3f13fcc56f92e16807f9ae6537dfe39da05d066220454b4399a3884b1 |
| 295 | region_chapter_4 | 4, 4_8, 4_8_5 |  |  |  | 4_8 |  | chunk_page_295_fallback | 4565ab3dac0b46c3d0e8a6591db4d800bbe2dd88adf4b5a3565e6834ec185eb5 |
| 296 | region_chapter_4 | 4, 4_8, 4_8_6, 4_8_7 |  |  |  | 4_8, 4_8_7 |  | chunk_page_296_fallback | f49d8f541f060f69c488dabbcf1c736db42e28daaf9fd2b4995eec7af7d15530 |
| 297 | region_chapter_4 | 4, 4_9 | Table_4_68 |  |  | regtable_Table_4_68 |  | chunk_page_297_fallback | e56b9f6050bf7c3f5da751444dc9afcd07ce35d957286168bd895e6002960ea4 |
| 298 | region_chapter_4 | 4, 4_9, 4_9_1 | Table_4_69 |  |  | 4_9_1, regtable_Table_4_69 |  | chunk_page_298_fallback | e63b8e9858804cf6e992b2798584d467066f8234532f4dfc84e6ba33406fddc3 |
| 299 | region_chapter_4 | 4, 4_9, 4_9_1 |  |  |  | 4_9_1 |  | chunk_page_299_fallback | 0fe44b4c5ae86dc1bd8c02f7c0fcd843f9ea4f05f17fad6fcabb8c9c1efc4670 |
| 300 | region_chapter_4 | 4, 4_9, 4_9_2 | Table_4_70 |  |  | 4_9_2, regtable_Table_4_70 |  | chunk_page_300_fallback | 28e57c2cb98ef76ad7755b936720a35017999dfde3d72298046116958a330dbf |
| 301 | region_chapter_4 | 4, 4_9, 4_9_3 | Table_4_71 |  |  | 4_9_3, regtable_Table_4_71 |  | chunk_page_301_fallback | bda077c8e1b6529f8f00ac31cbfb30c5adff28139921c13a2debb0e4b745682a |
| 302 | region_chapter_4 | 4, 4_9, 4_9_3 |  |  |  | 4_9_3 |  | chunk_page_302_fallback | 3251305e75cc27b423db976ddbb29b2cf32505df225f3a714dc3ec006b973a08 |
| 303 | region_chapter_4 | 4, 4_9, 4_9_4 | Table_4_72 |  |  | 4_9_4, regtable_Table_4_72 |  | chunk_page_303_fallback | 879a908f69808d96acd334407be38a4441a788224d9a140b84ff0d12a3cbe436 |
| 304 | region_chapter_4 | 4, 4_9, 4_9_5 | Table_4_73 |  |  | 4_9_5, regtable_Table_4_73 |  | chunk_page_304_fallback | 6ad1c3c296f30cdda6a7a62d6e8b3dc887ff18334f40593fd4a97bef952e3030 |
| 305 | region_appendix_a | A |  |  |  |  |  | chunk_page_305_fallback | 6f183a8d7d15949de46864b7fe639a901440b5dfbfdff7e70e77428fac2f03d8 |
| 306 | region_appendix_a | A, A_1 | Table_A_1 |  |  |  |  | chunk_page_306_fallback | 90506dae0e44424771223a9d96630711077df47d38d0118fd06b949b873049c4 |
| 307 | region_appendix_a | A, A_1 | Table_A_1 |  |  |  |  | chunk_page_307_fallback | 1e638b1cf278424e104382753180a65389cb2449b571a84d911676f1ef6a8826 |
| 308 | region_appendix_a | A, A_1 | Table_A_1 |  |  |  |  | chunk_page_308_fallback | a8b0422b53ba24d78b38955e3c21ed0a44db8781e8bd848e499fe399161990f4 |
| 309 | region_appendix_b | B | Table_B_1, Table_B_2 |  |  |  |  | chunk_page_309_fallback | 5e4bb325d110367c074726d0ca7c9ff985218689f0f7535d18b0bee953a7dbd8 |
| 310 | region_appendix_b | B | Table_B_2 |  |  |  |  | chunk_page_310_fallback | 361132e2871745701a378ea818de4e3ace8cce963995e057018f43da73e889d4 |
| 311 | region_glossary | Glossary |  |  |  |  |  | chunk_page_311_fallback | aa5954d7ea7a1575253fa1fbf7de469d176595e34b32aa37057dcee6ed6a2fbc |
| 312 | region_glossary | Glossary |  |  |  |  |  | chunk_page_312_fallback | 78cb9cc9a7f5acd8ffc4e400fe185f43df2c6ec0c5b57d5f14468f124b613adc |
| 313 | region_glossary | Glossary |  |  |  |  |  | chunk_page_313_fallback | f592b7a060b43543153e6b86cd18e93440090164d2c9cceda7553192a738055f |
| 314 | region_glossary | Glossary |  |  |  |  |  | chunk_page_314_fallback | 272b312d795ac8ed055399bafdca0672378c5a91e8a4c7e743933f33cb0856a8 |
| 315 | region_glossary | Glossary |  |  |  |  |  | chunk_page_315_fallback | e3379dbf06566f45d7454393bea53250298bfdc077e92b14b01a16b988acd044 |

## 16. Page Fallback Chunk Index

| page | chunk_id | text_sha256 | text_char_count | image_object_count |
| --- | --- | --- | --- | --- |
| 1 | chunk_page_001_fallback | c3731eb73174c40f0c581d8281957c261a1ec55dfc6e2b75357d81f255771f15 | 112 | 0 |
| 2 | chunk_page_002_fallback | b39047609ead888f02c03a9c361dfbac38a0e72cbccf0f8d40f05c7a8f54c017 | 3680 | 0 |
| 3 | chunk_page_003_fallback | 5515558d2662a88508c7fbe08882277560e7bb444d7daeebe847d7853205d8f0 | 472 | 0 |
| 4 | chunk_page_004_fallback | fa88a1b2f60d1bfac02bccbd61aaee6b0bd3880d67c97c924f6ab7e21b539460 | 2682 | 0 |
| 5 | chunk_page_005_fallback | ba523fc6902c4f1ee4f64aca58c04fa563d54b4f406b867a9fd9b72e129d530d | 1401 | 0 |
| 6 | chunk_page_006_fallback | 76c7edee703e6c48e3a72a4c594b8b8c0e54115898ce3c72a441d51ab5e80143 | 249 | 0 |
| 7 | chunk_page_007_fallback | 31db390f3525659807cd33364f198051dfaed9cc73a00eb7888b696b0c02eff8 | 2324 | 0 |
| 8 | chunk_page_008_fallback | a7da6d5f00b25cb02d0a94451588c04b423937865b22f5e1977a95824ddf16e6 | 1428 | 0 |
| 9 | chunk_page_009_fallback | 7b7d82297db8206a3f9206acd8a61c5d07dd466a2855309c09fbff00b9871c4f | 868 | 0 |
| 10 | chunk_page_010_fallback | 9040c9d043f3ff6b90c6c5eb20b34ce408a219fddbaaeb5ac76b216809660b25 | 625 | 0 |
| 11 | chunk_page_011_fallback | 8694c4d9dadf3a0dc4caac38e3cda09031869f216dae8e2e69e6ae6394376030 | 276 | 0 |
| 12 | chunk_page_012_fallback | cfe9e18496faf56013edbe5cbcb5cb95c2eb1797fdc39464c0e66480eb42ae73 | 2263 | 0 |
| 13 | chunk_page_013_fallback | 15a44a5364d528bdaaaffac88b027d33cdd993a17cdb132ba1831fcb98d72729 | 3723 | 0 |
| 14 | chunk_page_014_fallback | f3275bd6c2985e330e70e71c1b3a16d05c2f000a87077ea7e1c26a51d715b406 | 2598 | 0 |
| 15 | chunk_page_015_fallback | 6bb37c9ddf2bf50994bec8f54145627dfb3d264baa5597a36697bbfdf14a3486 | 377 | 0 |
| 16 | chunk_page_016_fallback | 4968ea5c7bec292352618900c20cf6b1f04636661376b7d1f3eb4bd9c7969139 | 2643 | 0 |
| 17 | chunk_page_017_fallback | ccb8c334a9844e2dea33fcca7fa1c60db3064a8e6a8b2d526dd4b69499ec5de4 | 1606 | 0 |
| 18 | chunk_page_018_fallback | e5a2da25e85248f5c9615fc6f352ac343301c423841f6241cce338f0bb424e7a | 1965 | 0 |
| 19 | chunk_page_019_fallback | 3f4cc2ba06c9538b2e12aaedfcc38b6e5617353a714462a39e09d582a65b38e0 | 1134 | 0 |
| 20 | chunk_page_020_fallback | cc160f4b04c7c46bc1049c295edaa258c1ccab1d318ca6574a5a70791038f184 | 1494 | 0 |
| 21 | chunk_page_021_fallback | 65ec31e1ffafcacdeea3ecb0d7585c5334907612ba0854c8ec7d76c853bafd32 | 2176 | 0 |
| 22 | chunk_page_022_fallback | 3b62a4d5086c3b967c69fdf524f7a4eb3af75a396cd86a10c66a6d0228035a4b | 1409 | 0 |
| 23 | chunk_page_023_fallback | ac8b1bc22ce08f4b0a8fca01d4c22d26f4cd721c77e371ac967841baf613e6db | 2282 | 0 |
| 24 | chunk_page_024_fallback | 746667dbb2044060f2a0644bc7c51bd48bf79b356aa2cff981b84dddf8ef1423 | 2298 | 0 |
| 25 | chunk_page_025_fallback | e2e93559dcdd6f61bbdd9af02f121b829b586e42ee24c2c42b4550b8982a82db | 996 | 0 |
| 26 | chunk_page_026_fallback | 8760df90a2247673b02c610a760e29db40da0af29f93c56c0d94fb9d1531a8f9 | 1330 | 0 |
| 27 | chunk_page_027_fallback | a16dfda601d463dc077658c7f20ce4490bbb2ebc1bd4a6bd52fa8e6fdd7cf7ee | 2127 | 0 |
| 28 | chunk_page_028_fallback | 07ab1b31651e47fdba6c09072458147b79656080b5d0ee4a7300ea58675e188e | 2139 | 0 |
| 29 | chunk_page_029_fallback | fa5c43058b720e2b9ccb02dfa56231107ce389d1ffc80c53989dfd4863b53f8d | 2498 | 0 |
| 30 | chunk_page_030_fallback | 65e1279575fc5a6cf72b3bd13ddf781793f83887fdef3f85100ac7330a544610 | 1645 | 0 |
| 31 | chunk_page_031_fallback | dda4a652af881e99c0832b1701b8ac5dced17e50fc06f1fd8696454d8a8a0211 | 2631 | 0 |
| 32 | chunk_page_032_fallback | 42841a3d9a2a997599dc63f582c9d658be1b2a78d7df6e6a11840f4f336d20fa | 2330 | 0 |
| 33 | chunk_page_033_fallback | e770a26b726405619f36fb5e98fd205f6fd69e064e1c3bba9056bc07a1c564fa | 2190 | 0 |
| 34 | chunk_page_034_fallback | 2627a484f3db4c2253b1effbd9b78a0b86f221b343f3b973320a6cdb5e424abb | 2415 | 0 |
| 35 | chunk_page_035_fallback | f79a27b20727f56c7e3cb8f3cc9474781d6975c6ed6f9404780905a2f4314198 | 2492 | 0 |
| 36 | chunk_page_036_fallback | 44aac6876cfce74d1900838d0e9e086887f4a4ae5b8aa67986f0b93aa54dbe39 | 2177 | 0 |
| 37 | chunk_page_037_fallback | d19f90710fb8cab7b28dd08be47924d4f45dc8e76c654cb78aadad196c721fd9 | 3074 | 0 |
| 38 | chunk_page_038_fallback | 9020d3de490cee9caf25c0653125e1a15ef1297a1e603dd26959a20c23a205e1 | 2926 | 0 |
| 39 | chunk_page_039_fallback | 375c981eb8d66dfb8015214ca7208a4870ff1b4f483b07416ab8a81111923b0b | 1711 | 0 |
| 40 | chunk_page_040_fallback | f78a3e60a36439a2a01f6f59a76a4728bde9f77de24cef40dff3b90779ccbe61 | 2129 | 0 |
| 41 | chunk_page_041_fallback | c8e9b62b1e3e0808400ac8ac416aca2d621f49104fc67106b9c249ff6855b48d | 1643 | 0 |
| 42 | chunk_page_042_fallback | b808290b5065266ee5a74840c76b7f8ef36945a8ddefa7765ad2c9167a173d3d | 2734 | 0 |
| 43 | chunk_page_043_fallback | 9776c92857bca4409a35b34605a820c5cfcd0b531fa7ba9f83bef015bf12642b | 2253 | 0 |
| 44 | chunk_page_044_fallback | c1ffabac5d0b1e31fc4e6e12b2b2f4f9cdaab4a6cad5bbb291b29d0ea712c450 | 2680 | 0 |
| 45 | chunk_page_045_fallback | 1f4b0981aa842ec5053857692da2faafa15a77a10ef10445e84f9736e9ce0fe1 | 2808 | 0 |
| 46 | chunk_page_046_fallback | 55c07190a7b994ec5c58c5700e98d9d1f5ce83763b5a9004d7e06e44b2635bdd | 358 | 0 |
| 47 | chunk_page_047_fallback | c7abaf189d8ae7e3e722725aedf802e7df1ea525cdba05867791f0f2eee2d3e7 | 936 | 0 |
| 48 | chunk_page_048_fallback | 7a456a4011ed20cea3256418c1f56cd45e2cd2c9db66e51704945c236e2912ef | 1756 | 0 |
| 49 | chunk_page_049_fallback | 6e48c21cc6d72ef7381dd60a5ff0b74a13f8838d726172b435c4f3145a8e6e96 | 2245 | 0 |
| 50 | chunk_page_050_fallback | c48b0105446b1e05e9af238380f87c19868c9aa7efb9660e594fabfda9c59b34 | 1859 | 0 |
| 51 | chunk_page_051_fallback | 33af523c8d42fc2ce32bc42f0b507141489c27b9cf8af32c6cb4b39d0f4c9005 | 1937 | 0 |
| 52 | chunk_page_052_fallback | 75b05bd44ec8d32d9c0bac8de3feeb389a988525ea2bd9129ca03f6811f6557f | 2304 | 0 |
| 53 | chunk_page_053_fallback | c252b21466cb8aaa38089c9c07c54e4ac201ac38d6ecaccd2c06e4b1a772dfa3 | 2004 | 0 |
| 54 | chunk_page_054_fallback | 57d8f411c39e1c13d82421c8437c61e99a0a84fdf1040d7b4a401d8e811b31ea | 2166 | 0 |
| 55 | chunk_page_055_fallback | 5dcada05c26bd2f7cde548cd4b9841926f04e03f039cc6a61bed92368a9194e3 | 2552 | 0 |
| 56 | chunk_page_056_fallback | 09fdede3a7d217af80cd5d285b7b2ce6b0a3cc033383697ae2ff2a915e04ebf1 | 2253 | 0 |
| 57 | chunk_page_057_fallback | d2d49a2020ab898927aa5a7eb856f0aa8d4b52f12345bbf1242848f0625a9e35 | 2462 | 0 |
| 58 | chunk_page_058_fallback | 3256190d85f83273ed798589efb70edf189dc782098b42d49a276cea0b37fddc | 1713 | 0 |
| 59 | chunk_page_059_fallback | 8d2f44689e34e989444466f18dfe0c2d6777b63300da809a9dc45461e7a84c72 | 390 | 0 |
| 60 | chunk_page_060_fallback | 43846cb12db56185fb843fc431ce432246bfdf07c07c55809f16a3acd51a2050 | 534 | 0 |
| 61 | chunk_page_061_fallback | 0f188aae63755eecb8c335d32cafcb9e44208796aa405cac8c94bd84df5a51e8 | 2151 | 0 |
| 62 | chunk_page_062_fallback | b8e8cf34a4578db7ba549d4a98bc199b62a7b9bf0bd33decf0d9c600035edd74 | 2606 | 0 |
| 63 | chunk_page_063_fallback | e1f91094c225a4b29a06f92d51bdc1c75324a9d90473f821f0fdd811db15a700 | 1729 | 0 |
| 64 | chunk_page_064_fallback | 8a9eb2c36bdec2c2173c3effe51ad6b5226f6990bcc96d3285333373d2397448 | 1756 | 0 |
| 65 | chunk_page_065_fallback | 4c273e4bc14d86e6709a56b4d5cec7d88ff90bdb376224019fd5e0c4158cfafb | 2218 | 0 |
| 66 | chunk_page_066_fallback | 95f821afa9f88b81db6886cffeff99ae8e2349c8a44236a571523cdd74b7b5bf | 1893 | 0 |
| 67 | chunk_page_067_fallback | 95bd6e8cd089e9c302f998279a602a5ce8613035c71eef159b3ebf1da8422407 | 2696 | 0 |
| 68 | chunk_page_068_fallback | 02449238475b3fa6df0624b85694a795d40044c8ce1c4e7bfe497897b2168970 | 1311 | 0 |
| 69 | chunk_page_069_fallback | 722f578e308c51e659fca3996c93444ce640fa9ba66af750a6cb3f4dd6a40255 | 1347 | 0 |
| 70 | chunk_page_070_fallback | 9fb8dba0aa9f2df8fa203af636c03d548f5670d2a2ce93f2b7e8b687f23850a0 | 1430 | 0 |
| 71 | chunk_page_071_fallback | af6b121746eeab11c0c143ef75b35b37f5b0ede67f2c1aa8cfcd596c462f2b89 | 1244 | 0 |
| 72 | chunk_page_072_fallback | e233157d03bd0a9057c926771442b5e885af548ea4a0561c24e5d89459f141a0 | 1230 | 0 |
| 73 | chunk_page_073_fallback | d01f97f9a1a1080e9b7941dee599736f6981716cc2231421f72056ac786b32c4 | 1705 | 0 |
| 74 | chunk_page_074_fallback | a318ee01f48be074dd6eae2bb3c3357ef4059a4ba2c7aa8a93fd4f9042b2ac7e | 1515 | 0 |
| 75 | chunk_page_075_fallback | 93c6bb03802dc0af31a242bfa6f397c870cc63898bf8684d034261987cb15c94 | 1726 | 0 |
| 76 | chunk_page_076_fallback | 59b01c8188aaedc5450819b6a403e447313bffeb8ab3008d154738e9872f7ad9 | 512 | 0 |
| 77 | chunk_page_077_fallback | 737afa97b9f79125034894d588f504a7cbcd4cc5b9ed30a45da81b7a926a9321 | 1655 | 0 |
| 78 | chunk_page_078_fallback | d5e7d1b6325553fae3ed2f782f3b577aa6c9ec13d6cdc4f2ec1e1ac60a5bf98b | 1557 | 0 |
| 79 | chunk_page_079_fallback | 575798bc1881ff8d181b61b07bd507ac244023b931d38af9a37863bd03237e68 | 656 | 0 |
| 80 | chunk_page_080_fallback | 7d3937f280fde62242a7b02b119151e54cd9bf4011251c2d661b7179b5b4dcc3 | 2492 | 0 |
| 81 | chunk_page_081_fallback | 5653bc33e5e5ad8bb5bf180c3c35e97ad16507f47afdb9eedd1c5d30c6eb41f9 | 1044 | 0 |
| 82 | chunk_page_082_fallback | cde03c6c36e85684943672145fbdb2e64c435d7e1d664c9b5107f6ea0009ea86 | 1214 | 0 |
| 83 | chunk_page_083_fallback | 8f028ae1e72a79337fd8ec32b83e9844deb2f38ab594fc1d743be46cfa2bd285 | 2273 | 0 |
| 84 | chunk_page_084_fallback | d49fdc1673802b4c4e5c05112fc988ca0a090f34b4998fe20393159d31a2069a | 316 | 0 |
| 85 | chunk_page_085_fallback | aeffdfaeaeb0ef73ce5ee476d0bd4c660519277b2364017bb30fedb433433ce5 | 2085 | 0 |
| 86 | chunk_page_086_fallback | 08b3bb551794b1b5109db5fe3d07ecabdf414300eaf96be0e318b4cde98b5f94 | 709 | 0 |
| 87 | chunk_page_087_fallback | 77fdaabaa44b1f5049f4d5a5a84925e2a30c77058bfa64909f7a71c1a1c4ca46 | 938 | 0 |
| 88 | chunk_page_088_fallback | d4f548872dd5450f14b5ea183ae63ab7a861a4eed11f627017eca088c6c73a5a | 2011 | 0 |
| 89 | chunk_page_089_fallback | 72ef61d7d0a0a940bcf5cd12923ec526c25695d87b55046b3d21ac8146dc8c2b | 1845 | 0 |
| 90 | chunk_page_090_fallback | ae53d99ecfd0316981beea198f6ef4dee86d11bd9206b8c4d1984e1170b392a2 | 1733 | 0 |
| 91 | chunk_page_091_fallback | 27e9c81e0d162c867ba86197b47265d225341356c13220976a8ef9e7a45afa39 | 2084 | 0 |
| 92 | chunk_page_092_fallback | cb9c2ffff8f16f88feb2ecf64aa7fdd5a28d8ac6c3543ae12afd8184f4acf325 | 706 | 0 |
| 93 | chunk_page_093_fallback | f4ca75ffa419378c91a2d2a7ed5f8c62e9578e07e250896c9fff6ce001ba04fd | 1543 | 0 |
| 94 | chunk_page_094_fallback | e5ef322bca0e379ddb0f55c9a801f493bf580a67002766224db2399c9fb49c7c | 278 | 0 |
| 95 | chunk_page_095_fallback | c41ff2ca1b879c2b8425ce19108eda8c4a4ec8ea62a16dc7767e38f5b5b6d8c3 | 1090 | 0 |
| 96 | chunk_page_096_fallback | e6ee060c348e7802cd787fd65392c0cc72c7ee85d17c58583ba7ef7c5315ae53 | 1090 | 0 |
| 97 | chunk_page_097_fallback | e8ff1f5775676f0ebe96e08003062f3e3d5a3efeeb120652d588046380aaa7c0 | 636 | 0 |
| 98 | chunk_page_098_fallback | 5b70ec985c04a5b72209ea3192e43133e9de5fcce8f53adbf52a286a5fe9f7aa | 1143 | 0 |
| 99 | chunk_page_099_fallback | 6eb122ea2183a95d81ae54269900b725ca2cbdb0e1728d4434bf3c8b7d841729 | 2001 | 0 |
| 100 | chunk_page_100_fallback | 43f085f2dea554af123facc62f223950a69fd4e2f467c1374957803778c8feb8 | 1290 | 0 |
| 101 | chunk_page_101_fallback | 8dc60fe3ae8763b42c0c0562012b962598c741cb9c6da37143fde556476e8820 | 799 | 0 |
| 102 | chunk_page_102_fallback | 0abbbf472e8376757f95e32a205b65f3754fd18db8a07a46118ca90623105374 | 1476 | 0 |
| 103 | chunk_page_103_fallback | c30499ef41880d4da81320c82cb2822f57a280a3a22263e9e3158d59662e8e20 | 1630 | 0 |
| 104 | chunk_page_104_fallback | d41863a4347741abee8b0d394083824ba26ed5c3979e869bac3eb748b1e4a899 | 733 | 0 |
| 105 | chunk_page_105_fallback | b733affbc7e5ed2b52f58f3e15822975fa9ca99b897977eade70025810bd1ee6 | 1523 | 0 |
| 106 | chunk_page_106_fallback | 4e24692491ea017598a25add5dd1322aacb3f9d961fecc1ccf33f9ee21b5fe26 | 1839 | 0 |
| 107 | chunk_page_107_fallback | 08a61d2f0dadacfd4e547433e2d7885843499ad08f2d15a74976a3d791f5e50b | 584 | 0 |
| 108 | chunk_page_108_fallback | 5a095693a59c5af31d26ac58e73fcb1d5f4dc7f90d0e30b097aa461f658cb0c0 | 1572 | 0 |
| 109 | chunk_page_109_fallback | 81c973543f7787c4c9e05c3add80bddc05a4fc80dc2b46953ba1ed6e6705a632 | 1602 | 0 |
| 110 | chunk_page_110_fallback | f085dab3801ee2d6fa28230a5035273296e92dd7598d3fc45e61c3abe6f2f735 | 859 | 0 |
| 111 | chunk_page_111_fallback | 1f08b0760737025fd9aff236f77a55bac4f974023acfafcdbd0d2abdc9b80c6c | 1846 | 0 |
| 112 | chunk_page_112_fallback | 5e5c1094131560eef8113cd98b159884839aad4c8b5d72302226ee2fb79b772b | 878 | 0 |
| 113 | chunk_page_113_fallback | 5147892c19a57ec492ca2db97cb4ff54de418d93566bb61052f9eb51600fa8fd | 1866 | 0 |
| 114 | chunk_page_114_fallback | 0af020173bea50ac48116b770a0022dd42ec3ffad3e2138309e6919b985ac32b | 1657 | 0 |
| 115 | chunk_page_115_fallback | f59be0f6137f595456f603fa4ee8ea230eb7c352ea79f42f5dba5f5970fda0cc | 729 | 0 |
| 116 | chunk_page_116_fallback | 50270837b24bcfb7f0749800fb902dee17789ea9de80e479add755aef546d6bc | 1846 | 0 |
| 117 | chunk_page_117_fallback | ed20bbaa255c47ae6384eb2938243c5c63670d0ea35b348aa67ab4b006a3a648 | 425 | 0 |
| 118 | chunk_page_118_fallback | 8b96fbeaa304a96d86d5c96053bfa037306894a04b79baced92ed7f6daaa994f | 526 | 0 |
| 119 | chunk_page_119_fallback | 67f0e41641aff30958ae0aef1d3babcf14adb1d5ef488da7b510850b001843e6 | 1626 | 0 |
| 120 | chunk_page_120_fallback | 72906d69530fe6b3d65c6efb8bc9d32f5d585ef18e305cc1f101f6d64267f597 | 1911 | 0 |
| 121 | chunk_page_121_fallback | 60aa218dd28be5416607e27aa25e16c3c5e4150f7d71f0519e2fc5ee40a3618a | 586 | 0 |
| 122 | chunk_page_122_fallback | 020eefa4ca7daee15b4785de4d924e86761702d05e4f60ecd122cb79e89a8d3d | 1853 | 0 |
| 123 | chunk_page_123_fallback | 1e071a6ce18cd52a5622eebdca487125750ff98f55b59dcb50d97e84eea020eb | 1267 | 0 |
| 124 | chunk_page_124_fallback | 749e4d6e100656dd204c2d7b59b42d78b0c2bca522f86ce6089e881cfa6e54cf | 1027 | 0 |
| 125 | chunk_page_125_fallback | 852e1849f268c9e7c07234142237a2bd27ddb2dbcbfe40f4e20e144070008ee9 | 1150 | 0 |
| 126 | chunk_page_126_fallback | d9659af243f41c372210ef4bf7c8391d44118614128b317a42357b0dd8e9e8fe | 1633 | 0 |
| 127 | chunk_page_127_fallback | 51babd315e3423c06db0946e23b49cb7e0c49d29db179f6737ed6660c41c850d | 832 | 0 |
| 128 | chunk_page_128_fallback | 1a135a969788b4078cab2e1a321f717cd8e941cc5dabf6ee0f4814d5d7e3b234 | 2350 | 0 |
| 129 | chunk_page_129_fallback | 707b6335b1ccae5b76ab906aa3fe7458dc1475288bf394d17610398bd6a19e0f | 1384 | 0 |
| 130 | chunk_page_130_fallback | 3541a452584a58b12d062a94e030b450a2ac13b8f39f9e6c16779a8138678c39 | 795 | 0 |
| 131 | chunk_page_131_fallback | 6a6462d1e1c7a34b22c97a72153c7ff828f652cc9f83f15d6db8d87f5c0c3eb1 | 1778 | 0 |
| 132 | chunk_page_132_fallback | 42f14db247dd297500e281dafa85da64854f05881538c339ec2667e8a2e830ae | 431 | 0 |
| 133 | chunk_page_133_fallback | 7214f92ba4696c96815e4edb9d095b53da289119ffb98dd25e61c761385051ad | 1866 | 0 |
| 134 | chunk_page_134_fallback | 50f75226218736279c3947b808e6cc35d9e77e13a1529cbff8434ab2258d7686 | 935 | 0 |
| 135 | chunk_page_135_fallback | 208870490c6017ed083eb0c6370a64366fbac58125b3ed237d0ff49c7c7d171d | 1816 | 0 |
| 136 | chunk_page_136_fallback | 1b877a24efe47e8e85a9203d5da8f853601997d123459f1881d7a5820dbb747c | 350 | 0 |
| 137 | chunk_page_137_fallback | a2a11860450166a4de4777e8589ef44091bd0f2cbc42323474f9b34babcc4af2 | 2407 | 0 |
| 138 | chunk_page_138_fallback | 65aba79f1def124eb16d7ce432c7f74060c70108ec78c4a2a454beab2d44f2f4 | 1327 | 0 |
| 139 | chunk_page_139_fallback | 09a3bf010bd7929a6fccd8b13b944957eab9073260fec2645c9988a5973e5f83 | 2085 | 0 |
| 140 | chunk_page_140_fallback | dc8cca612adaff709abfbdc4c5ad11a9611a17b25e7c44ac2ac7be30e69f84bb | 1252 | 0 |
| 141 | chunk_page_141_fallback | 204eadc8f04cd1cfab78a02d82b612992631dbc33b1d774e7dade02df12bff19 | 1670 | 0 |
| 142 | chunk_page_142_fallback | 07f078dae2225aa516077547af8eb6a1f892bfa5a3ae3fc474f67cec50ccb1c2 | 556 | 0 |
| 143 | chunk_page_143_fallback | bb9b57014fa68be7919ec377ad4c5f87ed630f5bc388759ed496ef8a2ce9a901 | 1222 | 0 |
| 144 | chunk_page_144_fallback | 68fded96ff0bf0d823356215be201b9837cfcf3c1a4e03aef29668577857412d | 1702 | 0 |
| 145 | chunk_page_145_fallback | e1aacaae60c465910f3f2384874963c1461345e7a18de93c9d53e38ce817f44c | 802 | 0 |
| 146 | chunk_page_146_fallback | eff52d0b432c152282d342da5c9f70394d786ecacf2630ac6e05468f441c1088 | 1943 | 0 |
| 147 | chunk_page_147_fallback | 0e7ad3fcdbd5b40172ff9db96bac13f4ac35d606efcd21d5ee8748bcc9b986f6 | 850 | 0 |
| 148 | chunk_page_148_fallback | 2fbe23b559d7d01ba73f2594105f21ca79b7eee48e11122f361fc7558009690e | 2020 | 0 |
| 149 | chunk_page_149_fallback | 4a2666bda4ae3c2e2c2fa4c7f465ae31c9c87105ef71ad571ca55d4094231ae7 | 1007 | 0 |
| 150 | chunk_page_150_fallback | f164bd607f342a4f1f76bbab59370e449d74e5d7c4e637f22134f8568fad391b | 2300 | 0 |
| 151 | chunk_page_151_fallback | 48ee1ce203e9e68ae2b848bd6ba70033693e510784a2556e653d74f44b6189fa | 1550 | 0 |
| 152 | chunk_page_152_fallback | cec4c4d687d51f06599121b6fa9ede91e64947e94c6a0cc877096d0d9576f9ed | 1606 | 0 |
| 153 | chunk_page_153_fallback | 771a40ce804fcd3867d7215e4b32e8b5e3c707370ac6a954f6d35a72e98178f1 | 1767 | 0 |
| 154 | chunk_page_154_fallback | 734241311ac62b7af8b863de506148460b05a8142c90168df9f798eb61320d31 | 690 | 0 |
| 155 | chunk_page_155_fallback | 92cc79505130bdd28c8e9cf60f7f13b13f315ee3b9bed0bca20a27ee7a984a6d | 1874 | 0 |
| 156 | chunk_page_156_fallback | 6f54879f9cd6546d9ea12bc467197ae65ec9114d50c51ac474ed833461496382 | 605 | 0 |
| 157 | chunk_page_157_fallback | 92630b53cf477866b53533a4277313050ca9a1af032bd54f0c5328e3f8c54436 | 1499 | 0 |
| 158 | chunk_page_158_fallback | bcaa9ef7383690a0ee3c93b3e315069e4c550496b5d9d8bd37fdfdff2de732c3 | 1884 | 0 |
| 159 | chunk_page_159_fallback | 23834721cccfb5de1b971ad646fa67c06ce4b30497a97c5d3099c1c30ad7d14b | 603 | 0 |
| 160 | chunk_page_160_fallback | 440706a24f21f3a30d0155ba0b18908e49799cfe05e3c715dfa2aa47ed3a7f24 | 1915 | 0 |
| 161 | chunk_page_161_fallback | 1979cc337454a2c62706b6f3feebe8b400a79106d15ae5a752d15f354d9a4135 | 671 | 0 |
| 162 | chunk_page_162_fallback | 412cfd6ff807f5eb00b5155f21a3c26faae4cf1c72da58366643adebd80266c5 | 1092 | 0 |
| 163 | chunk_page_163_fallback | b4272e0c501510a63f5b589130be43ae0e9761ddbd82fb9200b74c59960b044a | 1533 | 0 |
| 164 | chunk_page_164_fallback | d0538b1d0a5ff818d71622775d24eb43f1e97347a1245925e0606391e5f0c2ce | 414 | 0 |
| 165 | chunk_page_165_fallback | 87d4f38b644e1c0ea9df2e615feea3b7bd8b9b9c8375e0666849f6814c0e233b | 1730 | 0 |
| 166 | chunk_page_166_fallback | 4c8990e1ff9c04396b80047b6c0d417563f2d1972b6857d423fdb2f5209baa48 | 347 | 0 |
| 167 | chunk_page_167_fallback | 37d9b6099da0872a489f9b3ded7fbef30ed62072cc1cfd93fc98185bf52a17fc | 1898 | 0 |
| 168 | chunk_page_168_fallback | 4b1d286a781b542462453b618626041719c49c7d3970b678c0b2d36f94a7552b | 429 | 0 |
| 169 | chunk_page_169_fallback | 6ebb4ec81bfff170f888e6992a6c3608867677b76cd75b5b1cd6eff063ebb378 | 729 | 0 |
| 170 | chunk_page_170_fallback | 9f4eb06cce0013b8c413b922444649318d36a3396acbdf53de08cae0fe677089 | 1173 | 0 |
| 171 | chunk_page_171_fallback | 1218a2fe4e509dd1adfd4252801a57b09fa7730003c37d94771b503ce125429a | 1206 | 0 |
| 172 | chunk_page_172_fallback | c88abd6deaef63b8fad1e2d2d3396dffd72a0e1d921ff59f12cf037a741dadda | 1466 | 0 |
| 173 | chunk_page_173_fallback | 0bba02b4d8127beac91d6077b7376025c053551f1554f7c23ced9ab9d7d902ed | 742 | 0 |
| 174 | chunk_page_174_fallback | a9143e6176fa5b949d3034e5dbfd1d93334bc151d3fa9a835beaa0d5036f8818 | 1552 | 0 |
| 175 | chunk_page_175_fallback | 395f86b78c51032fde9112fdf18ac91e86ee42f8135e53c92c86f671d5ab65e2 | 1251 | 0 |
| 176 | chunk_page_176_fallback | af25f65ba59b9c9d1ec69a7e3c727966d43e722fb98d7a3697d1c4e16da83cc3 | 1080 | 0 |
| 177 | chunk_page_177_fallback | 6b8af3e06369c67c66675202ec14790e2f5afcede87d7b0235d9b71fd93254cf | 2212 | 0 |
| 178 | chunk_page_178_fallback | 9f6faad1ef1cdb11438c959972366848c9fa55d940e13813ba82f556f447316c | 1920 | 0 |
| 179 | chunk_page_179_fallback | 46fb2ebfa3db1c10a4c8103ed10bc59de3aaa2e5e835d37d89fb33bafd9afe1a | 1371 | 0 |
| 180 | chunk_page_180_fallback | 87c4ebf5675c66cc83a28e898d5258c4b7bf175a7b8a16cdf26e1468aafc534f | 891 | 0 |
| 181 | chunk_page_181_fallback | c3a5ce21b06223031f17e666c2b9193c67c059ad00c18a9544716a4fd6103afc | 2269 | 0 |
| 182 | chunk_page_182_fallback | 269cf3cd04aa95f6dc4849a6cc53d6047b9bab455a056dcb37e517c826e9347c | 1897 | 0 |
| 183 | chunk_page_183_fallback | a35ea4500931c037bcc7e9183b9210a3012db0c1f829f0c77699c0c3ecacc0ef | 665 | 0 |
| 184 | chunk_page_184_fallback | cca3d0177e390356774a1471109d1b85ab69b76dae037b4e0d6f7335beb722f8 | 680 | 0 |
| 185 | chunk_page_185_fallback | 8c607c1a895beed86e61963ca2d3b929c0e40ad453b7ec8acc0e2adacd2230d5 | 1222 | 0 |
| 186 | chunk_page_186_fallback | d3c0db17655cfcc815777fa8050971e6d2a240ad23ba7b9a22caaeee20864e29 | 1326 | 0 |
| 187 | chunk_page_187_fallback | 8ca8a8a269760172eba8195d9128e09c4f627d1a140d6d4be94fbfb99046e6a2 | 1799 | 0 |
| 188 | chunk_page_188_fallback | 4ea4f30c859a95135e50960714aecc7e7bd0c23ce957f48b6970527e781b5269 | 1385 | 0 |
| 189 | chunk_page_189_fallback | 61a917fcb64b39c954e679b5b98b3fdbe3a61d5fa0d16d94d080e57aa53d31cc | 642 | 0 |
| 190 | chunk_page_190_fallback | bf5aa1a5aa5ab6e624a30be5e54f36bb8e34c525e2437f289b1c5ca8bc78550d | 1092 | 0 |
| 191 | chunk_page_191_fallback | cc5551060594b60476712081e5d048fe076ca70dae535d1fa8fa67496f824995 | 1250 | 0 |
| 192 | chunk_page_192_fallback | aa9296447a9dc26802ea0e9401d95364baec79c9ee8bd41a02d4d9fd6e3d0982 | 1633 | 0 |
| 193 | chunk_page_193_fallback | 84f60daaf7d077edf4d936f7deba7e5f5128146e9c56fc64e4f770c46a0fdc64 | 1022 | 0 |
| 194 | chunk_page_194_fallback | ab344837dffde16aea501cbbc2479ac242409e670254541745c889dba5ba4bb1 | 981 | 0 |
| 195 | chunk_page_195_fallback | 148ef725298aecc5c545d2579fe59ccf9173fdd8cc5152086d6321c3dec43b58 | 548 | 0 |
| 196 | chunk_page_196_fallback | d061c288d031b51dbb8f33010a058f29c9f69fff824b4e867dbc27c48cf58c5f | 735 | 0 |
| 197 | chunk_page_197_fallback | e1113a88544e2e687c5187d44cf06cb1a33b2be4ffa510264c0b535db3c03968 | 831 | 0 |
| 198 | chunk_page_198_fallback | 5efaca1f1d07ba2725491e510ee280cb25a9b5c457ae4c1de202aee6e7559b64 | 726 | 0 |
| 199 | chunk_page_199_fallback | a50c5bc3cf0fc52d61c7f9aecca4138cb458272aeb5bd10857ec2a701305b5b8 | 1169 | 0 |
| 200 | chunk_page_200_fallback | 2b67408ee7a10091758dba2c6f62aec5fd7e056cad9e2adf95aa78f44e19b5e0 | 795 | 0 |
| 201 | chunk_page_201_fallback | 61ea59925ace9af6bfe8fd9f0334c1939df714ca6894e48d710ece0eb433175e | 846 | 0 |
| 202 | chunk_page_202_fallback | bc370203656f47aae6b33730f084b1e3299ed3e5b6d709ee1a4b7596ac60840f | 782 | 0 |
| 203 | chunk_page_203_fallback | 2204e9d5306e7fd5a31b662e2598644a0f2255bbdf1b13722fcfe5bfeda1119f | 625 | 0 |
| 204 | chunk_page_204_fallback | 482985fcbb207b981047bd56ad19deae69ac96d6efccde92a33923dadf907e40 | 619 | 0 |
| 205 | chunk_page_205_fallback | 383ec9d52ffe67f0eddaf615cd72e7a6b154d6955968989ba4965877a6659ea1 | 650 | 0 |
| 206 | chunk_page_206_fallback | 775dc96124d17c384e5750972943aea2c0718cae123903b5002543bdefad3bf1 | 1276 | 0 |
| 207 | chunk_page_207_fallback | c4f2584debeeb484a1f0745fe49196fba81d3dffde16ba5c2a01279ec99ec254 | 827 | 0 |
| 208 | chunk_page_208_fallback | 3736bc028a7d8fd568b7587facddfb25398ddd0a5743a9094812950abc0044c8 | 819 | 0 |
| 209 | chunk_page_209_fallback | b28f9bf25d06b1d12d9be9cf87dc4d6f4823f168d5fdc5bc1d5989fb58aeb5ef | 638 | 0 |
| 210 | chunk_page_210_fallback | 8b56bf98523f5db152e710b48a2c4cf9d0ed48f52552fd72fed50959503cc2a7 | 1387 | 0 |
| 211 | chunk_page_211_fallback | ded93a55df69d8f8d1e9c1ae44b1f5af7fcbb1eec6d698b1f1867fe2f67dfdcc | 920 | 0 |
| 212 | chunk_page_212_fallback | 7ea00faa6e174bc3857971241d50e410bf02799a9d5f9f3c50c13b3b62bfa997 | 666 | 0 |
| 213 | chunk_page_213_fallback | be666789ac7a726be854d1413e7d50c379f27885b0ac5c5be446a6d142510c39 | 1278 | 0 |
| 214 | chunk_page_214_fallback | 26dfb77b3def5c8413f1a67e1722563ab59b3d29c043edec32d09005c9349940 | 852 | 0 |
| 215 | chunk_page_215_fallback | dc73993a3907b155d94dd10f490e2bc76df74819c81897aeeb6dab2c4b6b9e65 | 868 | 0 |
| 216 | chunk_page_216_fallback | eff3bea6e9b6a6fe5d4bc6506880c0cba16b6829752db1c8e359050e1bf367f1 | 862 | 0 |
| 217 | chunk_page_217_fallback | 8e6d3addc246df2eaf976b0f4ea20c0d627e64d9dbb30058cae49e60d201dcae | 1063 | 0 |
| 218 | chunk_page_218_fallback | 9032e64c19dd098a52d2b8b856d0276573b3aa81ef70384e36c03afef7d057e2 | 899 | 0 |
| 219 | chunk_page_219_fallback | 184d230471f8e79b138d3b2a1a816640e8753809667a9d4f4bbbbb4aab4b9700 | 1035 | 0 |
| 220 | chunk_page_220_fallback | 74f9b6096fca86c42884007a65549332dfb3215395745145bb8c9edfc2e8c7ec | 1231 | 0 |
| 221 | chunk_page_221_fallback | ab6644d0e131357f1e387efb3459772d15ba206e8c3f07640f658bb5294f16c2 | 1016 | 0 |
| 222 | chunk_page_222_fallback | 4b59f3b8ca1ffcfbda37d2cd2d750a604ef95b7e9aec122c22163824ea271399 | 952 | 0 |
| 223 | chunk_page_223_fallback | c8694dfe2cc78120780ffb4385875ef29177324dc09601162a0f6b5ca0a4301a | 916 | 0 |
| 224 | chunk_page_224_fallback | 5ef0ae7c4a4c8684848560f0c2bf7e01e78d3699a0e6635efc472d4f5c1ba20a | 1290 | 0 |
| 225 | chunk_page_225_fallback | 55e8b8b530a604df406976ed43762344ba5f3ca46a4777b44ad56c13f1e74d29 | 1262 | 0 |
| 226 | chunk_page_226_fallback | f552a5fa4f6b1bc79331c960804f0fc6f014a6570b3c5d7e65c612411f97e1b6 | 351 | 0 |
| 227 | chunk_page_227_fallback | c1fab69a85f1814fd1063a8c5b371e9c1a8deb6af46edb198581879f7faf12d9 | 582 | 0 |
| 228 | chunk_page_228_fallback | 6d87f16e980409088ba4115108b9a49fe8cc2b49b01eea4e63c5354e249af1c6 | 529 | 0 |
| 229 | chunk_page_229_fallback | adbd5ce2232da415a93465ef7d863d4e57b2030c4d083e75393f147e5c836fa7 | 711 | 0 |
| 230 | chunk_page_230_fallback | bcd0bc9a2e1f443d43cb00da8a46d47517c9840f917b02a9d6cf45bf3608fb5a | 937 | 0 |
| 231 | chunk_page_231_fallback | 8210d38d3540790caac7dad8f37e337f9e201877f7cd9cdaa8aaaaf24a6ca55b | 567 | 0 |
| 232 | chunk_page_232_fallback | b3c5a5cbebb84a47deccbbd616c60168e9e42c0e73f2c319ef886a37e0f32d83 | 578 | 0 |
| 233 | chunk_page_233_fallback | 851a21bf5a8732c8e6ef5e7f118d609852a822effc3041614e1593a1485fb275 | 1638 | 0 |
| 234 | chunk_page_234_fallback | 5b029b83323c76f4a6995d3e0c3e3551d1b4fa13d99c64bd06c76ac0978da9ac | 2036 | 0 |
| 235 | chunk_page_235_fallback | e08c871a05608e85835a66bee7bde4234db169e9c0eb28be3c34e70b417da5d2 | 2023 | 0 |
| 236 | chunk_page_236_fallback | 1a159281e0b2f43f575d8aaadded9e1c1f741e9c2576814c5deb7c0cd43024f2 | 1194 | 0 |
| 237 | chunk_page_237_fallback | 3e202c3ee6242f020266bb8d6cf2ba3fb922da69cf2e363fc5a45e00d74da428 | 694 | 0 |
| 238 | chunk_page_238_fallback | a7a4ec168cf037cc5be18dbf871b10685d874258e4a2d4f6f3b0bb76d3ad4664 | 1673 | 0 |
| 239 | chunk_page_239_fallback | ca3a7f86b9f5cbb5197263ca8c7ee78c77fcacfa02bf202b0ce931d96ae6d700 | 2418 | 0 |
| 240 | chunk_page_240_fallback | dda4b66a18bf880cac4451f0607e345409f4dd9691e823fec154f18b37bf5ae9 | 2931 | 0 |
| 241 | chunk_page_241_fallback | ca7dc1b7d5fd2eabceae0c78ef6fd969668354a64d2056bb25affcf891ffab0c | 1032 | 0 |
| 242 | chunk_page_242_fallback | 14df580b8ad050eb760168e9e9a0b6c44b8eed3df66de7b7b3622d8fe5fb4e1e | 2575 | 0 |
| 243 | chunk_page_243_fallback | f51437d8deed2ed48ee6ecf9c9c971291e039c391187175138bca36aa33f24f7 | 1880 | 0 |
| 244 | chunk_page_244_fallback | d24cc6abbc6f375ee4de6578ed080bd03a2af62c6a2827f8cf5638a1e0b6e74a | 1457 | 0 |
| 245 | chunk_page_245_fallback | cb1e089bd9032a8467d17e6f0232af94ea4ab98434e64a98862a165e73652886 | 1172 | 0 |
| 246 | chunk_page_246_fallback | f357ab8c10de4af13a41cf53f73b05c7ac88de92a6977b8c408648a296652d3b | 1733 | 0 |
| 247 | chunk_page_247_fallback | 3ccfbc9c875d48458b54278cb78f171890eedad59664e9ba44b2ec7fbf306354 | 1402 | 0 |
| 248 | chunk_page_248_fallback | eabf3559348fc7847d8d47c9b82b4bc3a251d2b66cad714ca42d467e8f87985a | 1540 | 0 |
| 249 | chunk_page_249_fallback | 81dfc366b3eb0d4be20ee5e19068af24cea33b78ccab69d33204c0cea8a10782 | 1485 | 0 |
| 250 | chunk_page_250_fallback | 61660618bbdab10c7d2c0793fc708a0230af8ab30a2243e4cd538d1233e2704a | 1200 | 0 |
| 251 | chunk_page_251_fallback | 24d25fd2749147ed89a23c08c2b7ba30735fa02b744b45051f06df1cd963f34b | 1871 | 0 |
| 252 | chunk_page_252_fallback | b4a012b07cbbc7bffc8d2a9c93d2605814e923d0abb0d5ec1800a32d7551e95a | 1813 | 0 |
| 253 | chunk_page_253_fallback | ff1f00ad2a1782ef79f24f26f8487c0f2bd2ffe0b0eb3611c47d9d17bf6d95af | 1871 | 0 |
| 254 | chunk_page_254_fallback | a476c0938c8724f5ff791b65335492f5c4e8cf55f0d24b22768f7a8a1b5d9db3 | 975 | 0 |
| 255 | chunk_page_255_fallback | 6c4ed6402b27585e03b92fe8e2f5267e2c5aace48dd3faf1f85b8c06494a8feb | 1700 | 0 |
| 256 | chunk_page_256_fallback | 460ec6511e6bf4c63abd1034687a1d16e86da7a03c3ecbde5fce70da296b2153 | 2518 | 0 |
| 257 | chunk_page_257_fallback | 39cdd2b71e9863f5fc62eaa54cb1078e0534666112fc634b2cd3192f89c56edb | 2601 | 0 |
| 258 | chunk_page_258_fallback | 964272d1af83d9ef92f9806fc72d6720a4d9ab38aeff0abe7139d82b2e4febb2 | 2020 | 0 |
| 259 | chunk_page_259_fallback | 0e0c707be73ff4bbbb3139df73a8e07f1cfe24497047c68e131f6ea2779248e0 | 1800 | 0 |
| 260 | chunk_page_260_fallback | 479bc03200e4382e845574abb8e8b9f25f45a290e589b9bc5fd75a6289fa1de2 | 1473 | 0 |
| 261 | chunk_page_261_fallback | a5bf6e296a564bdf3804ecf10c55d74a8a6fa3fef00f5ab5da1d3bb07dffdb11 | 1479 | 0 |
| 262 | chunk_page_262_fallback | 33348f29e7e90464ee819c4dc95ba10b6ecb2fd89ba868b7bf39c613e23dc99d | 2031 | 0 |
| 263 | chunk_page_263_fallback | 93cd13f3c3cc78b79596f8f22821e6fefc26cf3fdfc2b83d4ee498c692ad6c12 | 2271 | 0 |
| 264 | chunk_page_264_fallback | 94ecb890db03ade471e8f63b1830b3a87a510214cb42e42da92c86c246c07fa6 | 1541 | 0 |
| 265 | chunk_page_265_fallback | cb3d99a6b5e3ac4fb0eb6335358bdbf275a3ea0f69b984e1629689ed4355cd65 | 1817 | 0 |
| 266 | chunk_page_266_fallback | 134811bcd64c2ee3067b01923ef208a099b714f6f6004e9910b406391fd0170a | 1793 | 0 |
| 267 | chunk_page_267_fallback | f2fadfd2bb56dea6510fb8b799988c541363ee6681b70173577cdddcfa6d4a2c | 941 | 0 |
| 268 | chunk_page_268_fallback | 1a4f300f3971b30e9e6c575a3e0c5da6e4674a3aa92e1874e9f0ec6f014efbc3 | 1812 | 0 |
| 269 | chunk_page_269_fallback | e30105dc5ef515bdeecb904cdcee5283e3c84de4d8a8c5aa4fdd790d1410f0ed | 1656 | 0 |
| 270 | chunk_page_270_fallback | 592001f103470ce6aaca39f0beb1b4710442ff65a33c4c8b2811fd775f0354e6 | 1438 | 0 |
| 271 | chunk_page_271_fallback | 64b9a6787183ce01fe436ade94f98eb09edbeaaf5642d177d6d9d6b77daa2601 | 1505 | 0 |
| 272 | chunk_page_272_fallback | 6859b8f28db36b2427355516be8b0ad121de709ec2667884c61c849995f7b8f3 | 1586 | 0 |
| 273 | chunk_page_273_fallback | 59ade61f723828b41aa0ac8e123205013e1946815fca5734dc079eaa8dbaa0a0 | 1718 | 0 |
| 274 | chunk_page_274_fallback | bae3c1687271a7b47a8872ecc72aaedddae646e8b77734a6b831cc75d9aed8ff | 2510 | 0 |
| 275 | chunk_page_275_fallback | 1608d0210adb31787b9e5d9e20b395b79d61c8c0ffbfb1fac80af35406dd4c57 | 1444 | 0 |
| 276 | chunk_page_276_fallback | d33ad5d44e53784b21bc9efab153926bb4a031c6561476e222f4c6eeeb5b68b2 | 1336 | 0 |
| 277 | chunk_page_277_fallback | fe4015a778d8765725c81e93e7aa6fcbe38dd0b1b0bd813064e89666400e2b24 | 2693 | 0 |
| 278 | chunk_page_278_fallback | ed5315454d3302e4a76644e36a4e87d40f8397dbc48ad53f9612b828844931e8 | 1189 | 0 |
| 279 | chunk_page_279_fallback | 07f32aaf4392d2e83ee6941503932a00c6707207d2c0baf23ddb46bf8a0dc3c9 | 2200 | 0 |
| 280 | chunk_page_280_fallback | a44ec0ac6c2d873e20a794b905cd4137eea2b56ae297f5aa2229991dd0c5c83c | 1526 | 0 |
| 281 | chunk_page_281_fallback | 0f6df9752acbfcafdc913627c78c17d52241211029245488ba61a9e6c3e237eb | 1658 | 0 |
| 282 | chunk_page_282_fallback | c99ec63bdf40bbf4e7cec1d897497caaa4f81ac7590b4c4116edc6b449c03bb1 | 1567 | 0 |
| 283 | chunk_page_283_fallback | 5c65abcf0f91a673707bb4caff7bbbb92f22e5c6e9d10401976907b1223402e6 | 2546 | 0 |
| 284 | chunk_page_284_fallback | 388da4a372cca49ed019f5fe1fd64ebb4e513f7f6b6d70defe1a2fc5d961d848 | 2357 | 0 |
| 285 | chunk_page_285_fallback | 7bf8e39d0f1799c59fb4525c3b8b16ef8bc76abe5255e90e3a0969b208186139 | 1173 | 0 |
| 286 | chunk_page_286_fallback | 6a8d381d8296612401455d5eb3dd068c4b3a8fbb2a54c7a3a870ba3308d02e40 | 2031 | 0 |
| 287 | chunk_page_287_fallback | 5156ebf8ddfa3ce35d84e5282c948aca706e69fc5fb09505fe6282d72c706211 | 1749 | 0 |
| 288 | chunk_page_288_fallback | 706db70fea2f71514b02e065d0daa0bdc0cb6eb1f0bbda19c20db5f23a9a7c16 | 2352 | 0 |
| 289 | chunk_page_289_fallback | 92f4288119a7eb70315d0217772a0e8400d99e95cb84cae31bd797d5a855a21c | 1609 | 0 |
| 290 | chunk_page_290_fallback | ff222a8188b31a5b12bf2c9e2d02105737adfbadf88c72720374a5d1b4e674de | 1609 | 0 |
| 291 | chunk_page_291_fallback | fb68114f9e044da640f565138012a95137e9a2c3265cbd3d74363c36b578e038 | 386 | 0 |
| 292 | chunk_page_292_fallback | 11c28f4d8f64fb358e4f104ea29c646e288b571ea2e2d4a4c72bfabcd9d7970f | 2304 | 0 |
| 293 | chunk_page_293_fallback | 2912fbae10aab314a8f0edfca9fb83ff9c4ea85c9f9127aa8308074136f30143 | 2132 | 0 |
| 294 | chunk_page_294_fallback | 360e0de3f13fcc56f92e16807f9ae6537dfe39da05d066220454b4399a3884b1 | 2672 | 0 |
| 295 | chunk_page_295_fallback | 4565ab3dac0b46c3d0e8a6591db4d800bbe2dd88adf4b5a3565e6834ec185eb5 | 1801 | 0 |
| 296 | chunk_page_296_fallback | f49d8f541f060f69c488dabbcf1c736db42e28daaf9fd2b4995eec7af7d15530 | 2244 | 0 |
| 297 | chunk_page_297_fallback | e56b9f6050bf7c3f5da751444dc9afcd07ce35d957286168bd895e6002960ea4 | 1218 | 0 |
| 298 | chunk_page_298_fallback | e63b8e9858804cf6e992b2798584d467066f8234532f4dfc84e6ba33406fddc3 | 1468 | 0 |
| 299 | chunk_page_299_fallback | 0fe44b4c5ae86dc1bd8c02f7c0fcd843f9ea4f05f17fad6fcabb8c9c1efc4670 | 1313 | 0 |
| 300 | chunk_page_300_fallback | 28e57c2cb98ef76ad7755b936720a35017999dfde3d72298046116958a330dbf | 1116 | 0 |
| 301 | chunk_page_301_fallback | bda077c8e1b6529f8f00ac31cbfb30c5adff28139921c13a2debb0e4b745682a | 2296 | 0 |
| 302 | chunk_page_302_fallback | 3251305e75cc27b423db976ddbb29b2cf32505df225f3a714dc3ec006b973a08 | 525 | 0 |
| 303 | chunk_page_303_fallback | 879a908f69808d96acd334407be38a4441a788224d9a140b84ff0d12a3cbe436 | 1838 | 0 |
| 304 | chunk_page_304_fallback | 6ad1c3c296f30cdda6a7a62d6e8b3dc887ff18334f40593fd4a97bef952e3030 | 1184 | 0 |
| 305 | chunk_page_305_fallback | 6f183a8d7d15949de46864b7fe639a901440b5dfbfdff7e70e77428fac2f03d8 | 381 | 0 |
| 306 | chunk_page_306_fallback | 90506dae0e44424771223a9d96630711077df47d38d0118fd06b949b873049c4 | 3151 | 0 |
| 307 | chunk_page_307_fallback | 1e638b1cf278424e104382753180a65389cb2449b571a84d911676f1ef6a8826 | 2108 | 0 |
| 308 | chunk_page_308_fallback | a8b0422b53ba24d78b38955e3c21ed0a44db8781e8bd848e499fe399161990f4 | 1869 | 0 |
| 309 | chunk_page_309_fallback | 5e4bb325d110367c074726d0ca7c9ff985218689f0f7535d18b0bee953a7dbd8 | 1029 | 0 |
| 310 | chunk_page_310_fallback | 361132e2871745701a378ea818de4e3ace8cce963995e057018f43da73e889d4 | 1024 | 0 |
| 311 | chunk_page_311_fallback | aa5954d7ea7a1575253fa1fbf7de469d176595e34b32aa37057dcee6ed6a2fbc | 1673 | 0 |
| 312 | chunk_page_312_fallback | 78cb9cc9a7f5acd8ffc4e400fe185f43df2c6ec0c5b57d5f14468f124b613adc | 3308 | 0 |
| 313 | chunk_page_313_fallback | f592b7a060b43543153e6b86cd18e93440090164d2c9cceda7553192a738055f | 2673 | 0 |
| 314 | chunk_page_314_fallback | 272b312d795ac8ed055399bafdca0672378c5a91e8a4c7e743933f33cb0856a8 | 2918 | 0 |
| 315 | chunk_page_315_fallback | e3379dbf06566f45d7454393bea53250298bfdc077e92b14b01a16b988acd044 | 626 | 0 |

## 17. Validation

| Check | Value |
| --- | --- |
| all_pages_indexed | True |
| all_pages_have_fallback_chunk | True |
| all_pages_have_region_route | True |
| complete_page_coverage | True |
| complete_retrieval_coverage | True |
| missing_pages_from_page_index | [] |
| missing_pages_from_page_fallback_chunks | [] |
| pages_without_region_route | [] |
| pages_without_nonfallback_route | [] |

## 18. Notes

- The PDF metadata subject/keywords contain older Cortex-M4 wording, but the title page and body identify this uploaded source as ARM Cortex-M7 Devices Generic User Guide.
- The manifest does not embed PDF body text. Use chunk_id/page_range to retrieve source pages for final answers.
- Parent and child outline ranges intentionally overlap. This enables route widening when a narrow section lacks enough context.