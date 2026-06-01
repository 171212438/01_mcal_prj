# Armv7-M Architecture Reference Manual - Engineering Retrieval Manifest

> 用途：为 ChatGPT / RAG / 工程问答检索提供完整覆盖的定位地图。Manifest 只保存定位、索引、hash、chunk ID、caption、symbol 元数据和检索键，不复制 PDF 正文全文。

## 1. Source Document

| Field | Value |
| --- | --- |
| doc_id | ARMV7M_ARM_DDI0403EE |
| file_name | Armv7-M_Architecture_Reference_Manual.pdf |
| title | Armv7-M Architecture Reference Manual |
| document_number | ARM DDI 0403E.e |
| issue | E.e |
| confidentiality | Non-Confidential |
| release_date | 15 February 2021 |
| product_status | Final / developed product |
| page_count | 858 |
| file_size_bytes | 5957561 |
| file_sha256 | 76500176d20f897eaf05eeadb5a6202cef641e332073b107905c8898e0ee0747 |
| official_documentation_url | https://developer.arm.com/documentation/ddi0403/ee/ |
| source_match_status | matched_current_uploaded_pdf |

## 2. Coverage Summary

| Metric | Value |
| --- | --- |
| coverage_level | document/front-matter/part/chapter/outline-section/block-span/page-fallback/table-span/figure-span/instruction/register/pseudocode/chunk-routing |
| complete_page_coverage | True |
| complete_retrieval_coverage | True |
| page_count | 858 |
| page_index_count | 858 |
| page_fallback_chunk_count | 858 |
| missing_pages_from_page_index |  |
| missing_pages_from_page_fallback_chunks |  |
| outline_entry_count | 778 |
| part_count | 5 |
| chapter_count | 22 |
| instruction_entry_count | 266 |
| table_count | 147 |
| figure_count | 37 |
| register_index_count | 134 |
| pseudocode_symbol_count | 184 |
| pseudocode_symbols_with_definition_route | 184 |
| block_span_marker_count | 3009 |
| same_page_context_corrections_applied | 11 |
| same_page_context_corrections_passed | True |
| chunk_count | 5413 |

## 3. Retrieval Policy

- Instruction questions: route first to instruction_index (A7.7 or B5.2), then to encoding chapters A5/A6 if encoding details are needed.
- System register questions: route first to register_index and B3/B4/C1 register sections; use D8 as cross-index.
- Pseudocode/architectural behavior questions: route to pseudocode_index and relevant A/B/C section spans.
- Debug/trace questions: route to Part C and Appendix D4/D8, then fall back to page_index.
- All answers should cite the source PDF page range; the Manifest provides routing only and does not replace the original PDF text.
- Same-page boundary policy: use `sections_on_page[]`, `block_span_index`, and entity-level `section_code` instead of assuming a single primary section for the whole page.
- Pseudocode policy: route through `pseudocode_index.index_pages[]` for D7 cross-index and `pseudocode_index.definition_pages[]` for the actual definition/description target.

## 4. Fix Audit

### 4.1 Same-page context corrections

| Entity | Old Section | New Section | Pages | Reason |
| --- | --- | --- | --- | --- |
| Figure D4-2 | D4.2.2 | D4.2.1 | 782-782 | same-page heading/caption order required local-order context instead of page-primary section |
| Figure D4-3 | D4.2.4 | D4.2.3 | 783-783 | same-page heading/caption order required local-order context instead of page-primary section |
| Figure D4-5 | D4.2.5 | D4.2.4 | 785-785 | same-page heading/caption order required local-order context instead of page-primary section |
| Figure D4-6 | D4.2.5 | D4.2.4 | 785-785 | same-page heading/caption order required local-order context instead of page-primary section |
| Figure D4-7 | D4.2.6 | D4.2.5 | 786-786 | same-page heading/caption order required local-order context instead of page-primary section |
| Figure D4-8 | D4.2.6 | D4.2.5 | 786-786 | same-page heading/caption order required local-order context instead of page-primary section |
| Figure D4-9 | D4.2.6 | D4.2.5 | 786-786 | same-page heading/caption order required local-order context instead of page-primary section |
| Figure D4-10 | D4.2.7 | D4.2.6 | 787-787 | same-page heading/caption order required local-order context instead of page-primary section |
| Figure D4-11 | D4.2.7 | D4.2.6 | 787-787 | same-page heading/caption order required local-order context instead of page-primary section |
| Table D4-1 | D4.1.3 | D4.1.2 | 780-780 | same-page heading/caption order required local-order context instead of page-primary section |
| Table D4-5 | D4.3.2 | D4.3.1 | 791-791 | same-page heading/caption order required local-order context instead of page-primary section |

### 4.2 Required pseudocode route checks

| Symbol | Definition Pages |
| --- | --- |
| AddWithCarry() | 28 |
| ASR_C() | 26 |
| LSR_C() | 26, 27, 183 |
| ROR_C() | 26 |
| ALUWritePC() | 30 |
| BXWritePC() | 30, 31 |
| ConditionPassed() | 178, 822 |

## 5. Part Index

| Part | Title | Pages | Scope |
| --- | --- | --- | --- |
| FRONT_MATTER | Front matter | 1-16 | cover, release information, contents, preface |
| PART_A | Application Level Architecture | 17-506 | application programmers model, memory model, instruction set, instruction details |
| PART_B | System Level Architecture | 507-678 | system programmers model, memory model, address map, CPUID, system instructions |
| PART_C | Debug Architecture | 679-762 | Armv7-M debug architecture, ITM, DWT, TPIU, FPB |
| PART_D | Appendixes | 763-858 | CoreSight IDs, legacy mnemonics, deprecated features, packet protocol, pseudocode, register index, glossary |

## 6. Chapter / Appendix Index

| ID | Title | Pages | Part |
| --- | --- | --- | --- |
| A1 | A1 Introduction | 19-22 | PART_A_APPLICATION_LEVEL_ARCHITECTURE |
| A2 | A2 Application Level Programmers’ Model | 23-62 | PART_A_APPLICATION_LEVEL_ARCHITECTURE |
| A3 | A3 Arm Architecture Memory Model | 63-100 | PART_A_APPLICATION_LEVEL_ARCHITECTURE |
| A4 | A4 The Armv7-M Instruction Set | 101-124 | PART_A_APPLICATION_LEVEL_ARCHITECTURE |
| A5 | A5 The Thumb Instruction Set Encoding | 125-158 | PART_A_APPLICATION_LEVEL_ARCHITECTURE |
| A6 | A6 The Floating-point Instruction Set Encoding | 159-170 | PART_A_APPLICATION_LEVEL_ARCHITECTURE |
| A7 | A7 Instruction Details | 171-506 | PART_A_APPLICATION_LEVEL_ARCHITECTURE |
| B1 | B1 System Level Programmers’ Model | 509-568 | PART_B_SYSTEM_LEVEL_ARCHITECTURE |
| B2 | B2 System Memory Model | 569-590 | PART_B_SYSTEM_LEVEL_ARCHITECTURE |
| B3 | B3 System Address Map | 591-642 | PART_B_SYSTEM_LEVEL_ARCHITECTURE |
| B4 | B4 The CPUID Scheme | 643-668 | PART_B_SYSTEM_LEVEL_ARCHITECTURE |
| B5 | B5 System Instruction Details | 669-678 | PART_B_SYSTEM_LEVEL_ARCHITECTURE |
| C1 | C1 Armv7-M Debug | 681-762 | PART_C_DEBUG_ARCHITECTURE |
| D1 | D1 Armv7-M CoreSight Infrastructure IDs | 765-768 | PART_D_APPENDIXES |
| D2 | D2 Legacy Instruction Mnemonics | 769-776 | PART_D_APPENDIXES |
| D3 | D3 Deprecated Features in Armv7-M | 777-778 | PART_D_APPENDIXES |
| D4 | D4 Debug ITM and DWT Packet Protocol | 779-796 | PART_D_APPENDIXES |
| D5 | D5 Armv7-R Differences | 797-802 | PART_D_APPENDIXES |
| D6 | D6 Pseudocode Definition | 803-826 | PART_D_APPENDIXES |
| D7 | D7 Pseudocode Index | 827-840 | PART_D_APPENDIXES |
| D8 | D8 Register Index | 841-848 | PART_D_APPENDIXES |
| Glossary | Glossary | 849-858 | PART_D_APPENDIXES |

## 7. Instruction Detail Index

| Instruction ID | Mnemonics | Title | Pages |
| --- | --- | --- | --- |
| A7.7.1 | ADC | ADC (immediate) | 187-187 |
| A7.7.2 | ADC | ADC (register) | 188-189 |
| A7.7.3 | ADD | ADD (immediate) | 190-191 |
| A7.7.4 | ADD | ADD (register) | 192-193 |
| A7.7.5 | ADD | ADD (SP plus immediate) | 194-195 |
| A7.7.6 | ADD | ADD (SP plus register) | 196-197 |
| A7.7.7 | ADR | ADR | 198-199 |
| A7.7.8 | AND | AND (immediate) | 200-200 |
| A7.7.9 | AND | AND (register) | 201-202 |
| A7.7.10 | ASR | ASR (immediate) | 203-203 |
| A7.7.11 | ASR | ASR (register) | 204-204 |
| A7.7.12 | B | B | 205-206 |
| A7.7.13 | BFC | BFC | 207-207 |
| A7.7.14 | BFI | BFI | 208-208 |
| A7.7.15 | BIC | BIC (immediate) | 209-209 |
| A7.7.16 | BIC | BIC (register) | 210-211 |
| A7.7.17 | BKPT | BKPT | 212-212 |
| A7.7.18 | BL | BL | 213-213 |
| A7.7.19 | BLX | BLX (register) | 214-214 |
| A7.7.20 | BX | BX | 215-215 |
| A7.7.21 | CBNZ, CBZ | CBNZ, CBZ | 216-216 |
| A7.7.22 | CDP, CDP2 | CDP, CDP2 | 217-218 |
| A7.7.23 | CLREX | CLREX | 219-219 |
| A7.7.24 | CLZ | CLZ | 220-220 |
| A7.7.25 | CMN | CMN (immediate) | 221-221 |
| A7.7.26 | CMN | CMN (register) | 222-222 |
| A7.7.27 | CMP | CMP (immediate) | 223-223 |
| A7.7.28 | CMP | CMP (register) | 224-225 |
| A7.7.29 | CPS | CPS | 226-226 |
| A7.7.30 | CPY | CPY | 227-227 |
| A7.7.31 | CSDB | CSDB | 228-228 |
| A7.7.32 | DBG | DBG | 229-229 |
| A7.7.33 | DMB | DMB | 230-230 |
| A7.7.34 | DSB | DSB | 231-231 |
| A7.7.35 | EOR | EOR (immediate) | 232-232 |
| A7.7.36 | EOR | EOR (register) | 233-234 |
| A7.7.37 | ISB | ISB | 235-235 |
| A7.7.38 | IT | IT | 236-237 |
| A7.7.39 | LDC, LDC2 | LDC, LDC2 (immediate) | 238-239 |
| A7.7.40 | LDC, LDC2 | LDC, LDC2 (literal) | 240-241 |
| A7.7.41 | LDM, LDMIA, LDMFD | LDM, LDMIA, LDMFD | 242-243 |
| A7.7.42 | LDMDB, LDMEA | LDMDB, LDMEA | 244-245 |
| A7.7.43 | LDR | LDR (immediate) | 246-247 |
| A7.7.44 | LDR | LDR (literal) | 248-249 |
| A7.7.45 | LDR | LDR (register) | 250-251 |
| A7.7.46 | LDRB | LDRB (immediate) | 252-253 |
| A7.7.47 | LDRB | LDRB (literal) | 254-254 |
| A7.7.48 | LDRB | LDRB (register) | 255-255 |
| A7.7.49 | LDRBT | LDRBT | 256-256 |
| A7.7.50 | LDRD | LDRD (immediate) | 257-258 |
| A7.7.51 | LDRD | LDRD (literal) | 259-260 |
| A7.7.52 | LDREX | LDREX | 261-261 |
| A7.7.53 | LDREXB | LDREXB | 262-262 |
| A7.7.54 | LDREXH | LDREXH | 263-263 |
| A7.7.55 | LDRH | LDRH (immediate) | 264-265 |
| A7.7.56 | LDRH | LDRH (literal) | 266-266 |
| A7.7.57 | LDRH | LDRH (register) | 267-268 |
| A7.7.58 | LDRHT | LDRHT | 269-269 |
| A7.7.59 | LDRSB | LDRSB (immediate) | 270-271 |
| A7.7.60 | LDRSB | LDRSB (literal) | 272-272 |
| A7.7.61 | LDRSB | LDRSB (register) | 273-273 |
| A7.7.62 | LDRSBT | LDRSBT | 274-274 |
| A7.7.63 | LDRSH | LDRSH (immediate) | 275-276 |
| A7.7.64 | LDRSH | LDRSH (literal) | 277-277 |
| A7.7.65 | LDRSH | LDRSH (register) | 278-279 |
| A7.7.66 | LDRSHT | LDRSHT | 280-280 |
| A7.7.67 | LDRT | LDRT | 281-281 |
| A7.7.68 | LSL | LSL (immediate) | 282-282 |
| A7.7.69 | LSL | LSL (register) | 283-283 |
| A7.7.70 | LSR | LSR (immediate) | 284-284 |
| A7.7.71 | LSR | LSR (register) | 285-285 |
| A7.7.72 | MCR, MCR2 | MCR, MCR2 | 286-287 |
| A7.7.73 | MCRR, MCRR2 | MCRR, MCRR2 | 288-288 |
| A7.7.74 | MLA | MLA | 289-289 |
| A7.7.75 | MLS | MLS | 290-290 |
| A7.7.76 | MOV | MOV (immediate) | 291-292 |
| A7.7.77 | MOV | MOV (register) | 293-294 |
| A7.7.78 | MOV | MOV (shifted register) | 295-295 |
| A7.7.79 | MOVT | MOVT | 296-296 |
| A7.7.80 | MRC, MRC2 | MRC, MRC2 | 297-298 |
| A7.7.81 | MRRC, MRRC2 | MRRC, MRRC2 | 299-299 |
| A7.7.82 | MRS | MRS | 300-300 |
| A7.7.83 | MSR | MSR | 301-301 |
| A7.7.84 | MUL | MUL | 302-302 |
| A7.7.85 | MVN | MVN (immediate) | 303-303 |
| A7.7.86 | MVN | MVN (register) | 304-304 |
| A7.7.87 | NEG | NEG | 305-305 |
| A7.7.88 | NOP | NOP | 306-306 |
| A7.7.89 | ORN | ORN (immediate) | 307-307 |
| A7.7.90 | ORN | ORN (register) | 308-308 |
| A7.7.91 | ORR | ORR (immediate) | 309-309 |
| A7.7.92 | ORR | ORR (register) | 310-311 |
| A7.7.93 | PKHBT, PKHTB | PKHBT, PKHTB | 312-312 |
| A7.7.94 | PLD | PLD (immediate) | 313-313 |
| A7.7.95 | PLD | PLD (literal) | 314-314 |
| A7.7.96 | PLD | PLD (register) | 315-315 |
| A7.7.97 | PLI | PLI (immediate, literal) | 316-317 |
| A7.7.98 | PLI | PLI (register) | 318-318 |
| A7.7.99 | POP | POP | 319-320 |
| A7.7.100 | PSSBB | PSSBB | 321-321 |
| A7.7.101 | PUSH | PUSH | 322-323 |
| A7.7.102 | QADD | QADD | 324-324 |
| A7.7.103 | QADD16 | QADD16 | 325-325 |
| A7.7.104 | QADD8 | QADD8 | 326-326 |
| A7.7.105 | QASX | QASX | 327-327 |
| A7.7.106 | QDADD | QDADD | 328-328 |
| A7.7.107 | QDSUB | QDSUB | 329-329 |
| A7.7.108 | QSAX | QSAX | 330-330 |
| A7.7.109 | QSUB | QSUB | 331-331 |
| A7.7.110 | QSUB16 | QSUB16 | 332-332 |
| A7.7.111 | QSUB8 | QSUB8 | 333-333 |
| A7.7.112 | RBIT | RBIT | 334-334 |
| A7.7.113 | REV | REV | 335-335 |
| A7.7.114 | REV16 | REV16 | 336-336 |
| A7.7.115 | REVSH | REVSH | 337-337 |
| A7.7.116 | ROR | ROR (immediate) | 338-338 |
| A7.7.117 | ROR | ROR (register) | 339-339 |
| A7.7.118 | RRX | RRX | 340-340 |
| A7.7.119 | RSB | RSB (immediate) | 341-341 |
| A7.7.120 | RSB | RSB (register) | 342-342 |
| A7.7.121 | SADD16 | SADD16 | 343-343 |
| A7.7.122 | SADD8 | SADD8 | 344-344 |
| A7.7.123 | SASX | SASX | 345-345 |
| A7.7.124 | SBC | SBC (immediate) | 346-346 |
| A7.7.125 | SBC | SBC (register) | 347-348 |
| A7.7.126 | SBFX | SBFX | 349-349 |
| A7.7.127 | SDIV | SDIV | 350-350 |
| A7.7.128 | SEL | SEL | 351-351 |
| A7.7.129 | SEV | SEV | 352-352 |
| A7.7.130 | SHADD16 | SHADD16 | 353-353 |
| A7.7.131 | SHADD8 | SHADD8 | 354-354 |
| A7.7.132 | SHASX | SHASX | 355-355 |
| A7.7.133 | SHSAX | SHSAX | 356-356 |
| A7.7.134 | SHSUB16 | SHSUB16 | 357-357 |
| A7.7.135 | SHSUB8 | SHSUB8 | 358-358 |
| A7.7.136 | SMLABB, SMLABT, SMLATB, SMLATT | SMLABB, SMLABT, SMLATB, SMLATT | 359-359 |
| A7.7.137 | SMLAD, SMLADX | SMLAD, SMLADX | 360-360 |
| A7.7.138 | SMLAL | SMLAL | 361-361 |
| A7.7.139 | SMLALBB, SMLALBT, SMLALTB, SMLALTT | SMLALBB, SMLALBT, SMLALTB, SMLALTT | 362-362 |
| A7.7.140 | SMLALD, SMLALDX | SMLALD, SMLALDX | 363-363 |
| A7.7.141 | SMLAWB, SMLAWT | SMLAWB, SMLAWT | 364-364 |
| A7.7.142 | SMLSD, SMLSDX | SMLSD, SMLSDX | 365-365 |
| A7.7.143 | SMLSLD, SMLSLDX | SMLSLD, SMLSLDX | 366-366 |
| A7.7.144 | SMMLA, SMMLAR | SMMLA, SMMLAR | 367-367 |
| A7.7.145 | SMMLS, SMMLSR | SMMLS, SMMLSR | 368-368 |
| A7.7.146 | SMMUL, SMMULR | SMMUL, SMMULR | 369-369 |
| A7.7.147 | SMUAD, SMUADX | SMUAD, SMUADX | 370-370 |
| A7.7.148 | SMULBB, SMULBT, SMULTB, SMULTT | SMULBB, SMULBT, SMULTB, SMULTT | 371-371 |
| A7.7.149 | SMULL | SMULL | 372-372 |
| A7.7.150 | SMULWB, SMULWT | SMULWB, SMULWT | 373-373 |
| A7.7.151 | SMUSD, SMUSDX | SMUSD, SMUSDX | 374-374 |
| A7.7.152 | SSAT | SSAT | 375-375 |
| A7.7.153 | SSAT16 | SSAT16 | 376-376 |
| A7.7.154 | SSAX | SSAX | 377-377 |
| A7.7.155 | SSBB | SSBB | 378-378 |
| A7.7.156 | SSUB16 | SSUB16 | 379-379 |
| A7.7.157 | SSUB8 | SSUB8 | 380-380 |
| A7.7.158 | STC, STC2 | STC, STC2 | 381-382 |
| A7.7.159 | STM, STMIA, STMEA | STM, STMIA, STMEA | 383-384 |
| A7.7.160 | STMDB, STMFD | STMDB, STMFD | 385-385 |
| A7.7.161 | STR | STR (immediate) | 386-387 |
| A7.7.162 | STR | STR (register) | 388-388 |
| A7.7.163 | STRB | STRB (immediate) | 389-390 |
| A7.7.164 | STRB | STRB (register) | 391-391 |
| A7.7.165 | STRBT | STRBT | 392-392 |
| A7.7.166 | STRD | STRD (immediate) | 393-393 |
| A7.7.167 | STREX | STREX | 394-394 |
| A7.7.168 | STREXB | STREXB | 395-395 |
| A7.7.169 | STREXH | STREXH | 396-396 |
| A7.7.170 | STRH | STRH (immediate) | 397-398 |
| A7.7.171 | STRH | STRH (register) | 399-399 |
| A7.7.172 | STRHT | STRHT | 400-400 |
| A7.7.173 | STRT | STRT | 401-401 |
| A7.7.174 | SUB | SUB (immediate) | 402-403 |
| A7.7.175 | SUB | SUB (register) | 404-405 |
| A7.7.176 | SUB | SUB (SP minus immediate) | 406-407 |
| A7.7.177 | SUB | SUB (SP minus register) | 408-408 |
| A7.7.178 | SVC | SVC | 409-409 |
| A7.7.179 | SXTAB | SXTAB | 410-410 |
| A7.7.180 | SXTAB16 | SXTAB16 | 411-411 |
| A7.7.181 | SXTAH | SXTAH | 412-412 |
| A7.7.182 | SXTB | SXTB | 413-413 |
| A7.7.183 | SXTB16 | SXTB16 | 414-414 |
| A7.7.184 | SXTH | SXTH | 415-415 |
| A7.7.185 | TBB, TBH | TBB, TBH | 416-416 |
| A7.7.186 | TEQ | TEQ (immediate) | 417-417 |
| A7.7.187 | TEQ | TEQ (register) | 418-418 |
| A7.7.188 | TST | TST (immediate) | 419-419 |
| A7.7.189 | TST | TST (register) | 420-420 |
| A7.7.190 | UADD16 | UADD16 | 421-421 |
| A7.7.191 | UADD8 | UADD8 | 422-422 |
| A7.7.192 | UASX | UASX | 423-423 |
| A7.7.193 | UBFX | UBFX | 424-424 |
| A7.7.194 | UDF | UDF | 425-425 |
| A7.7.195 | UDIV | UDIV | 426-426 |
| A7.7.196 | UHADD16 | UHADD16 | 427-427 |
| A7.7.197 | UHADD8 | UHADD8 | 428-428 |
| A7.7.198 | UHASX | UHASX | 429-429 |
| A7.7.199 | UHSAX | UHSAX | 430-430 |
| A7.7.200 | UHSUB16 | UHSUB16 | 431-431 |
| A7.7.201 | UHSUB8 | UHSUB8 | 432-432 |
| A7.7.202 | UMAAL | UMAAL | 433-433 |
| A7.7.203 | UMLAL | UMLAL | 434-434 |
| A7.7.204 | UMULL | UMULL | 435-435 |
| A7.7.205 | UQADD16 | UQADD16 | 436-436 |
| A7.7.206 | UQADD8 | UQADD8 | 437-437 |
| A7.7.207 | UQASX | UQASX | 438-438 |
| A7.7.208 | UQSAX | UQSAX | 439-439 |
| A7.7.209 | UQSUB16 | UQSUB16 | 440-440 |
| A7.7.210 | UQSUB8 | UQSUB8 | 441-441 |
| A7.7.211 | USAD8 | USAD8 | 442-442 |
| A7.7.212 | USADA8 | USADA8 | 443-443 |
| A7.7.213 | USAT | USAT | 444-444 |
| A7.7.214 | USAT16 | USAT16 | 445-445 |
| A7.7.215 | USAX | USAX | 446-446 |
| A7.7.216 | USUB16 | USUB16 | 447-447 |
| A7.7.217 | USUB8 | USUB8 | 448-448 |
| A7.7.218 | UXTAB | UXTAB | 449-449 |
| A7.7.219 | UXTAB16 | UXTAB16 | 450-450 |
| A7.7.220 | UXTAH | UXTAH | 451-451 |
| A7.7.221 | UXTB | UXTB | 452-452 |
| A7.7.222 | UXTB16 | UXTB16 | 453-453 |
| A7.7.223 | UXTH | UXTH | 454-454 |
| A7.7.224 | VABS | VABS | 455-455 |
| A7.7.225 | VADD | VADD | 456-456 |
| A7.7.226 | VCMP, VCMPE | VCMP, VCMPE | 457-458 |
| A7.7.227 | VCVTA, VCVTN, VCVTP, VCVTM | VCVTA, VCVTN, VCVTP, and VCVTM | 459-460 |
| A7.7.228 | VCVT, VCVTR | VCVT, VCVTR (between floating-point and integer) | 461-462 |
| A7.7.229 | VCVT | VCVT (between floating-point and fixed-point) | 463-464 |
| A7.7.230 | VCVT | VCVT (between double-precision and single-precision) | 465-465 |
| A7.7.231 | VCVTB, VCVTT | VCVTB, VCVTT | 466-467 |
| A7.7.232 | VDIV | VDIV | 468-468 |
| A7.7.233 | VFMA, VFMS | VFMA, VFMS | 469-469 |
| A7.7.234 | VFNMA, VFNMS | VFNMA, VFNMS | 470-470 |
| A7.7.235 | VLDM | VLDM | 471-472 |
| A7.7.236 | VLDR | VLDR | 473-474 |
| A7.7.237 | VMAXNM, VMINNM | VMAXNM, VMINNM | 475-475 |
| A7.7.238 | VMLA, VMLS | VMLA, VMLS | 476-477 |
| A7.7.239 | VMOV | VMOV (immediate) | 478-478 |
| A7.7.240 | VMOV | VMOV (register) | 479-479 |
| A7.7.241 | VMOV | VMOV (Arm core register to scalar) | 480-480 |
| A7.7.242 | VMOV | VMOV (scalar to Arm core register) | 481-481 |
| A7.7.243 | VMOV | VMOV (between Arm core register and single-precision register) | 482-482 |
| A7.7.244 | VMOV | VMOV (between two Arm core registers and two single-precision registers) | 483-483 |
| A7.7.245 | VMOV | VMOV (between two Arm core registers and a doubleword register) | 484-484 |
| A7.7.246 | VMRS | VMRS | 485-485 |
| A7.7.247 | VMSR | VMSR | 486-486 |
| A7.7.248 | VMUL | VMUL | 487-487 |
| A7.7.249 | VNEG | VNEG | 488-488 |
| A7.7.250 | VNMLA, VNMLS, VNMUL | VNMLA, VNMLS, VNMUL | 489-490 |
| A7.7.251 | VPOP | VPOP | 491-491 |
| A7.7.252 | VPUSH | VPUSH | 492-492 |
| A7.7.253 | VRINTA, VRINTN, VRINTP, VRINTM | VRINTA, VRINTN, VRINTP, and VRINTM | 493-494 |
| A7.7.254 | VRINTX | VRINTX | 495-495 |
| A7.7.255 | VRINTZ, VRINTR | VRINTZ, VRINTR | 496-496 |
| A7.7.256 | VSEL | VSEL | 497-497 |
| A7.7.257 | VSQRT | VSQRT | 498-498 |
| A7.7.258 | VSTM | VSTM | 499-500 |
| A7.7.259 | VSTR | VSTR | 501-502 |
| A7.7.260 | VSUB | VSUB | 503-503 |
| A7.7.261 | WFE | WFE | 504-504 |
| A7.7.262 | WFI | WFI | 505-505 |
| A7.7.263 | YIELD | YIELD | 506-506 |
| B5.2.1 | CPS | CPS | 673-674 |
| B5.2.2 | MRS | MRS | 675-676 |
| B5.2.3 | MSR | MSR | 677-678 |

## 8. Table Span Index

| Table | Title | Pages | Section | Context Source |
| --- | --- | --- | --- | --- |
| Table A1-1 | Floating-point Extension full characterizations | 22-22 | A1.3 | derived_from_outline_page_span |
| Table A2-1 | Default NaN encoding | 35-35 | A2.5.2 | derived_from_outline_page_span |
| Table A2-2 | Default NaN encoding | 44-44 | A2.5.4 | derived_from_outline_page_span |
| Table A2-3 | Floating-point exception default results | 45-45 | A2.5.4 | derived_from_outline_page_span |
| Table A2-4 | FP comparison flag values | 53-53 | A2.5.4 | derived_from_outline_page_span |
| Table A3-1 | Load-store and element size association | 69-69 | A3.3.3 | derived_from_outline_page_span |
| Table A3-2 | Effect of Exclusive instructions and write operations on local monitor | 72-72 | A3.4.2 | derived_from_outline_page_span |
| Table A3-3 | Effect of load/store operations on global monitor for processor(n) | 74-75 | A3.4.2 | derived_from_outline_page_span |
| Table A3-4 | Memory attribute summary | 79-79 | A3.5.3 | derived_from_outline_page_span |
| Table A4-1 | Branch instructions | 106-106 | A4.3 | derived_from_outline_page_span |
| Table A4-2 | Standard data-processing instructions | 107-108 | A4.4.1 | derived_from_outline_page_span |
| Table A4-3 | Shift instructions | 108-108 | A4.4.2 | derived_from_outline_page_span |
| Table A4-4 | General multiply instructions | 109-109 | A4.4.3 | derived_from_outline_page_span |
| Table A4-5 | Signed multiply instructions, Armv7-M base architecture | 109-109 | A4.4.3 | derived_from_outline_page_span |
| Table A4-6 | Signed multiply instructions, Armv7-M DSP extension | 109-110 | A4.4.3 | derived_from_outline_page_span |
| Table A4-10 | Halfword saturating instructions, Armv7-M DSP extension | 110-110 | A4.4.4 | derived_from_outline_page_span |
| Table A4-7 | Unsigned multiply instructions, Armv7-M base architecture | 110-110 | A4.4.4 | derived_from_outline_page_span |
| Table A4-8 | Unsigned multiply instructions, Armv7-M DSP extension | 110-110 | A4.4.4 | derived_from_outline_page_span |
| Table A4-9 | Saturating instructions, Armv7-M base architecture | 110-110 | A4.4.4 | derived_from_outline_page_span |
| Table A4-11 | Saturating addition and subtraction instructions, Armv7-M DSP extension | 111-111 | A4.4.5 | derived_from_outline_page_span |
| Table A4-12 | Packing and unpacking instructions, Armv7-M base architecture | 111-111 | A4.4.5 | derived_from_outline_page_span |
| Table A4-13 | Packing and unpacking instructions, Armv7-M DSP extension | 111-111 | A4.4.5 | derived_from_outline_page_span |
| Table A4-14 | Parallel addition and subtraction instructions | 112-113 | A4.4.7 | derived_from_outline_page_span |
| Table A4-15 | Miscellaneous data-processing instructions, Armv7-M base architecture | 113-113 | A4.4.8 | derived_from_outline_page_span |
| Table A4-16 | Miscellaneous data-processing instructions, Armv7-M DSP extension | 113-113 | A4.4.8 | derived_from_outline_page_span |
| Table A4-17 | Load and store instructions | 115-115 | A4.6.4 | derived_from_outline_page_span |
| Table A4-18 | Load Multiple and Store Multiple instructions | 117-117 | A4.7.1 | derived_from_outline_page_span |
| Table A4-19 | Miscellaneous instructions | 118-118 | A4.8 | derived_from_outline_page_span |
| Table A4-20 | FP extension register load and store instructions | 121-121 | A4.11 | derived_from_outline_page_span |
| Table A4-21 | FP extension register transfer instructions | 122-122 | A4.12 | derived_from_outline_page_span |
| Table A4-22 | Floating-point data-processing instructions | 123-123 | A4.13 | derived_from_outline_page_span |
| Table A5-1 | 16-bit Thumb instruction encoding | 129-129 | A5.2 | derived_from_outline_page_span |
| Table A5-2 | 16-bit shift (immediate), add, subtract, move and compare encoding | 130-130 | A5.2.1 | derived_from_outline_page_span |
| Table A5-3 | 16-bit data processing instructions | 131-131 | A5.2.2 | derived_from_outline_page_span |
| Table A5-4 | Special data instructions and branch and exchange | 132-132 | A5.2.3 | derived_from_outline_page_span |
| Table A5-5 | 16-bit Load/store instructions | 133-133 | A5.2.4 | derived_from_outline_page_span |
| Table A5-6 | Miscellaneous 16-bit instructions | 134-134 | A5.2.5 | derived_from_outline_page_span |
| Table A5-7 | If-Then and hint instructions | 135-135 | A5.2.5 | derived_from_outline_page_span |
| Table A5-8 | Branch and Supervisor Call instructions | 136-136 | A5.2.6 | derived_from_outline_page_span |
| Table A5-9 | 32-bit Thumb encoding | 137-137 | A5.3 | derived_from_outline_page_span |
| Table A5-10 | 32-bit modified immediate data processing instructions | 138-138 | A5.3.1 | derived_from_outline_page_span |
| Table A5-11 | Encoding of modified immediates in Thumb data-processing instructions | 139-139 | A5.3.2 | derived_from_outline_page_span |
| Table A5-12 | 32-bit unmodified immediate data processing instructions | 141-141 | A5.3.3 | derived_from_outline_page_span |
| Table A5-13 | Branches and miscellaneous control instructions | 142-142 | A5.3.4 | derived_from_outline_page_span |
| Table A5-14 | Change Processor State, and hint instructions | 143-143 | A5.3.4 | derived_from_outline_page_span |
| Table A5-15 | Miscellaneous control instructions | 143-143 | A5.3.4 | derived_from_outline_page_span |
| Table A5-16 | Load Multiple and Store Multiple instructions | 144-144 | A5.3.5 | derived_from_outline_page_span |
| Table A5-17 | Load/store dual or exclusive, table branch | 145-145 | A5.3.6 | derived_from_outline_page_span |
| Table A5-18 | Load word | 146-146 | A5.3.7 | derived_from_outline_page_span |
| Table A5-19 | Load halfword, memory hints | 147-147 | A5.3.8 | derived_from_outline_page_span |
| Table A5-20 | Load byte, memory hints | 148-148 | A5.3.9 | derived_from_outline_page_span |
| Table A5-21 | show the allocation of encodings in this space. Other encodings in this space are UNDEFINED. | 149-149 | A5.3.10 | derived_from_outline_page_span |
| Table A5-22 | Data-processing (shifted register) | 150-150 | A5.3.11 | derived_from_outline_page_span |
| Table A5-23 | Move register and immediate shifts | 151-151 | A5.3.11 | derived_from_outline_page_span |
| Table A5-24 | Data processing (register) | 152-152 | A5.3.13 | derived_from_outline_page_span |
| Table A5-25 | Signed parallel addition and subtraction instructions | 153-153 | A5.3.14 | derived_from_outline_page_span |
| Table A5-26 | Unsigned parallel addition and subtraction instructions | 154-154 | A5.3.14 | derived_from_outline_page_span |
| Table A5-27 | Miscellaneous operations | 155-155 | A5.3.15 | derived_from_outline_page_span |
| Table A5-28 | Multiply, multiply accumulate, and absolute difference operations | 156-156 | A5.3.17 | derived_from_outline_page_span |
| Table A5-29 | Long multiply, long multiply accumulate, and divide operations | 157-157 | A5.3.17 | derived_from_outline_page_span |
| Table A5-30 | Coprocessor instructions | 158-158 | A5.3.18 | derived_from_outline_page_span |
| Table A6-1 | Data type specification flexibility | 161-161 | A6.2.1 | derived_from_outline_page_span |
| Table A6-2 | Floating-point register specifier formats | 162-162 | A6.2.2 | derived_from_outline_page_span |
| Table A6-3 | Example register lists | 163-163 | A6.2.3 | derived_from_outline_page_span |
| Table A6-4 | Encoding of register numbers | 164-164 | A6.3 | derived_from_outline_page_span |
| Table A6-5 | Three-register floating-point data-processing instructions | 165-166 | A6.4 | derived_from_outline_page_span |
| Table A6-6 | Floating-point modified immediate constants | 166-166 | A6.4.1 | derived_from_outline_page_span |
| Table A6-7 | FP extension register load and store instructions | 167-167 | A6.5 | derived_from_outline_page_span |
| Table A6-8 | Instructions for 32-bit data transfers to or from FP extension registers | 168-168 | A6.6 | derived_from_outline_page_span |
| Table A6-9 | 64-bit data transfer instructions | 169-169 | A6.7 | derived_from_outline_page_span |
| Table A7-1 | Condition codes | 178-178 | A7.3.1 | derived_from_outline_page_span |
| Table A7-2 | Effect of IT Execution state bits | 180-180 | A7.3.3 | derived_from_outline_page_span |
| Table A7-3 | Determination of maska field | 236-237 | A7.7.38 | derived_from_outline_page_span |
| Table A7-4 | MOV (shift, register shift) equivalences) | 295-295 | A7.7.78 | derived_from_outline_page_span |
| Table B1-1 | Mode, privilege and stack relationship | 512-512 | B1.3.1 | derived_from_outline_page_span |
| Table B1-2 | ICI/IT bit allocation in the EPSR | 518-518 | B1.4.2 | derived_from_outline_page_span |
| Table B1-3 | Mnemonics for combinations of xPSR registers | 518-518 | B1.4.2 | derived_from_outline_page_span |
| Table B1-4 | Exception numbers | 525-525 | B1.5.3 | derived_from_outline_page_span |
| Table B1-5 | Vector table format | 525-525 | B1.5.3 | derived_from_outline_page_span |
| Table B1-6 | Relation between number of priority bits and maximum priority value | 526-526 | B1.5.4 | derived_from_outline_page_span |
| Table B1-7 | Priority grouping | 527-527 | B1.5.4 | derived_from_outline_page_span |
| Table B1-8 | EXC_RETURN definition of exception return behavior, no FP extension | 539-539 | B1.5.8 | derived_from_outline_page_span |
| Table B1-9 | EXC_RETURN definition of exception return behavior, with FP extension | 540-540 | B1.5.8 | derived_from_outline_page_span |
| Table B1-10 | FP common register block | 564-564 | B1.6.2 | derived_from_outline_page_span |
| Table B2-1 | Cache and branch predictor maintenance operations | 579-580 | B2.2.7 | derived_from_outline_page_span |
| Table B3-1 | Armv7-M address map | 592-593 | B3.1 | derived_from_outline_page_span |
| Table B3-2 | Subdivision of the System region of the Armv7-M address map | 593-593 | B3.1 | derived_from_outline_page_span |
| Table B3-3 | SCS address space regions | 595-595 | B3.2.1 | derived_from_outline_page_span |
| Table B3-4 | Summary of SCB registers | 596-597 | B3.2.2 | derived_from_outline_page_span |
| Table B3-5 | Summary of additional SCB registers for the FP extension | 597-597 | B3.2.2 | derived_from_outline_page_span |
| Table B3-6 | Summary of system control and ID registers not in the SCB | 597-598 | B3.2.2 | derived_from_outline_page_span |
| Table B3-7 | SysTick register summary | 621-621 | B3.3.3 | derived_from_outline_page_span |
| Table B3-8 | NVIC register summary | 626-626 | B3.4.3 | derived_from_outline_page_span |
| Table B3-10 | Implemented NVIC_IPRs | 627-628 | B3.4.3 | derived_from_outline_page_span |
| Table B3-9 | Implemented NVIC registers, except NVIC_IPRs | 627-627 | B3.4.3 | derived_from_outline_page_span |
| Table B3-11 | MPU register summary | 635-636 | B3.5.4 | derived_from_outline_page_span |
| Table B3-12 | Effect of MPU_CTRL settings on unprivileged instructions | 638-638 | B3.5.7 | derived_from_outline_page_span |
| Table B3-13 | TEX, C, B, and S Encoding | 641-641 | B3.5.9 | derived_from_outline_page_span |
| Table B3-14 | Cache policy encoding | 642-642 | B3.5.10 | derived_from_outline_page_span |
| Table B3-15 | Access permissions field encoding | 642-642 | B3.5.10 | derived_from_outline_page_span |
| Table B3-16 | Execute Never encoding | 642-642 | B3.5.10 | derived_from_outline_page_span |
| Table B4-1 | Processor Feature ID register support in the SCS | 644-645 | B4.1.2 | derived_from_outline_page_span |
| Table B4-2 | Supported synchronization primitives | 661-661 | B4.6.6 | derived_from_outline_page_span |
| Table B4-3 | CtypeX bit assignment values | 665-665 | B4.8.1 | derived_from_outline_page_span |
| Table B4-4 | WT, WB, RA and WA bit values | 666-666 | B4.8.2 | derived_from_outline_page_span |
| Table B5-1 | Special register field encoding | 670-670 | B5.1.1 | derived_from_outline_page_span |
| Table B5-2 | <bits> encoding on MSR APSR writes | 671-671 | B5.1.1 | derived_from_outline_page_span |
| Table C1-1 | PPB debug related regions | 683-683 | C1.1.1 | derived_from_outline_page_span |
| Table C1-2 | Determining the debug support in an Armv7-M implementation | 684-684 | C1.1.1 | derived_from_outline_page_span |
| Table C1-3 | Armv7-M DAP accessible ROM table | 686-687 | C1.2.2 | derived_from_outline_page_span |
| Table C1-4 | Halting debug authentication | 688-688 | C1.3.1 | derived_from_outline_page_span |
| Table C1-5 | Non-invasive debug authentication | 689-689 | C1.3.1 | derived_from_outline_page_span |
| Table C1-6 | DAP access permissions when DBGEN is deasserted | 689-689 | C1.3.1 | derived_from_outline_page_span |
| Table C1-7 | DAP PPB access permissions when DBGEN is deasserted | 690-690 | C1.3.1 | derived_from_outline_page_span |
| Table C1-8 | Debug events | 695-695 | C1.5.1 | derived_from_outline_page_span |
| Table C1-9 | Debug stepping control using the DHCSR | 696-696 | C1.5.1 | derived_from_outline_page_span |
| Table C1-10 | Debug register summary | 699-699 | C1.6.1 | derived_from_outline_page_span |
| Table C1-11 | Register summary | 713-714 | C1.7.2 | derived_from_outline_page_span |
| Table C1-12 | Mapping between ITM_TERs, stimulus ports, and ITM_STIMs | 715-715 | C1.7.5 | derived_from_outline_page_span |
| Table C1-13 | DWT_FUNCTION register comparison type definition | 721-721 | C1.8.1 | derived_from_outline_page_span |
| Table C1-14 | DWT address comparison functions | 722-722 | C1.8.1 | derived_from_outline_page_span |
| Table C1-15 | DWT cycle count comparison functions | 724-725 | C1.8.1 | derived_from_outline_page_span |
| Table C1-16 | DWT data value comparison functions | 726-726 | C1.8.1 | derived_from_outline_page_span |
| Table C1-17 | CYCCNT tap bit for POSTCNT timer | 732-732 | C1.8.3 | derived_from_outline_page_span |
| Table C1-18 | Effect of a CYCCNT tap bit transition when POSTCNT is zero | 733-733 | C1.8.3 | derived_from_outline_page_span |
| Table C1-19 | CYCCNT tap bit for synchronization packet timer | 733-734 | C1.8.3 | derived_from_outline_page_span |
| Table C1-20 | DWT_CTRL profile counter overflow event enable bits | 735-735 | C1.8.5 | derived_from_outline_page_span |
| Table C1-21 | DWT register summary | 736-737 | C1.8.6 | derived_from_outline_page_span |
| Table C1-22 | Required TPIU registers | 750-751 | C1.10.1 | derived_from_outline_page_span |
| Table C1-23 | Flash Patch and Breakpoint register summary | 756-756 | C1.11.3 | derived_from_outline_page_span |
| Table D1-1 | Component and Peripheral ID register formats | 766-767 | D1.1 | derived_from_outline_page_span |
| Table D1-2 | CoreSight Software Lock registers | 767-767 | D1.1 | derived_from_outline_page_span |
| Table D2-1 | Pre-UAL assembly syntax | 770-772 | D2.1 | derived_from_outline_page_span |
| Table D2-2 | UAL equivalents of pre-UAL floating-point instruction mnemonics | 774-775 | D2.3 | derived_from_outline_page_span |
| Table D4-1 | ITM and DWT protocol packet categories | 780-780 | D4.1.2 | manual_visual_order_fix_v2 |
| Table D4-2 | ITM and DWT protocol packet formats | 782-783 | D4.2.2 | derived_from_outline_page_span |
| Table D4-3 | ITM and DWT Instrumentation and Hardware source packet formats | 787-787 | D4.2.7 | derived_from_outline_page_span |
| Table D4-4 | SS value and payload size | 788-788 | D4.2.8 | derived_from_outline_page_span |
| Table D4-5 | Event counter packet payload bit assignments | 791-791 | D4.3.1 | manual_visual_order_fix_v2 |
| Table D4-6 | Exception trace packet payload bit assignments | 791-792 | D4.3.2 | derived_from_outline_page_span |
| Table D4-7 | Discriminator IDs for Data trace packets | 794-794 | D4.3.4 | derived_from_outline_page_span |
| Table D6-1 | Conventions for bitstrings with and without do not care bits | 813-813 | D6.5.3 | derived_from_outline_page_span |
| Table D7-1 | Pseudocode operators and keywords | 828-830 | D7.1 | derived_from_outline_page_span |
| Table D7-2 | Pseudocode functions and procedures | 831-839 | D7.2 | derived_from_outline_page_span |
| Table D8-1 | Arm core register index | 842-842 | D8.1 | derived_from_outline_page_span |
| Table D8-2 | Memory-mapped System register index | 844-846 | D8.3 | derived_from_outline_page_span |
| Table D8-3 | Memory-mapped debug register index | 847-848 | D8.4 | derived_from_outline_page_span |

## 9. Figure Span Index

| Figure | Title | Pages | Section | Context Source |
| --- | --- | --- | --- | --- |
| Figure A2-1 | Alternative views of the FP extension register bank | 35-35 | A2.5.2 | derived_from_outline_page_span |
| Figure A3-1 | Little-endian byte format | 67-67 | A3.3 | derived_from_outline_page_span |
| Figure A3-2 | Big-endian byte format | 67-67 | A3.3 | derived_from_outline_page_span |
| Figure A3-3 | Little-endian memory system | 67-67 | A3.3 | derived_from_outline_page_span |
| Figure A3-4 | Big-endian memory system | 68-68 | A3.3.1 | derived_from_outline_page_span |
| Figure A3-5 | Instruction byte order in memory | 68-68 | A3.3.1 | derived_from_outline_page_span |
| Figure A3-6 | Local monitor state machine diagram | 71-71 | A3.4.1 | derived_from_outline_page_span |
| Figure A3-7 | Global monitor state machine diagram for a processor in a multiprocessor system | 74-74 | A3.4.2 | derived_from_outline_page_span |
| Figure A3-8 | Memory ordering restrictions | 92-92 | A3.7.3 | derived_from_outline_page_span |
| Figure A3-9 | Multiple levels of cache in a memory hierarchy | 97-97 | A3.8.2 | derived_from_outline_page_span |
| Figure B1-1 | The PSR register layout | 517-517 | B1.4.2 | derived_from_outline_page_span |
| Figure B1-2 | The special-purpose mask registers | 519-519 | B1.4.4 | derived_from_outline_page_span |
| Figure B1-3 | Alignment options when stacking the basic frame | 536-536 | B1.5.7 | derived_from_outline_page_span |
| Figure B1-4 | Alignment options when stacking the Extended frame | 538-538 | B1.5.7 | derived_from_outline_page_span |
| Figure C1-1 | Relationship between ITM and other debug components | 713-713 | C1.7.2 | derived_from_outline_page_span |
| Figure D4-1 | Convention for packet descriptions | 781-781 | D4.1.3 | derived_from_outline_page_span |
| Figure D4-2 | Minimum Synchronization packet format | 782-782 | D4.2.1 | manual_visual_order_fix_v2 |
| Figure D4-3 | Overflow packet format | 783-783 | D4.2.3 | manual_visual_order_fix_v2 |
| Figure D4-4 | LTS1 packet format | 784-784 | D4.2.4 | derived_from_outline_page_span |
| Figure D4-5 | Local timestamp packet for a Local timestamp value of 0b11001001 | 785-785 | D4.2.4 | manual_visual_order_fix_v2 |
| Figure D4-6 | LTS2 packet format | 785-785 | D4.2.4 | manual_visual_order_fix_v2 |
| Figure D4-7 | GTS1 packet format | 786-786 | D4.2.5 | manual_visual_order_fix_v2 |
| Figure D4-8 | GTS2 48-bit timestamp packet format | 786-786 | D4.2.5 | manual_visual_order_fix_v2 |
| Figure D4-9 | GTS2 64-bit timestamp packet format | 786-786 | D4.2.5 | manual_visual_order_fix_v2 |
| Figure D4-10 | Extension packet format | 787-787 | D4.2.6 | manual_visual_order_fix_v2 |
| Figure D4-11 | Extension packet format for stimulus port page number | 787-787 | D4.2.6 | manual_visual_order_fix_v2 |
| Figure D4-12 | Instrumentation packet format | 788-788 | D4.2.8 | derived_from_outline_page_span |
| Figure D4-13 | Instrumentation packet for a halfword write of 0x03A1 | 788-788 | D4.2.8 | derived_from_outline_page_span |
| Figure D4-14 | Hardware source packet format | 789-789 | D4.2.9 | derived_from_outline_page_span |
| Figure D4-15 | Event packet format | 790-790 | D4.3.1 | derived_from_outline_page_span |
| Figure D4-16 | Exception trace packet format | 791-791 | D4.3.2 | derived_from_outline_page_span |
| Figure D4-17 | Periodic PC sample packet format | 792-792 | D4.3.3 | derived_from_outline_page_span |
| Figure D4-18 | Periodic PC sleep packet format | 792-792 | D4.3.3 | derived_from_outline_page_span |
| Figure D4-19 | Data trace packet header format | 793-793 | D4.3.4 | derived_from_outline_page_span |
| Figure D4-20 | Data trace PC value packet format, IDs 8, 10, 12, or 14 | 794-794 | D4.3.4 | derived_from_outline_page_span |
| Figure D4-21 | Data trace address packet format, IDs 9, 11, 13, or 15 | 794-794 | D4.3.4 | derived_from_outline_page_span |
| Figure D4-22 | Data trace data value packet format, IDs 16-23 | 795-795 | D4.3.4 | derived_from_outline_page_span |

## 10. Register Route Index

| Register | Category | Target | Target Page | Index Page |
| --- | --- | --- | --- | --- |
| FPSCR | register_description_outline | A2-37 | 37 |  |
| APSR | register_index_d8 | B1-516 | 516 | 842 |
| EPSR | register_index_d8 | B1-516 | 516 | 842 |
| IPSR | register_index_d8 | B1-516 | 516 | 842 |
| LR (R14) | register_index_d8 | B1-516 | 516 | 842 |
| PC (R15) | register_index_d8 | B1-516 | 516 | 842 |
| R0 | register_index_d8 | B1-516 | 516 | 842 |
| R1 | register_index_d8 | B1-516 | 516 | 842 |
| R10 | register_index_d8 | B1-516 | 516 | 842 |
| R11 | register_index_d8 | B1-516 | 516 | 842 |
| R12 | register_index_d8 | B1-516 | 516 | 842 |
| R2 | register_index_d8 | B1-516 | 516 | 842 |
| R3 | register_index_d8 | B1-516 | 516 | 842 |
| R4 | register_index_d8 | B1-516 | 516 | 842 |
| R5 | register_index_d8 | B1-516 | 516 | 842 |
| R6 | register_index_d8 | B1-516 | 516 | 842 |
| R7 | register_index_d8 | B1-516 | 516 | 842 |
| R8 | register_index_d8 | B1-516 | 516 | 842 |
| R9 | register_index_d8 | B1-516 | 516 | 842 |
| SP_main | register_index_d8 | B1-516 | 516 | 842 |
| SP_process | register_index_d8 | B1-516 | 516 | 842 |
| BASEPRI | register_index_d8 | B1-519 | 519 | 842 |
| CONTROL | register_index_d8 | B1-519 | 519 | 842 |
| FAULTMASK | register_index_d8 | B1-519 | 519 | 842 |
| PRIMASK | register_index_d8 | B1-519 | 519 | 842 |
| BPIALL | register_index_d8 | B2-577 | 577 | 844 |
| DCCIMVAC | register_index_d8 | B2-577 | 577 | 844 |
| DCCISW | register_index_d8 | B2-577 | 577 | 844 |
| DCCMVAC | register_index_d8 | B2-577 | 577 | 844 |
| DCCMVAU | register_index_d8 | B2-577 | 577 | 844 |
| DCCSW | register_index_d8 | B2-577 | 577 | 844 |
| DCIMVAC | register_index_d8 | B2-577 | 577 | 844 |
| DCISW | register_index_d8 | B2-577 | 577 | 844 |
| ICIALLU | register_index_d8 | B2-577 | 577 | 844 |
| ICIMVAU | register_index_d8 | B2-577 | 577 | 844 |
| CPUID | register_index_d8 | B3-598 | 598 | 844 |
| ICSR | register_index_d8 | B3-599 | 599 | 844 |
| AIRCR | register_index_d8 | B3-601 | 601 | 844 |
| VTOR | register_index_d8 | B3-601 | 601 | 846 |
| SCR | register_index_d8 | B3-603 | 603 | 845 |
| CCR | register_index_d8 | B3-604 | 604 | 844 |
| SHPR1 | register_index_d8 | B3-606 | 606 | 845 |
| SHPR2 | register_index_d8 | B3-606 | 606 | 845 |
| SHCSR | register_index_d8 | B3-607 | 607 | 845 |
| SHPR3 | register_index_d8 | B3-607 | 607 | 845 |
| CFSR | register_index_d8 | B3-609 | 609 | 844 |
| MMFSR | register_index_d8 | B3-609 | 609 | 845 |
| BFSR | register_index_d8 | B3-610 | 610 | 844 |
| UFSR | register_index_d8 | B3-611 | 611 | 846 |
| HFSR | register_index_d8 | B3-612 | 612 | 844 |
| MMFAR | register_index_d8 | B3-613 | 613 | 845 |
| AFSR | register_index_d8 | B3-614 | 614 | 844 |
| BFAR | register_index_d8 | B3-614 | 614 | 844 |
| CPACR | register_index_d8 | B3-614 | 614 | 844 |
| FPCCR | register_index_d8 | B3-615 | 615 | 844 |
| FPCAR | register_index_d8 | B3-617 | 617 | 844 |
| FPDSCR | register_index_d8 | B3-617 | 617 | 844 |
| ACTLR | register_index_d8 | B3-618 | 618 | 844 |
| ICTR | register_index_d8 | B3-618 | 618 | 844 |
| STIR | register_index_d8 | B3-619 | 619 | 845 |
| SYST_CSR | register_index_d8 | B3-621 | 621 | 846 |
| SYST_CVR | register_index_d8 | B3-622 | 622 | 846 |
| SYST_RVR | register_index_d8 | B3-622 | 622 | 846 |
| SYST_CALIB | register_index_d8 | B3-623 | 623 | 846 |
| NVIC_ICER0-NVIC_ICER15 | register_description_outline | B3-628 | 628 |  |
| NVIC_ICERn | register_index_d8 | B3-628 | 628 | 845 |
| NVIC_ISER0-NVIC_ISER15 | register_description_outline | B3-628 | 628 |  |
| NVIC_ISERn | register_index_d8 | B3-628 | 628 | 845 |
| NVIC_ICPR0-NVIC_ICPR15 | register_description_outline | B3-629 | 629 |  |
| NVIC_ICPRn | register_index_d8 | B3-629 | 629 | 845 |
| NVIC_ISPR0-NVIC_ISPR15 | register_description_outline | B3-629 | 629 |  |
| NVIC_ISPRn | register_index_d8 | B3-629 | 629 | 845 |
| NVIC_IABR0-NVIC_IABR15 | register_description_outline | B3-630 | 630 |  |
| NVIC_IABRn | register_index_d8 | B3-630 | 630 | 845 |
| NVIC_IPR0-NVIC_IPR123 | register_description_outline | B3-630 | 630 |  |
| NVIC_IPRn | register_index_d8 | B3-630 | 630 | 845 |
| MPU_TYPE | register_index_d8 | B3-636 | 636 | 845 |
| MPU_CTRL | register_index_d8 | B3-637 | 637 | 845 |
| MPU_RNR | register_index_d8 | B3-638 | 638 | 845 |
| MPU_RBAR | register_index_d8 | B3-639 | 639 | 845 |
| MPU_RASR | register_index_d8 | B3-640 | 640 | 845 |
| ID_PFR0 | register_index_d8 | B4-646 | 646 | 845 |
| ID_PFR1 | register_index_d8 | B4-646 | 646 | 845 |
| ID_DFR0 | register_index_d8 | B4-648 | 648 | 844 |
| ID_AFR0 | register_index_d8 | B4-649 | 649 | 844 |
| ID_MMFR0 | register_index_d8 | B4-650 | 650 | 845 |
| ID_MMFR1 | register_index_d8 | B4-651 | 651 | 845 |
| ID_MMFR2 | register_index_d8 | B4-651 | 651 | 845 |
| ID_MMFR3 | register_index_d8 | B4-651 | 651 | 845 |
| ID_ISAR0 | register_index_d8 | B4-654 | 654 | 845 |
| ID_ISAR1 | register_index_d8 | B4-655 | 655 | 845 |
| ID_ISAR2 | register_index_d8 | B4-657 | 657 | 845 |
| ID_ISAR3 | register_index_d8 | B4-658 | 658 | 845 |
| ID_ISAR4 | register_index_d8 | B4-659 | 659 | 845 |
| MVFR0 | register_index_d8 | B4-662 | 662 | 845 |
| MVFR1 | register_index_d8 | B4-663 | 663 | 845 |
| MVFR2 | register_description_outline | B4-664 | 664 |  |
| CLIDR | register_description_outline | B4-665 | 665 |  |
| CCSIDR | register_description_outline | B4-666 | 666 |  |
| CSSELR | register_description_outline | B4-667 | 667 |  |
| CTR | register_description_outline | B4-667 | 667 |  |
| DFSR | register_index_d8 | C1-699 | 699 | 847 |
| DHCSR | register_index_d8 | C1-700 | 700 | 847 |
| DCRSR | register_index_d8 | C1-703 | 703 | 847 |
| DCRDR | register_index_d8 | C1-704 | 704 | 847 |
| DEMCR | register_index_d8 | C1-706 | 706 | 847 |
| ITM_STIM0-ITM_STIM255 | register_description_outline | C1-714 | 714 |  |
| ITM_STIMn | register_index_d8 | C1-714 | 714 | 847 |
| ITM_TER0-ITM_TER7 | register_description_outline | C1-714 | 714 |  |
| ITM_TERn | register_index_d8 | C1-714 | 714 | 847 |
| ITM_TPR | register_index_d8 | C1-715 | 715 | 847 |
| ITM_TCR | register_index_d8 | C1-716 | 716 | 847 |
| DWT_CTRL | register_index_d8 | C1-737 | 737 | 847 |
| DWT_CPICNT | register_index_d8 | C1-741 | 741 | 847 |
| DWT_CYCCNT | register_index_d8 | C1-741 | 741 | 847 |
| DWT_EXCCNT | register_index_d8 | C1-742 | 742 | 847 |
| DWT_SLEEPCNT | register_index_d8 | C1-742 | 742 | 847 |
| DWT_LSUCNT | register_index_d8 | C1-743 | 743 | 847 |
| DWT_FOLDCNT | register_index_d8 | C1-744 | 744 | 847 |
| DWT_COMPn | register_description_outline | C1-745 | 745 |  |
| DWT_COMPx | register_index_d8 | C1-745 | 745 | 847 |
| DWT_MASKn | register_description_outline | C1-745 | 745 |  |
| DWT_MASKx | register_index_d8 | C1-745 | 745 | 847 |
| DWT_PCSR | register_index_d8 | C1-745 | 745 | 847 |
| DWT_FUNCTIONn | register_description_outline | C1-746 | 746 |  |
| DWT_FUNCTIONx | register_index_d8 | C1-746 | 746 | 847 |
| TPIU_CSPSR | register_index_d8 | C1-751 | 751 | 847 |
| TPIU_SSPSR | register_index_d8 | C1-751 | 751 | 848 |
| TPIU_ACPR | register_index_d8 | C1-752 | 752 | 847 |
| TPIU_SPPR | register_index_d8 | C1-752 | 752 | 848 |
| TPIU_TYPE | register_index_d8 | C1-753 | 753 | 848 |
| FP_CTRL | register_index_d8 | C1-756 | 756 | 847 |
| FP_COMPn | register_index_d8 | C1-758 | 758 | 847 |
| FP_REMAP | register_index_d8 | C1-758 | 758 | 847 |

## 11. Pseudocode Symbol Route Index

| Symbol | Index Pages | Definition Pages | Definition Sections | Route Kind |
| --- | --- | --- | --- | --- |
| ArchVersion() | 831 | 822 | D6.7.10 | index_and_definition |
| BKPTInstrDebugEvent() | 831 | 822 | D6.7.10 | index_and_definition |
| BreakPoint() |  | 822 | D6.7.10 | index_and_definition |
| CallSupervisor() | 831 | 822 | D6.7.10 | index_and_definition |
| ConditionPassed() | 831 | 178, 822 | A7.3.1, D6.7.10 | index_and_definition |
| ConsumptionOfSpeculativeDataBarrier() | 832 | 822 | D6.7.10 | index_and_definition |
| Coproc_Accepted() | 832 | 822 | D6.7.10 | index_and_definition |
| Coproc_DoneLoading() | 832 | 822 | D6.7.10 | index_and_definition |
| Coproc_DoneStoring() | 832 | 822 | D6.7.10 | index_and_definition |
| Coproc_GetOneWord() | 832 | 822 | D6.7.10 | index_and_definition |
| Coproc_GetTwoWords() | 832 | 823 | D6.7.20 | index_and_definition |
| Coproc_GetWordToStore() | 832 | 823 | D6.7.20 | index_and_definition |
| Coproc_InternalOperation() | 832 | 823 | D6.7.20 | index_and_definition |
| Coproc_SendLoadedWord() | 832 | 823 | D6.7.20 | index_and_definition |
| Coproc_SendOneWord() | 832 | 823 | D6.7.20 | index_and_definition |
| Coproc_SendTwoWords() | 832 | 823 | D6.7.20 | index_and_definition |
| DataMemoryBarrier() | 832 | 823 | D6.7.20 | index_and_definition |
| DataSynchronizationBarrier() | 832 | 823 | D6.7.20 | index_and_definition |
| EncodingSpecificOperations() | 833 | 804, 823 | D6.1, D6.7.20 | index_and_definition |
| GenerateCoprocessorException() | 834 | 823 | D6.7.20 | index_and_definition |
| GenerateIntegerZeroDivide() | 834 | 824 | D6.7.30 | index_and_definition |
| HaveDSPExt() | 834 | 824 | D6.7.30 | index_and_definition |
| HaveFPExt() | 834 | 824 | D6.7.30 | index_and_definition |
| Hint_Debug() | 834 | 824 | D6.7.30 | index_and_definition |
| Hint_PreloadData() | 835 | 824 | D6.7.30 | index_and_definition |
| Hint_PreloadInstr() | 835 | 824 | D6.7.30 | index_and_definition |
| Hint_SendEvent() | 835 | 824 | D6.7.30 | index_and_definition |
| Hint_Yield() | 835 | 824 | D6.7.30 | index_and_definition |
| InstructionSynchronizationBarrier() | 835 | 824 | D6.7.30 | index_and_definition |
| IntegerZeroDivideTrappingEnabled() | 835 | 824 | D6.7.30 | index_and_definition |
| ProcessorID() | 836 | 825 | D6.7.38 | index_and_definition |
| ResetSCSRegs() | 836 | 825 | D6.7.38 | index_and_definition |
| SerializeVFP() | 837 | 825 | D6.7.38 | index_and_definition |
| SetPending() |  | 825 | D6.7.38 | index_and_definition |
| SpeculativeSynchronizationBarrierToPA() | 837 | 825 | D6.7.38 | index_and_definition |
| SpeculativeSynchronizationBarrierToVA() | 838 | 825 | D6.7.38 | index_and_definition |
| ThisInstr() | 838 | 825 | D6.7.38 | index_and_definition |
| VFPExcBarrier() | 838 | 825 | D6.7.38 | index_and_definition |
| ALUWritePC() | 831 | 30 | A2.3.1 | index_and_definition |
| ASR() | 831 | 26 | A2.2.1 | index_and_definition |
| ASR_C() | 831 | 26 | A2.2.1 | index_and_definition |
| Abs() | 831 | 816 | D6.5.4 | index_and_definition |
| AddWithCarry() | 831 | 28 | A2.2.1 | index_and_definition |
| Align() | 831 | 817 | D6.5.4 | index_and_definition |
| BLXWritePC() | 831 | 30 | A2.3.1 | index_and_definition |
| BXWritePC() | 831 | 30, 31 | A2.3.1, A2.3.2 | index_and_definition |
| BigEndian() | 831 | 68 | A3.3.1 | index_and_definition |
| BigEndianReverse() | 831 | 585 | B2.3.6 | index_and_definition |
| BitCount() | 831 | 814 | D6.5.3 | index_and_definition |
| BranchTo() | 831 | 521 | B1.4.7 | index_and_definition |
| BranchWritePC() | 831 | 30 | A2.3.1 | index_and_definition |
| CheckPermission() | 831 | 587 | B2.3.8 | index_and_definition |
| CheckVFPEnabled() | 831 | 565 | B1.6.3 | index_and_definition |
| ClearEventRegister() | 831 | 561 | B1.5.18 | index_and_definition |
| ClearExclusiveByAddress() | 831 | 586 | B2.3.7 | index_and_definition |
| ClearExclusiveLocal() | 831 | 586 | B2.3.7 | index_and_definition |
| _Mem[] | 831 | 582 | B2.3.2 | index_and_definition |
| Consistent() | 832 | 804, 822 | D6.1, D6.7.10 | index_and_definition |
| CountLeadingSignBits() | 832 | 815 | D6.5.3 | index_and_definition |
| CountLeadingZeroBits() | 832 | 815 | D6.5.3 | index_and_definition |
| CurrentCond() | 832 | 178 | A7.3.1 | index_and_definition |
| CurrentModeIsPrivileged() | 832 | 512 | B1.3.1 | index_and_definition |
| D[] | 832 | 36 | A2.5.2 | index_and_definition |
| DataAddressMatch() | 832 | 723 | C1.8.1 | index_and_definition |
| Deactivate() | 832 | 539 | B1.5.8 | index_and_definition |
| DecodeImmShift() | 833 | 183 | A7.4.2 | index_and_definition |
| DefaultMemoryAttributes() | 833 | 588 | B2.3.10 | index_and_definition |
| DefaultPermissions() | 833 | 633 | B3.5.3 | index_and_definition |
| DefaultTEXDecode() | 833 | 588 | B2.3.10 | index_and_definition |
| DerivedLateArrival() | 833 | 547 | B1.5.11 | index_and_definition |
| EventRegistered() | 833 | 561 | B1.5.18 | index_and_definition |
| ExceptionActiveBitCount() | 833 | 539 | B1.5.8 | index_and_definition |
| ExceptionEntry() | 833 | 531 | B1.5.6 | index_and_definition |
| ExceptionIN() | 833 | 625 | B3.4.2 | index_and_definition |
| ExceptionOUT() | 833 | 539 | B1.5.8 | index_and_definition |
| ExceptionReturn() | 833 | 539 | B1.5.8 | index_and_definition |
| ExceptionTaken() | 833 | 531 | B1.5.6 | index_and_definition |
| ExclusiveMonitorsPass() | 833 | 586 | B2.3.7 | index_and_definition |
| ExecuteFPCheck() | 833 | 565 | B1.6.3 | index_and_definition |
| ExecutionPriority() | 833 | 528 | B1.5.4 | index_and_definition |
| FPAbs() | 833 | 47 | A2.5.4 | index_and_definition |
| FPAdd() | 833 | 53 | A2.5.4 | index_and_definition |
| FPCompare() | 833 | 53 | A2.5.4 | index_and_definition |
| FPDefaultNaN() | 833 | 46 | A2.5.4 | index_and_definition |
| FPDiv() | 833 | 54 | A2.5.4 | index_and_definition |
| FindPriv() | 833 | 583 | B2.3.4 | index_and_definition |
| FixedToFP() | 833 | 56 | A2.5.4 | index_and_definition |
| FPHalfToSingle() | 834 | 56 | A2.5.4 | index_and_definition |
| FPInfinity() | 834 | 46 | A2.5.4 | index_and_definition |
| FPMaxNormal() | 834 | 46 | A2.5.4 | index_and_definition |
| FPMul() | 834 | 54 | A2.5.4 | index_and_definition |
| FPMulAdd() | 834 | 55 | A2.5.4 | index_and_definition |
| FPNeg() | 834 | 47 | A2.5.4 | index_and_definition |
| FPProcessException() | 834 | 49 | A2.5.4 | index_and_definition |
| FPProcessNaN() | 834 | 49 | A2.5.4 | index_and_definition |
| FPProcessNaNs() | 834 | 49 | A2.5.4 | index_and_definition |
| FPProcessNaNs3() | 834 | 49 | A2.5.4 | index_and_definition |
| FPRound() | 834 | 50 | A2.5.4 | index_and_definition |
| FPSingleToHalf() | 834 | 56 | A2.5.4 | index_and_definition |
| FPSqrt() | 834 | 56 | A2.5.4 | index_and_definition |
| FPSub() | 834 | 53 | A2.5.4 | index_and_definition |
| FPToFixed() | 834 | 56 | A2.5.4 | index_and_definition |
| FPUnpack() | 834 | 47 | A2.5.4 | index_and_definition |
| FPZero() | 834 | 46 | A2.5.4 | index_and_definition |
| HighestSetBit() | 834 | 815 | D6.5.3 | index_and_definition |
| ITAdvance() | 835 | 180 | A7.3.3 | index_and_definition |
| InITBlock() | 835 | 180 | A7.3.3 | index_and_definition |
| InstrAddressMatch() | 835 | 723 | C1.8.1 | index_and_definition |
| Int() | 835 | 815 | D6.5.3 | index_and_definition |
| InterruptAssertion() | 835 | 625 | B3.4.2 | index_and_definition |
| IsExclusiveGlobal() | 835 | 586 | B2.3.7 | index_and_definition |
| IsExclusivelocal() | 835 | 586 | B2.3.7 | index_and_definition |
| IsOnes() | 835 | 814 | D6.5.3 | index_and_definition |
| IsOnesBit() | 835 | 814 | D6.5.3 | index_and_definition |
| IsZero() | 835 | 814 | D6.5.3 | index_and_definition |
| IsZeroBit() | 835 | 814 | D6.5.3 | index_and_definition |
| LastInITBlock() | 835 | 180 | A7.3.3 | index_and_definition |
| LateArrival() | 835 | 546 | B1.5.11 | index_and_definition |
| Len() | 835 | 813 | D6.5.3 | index_and_definition |
| LoadWritePC() | 835 | 30 | A2.3.1 | index_and_definition |
| LookUpSP() | 835 | 521 | B1.4.7 | index_and_definition |
| LowestSetBit() | 835 | 815 | D6.5.3 | index_and_definition |
| LSL() | 836 | 26 | A2.2.1 | index_and_definition |
| LSL_C() | 836 | 26 | A2.2.1 | index_and_definition |
| LSR() | 836 | 26 | A2.2.1 | index_and_definition |
| LSR_C() | 836 | 26, 27, 183 | A2.2.1, A7.4.2 | index_and_definition |
| MarkExclusiveGlobal() | 836 | 586 | B2.3.7 | index_and_definition |
| MarkExclusiveLocal() | 836 | 586 | B2.3.7 | index_and_definition |
| Max() | 836 | 817 | D6.5.4 | index_and_definition |
| MemA[] | 836 | 583 | B2.3.4 | index_and_definition |
| MemA_unpriv[] | 836 | 583 | B2.3.4 | index_and_definition |
| MemA_with_priv[] | 836 | 583 | B2.3.4 | index_and_definition |
| MemU[] | 836 | 65, 387, 388, 390, 391, 398, 399, 584 | A3.2.1, A7.7.161, A7.7.162, A7.7.163, A7.7.164, A7.7.170, A7.7.171, B2.3.5 | index_and_definition |
| MemU_unpriv[] | 836 | 584 | B2.3.5 | index_and_definition |
| MemU_with_priv[] | 836 | 584, 585 | B2.3.5, B2.3.6 | index_and_definition |
| Min() | 836 | 817 | D6.5.4 | index_and_definition |
| NOT() | 836 | 814 | D6.5.3 | index_and_definition |
| Ones() | 836 | 814 | D6.5.3 | index_and_definition |
| PopStack() | 836 | 539 | B1.5.8 | index_and_definition |
| PreserveFPState() | 836, 838 | 566 | B1.6.3 | index_and_definition |
| PushStack() | 836 | 531 | B1.5.6 | index_and_definition |
| R[] | 836 | 30, 521 | A2.3.1, B1.4.7 | index_and_definition |
| Replicate() | 836 | 814 | D6.5.3 | index_and_definition |
| ReturnAddress() | 836 | 531 | B1.5.6 | index_and_definition |
| ROR() | 837 | 27 | A2.2.1 | index_and_definition |
| ROR_C() | 837 | 26 | A2.2.1 | index_and_definition |
| RRX() | 837 | 26 | A2.2.1 | index_and_definition |
| RRX_C() | 837 | 26 | A2.2.1 | index_and_definition |
| RoundDown() | 837 | 817 | D6.5.4 | index_and_definition |
| RoundTowardsZero() | 837 | 817 | D6.5.4 | index_and_definition |
| RoundUp() | 837 | 817 | D6.5.4 | index_and_definition |
| SInt() | 837 | 815 | D6.5.3 | index_and_definition |
| S[] | 837 | 36 | A2.5.2 | index_and_definition |
| Sat() | 837 | 29 | A2.2.1 | index_and_definition |
| SatQ() | 837 | 29 | A2.2.1 | index_and_definition |
| SendEvent() | 837 | 561 | B1.5.18 | index_and_definition |
| SetEventRegister() | 837 | 561 | B1.5.18 | index_and_definition |
| SetExclusiveMonitors() | 837 | 586 | B2.3.7 | index_and_definition |
| Shift() | 837 | 183 | A7.4.2 | index_and_definition |
| Shift_C() | 837 | 183 | A7.4.2 | index_and_definition |
| SignExtend() | 837 | 815 | D6.5.3 | index_and_definition |
| SignedSat() | 837 | 29 | A2.2.1 | index_and_definition |
| SignedSatQ() | 837 | 29 | A2.2.1 | index_and_definition |
| SleepOnExit() | 837 | 541, 825 | B1.5.8, D6.7.38 | index_and_definition |
| Sqrt() | 838 | 817 | D6.5.4 | index_and_definition |
| StandardFPSCRValue() | 838 | 53 | A2.5.4 | index_and_definition |
| TailChain() | 838 | 549 | B1.5.12 | index_and_definition |
| TakePreserveFPException() | 838 | 566 | B1.6.3 | index_and_definition |
| TakeReset() | 838 | 530 | B1.5.5 | index_and_definition |
| ThumbExpandImm() | 838 | 139 | A5.3.2 | index_and_definition |
| ThumbExpandImmWithC() | 838 | 139 | A5.3.2 | index_and_definition |
| TopBit() | 838 | 813 | D6.5.3 | index_and_definition |
| UInt() | 838 | 815 | D6.5.3 | index_and_definition |
| UnsignedSat() | 838 | 29 | A2.2.1 | index_and_definition |
| UnsignedSatQ() | 838 | 29 | A2.2.1 | index_and_definition |
| UpdateFPCCR() | 838 | 531 | B1.5.6 | index_and_definition |
| VFPExpandImm() | 838 | 166 | A6.4.1 | index_and_definition |
| VFPSmallRegisterBank() | 838 | 36 | A2.5.2 | index_and_definition |
| ValidateAddress() | 838 | 633 | B3.5.3 | index_and_definition |
| WaitForEvent() | 838 | 561 | B1.5.18 | index_and_definition |
| WaitForInterrupt() | 838 | 563 | B1.5.19 | index_and_definition |
| WriteToRegField() | 839 | 625 | B3.4.2 | index_and_definition |
| ZeroExtend() | 839 | 815 | D6.5.3 | index_and_definition |
| Zeros() | 839 | 814 | D6.5.3 | index_and_definition |

## 12. Full Page Coverage Index

说明：本表展开 1-858 页，每页绑定 fallback chunk、sections_on_page、table/figure/instruction/register/pseudocode/block markers。

| PDF Page | Printed Label | Primary Section | Sections on Page | Fallback Chunk | Entities on Page | Multi-section |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | 1 |  | ARMv7-M Architecture Reference Manual | page:001 |  | False |
| 2 | ii |  | ARMv7-M Architecture Reference Manual | page:002 |  | False |
| 3 | iii |  | ARMv7-M Architecture Reference Manual | page:003 |  | False |
| 4 | iv |  | ARMv7-M Architecture Reference Manual | page:004 |  | False |
| 5 | A1-20 |  | Contents | page:005 |  | False |
| 6 | A3-87 |  | Contents | page:006 |  | False |
| 7 | B3-592 |  | Contents | page:007 |  | False |
| 8 | D5-798 |  | Contents | page:008 |  | False |
| 9 | ix |  | Preface | page:009 |  | False |
| 10 | A1-20 |  | Preface, About this manual | page:010 |  | False |
| 11 | xi |  | Preface, Using this manual, Part A, Application level architecture, Part B, System level architecture | page:011 |  | False |
| 12 | xii |  | Preface, Using this manual, Part C, Debug architecture, Part D, Appendices | page:012 |  | False |
| 13 | A7-173 |  | Preface, Conventions, Typographic conventions, Numbers, Pseudocode descriptions, Assembler syntax descriptions | page:013 |  | False |
| 14 | xiv |  | Preface, Further reading, Arm publications, Other publications | page:014 |  | False |
| 15 | xv |  | Preface, Feedback, Feedback on this book, Progressive Terminology Commitment | page:015 |  | False |
| 16 | xvi |  | Preface, Feedback, Progressive Terminology Commitment | page:016 |  | False |
| 17 | 17 |  | Application Level Architecture | page:017 |  | False |
| 18 | 18 |  | Application Level Architecture | page:018 |  | False |
| 19 | A1-19 | A1 | A1 | page:019 |  | False |
| 20 | A1-20 | A1.1 | A1, A1.1 | page:020 |  | True |
| 21 | A1-21 | A1.2.1 | A1, A1.2, A1.2.1 | page:021 |  | True |
| 22 | A1-22 | A1.3 | A1, A1.3 | page:022 | T:Table A1-1 | True |
| 23 | A2-23 | A2 | A2 | page:023 |  | False |
| 24 | A2-24 | A2.1.1 | A2, A2.1, A2.1.1 | page:024 |  | True |
| 25 | A2-25 | A2.2.1 | A2, A2.2, A2.2.1 | page:025 |  | True |
| 26 | A2-26 | A2.2.1 | A2, A2.2, A2.2.1 | page:026 | P:ASR(),ASR_C(),LSL(),LSL_C(),LSR(),LSR_C(),ROR_C(),RRX()... | True |
| 27 | A2-27 | A2.2.1 | A2, A2.2, A2.2.1 | page:027 | P:LSR_C(),ROR() | True |
| 28 | A2-28 | A2.2.1 | A2, A2.2, A2.2.1 | page:028 | P:AddWithCarry() | True |
| 29 | A2-29 | A2.2.1 | A2, A2.2, A2.2.1 | page:029 | P:Sat(),SatQ(),SignedSat(),SignedSatQ(),UnsignedSat(),UnsignedSatQ() | True |
| 30 | A2-30 | A2.3.1 | A2, A2.3, A2.3.1 | page:030 | P:ALUWritePC(),BLXWritePC(),BXWritePC(),BranchWritePC(),LoadWritePC(),R[] | True |
| 31 | A2-31 | A2.3.2 | A2, A2.3, A2.3.2 | page:031 | P:BXWritePC() | True |
| 32 | A2-32 | A2.3.4 | A2, A2.3, A2.3.3, A2.3.4 | page:032 |  | True |
| 33 | A2-33 | A2.4.1 | A2, A2.4, A2.4.1 | page:033 |  | True |
| 34 | A2-34 | A2.5.1 | A2, A2.5, A2.5.1 | page:034 |  | True |
| 35 | A2-35 | A2.5.2 | A2, A2.5, A2.5.2 | page:035 | T:Table A2-1; F:Figure A2-1 | True |
| 36 | A2-36 | A2.5.2 | A2, A2.5, A2.5.2 | page:036 | P:D[],S[],VFPSmallRegisterBank() | True |
| 37 | A2-37 | A2.5.3 | A2, A2.5, A2.5.3 | page:037 | R:FPSCR | True |
| 38 | A2-38 | A2.5.4 | A2, A2.5, A2.5.4 | page:038 |  | True |
| 39 | A2-39 | A2.5.4 | A2, A2.5, A2.5.4 | page:039 |  | True |
| 40 | A2-40 | A2.5.4 | A2, A2.5, A2.5.4 | page:040 |  | True |
| 41 | A2-41 | A2.5.4 | A2, A2.5, A2.5.4 | page:041 |  | True |
| 42 | A2-42 | A2.5.4 | A2, A2.5, A2.5.4 | page:042 |  | True |
| 43 | A2-43 | A2.5.4 | A2, A2.5, A2.5.4 | page:043 |  | True |
| 44 | A2-44 | A2.5.4 | A2, A2.5, A2.5.4 | page:044 | T:Table A2-2 | True |
| 45 | A2-45 | A2.5.4 | A2, A2.5, A2.5.4 | page:045 | T:Table A2-3 | True |
| 46 | A2-46 | A2.5.4 | A2, A2.5, A2.5.4 | page:046 | P:FPDefaultNaN(),FPInfinity(),FPMaxNormal(),FPZero() | True |
| 47 | A2-47 | A2.5.4 | A2, A2.5, A2.5.4 | page:047 | P:FPAbs(),FPNeg(),FPUnpack() | True |
| 48 | A2-48 | A2.5.4 | A2, A2.5, A2.5.4 | page:048 |  | True |
| 49 | A2-49 | A2.5.4 | A2, A2.5, A2.5.4 | page:049 | P:FPProcessException(),FPProcessNaN(),FPProcessNaNs(),FPProcessNaNs3() | True |
| 50 | A2-50 | A2.5.4 | A2, A2.5, A2.5.4 | page:050 | P:FPRound() | True |
| 51 | A2-51 | A2.5.4 | A2, A2.5, A2.5.4 | page:051 |  | True |
| 52 | A2-52 | A2.5.4 | A2, A2.5, A2.5.4 | page:052 |  | True |
| 53 | A2-53 | A2.5.4 | A2, A2.5, A2.5.4 | page:053 | T:Table A2-4; P:FPAdd(),FPCompare(),FPSub(),StandardFPSCRValue() | True |
| 54 | A2-54 | A2.5.4 | A2, A2.5, A2.5.4 | page:054 | P:FPDiv(),FPMul() | True |
| 55 | A2-55 | A2.5.4 | A2, A2.5, A2.5.4 | page:055 | P:FPMulAdd() | True |
| 56 | A2-56 | A2.5.4 | A2, A2.5, A2.5.4 | page:056 | P:FixedToFP(),FPHalfToSingle(),FPSingleToHalf(),FPSqrt(),FPToFixed() | True |
| 57 | A2-57 | A2.5.4 | A2, A2.5, A2.5.4 | page:057 |  | True |
| 58 | A2-58 | A2.5.4 | A2, A2.5, A2.5.4 | page:058 |  | True |
| 59 | A2-59 | A2.5.4 | A2, A2.5, A2.5.4 | page:059 |  | True |
| 60 | A2-60 | A2.5.4 | A2, A2.5, A2.5.4 | page:060 |  | True |
| 61 | A2-61 | A2.6 | A2, A2.6 | page:061 |  | True |
| 62 | A2-62 | A2.6 | A2, A2.6 | page:062 |  | True |
| 63 | A3-63 | A3 | A3 | page:063 |  | False |
| 64 | A3-64 | A3.1 | A3, A3.1 | page:064 |  | True |
| 65 | A3-65 | A3.2.1 | A3, A3.2, A3.2.1 | page:065 | P:MemU[] | True |
| 66 | A3-66 | A3.2.1 | A3, A3.2, A3.2.1 | page:066 |  | True |
| 67 | A3-67 | A3.3 | A3, A3.3 | page:067 | F:Figure A3-1,Figure A3-2,Figure A3-3 | True |
| 68 | A3-68 | A3.3.1 | A3, A3.3, A3.3.1 | page:068 | F:Figure A3-4,Figure A3-5; P:BigEndian() | True |
| 69 | A3-69 | A3.3.3 | A3, A3.3, A3.3.2, A3.3.3 | page:069 | T:Table A3-1 | True |
| 70 | A3-70 | A3.4.1 | A3, A3.4, A3.4.1 | page:070 |  | True |
| 71 | A3-71 | A3.4.1 | A3, A3.4, A3.4.1 | page:071 | F:Figure A3-6 | True |
| 72 | A3-72 | A3.4.2 | A3, A3.4, A3.4.2 | page:072 | T:Table A3-2 | True |
| 73 | A3-73 | A3.4.2 | A3, A3.4, A3.4.2 | page:073 |  | True |
| 74 | A3-74 | A3.4.2 | A3, A3.4, A3.4.2 | page:074 | T:Table A3-3; F:Figure A3-7 | True |
| 75 | A3-75 | A3.4.3 | A3, A3.4, A3.4.2, A3.4.3 | page:075 | T:Table A3-3 | True |
| 76 | A3-76 | A3.4.5 | A3, A3.4, A3.4.4, A3.4.5 | page:076 |  | True |
| 77 | A3-77 | A3.4.6 | A3, A3.4, A3.4.6 | page:077 |  | True |
| 78 | A3-78 | A3.5.1 | A3, A3.5, A3.5.1 | page:078 |  | True |
| 79 | A3-79 | A3.5.3 | A3, A3.5, A3.5.2, A3.5.3 | page:079 | T:Table A3-4 | True |
| 80 | A3-80 | A3.5.4 | A3, A3.5, A3.5.4 | page:080 |  | True |
| 81 | A3-81 | A3.5.4 | A3, A3.5, A3.5.4 | page:081 |  | True |
| 82 | A3-82 | A3.5.5 | A3, A3.5, A3.5.5 | page:082 |  | True |
| 83 | A3-83 | A3.5.7 | A3, A3.5, A3.5.6, A3.5.7 | page:083 |  | True |
| 84 | A3-84 | A3.5.7 | A3, A3.5, A3.5.7 | page:084 |  | True |
| 85 | A3-85 | A3.5.7 | A3, A3.5, A3.5.7 | page:085 |  | True |
| 86 | A3-86 | A3.5.7 | A3, A3.5, A3.5.7 | page:086 |  | True |
| 87 | A3-87 | A3.6.2 | A3, A3.6, A3.6.1, A3.6.2 | page:087 |  | True |
| 88 | A3-88 | A3.6.2 | A3, A3.6, A3.6.2 | page:088 |  | True |
| 89 | A3-89 | A3.7.1 | A3, A3.7, A3.7.1 | page:089 |  | True |
| 90 | A3-90 | A3.7.1 | A3, A3.7, A3.7.1 | page:090 |  | True |
| 91 | A3-91 | A3.7.2 | A3, A3.7, A3.7.2 | page:091 |  | True |
| 92 | A3-92 | A3.7.3 | A3, A3.7, A3.7.3 | page:092 | F:Figure A3-8 | True |
| 93 | A3-93 | A3.7.3 | A3, A3.7, A3.7.3 | page:093 |  | True |
| 94 | A3-94 | A3.7.3 | A3, A3.7, A3.7.3 | page:094 |  | True |
| 95 | A3-95 | A3.7.3 | A3, A3.7, A3.7.3 | page:095 |  | True |
| 96 | A3-96 | A3.7.3 | A3, A3.7, A3.7.3 | page:096 |  | True |
| 97 | A3-97 | A3.8.2 | A3, A3.8, A3.8.1, A3.8.2 | page:097 | F:Figure A3-9 | True |
| 98 | A3-98 | A3.8.3 | A3, A3.8, A3.8.3 | page:098 |  | True |
| 99 | A3-99 | A3.8.4 | A3, A3.8, A3.8.4 | page:099 |  | True |
| 100 | A3-100 | A3.8.4 | A3, A3.8, A3.8.4 | page:100 |  | True |
| 101 | A4-101 | A4 | A4 | page:101 |  | False |
| 102 | A4-102 | A4.1.1 | A4, A4.1, A4.1.1 | page:102 |  | True |
| 103 | A4-103 | A4.1.2 | A4, A4.1, A4.1.2 | page:103 |  | True |
| 104 | A4-104 | A4.2.2 | A4, A4.2, A4.2.1, A4.2.2 | page:104 |  | True |
| 105 | A4-105 | A4.2.2 | A4, A4.2, A4.2.2 | page:105 |  | True |
| 106 | A4-106 | A4.3 | A4, A4.3 | page:106 | T:Table A4-1 | True |
| 107 | A4-107 | A4.4.1 | A4, A4.4, A4.4.1 | page:107 | T:Table A4-2 | True |
| 108 | A4-108 | A4.4.2 | A4, A4.4, A4.4.1, A4.4.2 | page:108 | T:Table A4-2,Table A4-3 | True |
| 109 | A4-109 | A4.4.3 | A4, A4.4, A4.4.3 | page:109 | T:Table A4-4,Table A4-5,Table A4-6 | True |
| 110 | A4-110 | A4.4.4 | A4, A4.4, A4.4.3, A4.4.4 | page:110 | T:Table A4-6,Table A4-10,Table A4-7,Table A4-8,Table A4-9 | True |
| 111 | A4-111 | A4.4.5 | A4, A4.4, A4.4.5 | page:111 | T:Table A4-11,Table A4-12,Table A4-13 | True |
| 112 | A4-112 | A4.4.7 | A4, A4.4, A4.4.6, A4.4.7 | page:112 | T:Table A4-14 | True |
| 113 | A4-113 | A4.4.8 | A4, A4.4, A4.4.7, A4.4.8 | page:113 | T:Table A4-14,Table A4-15,Table A4-16 | True |
| 114 | A4-114 | A4.5 | A4, A4.5 | page:114 |  | True |
| 115 | A4-115 | A4.6.4 | A4, A4.6, A4.6.1, A4.6.2, A4.6.3, A4.6.4 | page:115 | T:Table A4-17 | True |
| 116 | A4-116 | A4.6.5 | A4, A4.6, A4.6.5 | page:116 |  | True |
| 117 | A4-117 | A4.7.1 | A4, A4.7, A4.7.1 | page:117 | T:Table A4-18 | True |
| 118 | A4-118 | A4.8 | A4, A4.8 | page:118 | T:Table A4-19 | True |
| 119 | A4-119 | A4.9 | A4, A4.9 | page:119 |  | True |
| 120 | A4-120 | A4.10 | A4, A4.10 | page:120 |  | True |
| 121 | A4-121 | A4.11 | A4, A4.11 | page:121 | T:Table A4-20 | True |
| 122 | A4-122 | A4.12 | A4, A4.12 | page:122 | T:Table A4-21 | True |
| 123 | A4-123 | A4.13 | A4, A4.13 | page:123 | T:Table A4-22 | True |
| 124 | A4-124 | A4.13 | A4, A4.13 | page:124 |  | True |
| 125 | A5-125 | A5 | A5 | page:125 |  | False |
| 126 | A5-126 | A5.1.2 | A5, A5.1, A5.1.1, A5.1.2 | page:126 |  | True |
| 127 | A5-127 | A5.1.3 | A5, A5.1, A5.1.3 | page:127 |  | True |
| 128 | A5-128 | A5.1.3 | A5, A5.1, A5.1.3 | page:128 |  | True |
| 129 | A5-129 | A5.2 | A5, A5.2 | page:129 | T:Table A5-1 | True |
| 130 | A5-130 | A5.2.1 | A5, A5.2, A5.2.1 | page:130 | T:Table A5-2 | True |
| 131 | A5-131 | A5.2.2 | A5, A5.2, A5.2.2 | page:131 | T:Table A5-3 | True |
| 132 | A5-132 | A5.2.3 | A5, A5.2, A5.2.3 | page:132 | T:Table A5-4 | True |
| 133 | A5-133 | A5.2.4 | A5, A5.2, A5.2.4 | page:133 | T:Table A5-5 | True |
| 134 | A5-134 | A5.2.5 | A5, A5.2, A5.2.5 | page:134 | T:Table A5-6 | True |
| 135 | A5-135 | A5.2.5 | A5, A5.2, A5.2.5 | page:135 | T:Table A5-7 | True |
| 136 | A5-136 | A5.2.6 | A5, A5.2, A5.2.6 | page:136 | T:Table A5-8 | True |
| 137 | A5-137 | A5.3 | A5, A5.3 | page:137 | T:Table A5-9 | True |
| 138 | A5-138 | A5.3.1 | A5, A5.3, A5.3.1 | page:138 | T:Table A5-10 | True |
| 139 | A5-139 | A5.3.2 | A5, A5.3, A5.3.2 | page:139 | T:Table A5-11; P:ThumbExpandImm(),ThumbExpandImmWithC() | True |
| 140 | A5-140 | A5.3.2 | A5, A5.3, A5.3.2 | page:140 |  | True |
| 141 | A5-141 | A5.3.3 | A5, A5.3, A5.3.3 | page:141 | T:Table A5-12 | True |
| 142 | A5-142 | A5.3.4 | A5, A5.3, A5.3.4 | page:142 | T:Table A5-13 | True |
| 143 | A5-143 | A5.3.4 | A5, A5.3, A5.3.4 | page:143 | T:Table A5-14,Table A5-15 | True |
| 144 | A5-144 | A5.3.5 | A5, A5.3, A5.3.5 | page:144 | T:Table A5-16 | True |
| 145 | A5-145 | A5.3.6 | A5, A5.3, A5.3.6 | page:145 | T:Table A5-17 | True |
| 146 | A5-146 | A5.3.7 | A5, A5.3, A5.3.7 | page:146 | T:Table A5-18 | True |
| 147 | A5-147 | A5.3.8 | A5, A5.3, A5.3.8 | page:147 | T:Table A5-19 | True |
| 148 | A5-148 | A5.3.9 | A5, A5.3, A5.3.9 | page:148 | T:Table A5-20 | True |
| 149 | A5-149 | A5.3.10 | A5, A5.3, A5.3.10 | page:149 | T:Table A5-21 | True |
| 150 | A5-150 | A5.3.11 | A5, A5.3, A5.3.11 | page:150 | T:Table A5-22 | True |
| 151 | A5-151 | A5.3.11 | A5, A5.3, A5.3.11 | page:151 | T:Table A5-23 | True |
| 152 | A5-152 | A5.3.13 | A5, A5.3, A5.3.12, A5.3.13 | page:152 | T:Table A5-24 | True |
| 153 | A5-153 | A5.3.14 | A5, A5.3, A5.3.14 | page:153 | T:Table A5-25 | True |
| 154 | A5-154 | A5.3.14 | A5, A5.3, A5.3.14 | page:154 | T:Table A5-26 | True |
| 155 | A5-155 | A5.3.15 | A5, A5.3, A5.3.15 | page:155 | T:Table A5-27 | True |
| 156 | A5-156 | A5.3.17 | A5, A5.3, A5.3.16, A5.3.17 | page:156 | T:Table A5-28 | True |
| 157 | A5-157 | A5.3.17 | A5, A5.3, A5.3.17 | page:157 | T:Table A5-29 | True |
| 158 | A5-158 | A5.3.18 | A5, A5.3, A5.3.18 | page:158 | T:Table A5-30 | True |
| 159 | A6-159 | A6 | A6 | page:159 |  | False |
| 160 | A6-160 | A6.1 | A6, A6.1 | page:160 |  | True |
| 161 | A6-161 | A6.2.1 | A6, A6.2, A6.2.1 | page:161 | T:Table A6-1 | True |
| 162 | A6-162 | A6.2.2 | A6, A6.2, A6.2.2 | page:162 | T:Table A6-2 | True |
| 163 | A6-163 | A6.2.3 | A6, A6.2, A6.2.3 | page:163 | T:Table A6-3 | True |
| 164 | A6-164 | A6.3 | A6, A6.3 | page:164 | T:Table A6-4 | True |
| 165 | A6-165 | A6.4 | A6, A6.4 | page:165 | T:Table A6-5 | True |
| 166 | A6-166 | A6.4.1 | A6, A6.4, A6.4.1 | page:166 | T:Table A6-5,Table A6-6; P:VFPExpandImm() | True |
| 167 | A6-167 | A6.5 | A6, A6.5 | page:167 | T:Table A6-7 | True |
| 168 | A6-168 | A6.6 | A6, A6.6 | page:168 | T:Table A6-8 | True |
| 169 | A6-169 | A6.7 | A6, A6.7 | page:169 | T:Table A6-9 | True |
| 170 | A6-170 | A6.7 | A6, A6.7 | page:170 |  | True |
| 171 | A7-171 | A7 | A7 | page:171 |  | False |
| 172 | A7-172 | A7.1.2 | A7, A7.1, A7.1.1, A7.1.2 | page:172 |  | True |
| 173 | A7-173 | A7.1.4 | A7, A7.1, A7.1.3, A7.1.4 | page:173 |  | True |
| 174 | A7-174 | A7.1.4 | A7, A7.1, A7.1.4 | page:174 |  | True |
| 175 | A7-175 | A7.1.5 | A7, A7.1, A7.1.5 | page:175 |  | True |
| 176 | A7-176 | A7.1.7 | A7, A7.1, A7.1.6, A7.1.7 | page:176 |  | True |
| 177 | A7-177 | A7.2 | A7, A7.2 | page:177 |  | True |
| 178 | A7-178 | A7.3.1 | A7, A7.3, A7.3.1 | page:178 | T:Table A7-1; P:ConditionPassed(),CurrentCond() | True |
| 179 | A7-179 | A7.3.3 | A7, A7.3, A7.3.2, A7.3.3 | page:179 |  | True |
| 180 | A7-180 | A7.3.3 | A7, A7.3, A7.3.3 | page:180 | T:Table A7-2; P:ITAdvance(),InITBlock(),LastInITBlock() | True |
| 181 | A7-181 | A7.3.3 | A7, A7.3, A7.3.3 | page:181 |  | True |
| 182 | A7-182 | A7.4.1 | A7, A7.4, A7.4.1 | page:182 |  | True |
| 183 | A7-183 | A7.4.2 | A7, A7.4, A7.4.2 | page:183 | P:DecodeImmShift(),LSR_C(),Shift(),Shift_C() | True |
| 184 | A7-184 | A7.5 | A7, A7.5 | page:184 |  | True |
| 185 | A7-185 | A7.6.2 | A7, A7.6, A7.6.1, A7.6.2 | page:185 |  | True |
| 186 | A7-186 | A7.7 | A7, A7.7 | page:186 |  | True |
| 187 | A7-187 | A7.7.1 | A7, A7.7, A7.7.1 | page:187 | I:A7.7.1 | True |
| 188 | A7-188 | A7.7.2 | A7, A7.7, A7.7.2 | page:188 | I:A7.7.2 | True |
| 189 | A7-189 | A7.7.2 | A7, A7.7, A7.7.2 | page:189 | I:A7.7.2 | True |
| 190 | A7-190 | A7.7.3 | A7, A7.7, A7.7.3 | page:190 | I:A7.7.3 | True |
| 191 | A7-191 | A7.7.3 | A7, A7.7, A7.7.3 | page:191 | I:A7.7.3 | True |
| 192 | A7-192 | A7.7.4 | A7, A7.7, A7.7.4 | page:192 | I:A7.7.4 | True |
| 193 | A7-193 | A7.7.4 | A7, A7.7, A7.7.4 | page:193 | I:A7.7.4 | True |
| 194 | A7-194 | A7.7.5 | A7, A7.7, A7.7.5 | page:194 | I:A7.7.5 | True |
| 195 | A7-195 | A7.7.5 | A7, A7.7, A7.7.5 | page:195 | I:A7.7.5 | True |
| 196 | A7-196 | A7.7.6 | A7, A7.7, A7.7.6 | page:196 | I:A7.7.6 | True |
| 197 | A7-197 | A7.7.6 | A7, A7.7, A7.7.6 | page:197 | I:A7.7.6 | True |
| 198 | A7-198 | A7.7.7 | A7, A7.7, A7.7.7 | page:198 | I:A7.7.7 | True |
| 199 | A7-199 | A7.7.7 | A7, A7.7, A7.7.7 | page:199 | I:A7.7.7 | True |
| 200 | A7-200 | A7.7.8 | A7, A7.7, A7.7.8 | page:200 | I:A7.7.8 | True |
| 201 | A7-201 | A7.7.9 | A7, A7.7, A7.7.9 | page:201 | I:A7.7.9 | True |
| 202 | A7-202 | A7.7.9 | A7, A7.7, A7.7.9 | page:202 | I:A7.7.9 | True |
| 203 | A7-203 | A7.7.10 | A7, A7.7, A7.7.10 | page:203 | I:A7.7.10 | True |
| 204 | A7-204 | A7.7.11 | A7, A7.7, A7.7.11 | page:204 | I:A7.7.11 | True |
| 205 | A7-205 | A7.7.12 | A7, A7.7, A7.7.12 | page:205 | I:A7.7.12 | True |
| 206 | A7-206 | A7.7.12 | A7, A7.7, A7.7.12 | page:206 | I:A7.7.12 | True |
| 207 | A7-207 | A7.7.13 | A7, A7.7, A7.7.13 | page:207 | I:A7.7.13 | True |
| 208 | A7-208 | A7.7.14 | A7, A7.7, A7.7.14 | page:208 | I:A7.7.14 | True |
| 209 | A7-209 | A7.7.15 | A7, A7.7, A7.7.15 | page:209 | I:A7.7.15 | True |
| 210 | A7-210 | A7.7.16 | A7, A7.7, A7.7.16 | page:210 | I:A7.7.16 | True |
| 211 | A7-211 | A7.7.16 | A7, A7.7, A7.7.16 | page:211 | I:A7.7.16 | True |
| 212 | A7-212 | A7.7.17 | A7, A7.7, A7.7.17 | page:212 | I:A7.7.17 | True |
| 213 | A7-213 | A7.7.18 | A7, A7.7, A7.7.18 | page:213 | I:A7.7.18 | True |
| 214 | A7-214 | A7.7.19 | A7, A7.7, A7.7.19 | page:214 | I:A7.7.19 | True |
| 215 | A7-215 | A7.7.20 | A7, A7.7, A7.7.20 | page:215 | I:A7.7.20 | True |
| 216 | A7-216 | A7.7.21 | A7, A7.7, A7.7.21 | page:216 | I:A7.7.21 | True |
| 217 | A7-217 | A7.7.22 | A7, A7.7, A7.7.22 | page:217 | I:A7.7.22 | True |
| 218 | A7-218 | A7.7.22 | A7, A7.7, A7.7.22 | page:218 | I:A7.7.22 | True |
| 219 | A7-219 | A7.7.23 | A7, A7.7, A7.7.23 | page:219 | I:A7.7.23 | True |
| 220 | A7-220 | A7.7.24 | A7, A7.7, A7.7.24 | page:220 | I:A7.7.24 | True |
| 221 | A7-221 | A7.7.25 | A7, A7.7, A7.7.25 | page:221 | I:A7.7.25 | True |
| 222 | A7-222 | A7.7.26 | A7, A7.7, A7.7.26 | page:222 | I:A7.7.26 | True |
| 223 | A7-223 | A7.7.27 | A7, A7.7, A7.7.27 | page:223 | I:A7.7.27 | True |
| 224 | A7-224 | A7.7.28 | A7, A7.7, A7.7.28 | page:224 | I:A7.7.28 | True |
| 225 | A7-225 | A7.7.28 | A7, A7.7, A7.7.28 | page:225 | I:A7.7.28 | True |
| 226 | A7-226 | A7.7.29 | A7, A7.7, A7.7.29 | page:226 | I:A7.7.29 | True |
| 227 | A7-227 | A7.7.30 | A7, A7.7, A7.7.30 | page:227 | I:A7.7.30 | True |
| 228 | A7-228 | A7.7.31 | A7, A7.7, A7.7.31 | page:228 | I:A7.7.31 | True |
| 229 | A7-229 | A7.7.32 | A7, A7.7, A7.7.32 | page:229 | I:A7.7.32 | True |
| 230 | A7-230 | A7.7.33 | A7, A7.7, A7.7.33 | page:230 | I:A7.7.33 | True |
| 231 | A7-231 | A7.7.34 | A7, A7.7, A7.7.34 | page:231 | I:A7.7.34 | True |
| 232 | A7-232 | A7.7.35 | A7, A7.7, A7.7.35 | page:232 | I:A7.7.35 | True |
| 233 | A7-233 | A7.7.36 | A7, A7.7, A7.7.36 | page:233 | I:A7.7.36 | True |
| 234 | A7-234 | A7.7.36 | A7, A7.7, A7.7.36 | page:234 | I:A7.7.36 | True |
| 235 | A7-235 | A7.7.37 | A7, A7.7, A7.7.37 | page:235 | I:A7.7.37 | True |
| 236 | A7-236 | A7.7.38 | A7, A7.7, A7.7.38 | page:236 | T:Table A7-3; I:A7.7.38 | True |
| 237 | A7-237 | A7.7.38 | A7, A7.7, A7.7.38 | page:237 | T:Table A7-3; I:A7.7.38 | True |
| 238 | A7-238 | A7.7.39 | A7, A7.7, A7.7.39 | page:238 | I:A7.7.39 | True |
| 239 | A7-239 | A7.7.39 | A7, A7.7, A7.7.39 | page:239 | I:A7.7.39 | True |
| 240 | A7-240 | A7.7.40 | A7, A7.7, A7.7.40 | page:240 | I:A7.7.40 | True |
| 241 | A7-241 | A7.7.40 | A7, A7.7, A7.7.40 | page:241 | I:A7.7.40 | True |
| 242 | A7-242 | A7.7.41 | A7, A7.7, A7.7.41 | page:242 | I:A7.7.41 | True |
| 243 | A7-243 | A7.7.41 | A7, A7.7, A7.7.41 | page:243 | I:A7.7.41 | True |
| 244 | A7-244 | A7.7.42 | A7, A7.7, A7.7.42 | page:244 | I:A7.7.42 | True |
| 245 | A7-245 | A7.7.42 | A7, A7.7, A7.7.42 | page:245 | I:A7.7.42 | True |
| 246 | A7-246 | A7.7.43 | A7, A7.7, A7.7.43 | page:246 | I:A7.7.43 | True |
| 247 | A7-247 | A7.7.43 | A7, A7.7, A7.7.43 | page:247 | I:A7.7.43 | True |
| 248 | A7-248 | A7.7.44 | A7, A7.7, A7.7.44 | page:248 | I:A7.7.44 | True |
| 249 | A7-249 | A7.7.44 | A7, A7.7, A7.7.44 | page:249 | I:A7.7.44 | True |
| 250 | A7-250 | A7.7.45 | A7, A7.7, A7.7.45 | page:250 | I:A7.7.45 | True |
| 251 | A7-251 | A7.7.45 | A7, A7.7, A7.7.45 | page:251 | I:A7.7.45 | True |
| 252 | A7-252 | A7.7.46 | A7, A7.7, A7.7.46 | page:252 | I:A7.7.46 | True |
| 253 | A7-253 | A7.7.46 | A7, A7.7, A7.7.46 | page:253 | I:A7.7.46 | True |
| 254 | A7-254 | A7.7.47 | A7, A7.7, A7.7.47 | page:254 | I:A7.7.47 | True |
| 255 | A7-255 | A7.7.48 | A7, A7.7, A7.7.48 | page:255 | I:A7.7.48 | True |
| 256 | A7-256 | A7.7.49 | A7, A7.7, A7.7.49 | page:256 | I:A7.7.49 | True |
| 257 | A7-257 | A7.7.50 | A7, A7.7, A7.7.50 | page:257 | I:A7.7.50 | True |
| 258 | A7-258 | A7.7.50 | A7, A7.7, A7.7.50 | page:258 | I:A7.7.50 | True |
| 259 | A7-259 | A7.7.51 | A7, A7.7, A7.7.51 | page:259 | I:A7.7.51 | True |
| 260 | A7-260 | A7.7.51 | A7, A7.7, A7.7.51 | page:260 | I:A7.7.51 | True |
| 261 | A7-261 | A7.7.52 | A7, A7.7, A7.7.52 | page:261 | I:A7.7.52 | True |
| 262 | A7-262 | A7.7.53 | A7, A7.7, A7.7.53 | page:262 | I:A7.7.53 | True |
| 263 | A7-263 | A7.7.54 | A7, A7.7, A7.7.54 | page:263 | I:A7.7.54 | True |
| 264 | A7-264 | A7.7.55 | A7, A7.7, A7.7.55 | page:264 | I:A7.7.55 | True |
| 265 | A7-265 | A7.7.55 | A7, A7.7, A7.7.55 | page:265 | I:A7.7.55 | True |
| 266 | A7-266 | A7.7.56 | A7, A7.7, A7.7.56 | page:266 | I:A7.7.56 | True |
| 267 | A7-267 | A7.7.57 | A7, A7.7, A7.7.57 | page:267 | I:A7.7.57 | True |
| 268 | A7-268 | A7.7.57 | A7, A7.7, A7.7.57 | page:268 | I:A7.7.57 | True |
| 269 | A7-269 | A7.7.58 | A7, A7.7, A7.7.58 | page:269 | I:A7.7.58 | True |
| 270 | A7-270 | A7.7.59 | A7, A7.7, A7.7.59 | page:270 | I:A7.7.59 | True |
| 271 | A7-271 | A7.7.59 | A7, A7.7, A7.7.59 | page:271 | I:A7.7.59 | True |
| 272 | A7-272 | A7.7.60 | A7, A7.7, A7.7.60 | page:272 | I:A7.7.60 | True |
| 273 | A7-273 | A7.7.61 | A7, A7.7, A7.7.61 | page:273 | I:A7.7.61 | True |
| 274 | A7-274 | A7.7.62 | A7, A7.7, A7.7.62 | page:274 | I:A7.7.62 | True |
| 275 | A7-275 | A7.7.63 | A7, A7.7, A7.7.63 | page:275 | I:A7.7.63 | True |
| 276 | A7-276 | A7.7.63 | A7, A7.7, A7.7.63 | page:276 | I:A7.7.63 | True |
| 277 | A7-277 | A7.7.64 | A7, A7.7, A7.7.64 | page:277 | I:A7.7.64 | True |
| 278 | A7-278 | A7.7.65 | A7, A7.7, A7.7.65 | page:278 | I:A7.7.65 | True |
| 279 | A7-279 | A7.7.65 | A7, A7.7, A7.7.65 | page:279 | I:A7.7.65 | True |
| 280 | A7-280 | A7.7.66 | A7, A7.7, A7.7.66 | page:280 | I:A7.7.66 | True |
| 281 | A7-281 | A7.7.67 | A7, A7.7, A7.7.67 | page:281 | I:A7.7.67 | True |
| 282 | A7-282 | A7.7.68 | A7, A7.7, A7.7.68 | page:282 | I:A7.7.68 | True |
| 283 | A7-283 | A7.7.69 | A7, A7.7, A7.7.69 | page:283 | I:A7.7.69 | True |
| 284 | A7-284 | A7.7.70 | A7, A7.7, A7.7.70 | page:284 | I:A7.7.70 | True |
| 285 | A7-285 | A7.7.71 | A7, A7.7, A7.7.71 | page:285 | I:A7.7.71 | True |
| 286 | A7-286 | A7.7.72 | A7, A7.7, A7.7.72 | page:286 | I:A7.7.72 | True |
| 287 | A7-287 | A7.7.72 | A7, A7.7, A7.7.72 | page:287 | I:A7.7.72 | True |
| 288 | A7-288 | A7.7.73 | A7, A7.7, A7.7.73 | page:288 | I:A7.7.73 | True |
| 289 | A7-289 | A7.7.74 | A7, A7.7, A7.7.74 | page:289 | I:A7.7.74 | True |
| 290 | A7-290 | A7.7.75 | A7, A7.7, A7.7.75 | page:290 | I:A7.7.75 | True |
| 291 | A7-291 | A7.7.76 | A7, A7.7, A7.7.76 | page:291 | I:A7.7.76 | True |
| 292 | A7-292 | A7.7.76 | A7, A7.7, A7.7.76 | page:292 | I:A7.7.76 | True |
| 293 | A7-293 | A7.7.77 | A7, A7.7, A7.7.77 | page:293 | I:A7.7.77 | True |
| 294 | A7-294 | A7.7.77 | A7, A7.7, A7.7.77 | page:294 | I:A7.7.77 | True |
| 295 | A7-295 | A7.7.78 | A7, A7.7, A7.7.78 | page:295 | T:Table A7-4; I:A7.7.78 | True |
| 296 | A7-296 | A7.7.79 | A7, A7.7, A7.7.79 | page:296 | I:A7.7.79 | True |
| 297 | A7-297 | A7.7.80 | A7, A7.7, A7.7.80 | page:297 | I:A7.7.80 | True |
| 298 | A7-298 | A7.7.80 | A7, A7.7, A7.7.80 | page:298 | I:A7.7.80 | True |
| 299 | A7-299 | A7.7.81 | A7, A7.7, A7.7.81 | page:299 | I:A7.7.81 | True |
| 300 | A7-300 | A7.7.82 | A7, A7.7, A7.7.82 | page:300 | I:A7.7.82 | True |
| 301 | A7-301 | A7.7.83 | A7, A7.7, A7.7.83 | page:301 | I:A7.7.83 | True |
| 302 | A7-302 | A7.7.84 | A7, A7.7, A7.7.84 | page:302 | I:A7.7.84 | True |
| 303 | A7-303 | A7.7.85 | A7, A7.7, A7.7.85 | page:303 | I:A7.7.85 | True |
| 304 | A7-304 | A7.7.86 | A7, A7.7, A7.7.86 | page:304 | I:A7.7.86 | True |
| 305 | A7-305 | A7.7.87 | A7, A7.7, A7.7.87 | page:305 | I:A7.7.87 | True |
| 306 | A7-306 | A7.7.88 | A7, A7.7, A7.7.88 | page:306 | I:A7.7.88 | True |
| 307 | A7-307 | A7.7.89 | A7, A7.7, A7.7.89 | page:307 | I:A7.7.89 | True |
| 308 | A7-308 | A7.7.90 | A7, A7.7, A7.7.90 | page:308 | I:A7.7.90 | True |
| 309 | A7-309 | A7.7.91 | A7, A7.7, A7.7.91 | page:309 | I:A7.7.91 | True |
| 310 | A7-310 | A7.7.92 | A7, A7.7, A7.7.92 | page:310 | I:A7.7.92 | True |
| 311 | A7-311 | A7.7.92 | A7, A7.7, A7.7.92 | page:311 | I:A7.7.92 | True |
| 312 | A7-312 | A7.7.93 | A7, A7.7, A7.7.93 | page:312 | I:A7.7.93 | True |
| 313 | A7-313 | A7.7.94 | A7, A7.7, A7.7.94 | page:313 | I:A7.7.94 | True |
| 314 | A7-314 | A7.7.95 | A7, A7.7, A7.7.95 | page:314 | I:A7.7.95 | True |
| 315 | A7-315 | A7.7.96 | A7, A7.7, A7.7.96 | page:315 | I:A7.7.96 | True |
| 316 | A7-316 | A7.7.97 | A7, A7.7, A7.7.97 | page:316 | I:A7.7.97 | True |
| 317 | A7-317 | A7.7.97 | A7, A7.7, A7.7.97 | page:317 | I:A7.7.97 | True |
| 318 | A7-318 | A7.7.98 | A7, A7.7, A7.7.98 | page:318 | I:A7.7.98 | True |
| 319 | A7-319 | A7.7.99 | A7, A7.7, A7.7.99 | page:319 | I:A7.7.99 | True |
| 320 | A7-320 | A7.7.99 | A7, A7.7, A7.7.99 | page:320 | I:A7.7.99 | True |
| 321 | A7-321 | A7.7.100 | A7, A7.7, A7.7.100 | page:321 | I:A7.7.100 | True |
| 322 | A7-322 | A7.7.101 | A7, A7.7, A7.7.101 | page:322 | I:A7.7.101 | True |
| 323 | A7-323 | A7.7.101 | A7, A7.7, A7.7.101 | page:323 | I:A7.7.101 | True |
| 324 | A7-324 | A7.7.102 | A7, A7.7, A7.7.102 | page:324 | I:A7.7.102 | True |
| 325 | A7-325 | A7.7.103 | A7, A7.7, A7.7.103 | page:325 | I:A7.7.103 | True |
| 326 | A7-326 | A7.7.104 | A7, A7.7, A7.7.104 | page:326 | I:A7.7.104 | True |
| 327 | A7-327 | A7.7.105 | A7, A7.7, A7.7.105 | page:327 | I:A7.7.105 | True |
| 328 | A7-328 | A7.7.106 | A7, A7.7, A7.7.106 | page:328 | I:A7.7.106 | True |
| 329 | A7-329 | A7.7.107 | A7, A7.7, A7.7.107 | page:329 | I:A7.7.107 | True |
| 330 | A7-330 | A7.7.108 | A7, A7.7, A7.7.108 | page:330 | I:A7.7.108 | True |
| 331 | A7-331 | A7.7.109 | A7, A7.7, A7.7.109 | page:331 | I:A7.7.109 | True |
| 332 | A7-332 | A7.7.110 | A7, A7.7, A7.7.110 | page:332 | I:A7.7.110 | True |
| 333 | A7-333 | A7.7.111 | A7, A7.7, A7.7.111 | page:333 | I:A7.7.111 | True |
| 334 | A7-334 | A7.7.112 | A7, A7.7, A7.7.112 | page:334 | I:A7.7.112 | True |
| 335 | A7-335 | A7.7.113 | A7, A7.7, A7.7.113 | page:335 | I:A7.7.113 | True |
| 336 | A7-336 | A7.7.114 | A7, A7.7, A7.7.114 | page:336 | I:A7.7.114 | True |
| 337 | A7-337 | A7.7.115 | A7, A7.7, A7.7.115 | page:337 | I:A7.7.115 | True |
| 338 | A7-338 | A7.7.116 | A7, A7.7, A7.7.116 | page:338 | I:A7.7.116 | True |
| 339 | A7-339 | A7.7.117 | A7, A7.7, A7.7.117 | page:339 | I:A7.7.117 | True |
| 340 | A7-340 | A7.7.118 | A7, A7.7, A7.7.118 | page:340 | I:A7.7.118 | True |
| 341 | A7-341 | A7.7.119 | A7, A7.7, A7.7.119 | page:341 | I:A7.7.119 | True |
| 342 | A7-342 | A7.7.120 | A7, A7.7, A7.7.120 | page:342 | I:A7.7.120 | True |
| 343 | A7-343 | A7.7.121 | A7, A7.7, A7.7.121 | page:343 | I:A7.7.121 | True |
| 344 | A7-344 | A7.7.122 | A7, A7.7, A7.7.122 | page:344 | I:A7.7.122 | True |
| 345 | A7-345 | A7.7.123 | A7, A7.7, A7.7.123 | page:345 | I:A7.7.123 | True |
| 346 | A7-346 | A7.7.124 | A7, A7.7, A7.7.124 | page:346 | I:A7.7.124 | True |
| 347 | A7-347 | A7.7.125 | A7, A7.7, A7.7.125 | page:347 | I:A7.7.125 | True |
| 348 | A7-348 | A7.7.125 | A7, A7.7, A7.7.125 | page:348 | I:A7.7.125 | True |
| 349 | A7-349 | A7.7.126 | A7, A7.7, A7.7.126 | page:349 | I:A7.7.126 | True |
| 350 | A7-350 | A7.7.127 | A7, A7.7, A7.7.127 | page:350 | I:A7.7.127 | True |
| 351 | A7-351 | A7.7.128 | A7, A7.7, A7.7.128 | page:351 | I:A7.7.128 | True |
| 352 | A7-352 | A7.7.129 | A7, A7.7, A7.7.129 | page:352 | I:A7.7.129 | True |
| 353 | A7-353 | A7.7.130 | A7, A7.7, A7.7.130 | page:353 | I:A7.7.130 | True |
| 354 | A7-354 | A7.7.131 | A7, A7.7, A7.7.131 | page:354 | I:A7.7.131 | True |
| 355 | A7-355 | A7.7.132 | A7, A7.7, A7.7.132 | page:355 | I:A7.7.132 | True |
| 356 | A7-356 | A7.7.133 | A7, A7.7, A7.7.133 | page:356 | I:A7.7.133 | True |
| 357 | A7-357 | A7.7.134 | A7, A7.7, A7.7.134 | page:357 | I:A7.7.134 | True |
| 358 | A7-358 | A7.7.135 | A7, A7.7, A7.7.135 | page:358 | I:A7.7.135 | True |
| 359 | A7-359 | A7.7.136 | A7, A7.7, A7.7.136 | page:359 | I:A7.7.136 | True |
| 360 | A7-360 | A7.7.137 | A7, A7.7, A7.7.137 | page:360 | I:A7.7.137 | True |
| 361 | A7-361 | A7.7.138 | A7, A7.7, A7.7.138 | page:361 | I:A7.7.138 | True |
| 362 | A7-362 | A7.7.139 | A7, A7.7, A7.7.139 | page:362 | I:A7.7.139 | True |
| 363 | A7-363 | A7.7.140 | A7, A7.7, A7.7.140 | page:363 | I:A7.7.140 | True |
| 364 | A7-364 | A7.7.141 | A7, A7.7, A7.7.141 | page:364 | I:A7.7.141 | True |
| 365 | A7-365 | A7.7.142 | A7, A7.7, A7.7.142 | page:365 | I:A7.7.142 | True |
| 366 | A7-366 | A7.7.143 | A7, A7.7, A7.7.143 | page:366 | I:A7.7.143 | True |
| 367 | A7-367 | A7.7.144 | A7, A7.7, A7.7.144 | page:367 | I:A7.7.144 | True |
| 368 | A7-368 | A7.7.145 | A7, A7.7, A7.7.145 | page:368 | I:A7.7.145 | True |
| 369 | A7-369 | A7.7.146 | A7, A7.7, A7.7.146 | page:369 | I:A7.7.146 | True |
| 370 | A7-370 | A7.7.147 | A7, A7.7, A7.7.147 | page:370 | I:A7.7.147 | True |
| 371 | A7-371 | A7.7.148 | A7, A7.7, A7.7.148 | page:371 | I:A7.7.148 | True |
| 372 | A7-372 | A7.7.149 | A7, A7.7, A7.7.149 | page:372 | I:A7.7.149 | True |
| 373 | A7-373 | A7.7.150 | A7, A7.7, A7.7.150 | page:373 | I:A7.7.150 | True |
| 374 | A7-374 | A7.7.151 | A7, A7.7, A7.7.151 | page:374 | I:A7.7.151 | True |
| 375 | A7-375 | A7.7.152 | A7, A7.7, A7.7.152 | page:375 | I:A7.7.152 | True |
| 376 | A7-376 | A7.7.153 | A7, A7.7, A7.7.153 | page:376 | I:A7.7.153 | True |
| 377 | A7-377 | A7.7.154 | A7, A7.7, A7.7.154 | page:377 | I:A7.7.154 | True |
| 378 | A7-378 | A7.7.155 | A7, A7.7, A7.7.155 | page:378 | I:A7.7.155 | True |
| 379 | A7-379 | A7.7.156 | A7, A7.7, A7.7.156 | page:379 | I:A7.7.156 | True |
| 380 | A7-380 | A7.7.157 | A7, A7.7, A7.7.157 | page:380 | I:A7.7.157 | True |
| 381 | A7-381 | A7.7.158 | A7, A7.7, A7.7.158 | page:381 | I:A7.7.158 | True |
| 382 | A7-382 | A7.7.158 | A7, A7.7, A7.7.158 | page:382 | I:A7.7.158 | True |
| 383 | A7-383 | A7.7.159 | A7, A7.7, A7.7.159 | page:383 | I:A7.7.159 | True |
| 384 | A7-384 | A7.7.159 | A7, A7.7, A7.7.159 | page:384 | I:A7.7.159 | True |
| 385 | A7-385 | A7.7.160 | A7, A7.7, A7.7.160 | page:385 | I:A7.7.160 | True |
| 386 | A7-386 | A7.7.161 | A7, A7.7, A7.7.161 | page:386 | I:A7.7.161 | True |
| 387 | A7-387 | A7.7.161 | A7, A7.7, A7.7.161 | page:387 | I:A7.7.161; P:MemU[] | True |
| 388 | A7-388 | A7.7.162 | A7, A7.7, A7.7.162 | page:388 | I:A7.7.162; P:MemU[] | True |
| 389 | A7-389 | A7.7.163 | A7, A7.7, A7.7.163 | page:389 | I:A7.7.163 | True |
| 390 | A7-390 | A7.7.163 | A7, A7.7, A7.7.163 | page:390 | I:A7.7.163; P:MemU[] | True |
| 391 | A7-391 | A7.7.164 | A7, A7.7, A7.7.164 | page:391 | I:A7.7.164; P:MemU[] | True |
| 392 | A7-392 | A7.7.165 | A7, A7.7, A7.7.165 | page:392 | I:A7.7.165 | True |
| 393 | A7-393 | A7.7.166 | A7, A7.7, A7.7.166 | page:393 | I:A7.7.166 | True |
| 394 | A7-394 | A7.7.167 | A7, A7.7, A7.7.167 | page:394 | I:A7.7.167 | True |
| 395 | A7-395 | A7.7.168 | A7, A7.7, A7.7.168 | page:395 | I:A7.7.168 | True |
| 396 | A7-396 | A7.7.169 | A7, A7.7, A7.7.169 | page:396 | I:A7.7.169 | True |
| 397 | A7-397 | A7.7.170 | A7, A7.7, A7.7.170 | page:397 | I:A7.7.170 | True |
| 398 | A7-398 | A7.7.170 | A7, A7.7, A7.7.170 | page:398 | I:A7.7.170; P:MemU[] | True |
| 399 | A7-399 | A7.7.171 | A7, A7.7, A7.7.171 | page:399 | I:A7.7.171; P:MemU[] | True |
| 400 | A7-400 | A7.7.172 | A7, A7.7, A7.7.172 | page:400 | I:A7.7.172 | True |
| 401 | A7-401 | A7.7.173 | A7, A7.7, A7.7.173 | page:401 | I:A7.7.173 | True |
| 402 | A7-402 | A7.7.174 | A7, A7.7, A7.7.174 | page:402 | I:A7.7.174 | True |
| 403 | A7-403 | A7.7.174 | A7, A7.7, A7.7.174 | page:403 | I:A7.7.174 | True |
| 404 | A7-404 | A7.7.175 | A7, A7.7, A7.7.175 | page:404 | I:A7.7.175 | True |
| 405 | A7-405 | A7.7.175 | A7, A7.7, A7.7.175 | page:405 | I:A7.7.175 | True |
| 406 | A7-406 | A7.7.176 | A7, A7.7, A7.7.176 | page:406 | I:A7.7.176 | True |
| 407 | A7-407 | A7.7.176 | A7, A7.7, A7.7.176 | page:407 | I:A7.7.176 | True |
| 408 | A7-408 | A7.7.177 | A7, A7.7, A7.7.177 | page:408 | I:A7.7.177 | True |
| 409 | A7-409 | A7.7.178 | A7, A7.7, A7.7.178 | page:409 | I:A7.7.178 | True |
| 410 | A7-410 | A7.7.179 | A7, A7.7, A7.7.179 | page:410 | I:A7.7.179 | True |
| 411 | A7-411 | A7.7.180 | A7, A7.7, A7.7.180 | page:411 | I:A7.7.180 | True |
| 412 | A7-412 | A7.7.181 | A7, A7.7, A7.7.181 | page:412 | I:A7.7.181 | True |
| 413 | A7-413 | A7.7.182 | A7, A7.7, A7.7.182 | page:413 | I:A7.7.182 | True |
| 414 | A7-414 | A7.7.183 | A7, A7.7, A7.7.183 | page:414 | I:A7.7.183 | True |
| 415 | A7-415 | A7.7.184 | A7, A7.7, A7.7.184 | page:415 | I:A7.7.184 | True |
| 416 | A7-416 | A7.7.185 | A7, A7.7, A7.7.185 | page:416 | I:A7.7.185 | True |
| 417 | A7-417 | A7.7.186 | A7, A7.7, A7.7.186 | page:417 | I:A7.7.186 | True |
| 418 | A7-418 | A7.7.187 | A7, A7.7, A7.7.187 | page:418 | I:A7.7.187 | True |
| 419 | A7-419 | A7.7.188 | A7, A7.7, A7.7.188 | page:419 | I:A7.7.188 | True |
| 420 | A7-420 | A7.7.189 | A7, A7.7, A7.7.189 | page:420 | I:A7.7.189 | True |
| 421 | A7-421 | A7.7.190 | A7, A7.7, A7.7.190 | page:421 | I:A7.7.190 | True |
| 422 | A7-422 | A7.7.191 | A7, A7.7, A7.7.191 | page:422 | I:A7.7.191 | True |
| 423 | A7-423 | A7.7.192 | A7, A7.7, A7.7.192 | page:423 | I:A7.7.192 | True |
| 424 | A7-424 | A7.7.193 | A7, A7.7, A7.7.193 | page:424 | I:A7.7.193 | True |
| 425 | A7-425 | A7.7.194 | A7, A7.7, A7.7.194 | page:425 | I:A7.7.194 | True |
| 426 | A7-426 | A7.7.195 | A7, A7.7, A7.7.195 | page:426 | I:A7.7.195 | True |
| 427 | A7-427 | A7.7.196 | A7, A7.7, A7.7.196 | page:427 | I:A7.7.196 | True |
| 428 | A7-428 | A7.7.197 | A7, A7.7, A7.7.197 | page:428 | I:A7.7.197 | True |
| 429 | A7-429 | A7.7.198 | A7, A7.7, A7.7.198 | page:429 | I:A7.7.198 | True |
| 430 | A7-430 | A7.7.199 | A7, A7.7, A7.7.199 | page:430 | I:A7.7.199 | True |
| 431 | A7-431 | A7.7.200 | A7, A7.7, A7.7.200 | page:431 | I:A7.7.200 | True |
| 432 | A7-432 | A7.7.201 | A7, A7.7, A7.7.201 | page:432 | I:A7.7.201 | True |
| 433 | A7-433 | A7.7.202 | A7, A7.7, A7.7.202 | page:433 | I:A7.7.202 | True |
| 434 | A7-434 | A7.7.203 | A7, A7.7, A7.7.203 | page:434 | I:A7.7.203 | True |
| 435 | A7-435 | A7.7.204 | A7, A7.7, A7.7.204 | page:435 | I:A7.7.204 | True |
| 436 | A7-436 | A7.7.205 | A7, A7.7, A7.7.205 | page:436 | I:A7.7.205 | True |
| 437 | A7-437 | A7.7.206 | A7, A7.7, A7.7.206 | page:437 | I:A7.7.206 | True |
| 438 | A7-438 | A7.7.207 | A7, A7.7, A7.7.207 | page:438 | I:A7.7.207 | True |
| 439 | A7-439 | A7.7.208 | A7, A7.7, A7.7.208 | page:439 | I:A7.7.208 | True |
| 440 | A7-440 | A7.7.209 | A7, A7.7, A7.7.209 | page:440 | I:A7.7.209 | True |
| 441 | A7-441 | A7.7.210 | A7, A7.7, A7.7.210 | page:441 | I:A7.7.210 | True |
| 442 | A7-442 | A7.7.211 | A7, A7.7, A7.7.211 | page:442 | I:A7.7.211 | True |
| 443 | A7-443 | A7.7.212 | A7, A7.7, A7.7.212 | page:443 | I:A7.7.212 | True |
| 444 | A7-444 | A7.7.213 | A7, A7.7, A7.7.213 | page:444 | I:A7.7.213 | True |
| 445 | A7-445 | A7.7.214 | A7, A7.7, A7.7.214 | page:445 | I:A7.7.214 | True |
| 446 | A7-446 | A7.7.215 | A7, A7.7, A7.7.215 | page:446 | I:A7.7.215 | True |
| 447 | A7-447 | A7.7.216 | A7, A7.7, A7.7.216 | page:447 | I:A7.7.216 | True |
| 448 | A7-448 | A7.7.217 | A7, A7.7, A7.7.217 | page:448 | I:A7.7.217 | True |
| 449 | A7-449 | A7.7.218 | A7, A7.7, A7.7.218 | page:449 | I:A7.7.218 | True |
| 450 | A7-450 | A7.7.219 | A7, A7.7, A7.7.219 | page:450 | I:A7.7.219 | True |
| 451 | A7-451 | A7.7.220 | A7, A7.7, A7.7.220 | page:451 | I:A7.7.220 | True |
| 452 | A7-452 | A7.7.221 | A7, A7.7, A7.7.221 | page:452 | I:A7.7.221 | True |
| 453 | A7-453 | A7.7.222 | A7, A7.7, A7.7.222 | page:453 | I:A7.7.222 | True |
| 454 | A7-454 | A7.7.223 | A7, A7.7, A7.7.223 | page:454 | I:A7.7.223 | True |
| 455 | A7-455 | A7.7.224 | A7, A7.7, A7.7.224 | page:455 | I:A7.7.224 | True |
| 456 | A7-456 | A7.7.225 | A7, A7.7, A7.7.225 | page:456 | I:A7.7.225 | True |
| 457 | A7-457 | A7.7.226 | A7, A7.7, A7.7.226 | page:457 | I:A7.7.226 | True |
| 458 | A7-458 | A7.7.226 | A7, A7.7, A7.7.226 | page:458 | I:A7.7.226 | True |
| 459 | A7-459 | A7.7.227 | A7, A7.7, A7.7.227 | page:459 | I:A7.7.227 | True |
| 460 | A7-460 | A7.7.227 | A7, A7.7, A7.7.227 | page:460 | I:A7.7.227 | True |
| 461 | A7-461 | A7.7.228 | A7, A7.7, A7.7.228 | page:461 | I:A7.7.228 | True |
| 462 | A7-462 | A7.7.228 | A7, A7.7, A7.7.228 | page:462 | I:A7.7.228 | True |
| 463 | A7-463 | A7.7.229 | A7, A7.7, A7.7.229 | page:463 | I:A7.7.229 | True |
| 464 | A7-464 | A7.7.229 | A7, A7.7, A7.7.229 | page:464 | I:A7.7.229 | True |
| 465 | A7-465 | A7.7.230 | A7, A7.7, A7.7.230 | page:465 | I:A7.7.230 | True |
| 466 | A7-466 | A7.7.231 | A7, A7.7, A7.7.231 | page:466 | I:A7.7.231 | True |
| 467 | A7-467 | A7.7.231 | A7, A7.7, A7.7.231 | page:467 | I:A7.7.231 | True |
| 468 | A7-468 | A7.7.232 | A7, A7.7, A7.7.232 | page:468 | I:A7.7.232 | True |
| 469 | A7-469 | A7.7.233 | A7, A7.7, A7.7.233 | page:469 | I:A7.7.233 | True |
| 470 | A7-470 | A7.7.234 | A7, A7.7, A7.7.234 | page:470 | I:A7.7.234 | True |
| 471 | A7-471 | A7.7.235 | A7, A7.7, A7.7.235 | page:471 | I:A7.7.235 | True |
| 472 | A7-472 | A7.7.235 | A7, A7.7, A7.7.235 | page:472 | I:A7.7.235 | True |
| 473 | A7-473 | A7.7.236 | A7, A7.7, A7.7.236 | page:473 | I:A7.7.236 | True |
| 474 | A7-474 | A7.7.236 | A7, A7.7, A7.7.236 | page:474 | I:A7.7.236 | True |
| 475 | A7-475 | A7.7.237 | A7, A7.7, A7.7.237 | page:475 | I:A7.7.237 | True |
| 476 | A7-476 | A7.7.238 | A7, A7.7, A7.7.238 | page:476 | I:A7.7.238 | True |
| 477 | A7-477 | A7.7.238 | A7, A7.7, A7.7.238 | page:477 | I:A7.7.238 | True |
| 478 | A7-478 | A7.7.239 | A7, A7.7, A7.7.239 | page:478 | I:A7.7.239 | True |
| 479 | A7-479 | A7.7.240 | A7, A7.7, A7.7.240 | page:479 | I:A7.7.240 | True |
| 480 | A7-480 | A7.7.241 | A7, A7.7, A7.7.241 | page:480 | I:A7.7.241 | True |
| 481 | A7-481 | A7.7.242 | A7, A7.7, A7.7.242 | page:481 | I:A7.7.242 | True |
| 482 | A7-482 | A7.7.243 | A7, A7.7, A7.7.243 | page:482 | I:A7.7.243 | True |
| 483 | A7-483 | A7.7.244 | A7, A7.7, A7.7.244 | page:483 | I:A7.7.244 | True |
| 484 | A7-484 | A7.7.245 | A7, A7.7, A7.7.245 | page:484 | I:A7.7.245 | True |
| 485 | A7-485 | A7.7.246 | A7, A7.7, A7.7.246 | page:485 | I:A7.7.246 | True |
| 486 | A7-486 | A7.7.247 | A7, A7.7, A7.7.247 | page:486 | I:A7.7.247 | True |
| 487 | A7-487 | A7.7.248 | A7, A7.7, A7.7.248 | page:487 | I:A7.7.248 | True |
| 488 | A7-488 | A7.7.249 | A7, A7.7, A7.7.249 | page:488 | I:A7.7.249 | True |
| 489 | A7-489 | A7.7.250 | A7, A7.7, A7.7.250 | page:489 | I:A7.7.250 | True |
| 490 | A7-490 | A7.7.250 | A7, A7.7, A7.7.250 | page:490 | I:A7.7.250 | True |
| 491 | A7-491 | A7.7.251 | A7, A7.7, A7.7.251 | page:491 | I:A7.7.251 | True |
| 492 | A7-492 | A7.7.252 | A7, A7.7, A7.7.252 | page:492 | I:A7.7.252 | True |
| 493 | A7-493 | A7.7.253 | A7, A7.7, A7.7.253 | page:493 | I:A7.7.253 | True |
| 494 | A7-494 | A7.7.253 | A7, A7.7, A7.7.253 | page:494 | I:A7.7.253 | True |
| 495 | A7-495 | A7.7.254 | A7, A7.7, A7.7.254 | page:495 | I:A7.7.254 | True |
| 496 | A7-496 | A7.7.255 | A7, A7.7, A7.7.255 | page:496 | I:A7.7.255 | True |
| 497 | A7-497 | A7.7.256 | A7, A7.7, A7.7.256 | page:497 | I:A7.7.256 | True |
| 498 | A7-498 | A7.7.257 | A7, A7.7, A7.7.257 | page:498 | I:A7.7.257 | True |
| 499 | A7-499 | A7.7.258 | A7, A7.7, A7.7.258 | page:499 | I:A7.7.258 | True |
| 500 | A7-500 | A7.7.258 | A7, A7.7, A7.7.258 | page:500 | I:A7.7.258 | True |
| 501 | A7-501 | A7.7.259 | A7, A7.7, A7.7.259 | page:501 | I:A7.7.259 | True |
| 502 | A7-502 | A7.7.259 | A7, A7.7, A7.7.259 | page:502 | I:A7.7.259 | True |
| 503 | A7-503 | A7.7.260 | A7, A7.7, A7.7.260 | page:503 | I:A7.7.260 | True |
| 504 | A7-504 | A7.7.261 | A7, A7.7, A7.7.261 | page:504 | I:A7.7.261 | True |
| 505 | A7-505 | A7.7.262 | A7, A7.7, A7.7.262 | page:505 | I:A7.7.262 | True |
| 506 | A7-506 | A7.7.263 | A7, A7.7, A7.7.263 | page:506 | I:A7.7.263 | True |
| 507 | 507 |  | System Level Architecture | page:507 |  | False |
| 508 | 508 |  | System Level Architecture | page:508 |  | False |
| 509 | B1-509 | B1 | B1 | page:509 |  | False |
| 510 | B1-510 | B1.1 | B1, B1.1 | page:510 |  | True |
| 511 | B1-511 | B1.2 | B1, B1.2 | page:511 |  | True |
| 512 | B1-512 | B1.3.1 | B1, B1.3, B1.3.1 | page:512 | T:Table B1-1; P:CurrentModeIsPrivileged() | True |
| 513 | B1-513 | B1.3.2 | B1, B1.3, B1.3.2 | page:513 |  | True |
| 514 | B1-514 | B1.3.2 | B1, B1.3, B1.3.2 | page:514 |  | True |
| 515 | B1-515 | B1.3.4 | B1, B1.3, B1.3.3, B1.3.4 | page:515 |  | True |
| 516 | B1-516 | B1.4.2 | B1, B1.4, B1.4.1, B1.4.2 | page:516 | R:APSR,EPSR,IPSR,LR (R14),PC (R15),R0,R1,R10... | True |
| 517 | B1-517 | B1.4.2 | B1, B1.4, B1.4.2 | page:517 | F:Figure B1-1 | True |
| 518 | B1-518 | B1.4.2 | B1, B1.4, B1.4.2 | page:518 | T:Table B1-2,Table B1-3 | True |
| 519 | B1-519 | B1.4.4 | B1, B1.4, B1.4.3, B1.4.4 | page:519 | F:Figure B1-2; R:BASEPRI,CONTROL,FAULTMASK,PRIMASK | True |
| 520 | B1-520 | B1.4.7 | B1, B1.4, B1.4.5, B1.4.6, B1.4.7 | page:520 |  | True |
| 521 | B1-521 | B1.4.7 | B1, B1.4, B1.4.7 | page:521 | P:BranchTo(),LookUpSP(),R[] | True |
| 522 | B1-522 | B1.4.7 | B1, B1.4, B1.4.7 | page:522 |  | True |
| 523 | B1-523 | B1.5.1 | B1, B1.5, B1.5.1 | page:523 |  | True |
| 524 | B1-524 | B1.5.1 | B1, B1.5, B1.5.1 | page:524 |  | True |
| 525 | B1-525 | B1.5.3 | B1, B1.5, B1.5.2, B1.5.3 | page:525 | T:Table B1-4,Table B1-5 | True |
| 526 | B1-526 | B1.5.4 | B1, B1.5, B1.5.4 | page:526 | T:Table B1-6 | True |
| 527 | B1-527 | B1.5.4 | B1, B1.5, B1.5.4 | page:527 | T:Table B1-7 | True |
| 528 | B1-528 | B1.5.4 | B1, B1.5, B1.5.4 | page:528 | P:ExecutionPriority() | True |
| 529 | B1-529 | B1.5.4 | B1, B1.5, B1.5.4 | page:529 |  | True |
| 530 | B1-530 | B1.5.5 | B1, B1.5, B1.5.5 | page:530 | P:TakeReset() | True |
| 531 | B1-531 | B1.5.6 | B1, B1.5, B1.5.6 | page:531 | P:ExceptionEntry(),ExceptionTaken(),PushStack(),ReturnAddress(),UpdateFPCCR() | True |
| 532 | B1-532 | B1.5.6 | B1, B1.5, B1.5.6 | page:532 |  | True |
| 533 | B1-533 | B1.5.6 | B1, B1.5, B1.5.6 | page:533 |  | True |
| 534 | B1-534 | B1.5.6 | B1, B1.5, B1.5.6 | page:534 |  | True |
| 535 | B1-535 | B1.5.7 | B1, B1.5, B1.5.7 | page:535 |  | True |
| 536 | B1-536 | B1.5.7 | B1, B1.5, B1.5.7 | page:536 | F:Figure B1-3 | True |
| 537 | B1-537 | B1.5.7 | B1, B1.5, B1.5.7 | page:537 |  | True |
| 538 | B1-538 | B1.5.7 | B1, B1.5, B1.5.7 | page:538 | F:Figure B1-4 | True |
| 539 | B1-539 | B1.5.8 | B1, B1.5, B1.5.8 | page:539 | T:Table B1-8; P:Deactivate(),ExceptionActiveBitCount(),ExceptionOUT(),ExceptionReturn(),PopStack() | True |
| 540 | B1-540 | B1.5.8 | B1, B1.5, B1.5.8 | page:540 | T:Table B1-9 | True |
| 541 | B1-541 | B1.5.8 | B1, B1.5, B1.5.8 | page:541 | P:SleepOnExit() | True |
| 542 | B1-542 | B1.5.8 | B1, B1.5, B1.5.8 | page:542 |  | True |
| 543 | B1-543 | B1.5.10 | B1, B1.5, B1.5.9, B1.5.10 | page:543 |  | True |
| 544 | B1-544 | B1.5.10 | B1, B1.5, B1.5.10 | page:544 |  | True |
| 545 | B1-545 | B1.5.10 | B1, B1.5, B1.5.10 | page:545 |  | True |
| 546 | B1-546 | B1.5.11 | B1, B1.5, B1.5.11 | page:546 | P:LateArrival() | True |
| 547 | B1-547 | B1.5.11 | B1, B1.5, B1.5.11 | page:547 | P:DerivedLateArrival() | True |
| 548 | B1-548 | B1.5.12 | B1, B1.5, B1.5.12 | page:548 |  | True |
| 549 | B1-549 | B1.5.12 | B1, B1.5, B1.5.12 | page:549 | P:TailChain() | True |
| 550 | B1-550 | B1.5.13 | B1, B1.5, B1.5.13 | page:550 |  | True |
| 551 | B1-551 | B1.5.14 | B1, B1.5, B1.5.14 | page:551 |  | True |
| 552 | B1-552 | B1.5.14 | B1, B1.5, B1.5.14 | page:552 |  | True |
| 553 | B1-553 | B1.5.14 | B1, B1.5, B1.5.14 | page:553 |  | True |
| 554 | B1-554 | B1.5.14 | B1, B1.5, B1.5.14 | page:554 |  | True |
| 555 | B1-555 | B1.5.15 | B1, B1.5, B1.5.15 | page:555 |  | True |
| 556 | B1-556 | B1.5.15 | B1, B1.5, B1.5.15 | page:556 |  | True |
| 557 | B1-557 | B1.5.15 | B1, B1.5, B1.5.15 | page:557 |  | True |
| 558 | B1-558 | B1.5.15 | B1, B1.5, B1.5.15 | page:558 |  | True |
| 559 | B1-559 | B1.5.17 | B1, B1.5, B1.5.16, B1.5.17 | page:559 |  | True |
| 560 | B1-560 | B1.5.18 | B1, B1.5, B1.5.18 | page:560 |  | True |
| 561 | B1-561 | B1.5.18 | B1, B1.5, B1.5.18 | page:561 | P:ClearEventRegister(),EventRegistered(),SendEvent(),SetEventRegister(),WaitForEvent() | True |
| 562 | B1-562 | B1.5.19 | B1, B1.5, B1.5.19 | page:562 |  | True |
| 563 | B1-563 | B1.5.19 | B1, B1.5, B1.5.19 | page:563 | P:WaitForInterrupt() | True |
| 564 | B1-564 | B1.6.2 | B1, B1.6, B1.6.1, B1.6.2 | page:564 | T:Table B1-10 | True |
| 565 | B1-565 | B1.6.3 | B1, B1.6, B1.6.3 | page:565 | P:CheckVFPEnabled(),ExecuteFPCheck() | True |
| 566 | B1-566 | B1.6.3 | B1, B1.6, B1.6.3 | page:566 | P:PreserveFPState(),TakePreserveFPException() | True |
| 567 | B1-567 | B1.6.3 | B1, B1.6, B1.6.3 | page:567 |  | True |
| 568 | B1-568 | B1.6.3 | B1, B1.6, B1.6.3 | page:568 |  | True |
| 569 | B2-569 | B2 | B2 | page:569 |  | False |
| 570 | B2-570 | B2.1 | B2, B2.1 | page:570 |  | True |
| 571 | B2-571 | B2.2.1 | B2, B2.2, B2.2.1 | page:571 |  | True |
| 572 | B2-572 | B2.2.3 | B2, B2.2, B2.2.2, B2.2.3 | page:572 |  | True |
| 573 | B2-573 | B2.2.3 | B2, B2.2, B2.2.3 | page:573 |  | True |
| 574 | B2-574 | B2.2.5 | B2, B2.2, B2.2.4, B2.2.5 | page:574 |  | True |
| 575 | B2-575 | B2.2.5 | B2, B2.2, B2.2.5 | page:575 |  | True |
| 576 | B2-576 | B2.2.6 | B2, B2.2, B2.2.6 | page:576 |  | True |
| 577 | B2-577 | B2.2.7 | B2, B2.2, B2.2.7 | page:577 | R:BPIALL,DCCIMVAC,DCCISW,DCCMVAC,DCCMVAU,DCCSW,DCIMVAC,DCISW... | True |
| 578 | B2-578 | B2.2.7 | B2, B2.2, B2.2.7 | page:578 |  | True |
| 579 | B2-579 | B2.2.7 | B2, B2.2, B2.2.7 | page:579 | T:Table B2-1 | True |
| 580 | B2-580 | B2.2.7 | B2, B2.2, B2.2.7 | page:580 | T:Table B2-1 | True |
| 581 | B2-581 | B2.2.9 | B2, B2.2, B2.2.8, B2.2.9 | page:581 |  | True |
| 582 | B2-582 | B2.3.2 | B2, B2.3, B2.3.1, B2.3.2 | page:582 | P:_Mem[] | True |
| 583 | B2-583 | B2.3.4 | B2, B2.3, B2.3.3, B2.3.4 | page:583 | P:FindPriv(),MemA[],MemA_unpriv[],MemA_with_priv[] | True |
| 584 | B2-584 | B2.3.5 | B2, B2.3, B2.3.5 | page:584 | P:MemU[],MemU_unpriv[],MemU_with_priv[] | True |
| 585 | B2-585 | B2.3.6 | B2, B2.3, B2.3.6 | page:585 | P:BigEndianReverse(),MemU_with_priv[] | True |
| 586 | B2-586 | B2.3.7 | B2, B2.3, B2.3.7 | page:586 | P:ClearExclusiveByAddress(),ClearExclusiveLocal(),ExclusiveMonitorsPass(),IsExclusiveGlobal(),IsExclusivelocal(),MarkExclusiveGlobal(),MarkExclusiveLocal(),SetExclusiveMonitors() | True |
| 587 | B2-587 | B2.3.8 | B2, B2.3, B2.3.8 | page:587 | P:CheckPermission() | True |
| 588 | B2-588 | B2.3.10 | B2, B2.3, B2.3.9, B2.3.10 | page:588 | P:DefaultMemoryAttributes(),DefaultTEXDecode() | True |
| 589 | B2-589 | B2.3.11 | B2, B2.3, B2.3.11 | page:589 |  | True |
| 590 | B2-590 | B2.3.11 | B2, B2.3, B2.3.11 | page:590 |  | True |
| 591 | B3-591 | B3 | B3 | page:591 |  | False |
| 592 | B3-592 | B3.1 | B3, B3.1 | page:592 | T:Table B3-1 | True |
| 593 | B3-593 | B3.1 | B3, B3.1 | page:593 | T:Table B3-1,Table B3-2 | True |
| 594 | B3-594 | B3.1.1 | B3, B3.1, B3.1.1 | page:594 |  | True |
| 595 | B3-595 | B3.2.1 | B3, B3.2, B3.2.1 | page:595 | T:Table B3-3 | True |
| 596 | B3-596 | B3.2.2 | B3, B3.2, B3.2.2 | page:596 | T:Table B3-4 | True |
| 597 | B3-597 | B3.2.2 | B3, B3.2, B3.2.2 | page:597 | T:Table B3-4,Table B3-5,Table B3-6 | True |
| 598 | B3-598 | B3.2.3 | B3, B3.2, B3.2.2, B3.2.3 | page:598 | T:Table B3-6; R:CPUID | True |
| 599 | B3-599 | B3.2.4 | B3, B3.2, B3.2.4 | page:599 | R:ICSR | True |
| 600 | B3-600 | B3.2.4 | B3, B3.2, B3.2.4 | page:600 |  | True |
| 601 | B3-601 | B3.2.6 | B3, B3.2, B3.2.5, B3.2.6 | page:601 | R:AIRCR,VTOR | True |
| 602 | B3-602 | B3.2.6 | B3, B3.2, B3.2.6 | page:602 |  | True |
| 603 | B3-603 | B3.2.7 | B3, B3.2, B3.2.7 | page:603 | R:SCR | True |
| 604 | B3-604 | B3.2.8 | B3, B3.2, B3.2.8 | page:604 | R:CCR | True |
| 605 | B3-605 | B3.2.9 | B3, B3.2, B3.2.9 | page:605 |  | True |
| 606 | B3-606 | B3.2.11 | B3, B3.2, B3.2.10, B3.2.11 | page:606 | R:SHPR1,SHPR2 | True |
| 607 | B3-607 | B3.2.13 | B3, B3.2, B3.2.12, B3.2.13 | page:607 | R:SHCSR,SHPR3 | True |
| 608 | B3-608 | B3.2.13 | B3, B3.2, B3.2.13 | page:608 |  | True |
| 609 | B3-609 | B3.2.15 | B3, B3.2, B3.2.14, B3.2.15 | page:609 | R:CFSR,MMFSR | True |
| 610 | B3-610 | B3.2.15 | B3, B3.2, B3.2.15 | page:610 | R:BFSR | True |
| 611 | B3-611 | B3.2.15 | B3, B3.2, B3.2.15 | page:611 | R:UFSR | True |
| 612 | B3-612 | B3.2.16 | B3, B3.2, B3.2.16 | page:612 | R:HFSR | True |
| 613 | B3-613 | B3.2.17 | B3, B3.2, B3.2.17 | page:613 | R:MMFAR | True |
| 614 | B3-614 | B3.2.20 | B3, B3.2, B3.2.18, B3.2.19, B3.2.20 | page:614 | R:AFSR,BFAR,CPACR | True |
| 615 | B3-615 | B3.2.21 | B3, B3.2, B3.2.21 | page:615 | R:FPCCR | True |
| 616 | B3-616 | B3.2.21 | B3, B3.2, B3.2.21 | page:616 |  | True |
| 617 | B3-617 | B3.2.23 | B3, B3.2, B3.2.22, B3.2.23 | page:617 | R:FPCAR,FPDSCR | True |
| 618 | B3-618 | B3.2.25 | B3, B3.2, B3.2.24, B3.2.25 | page:618 | R:ACTLR,ICTR | True |
| 619 | B3-619 | B3.2.26 | B3, B3.2, B3.2.26 | page:619 | R:STIR | True |
| 620 | B3-620 | B3.3.1 | B3, B3.3, B3.3.1 | page:620 |  | True |
| 621 | B3-621 | B3.3.3 | B3, B3.3, B3.3.2, B3.3.3 | page:621 | T:Table B3-7; R:SYST_CSR | True |
| 622 | B3-622 | B3.3.5 | B3, B3.3, B3.3.4, B3.3.5 | page:622 | R:SYST_CVR,SYST_RVR | True |
| 623 | B3-623 | B3.3.6 | B3, B3.3, B3.3.6 | page:623 | R:SYST_CALIB | True |
| 624 | B3-624 | B3.4.1 | B3, B3.4, B3.4.1 | page:624 |  | True |
| 625 | B3-625 | B3.4.2 | B3, B3.4, B3.4.2 | page:625 | P:ExceptionIN(),InterruptAssertion(),WriteToRegField() | True |
| 626 | B3-626 | B3.4.3 | B3, B3.4, B3.4.3 | page:626 | T:Table B3-8 | True |
| 627 | B3-627 | B3.4.3 | B3, B3.4, B3.4.3 | page:627 | T:Table B3-10,Table B3-9 | True |
| 628 | B3-628 | B3.4.5 | B3, B3.4, B3.4.3, B3.4.4, B3.4.5 | page:628 | T:Table B3-10; R:NVIC_ICER0-NVIC_ICER15,NVIC_ICERn,NVIC_ISER0-NVIC_ISER15,NVIC_ISERn | True |
| 629 | B3-629 | B3.4.7 | B3, B3.4, B3.4.6, B3.4.7 | page:629 | R:NVIC_ICPR0-NVIC_ICPR15,NVIC_ICPRn,NVIC_ISPR0-NVIC_ISPR15,NVIC_ISPRn | True |
| 630 | B3-630 | B3.4.9 | B3, B3.4, B3.4.8, B3.4.9 | page:630 | R:NVIC_IABR0-NVIC_IABR15,NVIC_IABRn,NVIC_IPR0-NVIC_IPR123,NVIC_IPRn | True |
| 631 | B3-631 | B3.4.9 | B3, B3.4, B3.4.9 | page:631 |  | True |
| 632 | B3-632 | B3.5.2 | B3, B3.5, B3.5.1, B3.5.2 | page:632 |  | True |
| 633 | B3-633 | B3.5.3 | B3, B3.5, B3.5.3 | page:633 | P:DefaultPermissions(),ValidateAddress() | True |
| 634 | B3-634 | B3.5.3 | B3, B3.5, B3.5.3 | page:634 |  | True |
| 635 | B3-635 | B3.5.4 | B3, B3.5, B3.5.4 | page:635 | T:Table B3-11 | True |
| 636 | B3-636 | B3.5.5 | B3, B3.5, B3.5.4, B3.5.5 | page:636 | T:Table B3-11; R:MPU_TYPE | True |
| 637 | B3-637 | B3.5.6 | B3, B3.5, B3.5.6 | page:637 | R:MPU_CTRL | True |
| 638 | B3-638 | B3.5.7 | B3, B3.5, B3.5.7 | page:638 | T:Table B3-12; R:MPU_RNR | True |
| 639 | B3-639 | B3.5.8 | B3, B3.5, B3.5.8 | page:639 | R:MPU_RBAR | True |
| 640 | B3-640 | B3.5.9 | B3, B3.5, B3.5.9 | page:640 | R:MPU_RASR | True |
| 641 | B3-641 | B3.5.9 | B3, B3.5, B3.5.9 | page:641 | T:Table B3-13 | True |
| 642 | B3-642 | B3.5.10 | B3, B3.5, B3.5.10 | page:642 | T:Table B3-14,Table B3-15,Table B3-16 | True |
| 643 | B4-643 | B4 | B4 | page:643 |  | False |
| 644 | B4-644 | B4.1.2 | B4, B4.1, B4.1.1, B4.1.2 | page:644 | T:Table B4-1 | True |
| 645 | B4-645 | B4.1.2 | B4, B4.1, B4.1.2 | page:645 | T:Table B4-1 | True |
| 646 | B4-646 | B4.2.2 | B4, B4.2, B4.2.1, B4.2.2 | page:646 | R:ID_PFR0,ID_PFR1 | True |
| 647 | B4-647 | B4.2.2 | B4, B4.2, B4.2.2 | page:647 |  | True |
| 648 | B4-648 | B4.3.1 | B4, B4.3, B4.3.1 | page:648 | R:ID_DFR0 | True |
| 649 | B4-649 | B4.4.1 | B4, B4.4, B4.4.1 | page:649 | R:ID_AFR0 | True |
| 650 | B4-650 | B4.5.1 | B4, B4.5, B4.5.1 | page:650 | R:ID_MMFR0 | True |
| 651 | B4-651 | B4.5.3 | B4, B4.5, B4.5.2, B4.5.3 | page:651 | R:ID_MMFR1,ID_MMFR2,ID_MMFR3 | True |
| 652 | B4-652 | B4.5.4 | B4, B4.5, B4.5.4 | page:652 |  | True |
| 653 | B4-653 | B4.6.1 | B4, B4.6, B4.6.1 | page:653 |  | True |
| 654 | B4-654 | B4.6.2 | B4, B4.6, B4.6.2 | page:654 | R:ID_ISAR0 | True |
| 655 | B4-655 | B4.6.3 | B4, B4.6, B4.6.3 | page:655 | R:ID_ISAR1 | True |
| 656 | B4-656 | B4.6.3 | B4, B4.6, B4.6.3 | page:656 |  | True |
| 657 | B4-657 | B4.6.4 | B4, B4.6, B4.6.4 | page:657 | R:ID_ISAR2 | True |
| 658 | B4-658 | B4.6.5 | B4, B4.6, B4.6.5 | page:658 | R:ID_ISAR3 | True |
| 659 | B4-659 | B4.6.6 | B4, B4.6, B4.6.6 | page:659 | R:ID_ISAR4 | True |
| 660 | B4-660 | B4.6.6 | B4, B4.6, B4.6.6 | page:660 |  | True |
| 661 | B4-661 | B4.6.6 | B4, B4.6, B4.6.6 | page:661 | T:Table B4-2 | True |
| 662 | B4-662 | B4.7.2 | B4, B4.7, B4.7.1, B4.7.2 | page:662 | R:MVFR0 | True |
| 663 | B4-663 | B4.7.3 | B4, B4.7, B4.7.3 | page:663 | R:MVFR1 | True |
| 664 | B4-664 | B4.7.4 | B4, B4.7, B4.7.4 | page:664 | R:MVFR2 | True |
| 665 | B4-665 | B4.8.1 | B4, B4.8, B4.8.1 | page:665 | T:Table B4-3; R:CLIDR | True |
| 666 | B4-666 | B4.8.2 | B4, B4.8, B4.8.2 | page:666 | T:Table B4-4; R:CCSIDR | True |
| 667 | B4-667 | B4.8.4 | B4, B4.8, B4.8.3, B4.8.4 | page:667 | R:CSSELR,CTR | True |
| 668 | B4-668 | B4.8.4 | B4, B4.8, B4.8.4 | page:668 |  | True |
| 669 | B5-669 | B5 | B5 | page:669 |  | False |
| 670 | B5-670 | B5.1.1 | B5, B5.1, B5.1.1 | page:670 | T:Table B5-1 | True |
| 671 | B5-671 | B5.1.1 | B5, B5.1, B5.1.1 | page:671 | T:Table B5-2 | True |
| 672 | B5-672 | B5.2 | B5, B5.2 | page:672 |  | True |
| 673 | B5-673 | B5.2.1 | B5, B5.2, B5.2.1 | page:673 | I:B5.2.1 | True |
| 674 | B5-674 | B5.2.1 | B5, B5.2, B5.2.1 | page:674 | I:B5.2.1 | True |
| 675 | B5-675 | B5.2.2 | B5, B5.2, B5.2.2 | page:675 | I:B5.2.2 | True |
| 676 | B5-676 | B5.2.2 | B5, B5.2, B5.2.2 | page:676 | I:B5.2.2 | True |
| 677 | B5-677 | B5.2.3 | B5, B5.2, B5.2.3 | page:677 | I:B5.2.3 | True |
| 678 | B5-678 | B5.2.3 | B5, B5.2, B5.2.3 | page:678 | I:B5.2.3 | True |
| 679 | 679 |  | Debug Architecture | page:679 |  | False |
| 680 | 680 |  | Debug Architecture | page:680 |  | False |
| 681 | C1-681 | C1 | C1 | page:681 |  | False |
| 682 | C1-682 | C1.1 | C1, C1.1 | page:682 |  | True |
| 683 | C1-683 | C1.1.1 | C1, C1.1, C1.1.1 | page:683 | T:Table C1-1 | True |
| 684 | C1-684 | C1.1.1 | C1, C1.1, C1.1.1 | page:684 | T:Table C1-2 | True |
| 685 | C1-685 | C1.1.1 | C1, C1.1, C1.1.1 | page:685 |  | True |
| 686 | C1-686 | C1.2.2 | C1, C1.2, C1.2.1, C1.2.2 | page:686 | T:Table C1-3 | True |
| 687 | C1-687 | C1.2.2 | C1, C1.2, C1.2.2 | page:687 | T:Table C1-3 | True |
| 688 | C1-688 | C1.3.1 | C1, C1.3, C1.3.1 | page:688 | T:Table C1-4 | True |
| 689 | C1-689 | C1.3.1 | C1, C1.3, C1.3.1 | page:689 | T:Table C1-5,Table C1-6 | True |
| 690 | C1-690 | C1.3.1 | C1, C1.3, C1.3.1 | page:690 | T:Table C1-7 | True |
| 691 | C1-691 | C1.3.2 | C1, C1.3, C1.3.2 | page:691 |  | True |
| 692 | C1-692 | C1.3.2 | C1, C1.3, C1.3.2 | page:692 |  | True |
| 693 | C1-693 | C1.4.1 | C1, C1.4, C1.4.1 | page:693 |  | True |
| 694 | C1-694 | C1.5 | C1, C1.5 | page:694 |  | True |
| 695 | C1-695 | C1.5.1 | C1, C1.5, C1.5.1 | page:695 | T:Table C1-8 | True |
| 696 | C1-696 | C1.5.1 | C1, C1.5, C1.5.1 | page:696 | T:Table C1-9 | True |
| 697 | C1-697 | C1.5.2 | C1, C1.5, C1.5.2 | page:697 |  | True |
| 698 | C1-698 | C1.5.4 | C1, C1.5, C1.5.3, C1.5.4 | page:698 |  | True |
| 699 | C1-699 | C1.6.1 | C1, C1.6, C1.6.1 | page:699 | T:Table C1-10; R:DFSR | True |
| 700 | C1-700 | C1.6.2 | C1, C1.6, C1.6.2 | page:700 | R:DHCSR | True |
| 701 | C1-701 | C1.6.2 | C1, C1.6, C1.6.2 | page:701 |  | True |
| 702 | C1-702 | C1.6.2 | C1, C1.6, C1.6.2 | page:702 |  | True |
| 703 | C1-703 | C1.6.3 | C1, C1.6, C1.6.3 | page:703 | R:DCRSR | True |
| 704 | C1-704 | C1.6.4 | C1, C1.6, C1.6.4 | page:704 | R:DCRDR | True |
| 705 | C1-705 | C1.6.4 | C1, C1.6, C1.6.4 | page:705 |  | True |
| 706 | C1-706 | C1.6.5 | C1, C1.6, C1.6.5 | page:706 | R:DEMCR | True |
| 707 | C1-707 | C1.6.5 | C1, C1.6, C1.6.5 | page:707 |  | True |
| 708 | C1-708 | C1.6.5 | C1, C1.6, C1.6.5 | page:708 |  | True |
| 709 | C1-709 | C1.7.1 | C1, C1.7, C1.7.1 | page:709 |  | True |
| 710 | C1-710 | C1.7.1 | C1, C1.7, C1.7.1 | page:710 |  | True |
| 711 | C1-711 | C1.7.1 | C1, C1.7, C1.7.1 | page:711 |  | True |
| 712 | C1-712 | C1.7.1 | C1, C1.7, C1.7.1 | page:712 |  | True |
| 713 | C1-713 | C1.7.2 | C1, C1.7, C1.7.2 | page:713 | T:Table C1-11; F:Figure C1-1 | True |
| 714 | C1-714 | C1.7.4 | C1, C1.7, C1.7.2, C1.7.3, C1.7.4 | page:714 | T:Table C1-11; R:ITM_STIM0-ITM_STIM255,ITM_STIMn,ITM_TER0-ITM_TER7,ITM_TERn | True |
| 715 | C1-715 | C1.7.5 | C1, C1.7, C1.7.5 | page:715 | T:Table C1-12; R:ITM_TPR | True |
| 716 | C1-716 | C1.7.6 | C1, C1.7, C1.7.6 | page:716 | R:ITM_TCR | True |
| 717 | C1-717 | C1.7.6 | C1, C1.7, C1.7.6 | page:717 |  | True |
| 718 | C1-718 | C1.7.6 | C1, C1.7, C1.7.6 | page:718 |  | True |
| 719 | C1-719 | C1.8.1 | C1, C1.8, C1.8.1 | page:719 |  | True |
| 720 | C1-720 | C1.8.1 | C1, C1.8, C1.8.1 | page:720 |  | True |
| 721 | C1-721 | C1.8.1 | C1, C1.8, C1.8.1 | page:721 | T:Table C1-13 | True |
| 722 | C1-722 | C1.8.1 | C1, C1.8, C1.8.1 | page:722 | T:Table C1-14 | True |
| 723 | C1-723 | C1.8.1 | C1, C1.8, C1.8.1 | page:723 | P:DataAddressMatch(),InstrAddressMatch() | True |
| 724 | C1-724 | C1.8.1 | C1, C1.8, C1.8.1 | page:724 | T:Table C1-15 | True |
| 725 | C1-725 | C1.8.1 | C1, C1.8, C1.8.1 | page:725 | T:Table C1-15 | True |
| 726 | C1-726 | C1.8.1 | C1, C1.8, C1.8.1 | page:726 | T:Table C1-16 | True |
| 727 | C1-727 | C1.8.1 | C1, C1.8, C1.8.1 | page:727 |  | True |
| 728 | C1-728 | C1.8.1 | C1, C1.8, C1.8.1 | page:728 |  | True |
| 729 | C1-729 | C1.8.1 | C1, C1.8, C1.8.1 | page:729 |  | True |
| 730 | C1-730 | C1.8.1 | C1, C1.8, C1.8.1 | page:730 |  | True |
| 731 | C1-731 | C1.8.3 | C1, C1.8, C1.8.2, C1.8.3 | page:731 |  | True |
| 732 | C1-732 | C1.8.3 | C1, C1.8, C1.8.3 | page:732 | T:Table C1-17 | True |
| 733 | C1-733 | C1.8.3 | C1, C1.8, C1.8.3 | page:733 | T:Table C1-18,Table C1-19 | True |
| 734 | C1-734 | C1.8.4 | C1, C1.8, C1.8.3, C1.8.4 | page:734 | T:Table C1-19 | True |
| 735 | C1-735 | C1.8.5 | C1, C1.8, C1.8.5 | page:735 | T:Table C1-20 | True |
| 736 | C1-736 | C1.8.6 | C1, C1.8, C1.8.6 | page:736 | T:Table C1-21 | True |
| 737 | C1-737 | C1.8.7 | C1, C1.8, C1.8.6, C1.8.7 | page:737 | T:Table C1-21; R:DWT_CTRL | True |
| 738 | C1-738 | C1.8.7 | C1, C1.8, C1.8.7 | page:738 |  | True |
| 739 | C1-739 | C1.8.7 | C1, C1.8, C1.8.7 | page:739 |  | True |
| 740 | C1-740 | C1.8.7 | C1, C1.8, C1.8.7 | page:740 |  | True |
| 741 | C1-741 | C1.8.9 | C1, C1.8, C1.8.8, C1.8.9 | page:741 | R:DWT_CPICNT,DWT_CYCCNT | True |
| 742 | C1-742 | C1.8.11 | C1, C1.8, C1.8.10, C1.8.11 | page:742 | R:DWT_EXCCNT,DWT_SLEEPCNT | True |
| 743 | C1-743 | C1.8.12 | C1, C1.8, C1.8.12 | page:743 | R:DWT_LSUCNT | True |
| 744 | C1-744 | C1.8.13 | C1, C1.8, C1.8.13 | page:744 | R:DWT_FOLDCNT | True |
| 745 | C1-745 | C1.8.16 | C1, C1.8, C1.8.14, C1.8.15, C1.8.16 | page:745 | R:DWT_COMPn,DWT_COMPx,DWT_MASKn,DWT_MASKx,DWT_PCSR | True |
| 746 | C1-746 | C1.8.17 | C1, C1.8, C1.8.17 | page:746 | R:DWT_FUNCTIONn,DWT_FUNCTIONx | True |
| 747 | C1-747 | C1.8.17 | C1, C1.8, C1.8.17 | page:747 |  | True |
| 748 | C1-748 | C1.8.17 | C1, C1.8, C1.8.17 | page:748 |  | True |
| 749 | C1-749 | C1.9 | C1, C1.9 | page:749 |  | True |
| 750 | C1-750 | C1.10.1 | C1, C1.10, C1.10.1 | page:750 | T:Table C1-22 | True |
| 751 | C1-751 | C1.10.3 | C1, C1.10, C1.10.1, C1.10.2, C1.10.3 | page:751 | T:Table C1-22; R:TPIU_CSPSR,TPIU_SSPSR | True |
| 752 | C1-752 | C1.10.5 | C1, C1.10, C1.10.4, C1.10.5 | page:752 | R:TPIU_ACPR,TPIU_SPPR | True |
| 753 | C1-753 | C1.10.6 | C1, C1.10, C1.10.6 | page:753 | R:TPIU_TYPE | True |
| 754 | C1-754 | C1.10.6 | C1, C1.10, C1.10.6 | page:754 |  | True |
| 755 | C1-755 | C1.11.1 | C1, C1.11, C1.11.1 | page:755 |  | True |
| 756 | C1-756 | C1.11.3 | C1, C1.11, C1.11.2, C1.11.3 | page:756 | T:Table C1-23; R:FP_CTRL | True |
| 757 | C1-757 | C1.11.3 | C1, C1.11, C1.11.3 | page:757 |  | True |
| 758 | C1-758 | C1.11.5 | C1, C1.11, C1.11.4, C1.11.5 | page:758 | R:FP_COMPn,FP_REMAP | True |
| 759 | C1-759 | C1.11.5 | C1, C1.11, C1.11.5 | page:759 |  | True |
| 760 | C1-760 | C1.11.5 | C1, C1.11, C1.11.5 | page:760 |  | True |
| 761 | C1-761 | C1.11.5 | C1, C1.11, C1.11.5 | page:761 |  | True |
| 762 | C1-762 | C1.11.5 | C1, C1.11, C1.11.5 | page:762 |  | True |
| 763 | 763 |  | Appendixes | page:763 |  | False |
| 764 | 764 |  | Appendixes | page:764 |  | False |
| 765 | D1-765 | D1 | D1 | page:765 |  | False |
| 766 | D1-766 | D1.1 | D1, D1.1 | page:766 | T:Table D1-1 | True |
| 767 | D1-767 | D1.1 | D1, D1.1 | page:767 | T:Table D1-1,Table D1-2 | True |
| 768 | D1-768 | D1.1 | D1, D1.1 | page:768 |  | True |
| 769 | D2-769 | D2 | D2 | page:769 |  | False |
| 770 | D2-770 | D2.1 | D2, D2.1 | page:770 | T:Table D2-1 | True |
| 771 | D2-771 | D2.1 | D2, D2.1 | page:771 | T:Table D2-1 | True |
| 772 | D2-772 | D2.1 | D2, D2.1 | page:772 | T:Table D2-1 | True |
| 773 | D2-773 | D2.2 | D2, D2.2 | page:773 |  | True |
| 774 | D2-774 | D2.3 | D2, D2.3 | page:774 | T:Table D2-2 | True |
| 775 | D2-775 | D2.3.1 | D2, D2.3, D2.3.1 | page:775 | T:Table D2-2 | True |
| 776 | D2-776 | D2.3.1 | D2, D2.3, D2.3.1 | page:776 |  | True |
| 777 | D3-777 | D3 | D3 | page:777 |  | False |
| 778 | D3-778 | D3.1.2 | D3, D3.1, D3.1.1, D3.1.2 | page:778 |  | True |
| 779 | D4-779 | D4 | D4 | page:779 |  | False |
| 780 | D4-780 | D4.1.3 | D4, D4.1, D4.1.1, D4.1.2, D4.1.3 | page:780 | T:Table D4-1 | True |
| 781 | D4-781 | D4.1.3 | D4, D4.1, D4.1.3 | page:781 | F:Figure D4-1 | True |
| 782 | D4-782 | D4.2.2 | D4, D4.2, D4.2.1, D4.2.2 | page:782 | T:Table D4-2; F:Figure D4-2 | True |
| 783 | D4-783 | D4.2.4 | D4, D4.2, D4.2.2, D4.2.3, D4.2.4 | page:783 | T:Table D4-2; F:Figure D4-3 | True |
| 784 | D4-784 | D4.2.4 | D4, D4.2, D4.2.4 | page:784 | F:Figure D4-4 | True |
| 785 | D4-785 | D4.2.5 | D4, D4.2, D4.2.4, D4.2.5 | page:785 | F:Figure D4-5,Figure D4-6 | True |
| 786 | D4-786 | D4.2.6 | D4, D4.2, D4.2.5, D4.2.6 | page:786 | F:Figure D4-7,Figure D4-8,Figure D4-9 | True |
| 787 | D4-787 | D4.2.7 | D4, D4.2, D4.2.6, D4.2.7 | page:787 | T:Table D4-3; F:Figure D4-10,Figure D4-11 | True |
| 788 | D4-788 | D4.2.8 | D4, D4.2, D4.2.8 | page:788 | T:Table D4-4; F:Figure D4-12,Figure D4-13 | True |
| 789 | D4-789 | D4.2.9 | D4, D4.2, D4.2.9 | page:789 | F:Figure D4-14 | True |
| 790 | D4-790 | D4.3.1 | D4, D4.3, D4.3.1 | page:790 | F:Figure D4-15 | True |
| 791 | D4-791 | D4.3.2 | D4, D4.3, D4.3.1, D4.3.2 | page:791 | T:Table D4-5,Table D4-6; F:Figure D4-16 | True |
| 792 | D4-792 | D4.3.3 | D4, D4.3, D4.3.2, D4.3.3 | page:792 | T:Table D4-6; F:Figure D4-17,Figure D4-18 | True |
| 793 | D4-793 | D4.3.4 | D4, D4.3, D4.3.4 | page:793 | F:Figure D4-19 | True |
| 794 | D4-794 | D4.3.4 | D4, D4.3, D4.3.4 | page:794 | T:Table D4-7; F:Figure D4-20,Figure D4-21 | True |
| 795 | D4-795 | D4.3.4 | D4, D4.3, D4.3.4 | page:795 | F:Figure D4-22 | True |
| 796 | D4-796 | D4.3.4 | D4, D4.3, D4.3.4 | page:796 |  | True |
| 797 | D5-797 | D5 | D5 | page:797 |  | False |
| 798 | D5-798 | D5.1 | D5, D5.1 | page:798 |  | True |
| 799 | D5-799 | D5.2 | D5, D5.2 | page:799 |  | True |
| 800 | D5-800 | D5.3 | D5, D5.3 | page:800 |  | True |
| 801 | D5-801 | D5.4 | D5, D5.4 | page:801 |  | True |
| 802 | D5-802 | D5.5 | D5, D5.5 | page:802 |  | True |
| 803 | D6-803 | D6 | D6 | page:803 |  | False |
| 804 | D6-804 | D6.1 | D6, D6.1 | page:804 | P:EncodingSpecificOperations(),Consistent() | True |
| 805 | D6-805 | D6.1.1 | D6, D6.1, D6.1.1 | page:805 |  | True |
| 806 | D6-806 | D6.2 | D6, D6.2 | page:806 |  | True |
| 807 | D6-807 | D6.3.2 | D6, D6.3, D6.3.1, D6.3.2 | page:807 |  | True |
| 808 | D6-808 | D6.3.7 | D6, D6.3, D6.3.3, D6.3.4, D6.3.5, D6.3.6, D6.3.7 | page:808 |  | True |
| 809 | D6-809 | D6.3.8 | D6, D6.3, D6.3.8 | page:809 |  | True |
| 810 | D6-810 | D6.3.8 | D6, D6.3, D6.3.8 | page:810 |  | True |
| 811 | D6-811 | D6.4.2 | D6, D6.4, D6.4.1, D6.4.2 | page:811 |  | True |
| 812 | D6-812 | D6.4.3 | D6, D6.4, D6.4.3 | page:812 |  | True |
| 813 | D6-813 | D6.5.3 | D6, D6.5, D6.5.1, D6.5.2, D6.5.3 | page:813 | T:Table D6-1; P:Len(),TopBit() | True |
| 814 | D6-814 | D6.5.3 | D6, D6.5, D6.5.3 | page:814 | P:BitCount(),IsOnes(),IsOnesBit(),IsZero(),IsZeroBit(),NOT(),Ones(),Replicate()... | True |
| 815 | D6-815 | D6.5.3 | D6, D6.5, D6.5.3 | page:815 | P:CountLeadingSignBits(),CountLeadingZeroBits(),HighestSetBit(),Int(),LowestSetBit(),SInt(),SignExtend(),UInt()... | True |
| 816 | D6-816 | D6.5.4 | D6, D6.5, D6.5.4 | page:816 | P:Abs() | True |
| 817 | D6-817 | D6.5.4 | D6, D6.5, D6.5.4 | page:817 | P:Align(),Max(),Min(),RoundDown(),RoundTowardsZero(),RoundUp(),Sqrt() | True |
| 818 | D6-818 | D6.6.1 | D6, D6.6, D6.6.1 | page:818 |  | True |
| 819 | D6-819 | D6.6.2 | D6, D6.6, D6.6.2 | page:819 |  | True |
| 820 | D6-820 | D6.6.2 | D6, D6.6, D6.6.2 | page:820 |  | True |
| 821 | D6-821 | D6.6.3 | D6, D6.6, D6.6.3 | page:821 |  | True |
| 822 | D6-822 | D6.7.10 | D6, D6.7, D6.7.1, D6.7.2, D6.7.3, D6.7.4, D6.7.5, D6.7.6, D6.7.7, D6.7.8, D6.7.9, D6.7.10 | page:822 | P:ArchVersion(),BKPTInstrDebugEvent(),BreakPoint(),CallSupervisor(),ConditionPassed(),ConsumptionOfSpeculativeDataBarrier(),Coproc_Accepted(),Coproc_DoneLoading()... | True |
| 823 | D6-823 | D6.7.20 | D6, D6.7, D6.7.11, D6.7.12, D6.7.13, D6.7.14, D6.7.15, D6.7.16, D6.7.17, D6.7.18, D6.7.19, D6.7.20 | page:823 | P:Coproc_GetTwoWords(),Coproc_GetWordToStore(),Coproc_InternalOperation(),Coproc_SendLoadedWord(),Coproc_SendOneWord(),Coproc_SendTwoWords(),DataMemoryBarrier(),DataSynchronizationBarrier()... | True |
| 824 | D6-824 | D6.7.30 | D6, D6.7, D6.7.21, D6.7.22, D6.7.23, D6.7.24, D6.7.25, D6.7.26, D6.7.27, D6.7.28, D6.7.29, D6.7.30 | page:824 | P:GenerateIntegerZeroDivide(),HaveDSPExt(),HaveFPExt(),Hint_Debug(),Hint_PreloadData(),Hint_PreloadInstr(),Hint_SendEvent(),Hint_Yield()... | True |
| 825 | D6-825 | D6.7.38 | D6, D6.7, D6.7.31, D6.7.32, D6.7.33, D6.7.34, D6.7.35, D6.7.36, D6.7.37, D6.7.38 | page:825 | P:ProcessorID(),ResetSCSRegs(),SerializeVFP(),SetPending(),SpeculativeSynchronizationBarrierToPA(),SpeculativeSynchronizationBarrierToVA(),ThisInstr(),VFPExcBarrier()... | True |
| 826 | D6-826 | D6.7.38 | D6, D6.7, D6.7.38 | page:826 |  | True |
| 827 | D7-827 | D7 | D7 | page:827 |  | False |
| 828 | D7-828 | D7.1 | D7, D7.1 | page:828 | T:Table D7-1 | True |
| 829 | D7-829 | D7.1 | D7, D7.1 | page:829 | T:Table D7-1 | True |
| 830 | D7-830 | D7.1 | D7, D7.1 | page:830 | T:Table D7-1 | True |
| 831 | D7-831 | D7.2 | D7, D7.2 | page:831 | T:Table D7-2; P:ArchVersion(),BKPTInstrDebugEvent(),CallSupervisor(),ConditionPassed(),ALUWritePC(),ASR(),ASR_C(),Abs()... | True |
| 832 | D7-832 | D7.2 | D7, D7.2 | page:832 | T:Table D7-2; P:ConsumptionOfSpeculativeDataBarrier(),Coproc_Accepted(),Coproc_DoneLoading(),Coproc_DoneStoring(),Coproc_GetOneWord(),Coproc_GetTwoWords(),Coproc_GetWordToStore(),Coproc_InternalOperation()... | True |
| 833 | D7-833 | D7.2 | D7, D7.2 | page:833 | T:Table D7-2; P:EncodingSpecificOperations(),DecodeImmShift(),DefaultMemoryAttributes(),DefaultPermissions(),DefaultTEXDecode(),DerivedLateArrival(),EventRegistered(),ExceptionActiveBitCount()... | True |
| 834 | D7-834 | D7.2 | D7, D7.2 | page:834 | T:Table D7-2; P:GenerateCoprocessorException(),GenerateIntegerZeroDivide(),HaveDSPExt(),HaveFPExt(),Hint_Debug(),FPHalfToSingle(),FPInfinity(),FPMaxNormal()... | True |
| 835 | D7-835 | D7.2 | D7, D7.2 | page:835 | T:Table D7-2; P:Hint_PreloadData(),Hint_PreloadInstr(),Hint_SendEvent(),Hint_Yield(),InstructionSynchronizationBarrier(),IntegerZeroDivideTrappingEnabled(),ITAdvance(),InITBlock()... | True |
| 836 | D7-836 | D7.2 | D7, D7.2 | page:836 | T:Table D7-2; P:ProcessorID(),ResetSCSRegs(),LSL(),LSL_C(),LSR(),LSR_C(),MarkExclusiveGlobal(),MarkExclusiveLocal()... | True |
| 837 | D7-837 | D7.2 | D7, D7.2 | page:837 | T:Table D7-2; P:SerializeVFP(),SpeculativeSynchronizationBarrierToPA(),ROR(),ROR_C(),RRX(),RRX_C(),RoundDown(),RoundTowardsZero()... | True |
| 838 | D7-838 | D7.2 | D7, D7.2 | page:838 | T:Table D7-2; P:SpeculativeSynchronizationBarrierToVA(),ThisInstr(),VFPExcBarrier(),PreserveFPState(),Sqrt(),StandardFPSCRValue(),TailChain(),TakePreserveFPException()... | True |
| 839 | D7-839 | D7.2 | D7, D7.2 | page:839 | T:Table D7-2; P:WriteToRegField(),ZeroExtend(),Zeros() | True |
| 840 | D7-840 | D7.2 | D7, D7.2 | page:840 |  | True |
| 841 | D8-841 | D8 | D8 | page:841 |  | False |
| 842 | D8-842 | D8.1 | D8, D8.1 | page:842 | T:Table D8-1; R:APSR,EPSR,IPSR,LR (R14),PC (R15),R0,R1,R10... | True |
| 843 | D8-843 | D8.2.2 | D8, D8.2, D8.2.1, D8.2.2 | page:843 |  | True |
| 844 | D8-844 | D8.3 | D8, D8.3 | page:844 | T:Table D8-2; R:BPIALL,DCCIMVAC,DCCISW,DCCMVAC,DCCMVAU,DCCSW,DCIMVAC,DCISW... | True |
| 845 | D8-845 | D8.3 | D8, D8.3 | page:845 | T:Table D8-2; R:SCR,SHPR1,SHPR2,SHCSR,SHPR3,MMFSR,MMFAR,STIR... | True |
| 846 | D8-846 | D8.3 | D8, D8.3 | page:846 | T:Table D8-2; R:VTOR,UFSR,SYST_CSR,SYST_CVR,SYST_RVR,SYST_CALIB | True |
| 847 | D8-847 | D8.4 | D8, D8.4 | page:847 | T:Table D8-3; R:DFSR,DHCSR,DCRSR,DCRDR,DEMCR,ITM_STIMn,ITM_TERn,ITM_TPR... | True |
| 848 | D8-848 | D8.4 | D8, D8.4 | page:848 | T:Table D8-3; R:TPIU_SSPSR,TPIU_SPPR,TPIU_TYPE | True |
| 849 | A3-79 |  | Glossary | page:849 |  | False |
| 850 | 850 |  | Glossary | page:850 |  | False |
| 851 | 851 |  | Glossary | page:851 |  | False |
| 852 | A7-236 |  | Glossary | page:852 |  | False |
| 853 | A3-80 |  | Glossary | page:853 |  | False |
| 854 | 854 |  | Glossary | page:854 |  | False |
| 855 | A3-79 |  | Glossary | page:855 |  | False |
| 856 | A4-104 |  | Glossary | page:856 |  | False |
| 857 | 857 |  | Glossary | page:857 |  | False |
| 858 | 858 |  | Glossary | page:858 |  | False |

## 13. Block Span Marker Index

说明：只保存 heading/caption/pseudocode signature 等定位块，不保存正文全文。

| Block ID | Page | Order | Type | Entity | Section Hint | Text |
| --- | --- | --- | --- | --- | --- | --- |
| block:p005:000 | 5 | 0 | chapter_or_part_heading |  |  | Preface |
| block:p005:001 | 5 | 1 | section_code_marker |  | A1.1 | A1.1 |
| block:p005:002 | 5 | 2 | section_code_marker |  | A1.2 | A1.2 |
| block:p005:003 | 5 | 3 | section_code_marker |  | A1.3 | A1.3 |
| block:p005:004 | 5 | 4 | section_code_marker |  | A2.1 | A2.1 |
| block:p005:005 | 5 | 5 | section_code_marker |  | A2.2 | A2.2 |
| block:p005:006 | 5 | 6 | section_code_marker |  | A2.3 | A2.3 |
| block:p005:007 | 5 | 7 | section_code_marker |  | A2.4 | A2.4 |
| block:p005:008 | 5 | 8 | section_code_marker |  | A2.5 | A2.5 |
| block:p005:009 | 5 | 9 | section_code_marker |  | A2.6 | A2.6 |
| block:p005:010 | 5 | 10 | section_code_marker |  | A3.1 | A3.1 |
| block:p005:011 | 5 | 11 | section_code_marker |  | A3.2 | A3.2 |
| block:p005:012 | 5 | 12 | section_code_marker |  | A3.3 | A3.3 |
| block:p005:013 | 5 | 13 | section_code_marker |  | A3.4 | A3.4 |
| block:p005:014 | 5 | 14 | section_code_marker |  | A3.5 | A3.5 |
| block:p006:000 | 6 | 0 | section_code_marker |  | A3.6 | A3.6 |
| block:p006:001 | 6 | 1 | section_code_marker |  | A3.7 | A3.7 |
| block:p006:002 | 6 | 2 | section_code_marker |  | A3.8 | A3.8 |
| block:p006:003 | 6 | 3 | section_code_marker |  | A4.1 | A4.1 |
| block:p006:004 | 6 | 4 | section_code_marker |  | A4.2 | A4.2 |
| block:p006:005 | 6 | 5 | section_code_marker |  | A4.3 | A4.3 |
| block:p006:006 | 6 | 6 | section_code_marker |  | A4.4 | A4.4 |
| block:p006:007 | 6 | 7 | section_code_marker |  | A4.5 | A4.5 |
| block:p006:008 | 6 | 8 | section_code_marker |  | A4.6 | A4.6 |
| block:p006:009 | 6 | 9 | section_code_marker |  | A4.7 | A4.7 |
| block:p006:010 | 6 | 10 | section_code_marker |  | A4.8 | A4.8 |
| block:p006:011 | 6 | 11 | section_code_marker |  | A4.9 | A4.9 |
| block:p006:012 | 6 | 12 | section_code_marker |  | A4.10 | A4.10 |
| block:p006:013 | 6 | 13 | section_code_marker |  | A4.11 | A4.11 |
| block:p006:014 | 6 | 14 | section_code_marker |  | A4.12 | A4.12 |
| block:p006:015 | 6 | 15 | section_code_marker |  | A4.13 | A4.13 |
| block:p006:016 | 6 | 16 | section_code_marker |  | A5.1 | A5.1 |
| block:p006:017 | 6 | 17 | section_code_marker |  | A5.2 | A5.2 |
| block:p006:018 | 6 | 18 | section_code_marker |  | A5.3 | A5.3 |
| block:p006:019 | 6 | 19 | section_code_marker |  | A6.1 | A6.1 |
| block:p006:020 | 6 | 20 | section_code_marker |  | A6.2 | A6.2 |
| block:p006:021 | 6 | 21 | section_code_marker |  | A6.3 | A6.3 |
| block:p006:022 | 6 | 22 | section_code_marker |  | A6.4 | A6.4 |
| block:p006:023 | 6 | 23 | section_code_marker |  | A6.5 | A6.5 |
| block:p006:024 | 6 | 24 | section_code_marker |  | A6.6 | A6.6 |
| block:p006:025 | 6 | 25 | section_code_marker |  | A6.7 | A6.7 |
| block:p006:026 | 6 | 26 | section_code_marker |  | A7.1 | A7.1 |
| block:p006:027 | 6 | 27 | section_code_marker |  | A7.2 | A7.2 |
| block:p006:028 | 6 | 28 | section_code_marker |  | A7.3 | A7.3 |
| block:p006:029 | 6 | 29 | section_code_marker |  | A7.4 | A7.4 |
| block:p006:030 | 6 | 30 | section_code_marker |  | A7.5 | A7.5 |
| block:p006:031 | 6 | 31 | section_code_marker |  | A7.6 | A7.6 |
| block:p006:032 | 6 | 32 | section_code_marker |  | A7.7 | A7.7 |
| block:p006:033 | 6 | 33 | section_code_marker |  | B1.1 | B1.1 |
| block:p006:034 | 6 | 34 | section_code_marker |  | B1.2 | B1.2 |
| block:p006:035 | 6 | 35 | section_code_marker |  | B1.3 | B1.3 |
| block:p006:036 | 6 | 36 | section_code_marker |  | B1.4 | B1.4 |
| block:p006:037 | 6 | 37 | section_code_marker |  | B1.5 | B1.5 |
| block:p006:038 | 6 | 38 | section_code_marker |  | B1.6 | B1.6 |
| block:p006:039 | 6 | 39 | section_code_marker |  | B2.1 | B2.1 |
| block:p006:040 | 6 | 40 | section_code_marker |  | B2.2 | B2.2 |
| block:p006:041 | 6 | 41 | section_code_marker |  | B2.3 | B2.3 |
| block:p007:000 | 7 | 0 | section_code_marker |  | B3.1 | B3.1 |
| block:p007:001 | 7 | 1 | section_code_marker |  | B3.2 | B3.2 |
| block:p007:002 | 7 | 2 | section_code_marker |  | B3.3 | B3.3 |
| block:p007:003 | 7 | 3 | section_code_marker |  | B3.4 | B3.4 |
| block:p007:004 | 7 | 4 | section_code_marker |  | B3.5 | B3.5 |
| block:p007:005 | 7 | 5 | section_code_marker |  | B4.1 | B4.1 |
| block:p007:006 | 7 | 6 | section_code_marker |  | B4.2 | B4.2 |
| block:p007:007 | 7 | 7 | section_code_marker |  | B4.3 | B4.3 |
| block:p007:008 | 7 | 8 | section_code_marker |  | B4.4 | B4.4 |
| block:p007:009 | 7 | 9 | section_code_marker |  | B4.5 | B4.5 |
| block:p007:010 | 7 | 10 | section_code_marker |  | B4.6 | B4.6 |
| block:p007:011 | 7 | 11 | section_code_marker |  | B4.7 | B4.7 |
| block:p007:012 | 7 | 12 | section_code_marker |  | B4.8 | B4.8 |
| block:p007:013 | 7 | 13 | section_code_marker |  | B5.1 | B5.1 |
| block:p007:014 | 7 | 14 | section_code_marker |  | B5.2 | B5.2 |
| block:p007:015 | 7 | 15 | section_code_marker |  | C1.1 | C1.1 |
| block:p007:016 | 7 | 16 | section_code_marker |  | C1.2 | C1.2 |
| block:p007:017 | 7 | 17 | section_code_marker |  | C1.3 | C1.3 |
| block:p007:018 | 7 | 18 | section_code_marker |  | C1.4 | C1.4 |
| block:p007:019 | 7 | 19 | section_code_marker |  | C1.5 | C1.5 |
| block:p007:020 | 7 | 20 | section_code_marker |  | C1.6 | C1.6 |
| block:p007:021 | 7 | 21 | section_code_marker |  | C1.7 | C1.7 |
| block:p007:022 | 7 | 22 | section_code_marker |  | C1.8 | C1.8 |
| block:p007:023 | 7 | 23 | section_code_marker |  | C1.9 | C1.9 |
| block:p007:024 | 7 | 24 | section_code_marker |  | C1.10 | C1.10 |
| block:p007:025 | 7 | 25 | section_code_marker |  | C1.11 | C1.11 |
| block:p007:026 | 7 | 26 | section_code_marker |  | D1.1 | D1.1 |
| block:p007:027 | 7 | 27 | section_code_marker |  | D2.1 | D2.1 |
| block:p007:028 | 7 | 28 | section_code_marker |  | D2.2 | D2.2 |
| block:p007:029 | 7 | 29 | section_code_marker |  | D2.3 | D2.3 |
| block:p007:030 | 7 | 30 | section_code_marker |  | D3.1 | D3.1 |
| block:p007:031 | 7 | 31 | section_code_marker |  | D4.1 | D4.1 |
| block:p007:032 | 7 | 32 | section_code_marker |  | D4.2 | D4.2 |
| block:p007:033 | 7 | 33 | section_code_marker |  | D4.3 | D4.3 |
| block:p008:000 | 8 | 0 | section_code_marker |  | D5.1 | D5.1 |
| block:p008:001 | 8 | 1 | section_code_marker |  | D5.2 | D5.2 |
| block:p008:002 | 8 | 2 | section_code_marker |  | D5.3 | D5.3 |
| block:p008:003 | 8 | 3 | section_code_marker |  | D5.4 | D5.4 |
| block:p008:004 | 8 | 4 | section_code_marker |  | D5.5 | D5.5 |
| block:p008:005 | 8 | 5 | section_code_marker |  | D6.1 | D6.1 |
| block:p008:006 | 8 | 6 | section_code_marker |  | D6.2 | D6.2 |
| block:p008:007 | 8 | 7 | section_code_marker |  | D6.3 | D6.3 |
| block:p008:008 | 8 | 8 | section_code_marker |  | D6.4 | D6.4 |
| block:p008:009 | 8 | 9 | section_code_marker |  | D6.5 | D6.5 |
| block:p008:010 | 8 | 10 | section_code_marker |  | D6.6 | D6.6 |
| block:p008:011 | 8 | 11 | section_code_marker |  | D6.7 | D6.7 |
| block:p008:012 | 8 | 12 | section_code_marker |  | D7.1 | D7.1 |
| block:p008:013 | 8 | 13 | section_code_marker |  | D7.2 | D7.2 |
| block:p008:014 | 8 | 14 | section_code_marker |  | D8.1 | D8.1 |
| block:p008:015 | 8 | 15 | section_code_marker |  | D8.2 | D8.2 |
| block:p008:016 | 8 | 16 | section_code_marker |  | D8.3 | D8.3 |
| block:p008:017 | 8 | 17 | section_code_marker |  | D8.4 | D8.4 |
| block:p008:018 | 8 | 18 | chapter_or_part_heading |  |  | Glossary |
| block:p009:000 | 9 | 0 | chapter_or_part_heading |  |  | Preface |
| block:p010:000 | 10 | 0 | chapter_or_part_heading |  |  | Preface |
| block:p010:001 | 10 | 1 | chapter_or_part_heading |  |  | Part B is profile specific. Armv7-M introduces a new programmers’ model and as such has some |
| block:p011:000 | 11 | 0 | chapter_or_part_heading |  |  | Preface |
| block:p011:001 | 11 | 1 | chapter_or_part_heading |  |  | Part A describes the application level view of the architecture. It contains the following chapters: |
| block:p011:002 | 11 | 2 | chapter_or_part_heading |  |  | Chapter A1 Introduction |
| block:p011:003 | 11 | 3 | chapter_or_part_heading |  |  | Chapter A2 Application Level Programmers’ Model |
| block:p011:004 | 11 | 4 | chapter_or_part_heading |  |  | Chapter A3 Arm Architecture Memory Model |
| block:p011:005 | 11 | 5 | chapter_or_part_heading |  |  | Chapter A4 The Armv7-M Instruction Set |
| block:p011:006 | 11 | 6 | chapter_or_part_heading |  |  | Chapter A5 The Thumb Instruction Set Encoding |
| block:p011:007 | 11 | 7 | chapter_or_part_heading |  |  | Chapter A6 The Floating-point Instruction Set Encoding |
| block:p011:008 | 11 | 8 | chapter_or_part_heading |  |  | Chapter A7 Instruction Details |
| block:p011:009 | 11 | 9 | chapter_or_part_heading |  |  | Part B describes the system level view of the architecture. It contains the following chapters: |
| block:p011:010 | 11 | 10 | chapter_or_part_heading |  |  | Chapter B1 System Level Programmers’ Model |
| block:p011:011 | 11 | 11 | chapter_or_part_heading |  |  | Chapter B2 System Memory Model |
| block:p011:012 | 11 | 12 | chapter_or_part_heading |  |  | Chapter B3 System Address Map |
| block:p011:013 | 11 | 13 | chapter_or_part_heading |  |  | Chapter B4 The CPUID Scheme |
| block:p011:014 | 11 | 14 | chapter_or_part_heading |  |  | Chapter B5 System Instruction Details |
| block:p012:000 | 12 | 0 | chapter_or_part_heading |  |  | Preface |
| block:p012:001 | 12 | 1 | chapter_or_part_heading |  |  | Part C describes the debug architecture. It contains the following chapter: |
| block:p012:002 | 12 | 2 | chapter_or_part_heading |  |  | Chapter C1 Armv7-M Debug |
| block:p012:003 | 12 | 3 | chapter_or_part_heading |  |  | Appendix D1 Armv7-M CoreSight Infrastructure IDs |
| block:p012:004 | 12 | 4 | chapter_or_part_heading |  |  | Appendix D2 Legacy Instruction Mnemonics |
| block:p012:005 | 12 | 5 | chapter_or_part_heading |  |  | Appendix D3 Deprecated Features in Armv7-M |
| block:p012:006 | 12 | 6 | chapter_or_part_heading |  |  | Appendix D4 Debug ITM and DWT Packet Protocol |
| block:p012:007 | 12 | 7 | chapter_or_part_heading |  |  | Appendix D5 Armv7-R Differences |
| block:p012:008 | 12 | 8 | chapter_or_part_heading |  |  | Appendix D6 Pseudocode Definition |
| block:p012:009 | 12 | 9 | chapter_or_part_heading |  |  | Appendix D7 Pseudocode Index |
| block:p012:010 | 12 | 10 | chapter_or_part_heading |  |  | Appendix D8 Register Index |
| block:p012:011 | 12 | 11 | chapter_or_part_heading |  |  | Glossary |
| block:p013:000 | 13 | 0 | chapter_or_part_heading |  |  | Preface |
| block:p014:000 | 14 | 0 | chapter_or_part_heading |  |  | Preface |
| block:p015:000 | 15 | 0 | chapter_or_part_heading |  |  | Preface |
| block:p016:000 | 16 | 0 | chapter_or_part_heading |  |  | Preface |
| block:p020:000 | 20 | 0 | section_heading |  | A1 | A1 Introduction |
| block:p020:001 | 20 | 1 | section_heading |  | A1.1 | A1.1 About the Armv7 architecture, and architecture profiles |
| block:p020:002 | 20 | 2 | section_code_marker |  | A1.1 | A1.1 |
| block:p021:000 | 21 | 0 | section_heading |  | A1 | A1 Introduction |
| block:p021:001 | 21 | 1 | section_heading |  | A1.2 | A1.2 The Armv7-M architecture profile |
| block:p021:002 | 21 | 2 | section_code_marker |  | A1.2 | A1.2 |
| block:p021:003 | 21 | 3 | section_code_marker |  | A1.2.1 | A1.2.1 |
| block:p021:004 | 21 | 4 | chapter_or_part_heading |  |  | Chapter A5 The Thumb Instruction Set Encoding. |
| block:p021:005 | 21 | 5 | chapter_or_part_heading |  |  | Chapter A6 The Floating-point Instruction Set Encoding. |
| block:p021:006 | 21 | 6 | chapter_or_part_heading |  |  | Chapter A7 Instruction Details. |
| block:p021:007 | 21 | 7 | chapter_or_part_heading |  |  | Chapter B5 System Instruction Details. |
| block:p022:000 | 22 | 0 | section_heading |  | A1 | A1 Introduction |
| block:p022:001 | 22 | 1 | section_heading |  | A1.3 | A1.3 Architecture extensions |
| block:p022:002 | 22 | 2 | section_code_marker |  | A1.3 | A1.3 |
| block:p022:003 | 22 | 3 | table_caption | Table A1-1 |  | Table A1-1 Floating-point Extension full characterizations |
| block:p024:000 | 24 | 0 | section_heading |  | A2 | A2 Application Level Programmers’ Model |
| block:p024:001 | 24 | 1 | section_heading |  | A2.1 | A2.1 About the application level programmers’ model |
| block:p024:002 | 24 | 2 | section_code_marker |  | A2.1 | A2.1 |
| block:p024:003 | 24 | 3 | section_code_marker |  | A2.1.1 | A2.1.1 |
| block:p025:000 | 25 | 0 | section_heading |  | A2 | A2 Application Level Programmers’ Model |
| block:p025:001 | 25 | 1 | section_heading |  | A2.2 | A2.2 Arm processor data types and arithmetic |
| block:p025:002 | 25 | 2 | section_code_marker |  | A2.2 | A2.2 |
| block:p025:003 | 25 | 3 | section_code_marker |  | A2.2.1 | A2.2.1 |
| block:p025:004 | 25 | 4 | chapter_or_part_heading |  |  | Appendix D6 Pseudocode Definition gives a general description of the Arm pseudocode. |
| block:p026:000 | 26 | 0 | section_heading |  | A2 | A2 Application Level Programmers’ Model |
| block:p026:001 | 26 | 1 | section_heading |  | A2.2 | A2.2 Arm processor data types and arithmetic |
| block:p026:002 | 26 | 2 | pseudocode_signature |  |  | // LSL_C() |
| block:p026:003 | 26 | 3 | pseudocode_signature |  |  | // LSL() |
| block:p026:004 | 26 | 4 | pseudocode_signature |  |  | // LSR_C() |
| block:p026:005 | 26 | 5 | pseudocode_signature |  |  | // LSR() |
| block:p027:000 | 27 | 0 | section_heading |  | A2 | A2 Application Level Programmers’ Model |
| block:p027:001 | 27 | 1 | section_heading |  | A2.2 | A2.2 Arm processor data types and arithmetic |
| block:p027:002 | 27 | 2 | pseudocode_signature |  |  | // ASR_C() |
| block:p027:003 | 27 | 3 | pseudocode_signature |  |  | // ASR() |
| block:p027:004 | 27 | 4 | pseudocode_signature |  |  | // ROR_C() |
| block:p027:005 | 27 | 5 | pseudocode_signature |  |  | // ROR() |
| block:p027:006 | 27 | 6 | pseudocode_signature |  |  | // RRX_C() |
| block:p027:007 | 27 | 7 | pseudocode_signature |  |  | // RRX() |
| block:p028:000 | 28 | 0 | section_heading |  | A2 | A2 Application Level Programmers’ Model |
| block:p028:001 | 28 | 1 | section_heading |  | A2.2 | A2.2 Arm processor data types and arithmetic |
| block:p028:002 | 28 | 2 | pseudocode_signature |  |  | // AddWithCarry() |
| block:p029:000 | 29 | 0 | section_heading |  | A2 | A2 Application Level Programmers’ Model |
| block:p029:001 | 29 | 1 | section_heading |  | A2.2 | A2.2 Arm processor data types and arithmetic |
| block:p029:002 | 29 | 2 | pseudocode_signature |  |  | // SignedSatQ() |
| block:p029:003 | 29 | 3 | pseudocode_signature |  |  | (bits(N), boolean) SignedSatQ(integer i, integer N) |
| block:p029:004 | 29 | 4 | pseudocode_signature |  |  | // UnsignedSatQ() |
| block:p029:005 | 29 | 5 | pseudocode_signature |  |  | (bits(N), boolean) UnsignedSatQ(integer i, integer N) |
| block:p029:006 | 29 | 6 | pseudocode_signature |  |  | // SignedSat() |
| block:p029:007 | 29 | 7 | pseudocode_signature |  |  | bits(N) SignedSat(integer i, integer N) |
| block:p029:008 | 29 | 8 | pseudocode_signature |  |  | // UnsignedSat() |
| block:p029:009 | 29 | 9 | pseudocode_signature |  |  | bits(N) UnsignedSat(integer i, integer N) |
| block:p029:010 | 29 | 10 | pseudocode_signature |  |  | // SatQ() |
| block:p029:011 | 29 | 11 | pseudocode_signature |  |  | (bits(N), boolean) SatQ(integer i, integer N, boolean unsigned) |
| block:p029:012 | 29 | 12 | pseudocode_signature |  |  | // Sat() |
| block:p029:013 | 29 | 13 | pseudocode_signature |  |  | bits(N) Sat(integer i, integer N, boolean unsigned) |
| block:p030:000 | 30 | 0 | section_heading |  | A2 | A2 Application Level Programmers’ Model |
| block:p030:001 | 30 | 1 | section_heading |  | A2.3 | A2.3 Registers and Execution state |
| block:p030:002 | 30 | 2 | section_code_marker |  | A2.3 | A2.3 |
| block:p030:003 | 30 | 3 | section_code_marker |  | A2.3.1 | A2.3.1 |
| block:p030:004 | 30 | 4 | pseudocode_signature |  |  | // BranchWritePC() |
| block:p031:000 | 31 | 0 | section_heading |  | A2 | A2 Application Level Programmers’ Model |
| block:p031:001 | 31 | 1 | section_heading |  | A2.3 | A2.3 Registers and Execution state |
| block:p031:002 | 31 | 2 | pseudocode_signature |  |  | // BXWritePC() |
| block:p031:003 | 31 | 3 | pseudocode_signature |  |  | // BLXWritePC() |
| block:p031:004 | 31 | 4 | pseudocode_signature |  |  | // LoadWritePC() |
| block:p031:005 | 31 | 5 | pseudocode_signature |  |  | // ALUWritePC() |
| block:p031:006 | 31 | 6 | section_code_marker |  | A2.3.2 | A2.3.2 |
| block:p032:000 | 32 | 0 | section_heading |  | A2 | A2 Application Level Programmers’ Model |
| block:p032:001 | 32 | 1 | section_heading |  | A2.3 | A2.3 Registers and Execution state |
| block:p032:002 | 32 | 2 | section_code_marker |  | A2.3.3 | A2.3.3 |
| block:p032:003 | 32 | 3 | chapter_or_part_heading |  |  | Chapter A7 Instruction Details for a list of the instructions supported. |
| block:p032:004 | 32 | 4 | section_code_marker |  | A2.3.4 | A2.3.4 |
| block:p033:000 | 33 | 0 | section_heading |  | A2 | A2 Application Level Programmers’ Model |
| block:p033:001 | 33 | 1 | section_heading |  | A2.4 | A2.4 Exceptions, faults and interrupts |
| block:p033:002 | 33 | 2 | section_code_marker |  | A2.4 | A2.4 |
| block:p033:003 | 33 | 3 | section_code_marker |  | A2.4.1 | A2.4.1 |
| block:p034:000 | 34 | 0 | section_heading |  | A2 | A2 Application Level Programmers’ Model |
| block:p034:001 | 34 | 1 | section_heading |  | A2.5 | A2.5 The optional Floating-point Extension |
| block:p034:002 | 34 | 2 | section_code_marker |  | A2.5 | A2.5 |
| block:p034:003 | 34 | 3 | section_code_marker |  | A2.5.1 | A2.5.1 |
| block:p035:000 | 35 | 0 | section_heading |  | A2 | A2 Application Level Programmers’ Model |
| block:p035:001 | 35 | 1 | section_heading |  | A2.5 | A2.5 The optional Floating-point Extension |
| block:p035:002 | 35 | 2 | table_caption | Table A2-1 |  | Table A2-1 shows how the terminology in this manual differs from that used in IEEE 754-2008. |
| block:p035:003 | 35 | 3 | table_caption | Table A2-1 |  | Table A2-1 Default NaN encoding |
| block:p035:004 | 35 | 4 | section_code_marker |  | A2.5.2 | A2.5.2 |
| block:p035:005 | 35 | 5 | section_code_marker |  | D0 | D0 |
| block:p035:006 | 35 | 6 | section_code_marker |  | D1 | D1 |
| block:p035:007 | 35 | 7 | section_code_marker |  | D2 | D2 |
| block:p035:008 | 35 | 8 | section_code_marker |  | D3 | D3 |
| block:p035:009 | 35 | 9 | section_code_marker |  | D14 | D14 |
| block:p035:010 | 35 | 10 | section_code_marker |  | D15 | D15 |
| block:p035:011 | 35 | 11 | figure_caption | Figure A2-1 |  | Figure A2-1 Alternative views of the FP extension register bank |
| block:p036:000 | 36 | 0 | section_heading |  | A2 | A2 Application Level Programmers’ Model |
| block:p036:001 | 36 | 1 | section_heading |  | A2.5 | A2.5 The optional Floating-point Extension |
| block:p036:002 | 36 | 2 | pseudocode_signature |  |  | // S[] - non-assignment form |
| block:p036:003 | 36 | 3 | pseudocode_signature |  |  | // S[] - assignment form |
| block:p036:004 | 36 | 4 | pseudocode_signature |  |  | // D[] - non-assignment form |
| block:p036:005 | 36 | 5 | pseudocode_signature |  |  | // D[] - assignment form |
| block:p037:000 | 37 | 0 | section_heading |  | A2 | A2 Application Level Programmers’ Model |
| block:p037:001 | 37 | 1 | section_heading |  | A2.5 | A2.5 The optional Floating-point Extension |
| block:p037:002 | 37 | 2 | section_code_marker |  | A2.5.3 | A2.5.3 |
| block:p038:000 | 38 | 0 | section_heading |  | A2 | A2 Application Level Programmers’ Model |
| block:p038:001 | 38 | 1 | section_heading |  | A2.5 | A2.5 The optional Floating-point Extension |
| block:p038:002 | 38 | 2 | section_code_marker |  | A2.5.4 | A2.5.4 |
| block:p039:000 | 39 | 0 | section_heading |  | A2 | A2 Application Level Programmers’ Model |
| block:p039:001 | 39 | 1 | section_heading |  | A2.5 | A2.5 The optional Floating-point Extension |
| block:p040:000 | 40 | 0 | section_heading |  | A2 | A2 Application Level Programmers’ Model |
| block:p040:001 | 40 | 1 | section_heading |  | A2.5 | A2.5 The optional Floating-point Extension |
| block:p041:000 | 41 | 0 | section_heading |  | A2 | A2 Application Level Programmers’ Model |
| block:p041:001 | 41 | 1 | section_heading |  | A2.5 | A2.5 The optional Floating-point Extension |
| block:p042:000 | 42 | 0 | section_heading |  | A2 | A2 Application Level Programmers’ Model |
| block:p042:001 | 42 | 1 | section_heading |  | A2.5 | A2.5 The optional Floating-point Extension |
| block:p043:000 | 43 | 0 | section_heading |  | A2 | A2 Application Level Programmers’ Model |
| block:p043:001 | 43 | 1 | section_heading |  | A2.5 | A2.5 The optional Floating-point Extension |
| block:p044:000 | 44 | 0 | section_heading |  | A2 | A2 Application Level Programmers’ Model |
| block:p044:001 | 44 | 1 | section_heading |  | A2.5 | A2.5 The optional Floating-point Extension |
| block:p044:002 | 44 | 2 | table_caption | Table A2-2 |  | Table A2-2 shows the format of the default NaN for Arm floating-point processors. |
| block:p044:003 | 44 | 3 | table_caption | Table A2-2 |  | Table A2-2 Default NaN encoding |
| block:p045:000 | 45 | 0 | section_heading |  | A2 | A2 Application Level Programmers’ Model |
| block:p045:001 | 45 | 1 | section_heading |  | A2.5 | A2.5 The optional Floating-point Extension |
| block:p045:002 | 45 | 2 | table_caption | Table A2-3 |  | Table A2-3 shows the default results of the floating-point exceptions: |
| block:p045:003 | 45 | 3 | table_caption | Table A2-3 |  | Table A2-3 Floating-point exception default results |
| block:p046:000 | 46 | 0 | section_heading |  | A2 | A2 Application Level Programmers’ Model |
| block:p046:001 | 46 | 1 | section_heading |  | A2.5 | A2.5 The optional Floating-point Extension |
| block:p046:002 | 46 | 2 | pseudocode_signature |  |  | // FPZero() |
| block:p046:003 | 46 | 3 | pseudocode_signature |  |  | bits(N) FPZero(bit sign, integer N) |
| block:p046:004 | 46 | 4 | pseudocode_signature |  |  | // FPInfinity() |
| block:p046:005 | 46 | 5 | pseudocode_signature |  |  | bits(N) FPInfinity(bit sign, integer N) |
| block:p047:000 | 47 | 0 | section_heading |  | A2 | A2 Application Level Programmers’ Model |
| block:p047:001 | 47 | 1 | section_heading |  | A2.5 | A2.5 The optional Floating-point Extension |
| block:p047:002 | 47 | 2 | pseudocode_signature |  |  | // FPMaxNormal() |
| block:p047:003 | 47 | 3 | pseudocode_signature |  |  | bits(N) FPMaxNormal(bit sign, integer N) |
| block:p047:004 | 47 | 4 | pseudocode_signature |  |  | // FPDefaultNaN() |
| block:p047:005 | 47 | 5 | pseudocode_signature |  |  | bits(N) FPDefaultNaN(integer N) |
| block:p047:006 | 47 | 6 | pseudocode_signature |  |  | // FPNeg() |
| block:p047:007 | 47 | 7 | pseudocode_signature |  |  | // FPAbs() |
| block:p047:008 | 47 | 8 | pseudocode_signature |  |  | // FPUnpack() |
| block:p048:000 | 48 | 0 | section_heading |  | A2 | A2 Application Level Programmers’ Model |
| block:p048:001 | 48 | 1 | section_heading |  | A2.5 | A2.5 The optional Floating-point Extension |
| block:p049:000 | 49 | 0 | section_heading |  | A2 | A2 Application Level Programmers’ Model |
| block:p049:001 | 49 | 1 | section_heading |  | A2.5 | A2.5 The optional Floating-point Extension |
| block:p049:002 | 49 | 2 | pseudocode_signature |  |  | // FPProcessException() |
| block:p049:003 | 49 | 3 | pseudocode_signature |  |  | // FPProcessNaN() |
| block:p049:004 | 49 | 4 | pseudocode_signature |  |  | // FPProcessNaNs() |
| block:p050:000 | 50 | 0 | section_heading |  | A2 | A2 Application Level Programmers’ Model |
| block:p050:001 | 50 | 1 | section_heading |  | A2.5 | A2.5 The optional Floating-point Extension |
| block:p050:002 | 50 | 2 | pseudocode_signature |  |  | // FPProcessNaNs3() |
| block:p050:003 | 50 | 3 | pseudocode_signature |  |  | // FPRound() |
| block:p051:000 | 51 | 0 | section_heading |  | A2 | A2 Application Level Programmers’ Model |
| block:p051:001 | 51 | 1 | section_heading |  | A2.5 | A2.5 The optional Floating-point Extension |
| block:p052:000 | 52 | 0 | section_heading |  | A2 | A2 Application Level Programmers’ Model |
| block:p052:001 | 52 | 1 | section_heading |  | A2.5 | A2.5 The optional Floating-point Extension |
| block:p052:002 | 52 | 2 | pseudocode_signature |  |  | // FPRoundInt() |
| block:p053:000 | 53 | 0 | section_heading |  | A2 | A2 Application Level Programmers’ Model |
| block:p053:001 | 53 | 1 | section_heading |  | A2.5 | A2.5 The optional Floating-point Extension |
| block:p053:002 | 53 | 2 | pseudocode_signature |  |  | // StandardFPSCRValue() |
| block:p053:003 | 53 | 3 | pseudocode_signature |  |  | bits(32) StandardFPSCRValue() |
| block:p053:004 | 53 | 4 | table_caption | Table A2-4 |  | Table A2-4 FP comparison flag values |
| block:p053:005 | 53 | 5 | pseudocode_signature |  |  | // FPCompare() |
| block:p053:006 | 53 | 6 | pseudocode_signature |  |  | // FPAdd() |
| block:p054:000 | 54 | 0 | section_heading |  | A2 | A2 Application Level Programmers’ Model |
| block:p054:001 | 54 | 1 | section_heading |  | A2.5 | A2.5 The optional Floating-point Extension |
| block:p054:002 | 54 | 2 | pseudocode_signature |  |  | // FPSub() |
| block:p054:003 | 54 | 3 | pseudocode_signature |  |  | // FPMul() |
| block:p055:000 | 55 | 0 | section_heading |  | A2 | A2 Application Level Programmers’ Model |
| block:p055:001 | 55 | 1 | section_heading |  | A2.5 | A2.5 The optional Floating-point Extension |
| block:p055:002 | 55 | 2 | pseudocode_signature |  |  | // FPDiv() |
| block:p055:003 | 55 | 3 | pseudocode_signature |  |  | // FPMulAdd() |
| block:p056:000 | 56 | 0 | section_heading |  | A2 | A2 Application Level Programmers’ Model |
| block:p056:001 | 56 | 1 | section_heading |  | A2.5 | A2.5 The optional Floating-point Extension |
| block:p056:002 | 56 | 2 | pseudocode_signature |  |  | // FPSqrt() |
| block:p056:003 | 56 | 3 | pseudocode_signature |  |  | // FPHalfToSingle() |
| block:p057:000 | 57 | 0 | section_heading |  | A2 | A2 Application Level Programmers’ Model |
| block:p057:001 | 57 | 1 | section_heading |  | A2.5 | A2.5 The optional Floating-point Extension |
| block:p057:002 | 57 | 2 | pseudocode_signature |  |  | // FPSingleToHalf() |
| block:p057:003 | 57 | 3 | pseudocode_signature |  |  | // FPHalfToDouble() |
| block:p058:000 | 58 | 0 | section_heading |  | A2 | A2 Application Level Programmers’ Model |
| block:p058:001 | 58 | 1 | section_heading |  | A2.5 | A2.5 The optional Floating-point Extension |
| block:p058:002 | 58 | 2 | pseudocode_signature |  |  | // FPDoubleToHalf() |
| block:p058:003 | 58 | 3 | pseudocode_signature |  |  | // FPToFixed() |
| block:p059:000 | 59 | 0 | section_heading |  | A2 | A2 Application Level Programmers’ Model |
| block:p059:001 | 59 | 1 | section_heading |  | A2.5 | A2.5 The optional Floating-point Extension |
| block:p059:002 | 59 | 2 | pseudocode_signature |  |  | // FixedToFP() |
| block:p059:003 | 59 | 3 | pseudocode_signature |  |  | // FPToFixedDirected() |
| block:p060:000 | 60 | 0 | section_heading |  | A2 | A2 Application Level Programmers’ Model |
| block:p060:001 | 60 | 1 | section_heading |  | A2.5 | A2.5 The optional Floating-point Extension |
| block:p060:002 | 60 | 2 | pseudocode_signature |  |  | // FPMinNum() |
| block:p060:003 | 60 | 3 | pseudocode_signature |  |  | // FPMaxNum() |
| block:p061:000 | 61 | 0 | section_heading |  | A2 | A2 Application Level Programmers’ Model |
| block:p061:001 | 61 | 1 | section_heading |  | A2.6 | A2.6 Coprocessor support |
| block:p061:002 | 61 | 2 | section_code_marker |  | A2.6 | A2.6 |
| block:p062:000 | 62 | 0 | section_heading |  | A2 | A2 Application Level Programmers’ Model |
| block:p062:001 | 62 | 1 | section_heading |  | A2.6 | A2.6 Coprocessor support |
| block:p064:000 | 64 | 0 | section_heading |  | A3 | A3 Arm Architecture Memory Model |
| block:p064:001 | 64 | 1 | section_heading |  | A3.1 | A3.1 Address space |
| block:p064:002 | 64 | 2 | section_code_marker |  | A3.1 | A3.1 |
| block:p065:000 | 65 | 0 | section_heading |  | A3 | A3 Arm Architecture Memory Model |
| block:p065:001 | 65 | 1 | section_heading |  | A3.2 | A3.2 Alignment support |
| block:p065:002 | 65 | 2 | section_code_marker |  | A3.2 | A3.2 |
| block:p065:003 | 65 | 3 | section_code_marker |  | A3.2.1 | A3.2.1 |
| block:p066:000 | 66 | 0 | section_heading |  | A3 | A3 Arm Architecture Memory Model |
| block:p066:001 | 66 | 1 | section_heading |  | A3.2 | A3.2 Alignment support |
| block:p067:000 | 67 | 0 | section_heading |  | A3 | A3 Arm Architecture Memory Model |
| block:p067:001 | 67 | 1 | section_heading |  | A3.3 | A3.3 Endian support |
| block:p067:002 | 67 | 2 | section_code_marker |  | A3.3 | A3.3 |
| block:p067:003 | 67 | 3 | figure_caption | Figure A3-1 |  | Figure A3-1 Little-endian byte format |
| block:p067:004 | 67 | 4 | figure_caption | Figure A3-2 |  | Figure A3-2 Big-endian byte format |
| block:p067:005 | 67 | 5 | figure_caption | Figure A3-3 |  | Figure A3-3 Little-endian memory system |
| block:p068:000 | 68 | 0 | section_heading |  | A3 | A3 Arm Architecture Memory Model |
| block:p068:001 | 68 | 1 | section_heading |  | A3.3 | A3.3 Endian support |
| block:p068:002 | 68 | 2 | figure_caption | Figure A3-4 |  | Figure A3-4 Big-endian memory system |
| block:p068:003 | 68 | 3 | section_code_marker |  | A3.3.1 | A3.3.1 |
| block:p068:004 | 68 | 4 | figure_caption | Figure A3-5 |  | Figure A3-5 Instruction byte order in memory |
| block:p068:005 | 68 | 5 | pseudocode_signature |  |  | // BigEndian() |
| block:p068:006 | 68 | 6 | pseudocode_signature |  |  | boolean BigEndian() |
| block:p069:000 | 69 | 0 | section_heading |  | A3 | A3 Arm Architecture Memory Model |
| block:p069:001 | 69 | 1 | section_heading |  | A3.3 | A3.3 Endian support |
| block:p069:002 | 69 | 2 | section_code_marker |  | A3.3.2 | A3.3.2 |
| block:p069:003 | 69 | 3 | table_caption | Table A3-1 |  | Table A3-1 Load-store and element size association |
| block:p069:004 | 69 | 4 | section_code_marker |  | A3.3.3 | A3.3.3 |
| block:p070:000 | 70 | 0 | section_heading |  | A3 | A3 Arm Architecture Memory Model |
| block:p070:001 | 70 | 1 | section_heading |  | A3.4 | A3.4 Synchronization and semaphores |
| block:p070:002 | 70 | 2 | section_code_marker |  | A3.4 | A3.4 |
| block:p070:003 | 70 | 3 | section_code_marker |  | A3.4.1 | A3.4.1 |
| block:p071:000 | 71 | 0 | section_heading |  | A3 | A3 Arm Architecture Memory Model |
| block:p071:001 | 71 | 1 | section_heading |  | A3.4 | A3.4 Synchronization and semaphores |
| block:p071:002 | 71 | 2 | figure_caption | Figure A3-6 |  | Figure A3-6 shows the state machine for the local monitor. Table A3-2 on page A3-72 shows the effect of each of |
| block:p071:003 | 71 | 3 | figure_caption | Figure A3-6 |  | Figure A3-6 Local monitor state machine diagram |
| block:p072:000 | 72 | 0 | section_heading |  | A3 | A3 Arm Architecture Memory Model |
| block:p072:001 | 72 | 1 | section_heading |  | A3.4 | A3.4 Synchronization and semaphores |
| block:p072:002 | 72 | 2 | table_caption | Table A3-2 |  | Table A3-2 shows the effect of the operations shown in Figure A3-6 on page A3-71. |
| block:p072:003 | 72 | 3 | table_caption | Table A3-2 |  | Table A3-2 Effect of Exclusive instructions and write operations on local monitor |
| block:p072:004 | 72 | 4 | section_code_marker |  | A3.4.2 | A3.4.2 |
| block:p073:000 | 73 | 0 | section_heading |  | A3 | A3 Arm Architecture Memory Model |
| block:p073:001 | 73 | 1 | section_heading |  | A3.4 | A3.4 Synchronization and semaphores |
| block:p073:002 | 73 | 2 | figure_caption | Figure A3-7 |  | Figure A3-7 on page A3-74 shows the state machine for processor(n) in a global monitor. Table A3-3 on |
| block:p074:000 | 74 | 0 | section_heading |  | A3 | A3 Arm Architecture Memory Model |
| block:p074:001 | 74 | 1 | section_heading |  | A3.4 | A3.4 Synchronization and semaphores |
| block:p074:002 | 74 | 2 | figure_caption | Figure A3-7 |  | Figure A3-7 Global monitor state machine diagram for a processor in a multiprocessor system |
| block:p074:003 | 74 | 3 | table_caption | Table A3-3 |  | Table A3-3 shows the effect of the operations shown in Figure A3-7. |
| block:p074:004 | 74 | 4 | table_caption | Table A3-3 |  | Table A3-3 Effect of load/store operations on global monitor for processor(n) |
| block:p075:000 | 75 | 0 | section_heading |  | A3 | A3 Arm Architecture Memory Model |
| block:p075:001 | 75 | 1 | section_heading |  | A3.4 | A3.4 Synchronization and semaphores |
| block:p075:002 | 75 | 2 | table_caption | Table A3-3 |  | Table A3-3 Effect of load/store operations on global monitor for processor(n) (continued) |
| block:p075:003 | 75 | 3 | section_code_marker |  | A3.4.3 | A3.4.3 |
| block:p076:000 | 76 | 0 | section_heading |  | A3 | A3 Arm Architecture Memory Model |
| block:p076:001 | 76 | 1 | section_heading |  | A3.4 | A3.4 Synchronization and semaphores |
| block:p076:002 | 76 | 2 | section_code_marker |  | A3.4.4 | A3.4.4 |
| block:p076:003 | 76 | 3 | section_code_marker |  | A3.4.5 | A3.4.5 |
| block:p077:000 | 77 | 0 | section_heading |  | A3 | A3 Arm Architecture Memory Model |
| block:p077:001 | 77 | 1 | section_heading |  | A3.4 | A3.4 Synchronization and semaphores |
| block:p077:002 | 77 | 2 | section_code_marker |  | A3.4.6 | A3.4.6 |
| block:p078:000 | 78 | 0 | section_heading |  | A3 | A3 Arm Architecture Memory Model |
| block:p078:001 | 78 | 1 | section_heading |  | A3.5 | A3.5 Memory types and attributes and the memory order model |
| block:p078:002 | 78 | 2 | section_code_marker |  | A3.5 | A3.5 |
| block:p078:003 | 78 | 3 | section_code_marker |  | A3.5.1 | A3.5.1 |
| block:p079:000 | 79 | 0 | section_heading |  | A3 | A3 Arm Architecture Memory Model |
| block:p079:001 | 79 | 1 | section_heading |  | A3.5 | A3.5 Memory types and attributes and the memory order model |
| block:p079:002 | 79 | 2 | section_code_marker |  | A3.5.2 | A3.5.2 |
| block:p079:003 | 79 | 3 | table_caption | Table A3-4 |  | Table A3-4 summarizes the memory attributes. For more information about these attributes see: |
| block:p079:004 | 79 | 4 | table_caption | Table A3-4 |  | Table A3-4 Memory attribute summary |
| block:p079:005 | 79 | 5 | section_code_marker |  | A3.5.3 | A3.5.3 |
| block:p080:000 | 80 | 0 | section_heading |  | A3 | A3 Arm Architecture Memory Model |
| block:p080:001 | 80 | 1 | section_heading |  | A3.5 | A3.5 Memory types and attributes and the memory order model |
| block:p080:002 | 80 | 2 | section_code_marker |  | A3.5.4 | A3.5.4 |
| block:p081:000 | 81 | 0 | section_heading |  | A3 | A3 Arm Architecture Memory Model |
| block:p081:001 | 81 | 1 | section_heading |  | A3.5 | A3.5 Memory types and attributes and the memory order model |
| block:p082:000 | 82 | 0 | section_heading |  | A3 | A3 Arm Architecture Memory Model |
| block:p082:001 | 82 | 1 | section_heading |  | A3.5 | A3.5 Memory types and attributes and the memory order model |
| block:p082:002 | 82 | 2 | section_code_marker |  | A3.5.5 | A3.5.5 |
| block:p083:000 | 83 | 0 | section_heading |  | A3 | A3 Arm Architecture Memory Model |
| block:p083:001 | 83 | 1 | section_heading |  | A3.5 | A3.5 Memory types and attributes and the memory order model |
| block:p083:002 | 83 | 2 | section_code_marker |  | A3.5.6 | A3.5.6 |
| block:p083:003 | 83 | 3 | section_code_marker |  | A3.5.7 | A3.5.7 |
| block:p084:000 | 84 | 0 | section_heading |  | A3 | A3 Arm Architecture Memory Model |
| block:p084:001 | 84 | 1 | section_heading |  | A3.5 | A3.5 Memory types and attributes and the memory order model |
| block:p085:000 | 85 | 0 | section_heading |  | A3 | A3 Arm Architecture Memory Model |
| block:p085:001 | 85 | 1 | section_heading |  | A3.5 | A3.5 Memory types and attributes and the memory order model |
| block:p086:000 | 86 | 0 | section_heading |  | A3 | A3 Arm Architecture Memory Model |
| block:p086:001 | 86 | 1 | section_heading |  | A3.5 | A3.5 Memory types and attributes and the memory order model |
| block:p087:000 | 87 | 0 | section_heading |  | A3 | A3 Arm Architecture Memory Model |
| block:p087:001 | 87 | 1 | section_heading |  | A3.6 | A3.6 Access rights |
| block:p087:002 | 87 | 2 | section_code_marker |  | A3.6 | A3.6 |
| block:p087:003 | 87 | 3 | section_code_marker |  | A3.6.1 | A3.6.1 |
| block:p087:004 | 87 | 4 | section_code_marker |  | A3.6.2 | A3.6.2 |
| block:p088:000 | 88 | 0 | section_heading |  | A3 | A3 Arm Architecture Memory Model |
| block:p088:001 | 88 | 1 | section_heading |  | A3.6 | A3.6 Access rights |
| block:p089:000 | 89 | 0 | section_heading |  | A3 | A3 Arm Architecture Memory Model |
| block:p089:001 | 89 | 1 | section_heading |  | A3.7 | A3.7 Memory access order |
| block:p089:002 | 89 | 2 | section_code_marker |  | A3.7 | A3.7 |
| block:p089:003 | 89 | 3 | section_code_marker |  | A3.7.1 | A3.7.1 |
| block:p090:000 | 90 | 0 | section_heading |  | A3 | A3 Arm Architecture Memory Model |
| block:p090:001 | 90 | 1 | section_heading |  | A3.7 | A3.7 Memory access order |
| block:p091:000 | 91 | 0 | section_heading |  | A3 | A3 Arm Architecture Memory Model |
| block:p091:001 | 91 | 1 | section_heading |  | A3.7 | A3.7 Memory access order |
| block:p091:002 | 91 | 2 | section_code_marker |  | A3.7.2 | A3.7.2 |
| block:p091:003 | 91 | 3 | figure_caption | Figure A3-8 |  | Figure A3-8 on page A3-92 shows the memory ordering between two explicit accesses A1 and A2, where A1 occurs |
| block:p092:000 | 92 | 0 | section_heading |  | A3 | A3 Arm Architecture Memory Model |
| block:p092:001 | 92 | 1 | section_heading |  | A3.7 | A3.7 Memory access order |
| block:p092:002 | 92 | 2 | section_code_marker |  | A2 | A2 |
| block:p092:003 | 92 | 3 | section_code_marker |  | A1 | A1 |
| block:p092:004 | 92 | 4 | figure_caption | Figure A3-8 |  | Figure A3-8 Memory ordering restrictions |
| block:p092:005 | 92 | 5 | section_heading |  | A1 | A1 < A2 if the instruction that generates A1 occurs before the instruction that generates A2 in program order. |
| block:p092:006 | 92 | 6 | section_heading |  | A2 | A2 < A1 if the instruction that generates A2 occurs before the instruction that generates A1 in program order. |
| block:p092:007 | 92 | 7 | section_heading |  | A1 | A1 <= A2 if the address of A1 is less than the address of A2. |
| block:p092:008 | 92 | 8 | section_heading |  | A2 | A2 <= A1 if the address of A2 is less than the address of A1. |
| block:p092:009 | 92 | 9 | section_code_marker |  | A3.7.3 | A3.7.3 |
| block:p093:000 | 93 | 0 | section_heading |  | A3 | A3 Arm Architecture Memory Model |
| block:p093:001 | 93 | 1 | section_heading |  | A3.7 | A3.7 Memory access order |
| block:p094:000 | 94 | 0 | section_heading |  | A3 | A3 Arm Architecture Memory Model |
| block:p094:001 | 94 | 1 | section_heading |  | A3.7 | A3.7 Memory access order |
| block:p095:000 | 95 | 0 | section_heading |  | A3 | A3 Arm Architecture Memory Model |
| block:p095:001 | 95 | 1 | section_heading |  | A3.7 | A3.7 Memory access order |
| block:p096:000 | 96 | 0 | section_heading |  | A3 | A3 Arm Architecture Memory Model |
| block:p096:001 | 96 | 1 | section_heading |  | A3.7 | A3.7 Memory access order |
| block:p097:000 | 97 | 0 | section_heading |  | A3 | A3 Arm Architecture Memory Model |
| block:p097:001 | 97 | 1 | section_heading |  | A3.8 | A3.8 Caches and memory hierarchy |
| block:p097:002 | 97 | 2 | section_code_marker |  | A3.8 | A3.8 |
| block:p097:003 | 97 | 3 | section_code_marker |  | A3.8.1 | A3.8.1 |
| block:p097:004 | 97 | 4 | section_code_marker |  | A3.8.2 | A3.8.2 |
| block:p097:005 | 97 | 5 | figure_caption | Figure A3-9 |  | Figure A3-9 shows such a system. |
| block:p097:006 | 97 | 6 | figure_caption | Figure A3-9 |  | Figure A3-9 Multiple levels of cache in a memory hierarchy |
| block:p098:000 | 98 | 0 | section_heading |  | A3 | A3 Arm Architecture Memory Model |
| block:p098:001 | 98 | 1 | section_heading |  | A3.8 | A3.8 Caches and memory hierarchy |
| block:p098:002 | 98 | 2 | section_code_marker |  | A3.8.3 | A3.8.3 |
| block:p099:000 | 99 | 0 | section_heading |  | A3 | A3 Arm Architecture Memory Model |
| block:p099:001 | 99 | 1 | section_heading |  | A3.8 | A3.8 Caches and memory hierarchy |
| block:p099:002 | 99 | 2 | section_code_marker |  | A3.8.4 | A3.8.4 |
| block:p100:000 | 100 | 0 | section_heading |  | A3 | A3 Arm Architecture Memory Model |
| block:p100:001 | 100 | 1 | section_heading |  | A3.8 | A3.8 Caches and memory hierarchy |
| block:p102:000 | 102 | 0 | section_heading |  | A4 | A4 The Armv7-M Instruction Set |
| block:p102:001 | 102 | 1 | section_heading |  | A4.1 | A4.1 About the instruction set |
| block:p102:002 | 102 | 2 | section_code_marker |  | A4.1 | A4.1 |
| block:p102:003 | 102 | 3 | chapter_or_part_heading |  |  | Chapter A5 The Thumb Instruction Set Encoding for encoding details of the Thumb instruction set. |
| block:p102:004 | 102 | 4 | chapter_or_part_heading |  |  | Chapter A7 Instruction Details for detailed descriptions of the instructions. |
| block:p102:005 | 102 | 5 | section_code_marker |  | A4.1.1 | A4.1.1 |
| block:p103:000 | 103 | 0 | section_heading |  | A4 | A4 The Armv7-M Instruction Set |
| block:p103:001 | 103 | 1 | section_heading |  | A4.1 | A4.1 About the instruction set |
| block:p103:002 | 103 | 2 | section_code_marker |  | A4.1.2 | A4.1.2 |
| block:p104:000 | 104 | 0 | section_heading |  | A4 | A4 The Armv7-M Instruction Set |
| block:p104:001 | 104 | 1 | section_heading |  | A4.2 | A4.2 Unified Assembler Language |
| block:p104:002 | 104 | 2 | section_code_marker |  | A4.2 | A4.2 |
| block:p104:003 | 104 | 3 | section_code_marker |  | A4.2.1 | A4.2.1 |
| block:p104:004 | 104 | 4 | section_code_marker |  | A4.2.2 | A4.2.2 |
| block:p105:000 | 105 | 0 | section_heading |  | A4 | A4 The Armv7-M Instruction Set |
| block:p105:001 | 105 | 1 | section_heading |  | A4.2 | A4.2 Unified Assembler Language |
| block:p106:000 | 106 | 0 | section_heading |  | A4 | A4 The Armv7-M Instruction Set |
| block:p106:001 | 106 | 1 | section_heading |  | A4.3 | A4.3 Branch instructions |
| block:p106:002 | 106 | 2 | section_code_marker |  | A4.3 | A4.3 |
| block:p106:003 | 106 | 3 | table_caption | Table A4-1 |  | Table A4-1 summarizes the branch instructions in the Thumb instruction set. In addition to providing for changes |
| block:p106:004 | 106 | 4 | table_caption | Table A4-1 |  | Table A4-1 Branch instructions |
| block:p107:000 | 107 | 0 | section_heading |  | A4 | A4 The Armv7-M Instruction Set |
| block:p107:001 | 107 | 1 | section_heading |  | A4.4 | A4.4 Data-processing instructions |
| block:p107:002 | 107 | 2 | section_code_marker |  | A4.4 | A4.4 |
| block:p107:003 | 107 | 3 | section_code_marker |  | A4.4.1 | A4.4.1 |
| block:p107:004 | 107 | 4 | table_caption | Table A4-2 |  | Table A4-2 summarizes the main data-processing instructions in the Thumb instruction set. Generally, each of these |
| block:p107:005 | 107 | 5 | table_caption | Table A4-2 |  | Table A4-2 Standard data-processing instructions |
| block:p108:000 | 108 | 0 | section_heading |  | A4 | A4 The Armv7-M Instruction Set |
| block:p108:001 | 108 | 1 | section_heading |  | A4.4 | A4.4 Data-processing instructions |
| block:p108:002 | 108 | 2 | table_caption | Table A4-2 |  | Table A4-2 Standard data-processing instructions (continued) |
| block:p108:003 | 108 | 3 | section_code_marker |  | A4.4.2 | A4.4.2 |
| block:p108:004 | 108 | 4 | table_caption | Table A4-3 |  | Table A4-3 lists the shift instructions in the Thumb instruction set. |
| block:p108:005 | 108 | 5 | table_caption | Table A4-3 |  | Table A4-3 Shift instructions |
| block:p109:000 | 109 | 0 | section_heading |  | A4 | A4 The Armv7-M Instruction Set |
| block:p109:001 | 109 | 1 | section_heading |  | A4.4 | A4.4 Data-processing instructions |
| block:p109:002 | 109 | 2 | section_code_marker |  | A4.4.3 | A4.4.3 |
| block:p109:003 | 109 | 3 | table_caption | Table A4-4 |  | Table A4-4 lists the multiply instructions where there is no distinction between signed and unsigned |
| block:p109:004 | 109 | 4 | table_caption | Table A4-5 |  | Table A4-5 lists the signed multiply instructions in the Armv7-M base architecture. |
| block:p109:005 | 109 | 5 | table_caption | Table A4-6 |  | Table A4-6 lists the signed multiply instructions that the DSP extension adds to the Armv7-M instruction set. |
| block:p109:006 | 109 | 6 | table_caption | Table A4-7 |  | Table A4-7 on page A4-110 lists the unsigned multiply instructions in the Armv7-M base architecture. |
| block:p109:007 | 109 | 7 | table_caption | Table A4-8 |  | Table A4-8 on page A4-110 lists the unsigned multiply instructions that the DSP extension adds to the |
| block:p109:008 | 109 | 8 | table_caption | Table A4-4 |  | Table A4-4 General multiply instructions |
| block:p109:009 | 109 | 9 | table_caption | Table A4-5 |  | Table A4-5 Signed multiply instructions, Armv7-M base architecture |
| block:p109:010 | 109 | 10 | table_caption | Table A4-6 |  | Table A4-6 Signed multiply instructions, Armv7-M DSP extension |
| block:p110:000 | 110 | 0 | section_heading |  | A4 | A4 The Armv7-M Instruction Set |
| block:p110:001 | 110 | 1 | section_heading |  | A4.4 | A4.4 Data-processing instructions |
| block:p110:002 | 110 | 2 | table_caption | Table A4-6 |  | Table A4-6 Signed multiply instructions, Armv7-M DSP extension (continued) |
| block:p110:003 | 110 | 3 | table_caption | Table A4-7 |  | Table A4-7 Unsigned multiply instructions, Armv7-M base architecture |
| block:p110:004 | 110 | 4 | table_caption | Table A4-8 |  | Table A4-8 Unsigned multiply instructions, Armv7-M DSP extension |
| block:p110:005 | 110 | 5 | section_code_marker |  | A4.4.4 | A4.4.4 |
| block:p110:006 | 110 | 6 | table_caption | Table A4-9 |  | Table A4-9 lists the saturating instructions in the Armv7-M base architecture. For more information see Pseudocode |
| block:p110:007 | 110 | 7 | table_caption | Table A4-9 |  | Table A4-9 Saturating instructions, Armv7-M base architecture |
| block:p110:008 | 110 | 8 | table_caption | Table A4-10 |  | Table A4-10 Halfword saturating instructions, Armv7-M DSP extension |
| block:p111:000 | 111 | 0 | section_heading |  | A4 | A4 The Armv7-M Instruction Set |
| block:p111:001 | 111 | 1 | section_heading |  | A4.4 | A4.4 Data-processing instructions |
| block:p111:002 | 111 | 2 | table_caption | Table A4-11 |  | Table A4-11 Saturating addition and subtraction instructions, Armv7-M DSP extension |
| block:p111:003 | 111 | 3 | section_code_marker |  | A4.4.5 | A4.4.5 |
| block:p111:004 | 111 | 4 | table_caption | Table A4-12 |  | Table A4-12 lists the packing and unpacking instructions in the Armv7-M base architecture. |
| block:p111:005 | 111 | 5 | table_caption | Table A4-12 |  | Table A4-12 Packing and unpacking instructions, Armv7-M base architecture |
| block:p111:006 | 111 | 6 | table_caption | Table A4-13 |  | Table A4-13 lists the packing and unpacking instructions that the DSP extension adds to the Armv7-M instruction |
| block:p111:007 | 111 | 7 | table_caption | Table A4-13 |  | Table A4-13 Packing and unpacking instructions, Armv7-M DSP extension |
| block:p112:000 | 112 | 0 | section_heading |  | A4 | A4 The Armv7-M Instruction Set |
| block:p112:001 | 112 | 1 | section_heading |  | A4.4 | A4.4 Data-processing instructions |
| block:p112:002 | 112 | 2 | section_code_marker |  | A4.4.6 | A4.4.6 |
| block:p112:003 | 112 | 3 | section_code_marker |  | A4.4.7 | A4.4.7 |
| block:p112:004 | 112 | 4 | table_caption | Table A4-14 |  | Table A4-14 Parallel addition and subtraction instructions |
| block:p113:000 | 113 | 0 | section_heading |  | A4 | A4 The Armv7-M Instruction Set |
| block:p113:001 | 113 | 1 | section_heading |  | A4.4 | A4.4 Data-processing instructions |
| block:p113:002 | 113 | 2 | table_caption | Table A4-14 |  | Table A4-14 Parallel addition and subtraction instructions (continued) |
| block:p113:003 | 113 | 3 | section_code_marker |  | A4.4.8 | A4.4.8 |
| block:p113:004 | 113 | 4 | table_caption | Table A4-15 |  | Table A4-15 lists the miscellaneous data-processing instructions in the Thumb instruction set in the Armv7-M base |
| block:p113:005 | 113 | 5 | table_caption | Table A4-15 |  | Table A4-15 Miscellaneous data-processing instructions, Armv7-M base architecture |
| block:p113:006 | 113 | 6 | table_caption | Table A4-16 |  | Table A4-16 lists the miscellaneous data-processing instructions that the DSP extension adds to the Armv7-M |
| block:p113:007 | 113 | 7 | table_caption | Table A4-16 |  | Table A4-16 Miscellaneous data-processing instructions, Armv7-M DSP extension |
| block:p114:000 | 114 | 0 | section_heading |  | A4 | A4 The Armv7-M Instruction Set |
| block:p114:001 | 114 | 1 | section_heading |  | A4.5 | A4.5 Status register access instructions |
| block:p114:002 | 114 | 2 | section_code_marker |  | A4.5 | A4.5 |
| block:p115:000 | 115 | 0 | section_heading |  | A4 | A4 The Armv7-M Instruction Set |
| block:p115:001 | 115 | 1 | section_heading |  | A4.6 | A4.6 Load and store instructions |
| block:p115:002 | 115 | 2 | section_code_marker |  | A4.6 | A4.6 |
| block:p115:003 | 115 | 3 | table_caption | Table A4-17 |  | Table A4-17 summarizes the general-purpose register load and store instructions in the Thumb instruction set. See |
| block:p115:004 | 115 | 4 | table_caption | Table A4-17 |  | Table A4-17 Load and store instructions |
| block:p115:005 | 115 | 5 | section_code_marker |  | A4.6.1 | A4.6.1 |
| block:p115:006 | 115 | 6 | section_code_marker |  | A4.6.2 | A4.6.2 |
| block:p115:007 | 115 | 7 | section_code_marker |  | A4.6.3 | A4.6.3 |
| block:p115:008 | 115 | 8 | section_code_marker |  | A4.6.4 | A4.6.4 |
| block:p116:000 | 116 | 0 | section_heading |  | A4 | A4 The Armv7-M Instruction Set |
| block:p116:001 | 116 | 1 | section_heading |  | A4.6 | A4.6 Load and store instructions |
| block:p116:002 | 116 | 2 | section_code_marker |  | A4.6.5 | A4.6.5 |
| block:p117:000 | 117 | 0 | section_heading |  | A4 | A4 The Armv7-M Instruction Set |
| block:p117:001 | 117 | 1 | section_heading |  | A4.7 | A4.7 Load Multiple and Store Multiple instructions |
| block:p117:002 | 117 | 2 | section_code_marker |  | A4.7 | A4.7 |
| block:p117:003 | 117 | 3 | table_caption | Table A4-18 |  | Table A4-18 summarizes the Thumb Load Multiple and Store Multiple instructions. |
| block:p117:004 | 117 | 4 | table_caption | Table A4-18 |  | Table A4-18 Load Multiple and Store Multiple instructions |
| block:p117:005 | 117 | 5 | section_code_marker |  | A4.7.1 | A4.7.1 |
| block:p118:000 | 118 | 0 | section_heading |  | A4 | A4 The Armv7-M Instruction Set |
| block:p118:001 | 118 | 1 | section_heading |  | A4.8 | A4.8 Miscellaneous instructions |
| block:p118:002 | 118 | 2 | section_code_marker |  | A4.8 | A4.8 |
| block:p118:003 | 118 | 3 | table_caption | Table A4-19 |  | Table A4-19 summarizes the miscellaneous instructions in the Thumb instruction set. |
| block:p118:004 | 118 | 4 | table_caption | Table A4-19 |  | Table A4-19 Miscellaneous instructions |
| block:p119:000 | 119 | 0 | section_heading |  | A4 | A4 The Armv7-M Instruction Set |
| block:p119:001 | 119 | 1 | section_heading |  | A4.9 | A4.9 Exception-generating instructions |
| block:p119:002 | 119 | 2 | section_code_marker |  | A4.9 | A4.9 |
| block:p120:000 | 120 | 0 | section_heading |  | A4 | A4 The Armv7-M Instruction Set |
| block:p120:001 | 120 | 1 | section_heading |  | A4.10 | A4.10 Coprocessor instructions |
| block:p120:002 | 120 | 2 | section_code_marker |  | A4.10 | A4.10 |
| block:p121:000 | 121 | 0 | section_heading |  | A4 | A4 The Armv7-M Instruction Set |
| block:p121:001 | 121 | 1 | section_heading |  | A4.11 | A4.11 Floating-point load and store instructions |
| block:p121:002 | 121 | 2 | section_code_marker |  | A4.11 | A4.11 |
| block:p121:003 | 121 | 3 | table_caption | Table A4-20 |  | Table A4-20 summarizes the extension register load/store instructions in the floating-point instruction set. |
| block:p121:004 | 121 | 4 | table_caption | Table A4-20 |  | Table A4-20 FP extension register load and store instructions |
| block:p122:000 | 122 | 0 | section_heading |  | A4 | A4 The Armv7-M Instruction Set |
| block:p122:001 | 122 | 1 | section_heading |  | A4.12 | A4.12 Floating-point register transfer instructions |
| block:p122:002 | 122 | 2 | section_code_marker |  | A4.12 | A4.12 |
| block:p122:003 | 122 | 3 | table_caption | Table A4-21 |  | Table A4-21 summarizes the floating-point register transfer instructions in the floating-point instruction set. These |
| block:p122:004 | 122 | 4 | table_caption | Table A4-21 |  | Table A4-21 FP extension register transfer instructions |
| block:p123:000 | 123 | 0 | section_heading |  | A4 | A4 The Armv7-M Instruction Set |
| block:p123:001 | 123 | 1 | section_heading |  | A4.13 | A4.13 Floating-point data-processing instructions |
| block:p123:002 | 123 | 2 | section_code_marker |  | A4.13 | A4.13 |
| block:p123:003 | 123 | 3 | table_caption | Table A4-22 |  | Table A4-22 summarizes the data-processing instructions in the floating-point instruction set. |
| block:p123:004 | 123 | 4 | table_caption | Table A4-22 |  | Table A4-22 Floating-point data-processing instructions |
| block:p124:000 | 124 | 0 | section_heading |  | A4 | A4 The Armv7-M Instruction Set |
| block:p124:001 | 124 | 1 | section_heading |  | A4.13 | A4.13 Floating-point data-processing instructions |
| block:p126:000 | 126 | 0 | section_heading |  | A5 | A5 The Thumb Instruction Set Encoding |
| block:p126:001 | 126 | 1 | section_heading |  | A5.1 | A5.1 Thumb instruction set encoding |
| block:p126:002 | 126 | 2 | section_code_marker |  | A5.1 | A5.1 |
| block:p126:003 | 126 | 3 | section_code_marker |  | A5.1.1 | A5.1.1 |
| block:p126:004 | 126 | 4 | section_code_marker |  | A5.1.2 | A5.1.2 |
| block:p127:000 | 127 | 0 | section_heading |  | A5 | A5 The Thumb Instruction Set Encoding |
| block:p127:001 | 127 | 1 | section_heading |  | A5.1 | A5.1 Thumb instruction set encoding |
| block:p127:002 | 127 | 2 | section_code_marker |  | A5.1.3 | A5.1.3 |
| block:p128:000 | 128 | 0 | section_heading |  | A5 | A5 The Thumb Instruction Set Encoding |
| block:p128:001 | 128 | 1 | section_heading |  | A5.1 | A5.1 Thumb instruction set encoding |
| block:p129:000 | 129 | 0 | section_heading |  | A5 | A5 The Thumb Instruction Set Encoding |
| block:p129:001 | 129 | 1 | section_heading |  | A5.2 | A5.2 16-bit Thumb instruction encoding |
| block:p129:002 | 129 | 2 | section_code_marker |  | A5.2 | A5.2 |
| block:p129:003 | 129 | 3 | table_caption | Table A5-1 |  | Table A5-1 shows the allocation of 16-bit instruction encodings. |
| block:p129:004 | 129 | 4 | table_caption | Table A5-1 |  | Table A5-1 16-bit Thumb instruction encoding |
| block:p130:000 | 130 | 0 | section_heading |  | A5 | A5 The Thumb Instruction Set Encoding |
| block:p130:001 | 130 | 1 | section_heading |  | A5.2 | A5.2 16-bit Thumb instruction encoding |
| block:p130:002 | 130 | 2 | section_code_marker |  | A5.2.1 | A5.2.1 |
| block:p130:003 | 130 | 3 | table_caption | Table A5-2 |  | Table A5-2 shows the allocation of encodings in this space. |
| block:p130:004 | 130 | 4 | table_caption | Table A5-2 |  | Table A5-2 16-bit shift (immediate), add, subtract, move and compare encoding |
| block:p131:000 | 131 | 0 | section_heading |  | A5 | A5 The Thumb Instruction Set Encoding |
| block:p131:001 | 131 | 1 | section_heading |  | A5.2 | A5.2 16-bit Thumb instruction encoding |
| block:p131:002 | 131 | 2 | section_code_marker |  | A5.2.2 | A5.2.2 |
| block:p131:003 | 131 | 3 | table_caption | Table A5-3 |  | Table A5-3 shows the allocation of encodings in this space. |
| block:p131:004 | 131 | 4 | table_caption | Table A5-3 |  | Table A5-3 16-bit data processing instructions |
| block:p132:000 | 132 | 0 | section_heading |  | A5 | A5 The Thumb Instruction Set Encoding |
| block:p132:001 | 132 | 1 | section_heading |  | A5.2 | A5.2 16-bit Thumb instruction encoding |
| block:p132:002 | 132 | 2 | section_code_marker |  | A5.2.3 | A5.2.3 |
| block:p132:003 | 132 | 3 | table_caption | Table A5-4 |  | Table A5-4 shows the allocation of encodings in this space. |
| block:p132:004 | 132 | 4 | table_caption | Table A5-4 |  | Table A5-4 Special data instructions and branch and exchange |
| block:p133:000 | 133 | 0 | section_heading |  | A5 | A5 The Thumb Instruction Set Encoding |
| block:p133:001 | 133 | 1 | section_heading |  | A5.2 | A5.2 16-bit Thumb instruction encoding |
| block:p133:002 | 133 | 2 | section_code_marker |  | A5.2.4 | A5.2.4 |
| block:p133:003 | 133 | 3 | table_caption | Table A5-5 |  | Table A5-5 shows the allocation of encodings in this space. |
| block:p133:004 | 133 | 4 | table_caption | Table A5-5 |  | Table A5-5 16-bit Load/store instructions |
| block:p134:000 | 134 | 0 | section_heading |  | A5 | A5 The Thumb Instruction Set Encoding |
| block:p134:001 | 134 | 1 | section_heading |  | A5.2 | A5.2 16-bit Thumb instruction encoding |
| block:p134:002 | 134 | 2 | section_code_marker |  | A5.2.5 | A5.2.5 |
| block:p134:003 | 134 | 3 | table_caption | Table A5-6 |  | Table A5-6 shows the allocation of encodings in this space. Other encodings in this space are UNDEFINED. |
| block:p134:004 | 134 | 4 | table_caption | Table A5-6 |  | Table A5-6 Miscellaneous 16-bit instructions |
| block:p135:000 | 135 | 0 | section_heading |  | A5 | A5 The Thumb Instruction Set Encoding |
| block:p135:001 | 135 | 1 | section_heading |  | A5.2 | A5.2 16-bit Thumb instruction encoding |
| block:p135:002 | 135 | 2 | table_caption | Table A5-7 |  | Table A5-7 shows the allocation of encodings in this space. |
| block:p135:003 | 135 | 3 | table_caption | Table A5-7 |  | Table A5-7 If-Then and hint instructions |
| block:p136:000 | 136 | 0 | section_heading |  | A5 | A5 The Thumb Instruction Set Encoding |
| block:p136:001 | 136 | 1 | section_heading |  | A5.2 | A5.2 16-bit Thumb instruction encoding |
| block:p136:002 | 136 | 2 | section_code_marker |  | A5.2.6 | A5.2.6 |
| block:p136:003 | 136 | 3 | table_caption | Table A5-8 |  | Table A5-8 shows the allocation of encodings in this space. |
| block:p136:004 | 136 | 4 | table_caption | Table A5-8 |  | Table A5-8 Branch and Supervisor Call instructions |
| block:p137:000 | 137 | 0 | section_heading |  | A5 | A5 The Thumb Instruction Set Encoding |
| block:p137:001 | 137 | 1 | section_heading |  | A5.3 | A5.3 32-bit Thumb instruction encoding |
| block:p137:002 | 137 | 2 | section_code_marker |  | A5.3 | A5.3 |
| block:p137:003 | 137 | 3 | table_caption | Table A5-9 |  | Table A5-9 shows the allocation of Armv7-M Thumb encodings in this space. |
| block:p137:004 | 137 | 4 | table_caption | Table A5-9 |  | Table A5-9 32-bit Thumb encoding |
| block:p138:000 | 138 | 0 | section_heading |  | A5 | A5 The Thumb Instruction Set Encoding |
| block:p138:001 | 138 | 1 | section_heading |  | A5.3 | A5.3 32-bit Thumb instruction encoding |
| block:p138:002 | 138 | 2 | section_code_marker |  | A5.3.1 | A5.3.1 |
| block:p138:003 | 138 | 3 | table_caption | Table A5-10 |  | Table A5-10 shows the allocation of encodings in this space. Other encodings in this space are UNDEFINED. |
| block:p138:004 | 138 | 4 | table_caption | Table A5-10 |  | Table A5-10 32-bit modified immediate data processing instructions |
| block:p139:000 | 139 | 0 | section_heading |  | A5 | A5 The Thumb Instruction Set Encoding |
| block:p139:001 | 139 | 1 | section_heading |  | A5.3 | A5.3 32-bit Thumb instruction encoding |
| block:p139:002 | 139 | 2 | section_code_marker |  | A5.3.2 | A5.3.2 |
| block:p139:003 | 139 | 3 | table_caption | Table A5-11 |  | Table A5-11 shows the range of modified immediate constants available in Thumb data processing instructions, and |
| block:p139:004 | 139 | 4 | table_caption | Table A5-11 |  | Table A5-11 Encoding of modified immediates in Thumb data-processing instructions |
| block:p139:005 | 139 | 5 | pseudocode_signature |  |  | // ThumbExpandImm() |
| block:p139:006 | 139 | 6 | pseudocode_signature |  |  | // ThumbExpandImm_C() |
| block:p140:000 | 140 | 0 | section_heading |  | A5 | A5 The Thumb Instruction Set Encoding |
| block:p140:001 | 140 | 1 | section_heading |  | A5.3 | A5.3 32-bit Thumb instruction encoding |
| block:p141:000 | 141 | 0 | section_heading |  | A5 | A5 The Thumb Instruction Set Encoding |
| block:p141:001 | 141 | 1 | section_heading |  | A5.3 | A5.3 32-bit Thumb instruction encoding |
| block:p141:002 | 141 | 2 | section_code_marker |  | A5.3.3 | A5.3.3 |
| block:p141:003 | 141 | 3 | table_caption | Table A5-12 |  | Table A5-12 shows the allocation of encodings in this space. Other encodings in this space are UNDEFINED. |
| block:p141:004 | 141 | 4 | table_caption | Table A5-12 |  | Table A5-12 32-bit unmodified immediate data processing instructions |
| block:p142:000 | 142 | 0 | section_heading |  | A5 | A5 The Thumb Instruction Set Encoding |
| block:p142:001 | 142 | 1 | section_heading |  | A5.3 | A5.3 32-bit Thumb instruction encoding |
| block:p142:002 | 142 | 2 | section_code_marker |  | A5.3.4 | A5.3.4 |
| block:p142:003 | 142 | 3 | table_caption | Table A5-13 |  | Table A5-13 shows the allocation of encodings in this space. Other encodings in this space are UNDEFINED. |
| block:p142:004 | 142 | 4 | table_caption | Table A5-13 |  | Table A5-13 Branches and miscellaneous control instructions |
| block:p143:000 | 143 | 0 | section_heading |  | A5 | A5 The Thumb Instruction Set Encoding |
| block:p143:001 | 143 | 1 | section_heading |  | A5.3 | A5.3 32-bit Thumb instruction encoding |
| block:p143:002 | 143 | 2 | table_caption | Table A5-14 |  | Table A5-14 shows the allocation of encodings in this space. Other encodings in this space are unallocated hints that |
| block:p143:003 | 143 | 3 | table_caption | Table A5-14 |  | Table A5-14 Change Processor State, and hint instructions |
| block:p143:004 | 143 | 4 | table_caption | Table A5-15 |  | Table A5-15 shows the allocation of encodings in this space. Other encodings in this space are UNDEFINED in |
| block:p143:005 | 143 | 5 | table_caption | Table A5-15 |  | Table A5-15 Miscellaneous control instructions |
| block:p144:000 | 144 | 0 | section_heading |  | A5 | A5 The Thumb Instruction Set Encoding |
| block:p144:001 | 144 | 1 | section_heading |  | A5.3 | A5.3 32-bit Thumb instruction encoding |
| block:p144:002 | 144 | 2 | section_code_marker |  | A5.3.5 | A5.3.5 |
| block:p144:003 | 144 | 3 | table_caption | Table A5-16 |  | Table A5-16 shows the allocation of encodings in this space. Other encodings in this space are UNDEFINED. |
| block:p144:004 | 144 | 4 | table_caption | Table A5-16 |  | Table A5-16 Load Multiple and Store Multiple instructions |
| block:p145:000 | 145 | 0 | section_heading |  | A5 | A5 The Thumb Instruction Set Encoding |
| block:p145:001 | 145 | 1 | section_heading |  | A5.3 | A5.3 32-bit Thumb instruction encoding |
| block:p145:002 | 145 | 2 | section_code_marker |  | A5.3.6 | A5.3.6 |
| block:p145:003 | 145 | 3 | table_caption | Table A5-17 |  | Table A5-17 shows the allocation of encodings in this space. Other encodings in this space are UNDEFINED. |
| block:p145:004 | 145 | 4 | table_caption | Table A5-17 |  | Table A5-17 Load/store dual or exclusive, table branch |
| block:p146:000 | 146 | 0 | section_heading |  | A5 | A5 The Thumb Instruction Set Encoding |
| block:p146:001 | 146 | 1 | section_heading |  | A5.3 | A5.3 32-bit Thumb instruction encoding |
| block:p146:002 | 146 | 2 | section_code_marker |  | A5.3.7 | A5.3.7 |
| block:p146:003 | 146 | 3 | table_caption | Table A5-18 |  | Table A5-18 shows the allocation of encodings in this space. Other encodings in this space are UNDEFINED. |
| block:p146:004 | 146 | 4 | table_caption | Table A5-18 |  | Table A5-18 Load word |
| block:p147:000 | 147 | 0 | section_heading |  | A5 | A5 The Thumb Instruction Set Encoding |
| block:p147:001 | 147 | 1 | section_heading |  | A5.3 | A5.3 32-bit Thumb instruction encoding |
| block:p147:002 | 147 | 2 | section_code_marker |  | A5.3.8 | A5.3.8 |
| block:p147:003 | 147 | 3 | table_caption | Table A5-19 |  | Table A5-19 shows the allocation of encodings in this space. Other encodings in this space are UNDEFINED. |
| block:p147:004 | 147 | 4 | table_caption | Table A5-19 |  | Table A5-19 Load halfword, memory hints |
| block:p148:000 | 148 | 0 | section_heading |  | A5 | A5 The Thumb Instruction Set Encoding |
| block:p148:001 | 148 | 1 | section_heading |  | A5.3 | A5.3 32-bit Thumb instruction encoding |
| block:p148:002 | 148 | 2 | section_code_marker |  | A5.3.9 | A5.3.9 |
| block:p148:003 | 148 | 3 | table_caption | Table A5-20 |  | Table A5-20 shows the allocation of encodings in this space. Other encodings in this space are UNDEFINED. |
| block:p148:004 | 148 | 4 | table_caption | Table A5-20 |  | Table A5-20 Load byte, memory hints |
| block:p149:000 | 149 | 0 | section_heading |  | A5 | A5 The Thumb Instruction Set Encoding |
| block:p149:001 | 149 | 1 | section_heading |  | A5.3 | A5.3 32-bit Thumb instruction encoding |
| block:p149:002 | 149 | 2 | section_code_marker |  | A5.3.10 | A5.3.10 |
| block:p149:003 | 149 | 3 | table_caption | Table A5-21 |  | Table A5-21 show the allocation of encodings in this space. Other encodings in this space are UNDEFINED. |
| block:p149:004 | 149 | 4 | table_caption | Table A5-21 |  | Table A5-21 Store single data item |
| block:p150:000 | 150 | 0 | section_heading |  | A5 | A5 The Thumb Instruction Set Encoding |
| block:p150:001 | 150 | 1 | section_heading |  | A5.3 | A5.3 32-bit Thumb instruction encoding |
| block:p150:002 | 150 | 2 | section_code_marker |  | A5.3.11 | A5.3.11 |
| block:p150:003 | 150 | 3 | table_caption | Table A5-22 |  | Table A5-22 shows the allocation of encodings in this space. Other encodings in this space are UNDEFINED. |
| block:p150:004 | 150 | 4 | table_caption | Table A5-22 |  | Table A5-22 Data-processing (shifted register) |
| block:p151:000 | 151 | 0 | section_heading |  | A5 | A5 The Thumb Instruction Set Encoding |
| block:p151:001 | 151 | 1 | section_heading |  | A5.3 | A5.3 32-bit Thumb instruction encoding |
| block:p151:002 | 151 | 2 | table_caption | Table A5-23 |  | Table A5-23 shows the allocation of encodings in this space. |
| block:p151:003 | 151 | 3 | table_caption | Table A5-23 |  | Table A5-23 Move register and immediate shifts |
| block:p152:000 | 152 | 0 | section_heading |  | A5 | A5 The Thumb Instruction Set Encoding |
| block:p152:001 | 152 | 1 | section_heading |  | A5.3 | A5.3 32-bit Thumb instruction encoding |
| block:p152:002 | 152 | 2 | section_code_marker |  | A5.3.12 | A5.3.12 |
| block:p152:003 | 152 | 3 | table_caption | Table A5-24 |  | Table A5-24 shows the allocation of encodings in this space. Other encodings in this space are UNDEFINED. |
| block:p152:004 | 152 | 4 | table_caption | Table A5-24 |  | Table A5-24 Data processing (register) |
| block:p152:005 | 152 | 5 | section_code_marker |  | A5.3.13 | A5.3.13 |
| block:p153:000 | 153 | 0 | section_heading |  | A5 | A5 The Thumb Instruction Set Encoding |
| block:p153:001 | 153 | 1 | section_heading |  | A5.3 | A5.3 32-bit Thumb instruction encoding |
| block:p153:002 | 153 | 2 | table_caption | Table A5-25 |  | Table A5-25 shows the allocation of encodings in this space. Other encodings in this space are UNDEFINED. |
| block:p153:003 | 153 | 3 | table_caption | Table A5-25 |  | Table A5-25 Signed parallel addition and subtraction instructions |
| block:p153:004 | 153 | 4 | section_code_marker |  | A5.3.14 | A5.3.14 |
| block:p154:000 | 154 | 0 | section_heading |  | A5 | A5 The Thumb Instruction Set Encoding |
| block:p154:001 | 154 | 1 | section_heading |  | A5.3 | A5.3 32-bit Thumb instruction encoding |
| block:p154:002 | 154 | 2 | table_caption | Table A5-26 |  | Table A5-26 shows the allocation of encodings in this space. Other encodings in this space are UNDEFINED. |
| block:p154:003 | 154 | 3 | table_caption | Table A5-26 |  | Table A5-26 Unsigned parallel addition and subtraction instructions |
| block:p155:000 | 155 | 0 | section_heading |  | A5 | A5 The Thumb Instruction Set Encoding |
| block:p155:001 | 155 | 1 | section_heading |  | A5.3 | A5.3 32-bit Thumb instruction encoding |
| block:p155:002 | 155 | 2 | section_code_marker |  | A5.3.15 | A5.3.15 |
| block:p155:003 | 155 | 3 | table_caption | Table A5-27 |  | Table A5-27 shows the allocation of encodings in this space. Other encodings in this space are UNDEFINED. |
| block:p155:004 | 155 | 4 | table_caption | Table A5-27 |  | Table A5-27 Miscellaneous operations |
| block:p156:000 | 156 | 0 | section_heading |  | A5 | A5 The Thumb Instruction Set Encoding |
| block:p156:001 | 156 | 1 | section_heading |  | A5.3 | A5.3 32-bit Thumb instruction encoding |
| block:p156:002 | 156 | 2 | section_code_marker |  | A5.3.16 | A5.3.16 |
| block:p156:003 | 156 | 3 | table_caption | Table A5-28 |  | Table A5-28 shows the allocation of encodings in this space. Other encodings in this space are UNDEFINED. |
| block:p156:004 | 156 | 4 | table_caption | Table A5-28 |  | Table A5-28 Multiply, multiply accumulate, and absolute difference operations |
| block:p156:005 | 156 | 5 | section_code_marker |  | A5.3.17 | A5.3.17 |
| block:p157:000 | 157 | 0 | section_heading |  | A5 | A5 The Thumb Instruction Set Encoding |
| block:p157:001 | 157 | 1 | section_heading |  | A5.3 | A5.3 32-bit Thumb instruction encoding |
| block:p157:002 | 157 | 2 | table_caption | Table A5-29 |  | Table A5-29 shows the allocation of encodings in this space. Other encodings in this space are UNDEFINED. |
| block:p157:003 | 157 | 3 | table_caption | Table A5-29 |  | Table A5-29 Long multiply, long multiply accumulate, and divide operations |
| block:p158:000 | 158 | 0 | section_heading |  | A5 | A5 The Thumb Instruction Set Encoding |
| block:p158:001 | 158 | 1 | section_heading |  | A5.3 | A5.3 32-bit Thumb instruction encoding |
| block:p158:002 | 158 | 2 | section_code_marker |  | A5.3.18 | A5.3.18 |
| block:p158:003 | 158 | 3 | table_caption | Table A5-30 |  | Table A5-30 shows the allocation of encodings in this space. Other encodings in this space are UNDEFINED. |
| block:p158:004 | 158 | 4 | table_caption | Table A5-30 |  | Table A5-30 Coprocessor instructions |
| block:p160:000 | 160 | 0 | section_heading |  | A6 | A6 The Floating-point Instruction Set Encoding |
| block:p160:001 | 160 | 1 | section_heading |  | A6.1 | A6.1 Overview |
| block:p160:002 | 160 | 2 | section_code_marker |  | A6.1 | A6.1 |
| block:p161:000 | 161 | 0 | section_heading |  | A6 | A6 The Floating-point Instruction Set Encoding |
| block:p161:001 | 161 | 1 | section_heading |  | A6.2 | A6.2 Floating-point instruction syntax |
| block:p161:002 | 161 | 2 | section_code_marker |  | A6.2 | A6.2 |
| block:p161:003 | 161 | 3 | section_code_marker |  | A6.2.1 | A6.2.1 |
| block:p161:004 | 161 | 4 | table_caption | Table A6-1 |  | Table A6-1 Data type specification flexibility |
| block:p162:000 | 162 | 0 | section_heading |  | A6 | A6 The Floating-point Instruction Set Encoding |
| block:p162:001 | 162 | 1 | section_heading |  | A6.2 | A6.2 Floating-point instruction syntax |
| block:p162:002 | 162 | 2 | section_code_marker |  | A6.2.2 | A6.2.2 |
| block:p162:003 | 162 | 3 | table_caption | Table A6-2 |  | Table A6-2 Floating-point register specifier formats |
| block:p163:000 | 163 | 0 | section_heading |  | A6 | A6 The Floating-point Instruction Set Encoding |
| block:p163:001 | 163 | 1 | section_heading |  | A6.2 | A6.2 Floating-point instruction syntax |
| block:p163:002 | 163 | 2 | section_code_marker |  | A6.2.3 | A6.2.3 |
| block:p163:003 | 163 | 3 | table_caption | Table A6-3 |  | Table A6-3 Example register lists |
| block:p164:000 | 164 | 0 | section_heading |  | A6 | A6 The Floating-point Instruction Set Encoding |
| block:p164:001 | 164 | 1 | section_heading |  | A6.3 | A6.3 Register encoding |
| block:p164:002 | 164 | 2 | section_code_marker |  | A6.3 | A6.3 |
| block:p164:003 | 164 | 3 | table_caption | Table A6-4 |  | Table A6-4 shows the encodings for the registers in this instruction. |
| block:p164:004 | 164 | 4 | table_caption | Table A6-4 |  | Table A6-4 Encoding of register numbers |
| block:p165:000 | 165 | 0 | section_heading |  | A6 | A6 The Floating-point Instruction Set Encoding |
| block:p165:001 | 165 | 1 | section_heading |  | A6.4 | A6.4 Floating-point data-processing instructions |
| block:p165:002 | 165 | 2 | section_code_marker |  | A6.4 | A6.4 |
| block:p165:003 | 165 | 3 | table_caption | Table A6-5 |  | Table A6-5 shows the encodings for three-register floating-point data-processing instructions. Other encodings in |
| block:p165:004 | 165 | 4 | table_caption | Table A6-6 |  | Table A6-6 on page A6-166 shows the immediate constants available in the VMOV (immediate) instruction. |
| block:p165:005 | 165 | 5 | table_caption | Table A6-5 |  | Table A6-5 Three-register floating-point data-processing instructions |
| block:p166:000 | 166 | 0 | section_heading |  | A6 | A6 The Floating-point Instruction Set Encoding |
| block:p166:001 | 166 | 1 | section_heading |  | A6.4 | A6.4 Floating-point data-processing instructions |
| block:p166:002 | 166 | 2 | table_caption | Table A6-5 |  | Table A6-5 Three-register floating-point data-processing instructions (continued) |
| block:p166:003 | 166 | 3 | table_caption | Table A6-6 |  | Table A6-6 Floating-point modified immediate constants |
| block:p166:004 | 166 | 4 | section_code_marker |  | A6.4.1 | A6.4.1 |
| block:p166:005 | 166 | 5 | pseudocode_signature |  |  | // VFPExpandImm() |
| block:p167:000 | 167 | 0 | section_heading |  | A6 | A6 The Floating-point Instruction Set Encoding |
| block:p167:001 | 167 | 1 | section_heading |  | A6.5 | A6.5 Extension register load or store instructions |
| block:p167:002 | 167 | 2 | section_code_marker |  | A6.5 | A6.5 |
| block:p167:003 | 167 | 3 | table_caption | Table A6-7 |  | Table A6-7 FP extension register load and store instructions |
| block:p168:000 | 168 | 0 | section_heading |  | A6 | A6 The Floating-point Instruction Set Encoding |
| block:p168:001 | 168 | 1 | section_heading |  | A6.6 | A6.6 32-bit transfer between Arm core and extension registers |
| block:p168:002 | 168 | 2 | section_code_marker |  | A6.6 | A6.6 |
| block:p168:003 | 168 | 3 | table_caption | Table A6-8 |  | Table A6-8 Instructions for 32-bit data transfers to or from FP extension registers |
| block:p169:000 | 169 | 0 | section_heading |  | A6 | A6 The Floating-point Instruction Set Encoding |
| block:p169:001 | 169 | 1 | section_heading |  | A6.7 | A6.7 64-bit transfers between Arm core and extension registers |
| block:p169:002 | 169 | 2 | section_code_marker |  | A6.7 | A6.7 |
| block:p169:003 | 169 | 3 | table_caption | Table A6-9 |  | Table A6-9 64-bit data transfer instructions |
| block:p170:000 | 170 | 0 | section_heading |  | A6 | A6 The Floating-point Instruction Set Encoding |
| block:p170:001 | 170 | 1 | section_heading |  | A6.7 | A6.7 64-bit transfers between Arm core and extension registers |
| block:p172:000 | 172 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p172:001 | 172 | 1 | section_heading |  | A7.1 | A7.1 Format of instruction descriptions |
| block:p172:002 | 172 | 2 | section_code_marker |  | A7.1 | A7.1 |
| block:p172:003 | 172 | 3 | section_code_marker |  | A7.1.1 | A7.1.1 |
| block:p172:004 | 172 | 4 | section_code_marker |  | A7.1.2 | A7.1.2 |
| block:p173:000 | 173 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p173:001 | 173 | 1 | section_heading |  | A7.1 | A7.1 Format of instruction descriptions |
| block:p173:002 | 173 | 2 | section_code_marker |  | A7.1.3 | A7.1.3 |
| block:p173:003 | 173 | 3 | section_code_marker |  | A7.1.4 | A7.1.4 |
| block:p174:000 | 174 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p174:001 | 174 | 1 | section_heading |  | A7.1 | A7.1 Format of instruction descriptions |
| block:p175:000 | 175 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p175:001 | 175 | 1 | section_heading |  | A7.1 | A7.1 Format of instruction descriptions |
| block:p175:002 | 175 | 2 | section_code_marker |  | A7.1.5 | A7.1.5 |
| block:p176:000 | 176 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p176:001 | 176 | 1 | section_heading |  | A7.1 | A7.1 Format of instruction descriptions |
| block:p176:002 | 176 | 2 | section_code_marker |  | A7.1.6 | A7.1.6 |
| block:p176:003 | 176 | 3 | section_code_marker |  | A7.1.7 | A7.1.7 |
| block:p177:000 | 177 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p177:001 | 177 | 1 | section_heading |  | A7.2 | A7.2 Standard assembler syntax fields |
| block:p177:002 | 177 | 2 | section_code_marker |  | A7.2 | A7.2 |
| block:p178:000 | 178 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p178:001 | 178 | 1 | section_heading |  | A7.3 | A7.3 Conditional execution |
| block:p178:002 | 178 | 2 | section_code_marker |  | A7.3 | A7.3 |
| block:p178:003 | 178 | 3 | table_caption | Table A7-1 |  | Table A7-1 Condition codes |
| block:p178:004 | 178 | 4 | section_code_marker |  | A7.3.1 | A7.3.1 |
| block:p178:005 | 178 | 5 | pseudocode_signature |  |  | bits(4) CurrentCond() |
| block:p179:000 | 179 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p179:001 | 179 | 1 | section_heading |  | A7.3 | A7.3 Conditional execution |
| block:p179:002 | 179 | 2 | pseudocode_signature |  |  | // ConditionPassed() |
| block:p179:003 | 179 | 3 | pseudocode_signature |  |  | boolean ConditionPassed() |
| block:p179:004 | 179 | 4 | section_code_marker |  | A7.3.2 | A7.3.2 |
| block:p179:005 | 179 | 5 | section_code_marker |  | A7.3.3 | A7.3.3 |
| block:p180:000 | 180 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p180:001 | 180 | 1 | section_heading |  | A7.3 | A7.3 Conditional execution |
| block:p180:002 | 180 | 2 | table_caption | Table A7-2 |  | Table A7-2 Effect of IT Execution state bits |
| block:p180:003 | 180 | 3 | pseudocode_signature |  |  | // ITAdvance() |
| block:p180:004 | 180 | 4 | pseudocode_signature |  |  | // InITBlock() |
| block:p180:005 | 180 | 5 | pseudocode_signature |  |  | boolean InITBlock() |
| block:p180:006 | 180 | 6 | pseudocode_signature |  |  | // LastInITBlock() |
| block:p181:000 | 181 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p181:001 | 181 | 1 | section_heading |  | A7.3 | A7.3 Conditional execution |
| block:p181:002 | 181 | 2 | pseudocode_signature |  |  | boolean LastInITBlock() |
| block:p182:000 | 182 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p182:001 | 182 | 1 | section_heading |  | A7.4 | A7.4 Shifts applied to a register |
| block:p182:002 | 182 | 2 | section_code_marker |  | A7.4 | A7.4 |
| block:p182:003 | 182 | 3 | section_code_marker |  | A7.4.1 | A7.4.1 |
| block:p183:000 | 183 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p183:001 | 183 | 1 | section_heading |  | A7.4 | A7.4 Shifts applied to a register |
| block:p183:002 | 183 | 2 | section_code_marker |  | A7.4.2 | A7.4.2 |
| block:p183:003 | 183 | 3 | pseudocode_signature |  |  | // DecodeImmShift() |
| block:p183:004 | 183 | 4 | pseudocode_signature |  |  | // Shift() |
| block:p183:005 | 183 | 5 | pseudocode_signature |  |  | // Shift_C() |
| block:p184:000 | 184 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p184:001 | 184 | 1 | section_heading |  | A7.5 | A7.5 Memory accesses |
| block:p184:002 | 184 | 2 | section_code_marker |  | A7.5 | A7.5 |
| block:p185:000 | 185 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p185:001 | 185 | 1 | section_heading |  | A7.6 | A7.6 Hint instructions |
| block:p185:002 | 185 | 2 | section_code_marker |  | A7.6 | A7.6 |
| block:p185:003 | 185 | 3 | section_code_marker |  | A7.6.1 | A7.6.1 |
| block:p185:004 | 185 | 4 | section_code_marker |  | A7.6.2 | A7.6.2 |
| block:p186:000 | 186 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p186:001 | 186 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p186:002 | 186 | 2 | section_code_marker |  | A7.7 | A7.7 |
| block:p187:000 | 187 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p187:001 | 187 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p187:002 | 187 | 2 | section_code_marker |  | A7.7.1 | A7.7.1 |
| block:p188:000 | 188 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p188:001 | 188 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p188:002 | 188 | 2 | section_code_marker |  | A7.7.2 | A7.7.2 |
| block:p189:000 | 189 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p189:001 | 189 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p190:000 | 190 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p190:001 | 190 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p190:002 | 190 | 2 | section_code_marker |  | A7.7.3 | A7.7.3 |
| block:p191:000 | 191 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p191:001 | 191 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p192:000 | 192 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p192:001 | 192 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p192:002 | 192 | 2 | section_code_marker |  | A7.7.4 | A7.7.4 |
| block:p193:000 | 193 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p193:001 | 193 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p194:000 | 194 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p194:001 | 194 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p194:002 | 194 | 2 | section_code_marker |  | A7.7.5 | A7.7.5 |
| block:p195:000 | 195 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p195:001 | 195 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p196:000 | 196 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p196:001 | 196 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p196:002 | 196 | 2 | section_code_marker |  | A7.7.6 | A7.7.6 |
| block:p197:000 | 197 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p197:001 | 197 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p198:000 | 198 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p198:001 | 198 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p198:002 | 198 | 2 | section_code_marker |  | A7.7.7 | A7.7.7 |
| block:p199:000 | 199 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p199:001 | 199 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p200:000 | 200 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p200:001 | 200 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p200:002 | 200 | 2 | section_code_marker |  | A7.7.8 | A7.7.8 |
| block:p201:000 | 201 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p201:001 | 201 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p201:002 | 201 | 2 | section_code_marker |  | A7.7.9 | A7.7.9 |
| block:p202:000 | 202 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p202:001 | 202 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p203:000 | 203 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p203:001 | 203 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p203:002 | 203 | 2 | section_code_marker |  | A7.7.10 | A7.7.10 |
| block:p204:000 | 204 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p204:001 | 204 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p204:002 | 204 | 2 | section_code_marker |  | A7.7.11 | A7.7.11 |
| block:p205:000 | 205 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p205:001 | 205 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p205:002 | 205 | 2 | section_code_marker |  | A7.7.12 | A7.7.12 |
| block:p206:000 | 206 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p206:001 | 206 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p207:000 | 207 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p207:001 | 207 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p207:002 | 207 | 2 | section_code_marker |  | A7.7.13 | A7.7.13 |
| block:p208:000 | 208 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p208:001 | 208 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p208:002 | 208 | 2 | section_code_marker |  | A7.7.14 | A7.7.14 |
| block:p209:000 | 209 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p209:001 | 209 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p209:002 | 209 | 2 | section_code_marker |  | A7.7.15 | A7.7.15 |
| block:p210:000 | 210 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p210:001 | 210 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p210:002 | 210 | 2 | section_code_marker |  | A7.7.16 | A7.7.16 |
| block:p211:000 | 211 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p211:001 | 211 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p212:000 | 212 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p212:001 | 212 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p212:002 | 212 | 2 | section_code_marker |  | A7.7.17 | A7.7.17 |
| block:p213:000 | 213 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p213:001 | 213 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p213:002 | 213 | 2 | section_code_marker |  | A7.7.18 | A7.7.18 |
| block:p214:000 | 214 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p214:001 | 214 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p214:002 | 214 | 2 | section_code_marker |  | A7.7.19 | A7.7.19 |
| block:p215:000 | 215 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p215:001 | 215 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p215:002 | 215 | 2 | section_code_marker |  | A7.7.20 | A7.7.20 |
| block:p216:000 | 216 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p216:001 | 216 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p216:002 | 216 | 2 | section_code_marker |  | A7.7.21 | A7.7.21 |
| block:p217:000 | 217 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p217:001 | 217 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p217:002 | 217 | 2 | section_code_marker |  | A7.7.22 | A7.7.22 |
| block:p218:000 | 218 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p218:001 | 218 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p219:000 | 219 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p219:001 | 219 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p219:002 | 219 | 2 | section_code_marker |  | A7.7.23 | A7.7.23 |
| block:p220:000 | 220 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p220:001 | 220 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p220:002 | 220 | 2 | section_code_marker |  | A7.7.24 | A7.7.24 |
| block:p221:000 | 221 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p221:001 | 221 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p221:002 | 221 | 2 | section_code_marker |  | A7.7.25 | A7.7.25 |
| block:p222:000 | 222 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p222:001 | 222 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p222:002 | 222 | 2 | section_code_marker |  | A7.7.26 | A7.7.26 |
| block:p223:000 | 223 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p223:001 | 223 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p223:002 | 223 | 2 | section_code_marker |  | A7.7.27 | A7.7.27 |
| block:p224:000 | 224 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p224:001 | 224 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p224:002 | 224 | 2 | section_code_marker |  | A7.7.28 | A7.7.28 |
| block:p225:000 | 225 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p225:001 | 225 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p226:000 | 226 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p226:001 | 226 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p226:002 | 226 | 2 | section_code_marker |  | A7.7.29 | A7.7.29 |
| block:p227:000 | 227 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p227:001 | 227 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p227:002 | 227 | 2 | section_code_marker |  | A7.7.30 | A7.7.30 |
| block:p228:000 | 228 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p228:001 | 228 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p228:002 | 228 | 2 | section_code_marker |  | A7.7.31 | A7.7.31 |
| block:p229:000 | 229 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p229:001 | 229 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p229:002 | 229 | 2 | section_code_marker |  | A7.7.32 | A7.7.32 |
| block:p230:000 | 230 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p230:001 | 230 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p230:002 | 230 | 2 | section_code_marker |  | A7.7.33 | A7.7.33 |
| block:p231:000 | 231 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p231:001 | 231 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p231:002 | 231 | 2 | section_code_marker |  | A7.7.34 | A7.7.34 |
| block:p232:000 | 232 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p232:001 | 232 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p232:002 | 232 | 2 | section_code_marker |  | A7.7.35 | A7.7.35 |
| block:p233:000 | 233 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p233:001 | 233 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p233:002 | 233 | 2 | section_code_marker |  | A7.7.36 | A7.7.36 |
| block:p234:000 | 234 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p234:001 | 234 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p235:000 | 235 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p235:001 | 235 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p235:002 | 235 | 2 | section_code_marker |  | A7.7.37 | A7.7.37 |
| block:p236:000 | 236 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p236:001 | 236 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p236:002 | 236 | 2 | section_code_marker |  | A7.7.38 | A7.7.38 |
| block:p236:003 | 236 | 3 | table_caption | Table A7-3 |  | Table A7-3 shows how the values of <x>, <y>, and <z> determine the value of the mask field. |
| block:p236:004 | 236 | 4 | table_caption | Table A7-3 |  | Table A7-3 Determination of maska field |
| block:p237:000 | 237 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p237:001 | 237 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p237:002 | 237 | 2 | table_caption | Table A7-3 |  | Table A7-3 Determination of maska field (continued) |
| block:p238:000 | 238 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p238:001 | 238 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p238:002 | 238 | 2 | section_code_marker |  | A7.7.39 | A7.7.39 |
| block:p239:000 | 239 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p239:001 | 239 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p240:000 | 240 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p240:001 | 240 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p240:002 | 240 | 2 | section_code_marker |  | A7.7.40 | A7.7.40 |
| block:p241:000 | 241 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p241:001 | 241 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p242:000 | 242 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p242:001 | 242 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p242:002 | 242 | 2 | section_code_marker |  | A7.7.41 | A7.7.41 |
| block:p243:000 | 243 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p243:001 | 243 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p244:000 | 244 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p244:001 | 244 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p244:002 | 244 | 2 | section_code_marker |  | A7.7.42 | A7.7.42 |
| block:p245:000 | 245 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p245:001 | 245 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p246:000 | 246 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p246:001 | 246 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p246:002 | 246 | 2 | section_code_marker |  | A7.7.43 | A7.7.43 |
| block:p247:000 | 247 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p247:001 | 247 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p248:000 | 248 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p248:001 | 248 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p248:002 | 248 | 2 | section_code_marker |  | A7.7.44 | A7.7.44 |
| block:p249:000 | 249 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p249:001 | 249 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p250:000 | 250 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p250:001 | 250 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p250:002 | 250 | 2 | section_code_marker |  | A7.7.45 | A7.7.45 |
| block:p251:000 | 251 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p251:001 | 251 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p252:000 | 252 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p252:001 | 252 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p252:002 | 252 | 2 | section_code_marker |  | A7.7.46 | A7.7.46 |
| block:p253:000 | 253 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p253:001 | 253 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p254:000 | 254 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p254:001 | 254 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p254:002 | 254 | 2 | section_code_marker |  | A7.7.47 | A7.7.47 |
| block:p255:000 | 255 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p255:001 | 255 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p255:002 | 255 | 2 | section_code_marker |  | A7.7.48 | A7.7.48 |
| block:p256:000 | 256 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p256:001 | 256 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p256:002 | 256 | 2 | section_code_marker |  | A7.7.49 | A7.7.49 |
| block:p257:000 | 257 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p257:001 | 257 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p257:002 | 257 | 2 | section_code_marker |  | A7.7.50 | A7.7.50 |
| block:p258:000 | 258 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p258:001 | 258 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p259:000 | 259 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p259:001 | 259 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p259:002 | 259 | 2 | section_code_marker |  | A7.7.51 | A7.7.51 |
| block:p260:000 | 260 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p260:001 | 260 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p261:000 | 261 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p261:001 | 261 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p261:002 | 261 | 2 | section_code_marker |  | A7.7.52 | A7.7.52 |
| block:p262:000 | 262 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p262:001 | 262 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p262:002 | 262 | 2 | section_code_marker |  | A7.7.53 | A7.7.53 |
| block:p263:000 | 263 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p263:001 | 263 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p263:002 | 263 | 2 | section_code_marker |  | A7.7.54 | A7.7.54 |
| block:p264:000 | 264 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p264:001 | 264 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p264:002 | 264 | 2 | section_code_marker |  | A7.7.55 | A7.7.55 |
| block:p265:000 | 265 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p265:001 | 265 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p266:000 | 266 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p266:001 | 266 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p266:002 | 266 | 2 | section_code_marker |  | A7.7.56 | A7.7.56 |
| block:p267:000 | 267 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p267:001 | 267 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p267:002 | 267 | 2 | section_code_marker |  | A7.7.57 | A7.7.57 |
| block:p268:000 | 268 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p268:001 | 268 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p269:000 | 269 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p269:001 | 269 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p269:002 | 269 | 2 | section_code_marker |  | A7.7.58 | A7.7.58 |
| block:p270:000 | 270 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p270:001 | 270 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p270:002 | 270 | 2 | section_code_marker |  | A7.7.59 | A7.7.59 |
| block:p271:000 | 271 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p271:001 | 271 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p272:000 | 272 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p272:001 | 272 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p272:002 | 272 | 2 | section_code_marker |  | A7.7.60 | A7.7.60 |
| block:p273:000 | 273 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p273:001 | 273 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p273:002 | 273 | 2 | section_code_marker |  | A7.7.61 | A7.7.61 |
| block:p274:000 | 274 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p274:001 | 274 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p274:002 | 274 | 2 | section_code_marker |  | A7.7.62 | A7.7.62 |
| block:p275:000 | 275 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p275:001 | 275 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p275:002 | 275 | 2 | section_code_marker |  | A7.7.63 | A7.7.63 |
| block:p276:000 | 276 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p276:001 | 276 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p277:000 | 277 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p277:001 | 277 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p277:002 | 277 | 2 | section_code_marker |  | A7.7.64 | A7.7.64 |
| block:p278:000 | 278 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p278:001 | 278 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p278:002 | 278 | 2 | section_code_marker |  | A7.7.65 | A7.7.65 |
| block:p279:000 | 279 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p279:001 | 279 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p280:000 | 280 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p280:001 | 280 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p280:002 | 280 | 2 | section_code_marker |  | A7.7.66 | A7.7.66 |
| block:p281:000 | 281 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p281:001 | 281 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p281:002 | 281 | 2 | section_code_marker |  | A7.7.67 | A7.7.67 |
| block:p282:000 | 282 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p282:001 | 282 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p282:002 | 282 | 2 | section_code_marker |  | A7.7.68 | A7.7.68 |
| block:p283:000 | 283 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p283:001 | 283 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p283:002 | 283 | 2 | section_code_marker |  | A7.7.69 | A7.7.69 |
| block:p284:000 | 284 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p284:001 | 284 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p284:002 | 284 | 2 | section_code_marker |  | A7.7.70 | A7.7.70 |
| block:p285:000 | 285 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p285:001 | 285 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p285:002 | 285 | 2 | section_code_marker |  | A7.7.71 | A7.7.71 |
| block:p286:000 | 286 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p286:001 | 286 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p286:002 | 286 | 2 | section_code_marker |  | A7.7.72 | A7.7.72 |
| block:p287:000 | 287 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p287:001 | 287 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p288:000 | 288 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p288:001 | 288 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p288:002 | 288 | 2 | section_code_marker |  | A7.7.73 | A7.7.73 |
| block:p289:000 | 289 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p289:001 | 289 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p289:002 | 289 | 2 | section_code_marker |  | A7.7.74 | A7.7.74 |
| block:p290:000 | 290 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p290:001 | 290 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p290:002 | 290 | 2 | section_code_marker |  | A7.7.75 | A7.7.75 |
| block:p291:000 | 291 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p291:001 | 291 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p291:002 | 291 | 2 | section_code_marker |  | A7.7.76 | A7.7.76 |
| block:p292:000 | 292 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p292:001 | 292 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p293:000 | 293 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p293:001 | 293 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p293:002 | 293 | 2 | section_code_marker |  | A7.7.77 | A7.7.77 |
| block:p294:000 | 294 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p294:001 | 294 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p295:000 | 295 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p295:001 | 295 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p295:002 | 295 | 2 | section_code_marker |  | A7.7.78 | A7.7.78 |
| block:p295:003 | 295 | 3 | table_caption | Table A7-4 |  | Table A7-4 shows the equivalences between MOV (shifted register) and other instructions. |
| block:p295:004 | 295 | 4 | table_caption | Table A7-4 |  | Table A7-4 MOV (shift, register shift) equivalences) |
| block:p296:000 | 296 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p296:001 | 296 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p296:002 | 296 | 2 | section_code_marker |  | A7.7.79 | A7.7.79 |
| block:p297:000 | 297 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p297:001 | 297 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p297:002 | 297 | 2 | section_code_marker |  | A7.7.80 | A7.7.80 |
| block:p298:000 | 298 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p298:001 | 298 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p299:000 | 299 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p299:001 | 299 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p299:002 | 299 | 2 | section_code_marker |  | A7.7.81 | A7.7.81 |
| block:p300:000 | 300 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p300:001 | 300 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p300:002 | 300 | 2 | section_code_marker |  | A7.7.82 | A7.7.82 |
| block:p301:000 | 301 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p301:001 | 301 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p301:002 | 301 | 2 | section_code_marker |  | A7.7.83 | A7.7.83 |
| block:p302:000 | 302 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p302:001 | 302 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p302:002 | 302 | 2 | section_code_marker |  | A7.7.84 | A7.7.84 |
| block:p303:000 | 303 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p303:001 | 303 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p303:002 | 303 | 2 | section_code_marker |  | A7.7.85 | A7.7.85 |
| block:p304:000 | 304 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p304:001 | 304 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p304:002 | 304 | 2 | section_code_marker |  | A7.7.86 | A7.7.86 |
| block:p305:000 | 305 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p305:001 | 305 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p305:002 | 305 | 2 | section_code_marker |  | A7.7.87 | A7.7.87 |
| block:p306:000 | 306 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p306:001 | 306 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p306:002 | 306 | 2 | section_code_marker |  | A7.7.88 | A7.7.88 |
| block:p307:000 | 307 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p307:001 | 307 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p307:002 | 307 | 2 | section_code_marker |  | A7.7.89 | A7.7.89 |
| block:p308:000 | 308 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p308:001 | 308 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p308:002 | 308 | 2 | section_code_marker |  | A7.7.90 | A7.7.90 |
| block:p309:000 | 309 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p309:001 | 309 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p309:002 | 309 | 2 | section_code_marker |  | A7.7.91 | A7.7.91 |
| block:p310:000 | 310 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p310:001 | 310 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p310:002 | 310 | 2 | section_code_marker |  | A7.7.92 | A7.7.92 |
| block:p311:000 | 311 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p311:001 | 311 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p312:000 | 312 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p312:001 | 312 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p312:002 | 312 | 2 | section_code_marker |  | A7.7.93 | A7.7.93 |
| block:p313:000 | 313 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p313:001 | 313 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p313:002 | 313 | 2 | section_code_marker |  | A7.7.94 | A7.7.94 |
| block:p314:000 | 314 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p314:001 | 314 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p314:002 | 314 | 2 | section_code_marker |  | A7.7.95 | A7.7.95 |
| block:p315:000 | 315 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p315:001 | 315 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p315:002 | 315 | 2 | section_code_marker |  | A7.7.96 | A7.7.96 |
| block:p316:000 | 316 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p316:001 | 316 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p316:002 | 316 | 2 | section_code_marker |  | A7.7.97 | A7.7.97 |
| block:p317:000 | 317 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p317:001 | 317 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p318:000 | 318 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p318:001 | 318 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p318:002 | 318 | 2 | section_code_marker |  | A7.7.98 | A7.7.98 |
| block:p319:000 | 319 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p319:001 | 319 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p319:002 | 319 | 2 | section_code_marker |  | A7.7.99 | A7.7.99 |
| block:p320:000 | 320 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p320:001 | 320 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p321:000 | 321 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p321:001 | 321 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p321:002 | 321 | 2 | section_code_marker |  | A7.7.100 | A7.7.100 |
| block:p322:000 | 322 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p322:001 | 322 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p322:002 | 322 | 2 | section_code_marker |  | A7.7.101 | A7.7.101 |
| block:p323:000 | 323 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p323:001 | 323 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p324:000 | 324 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p324:001 | 324 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p324:002 | 324 | 2 | section_code_marker |  | A7.7.102 | A7.7.102 |
| block:p325:000 | 325 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p325:001 | 325 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p325:002 | 325 | 2 | section_code_marker |  | A7.7.103 | A7.7.103 |
| block:p326:000 | 326 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p326:001 | 326 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p326:002 | 326 | 2 | section_code_marker |  | A7.7.104 | A7.7.104 |
| block:p327:000 | 327 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p327:001 | 327 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p327:002 | 327 | 2 | section_code_marker |  | A7.7.105 | A7.7.105 |
| block:p328:000 | 328 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p328:001 | 328 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p328:002 | 328 | 2 | section_code_marker |  | A7.7.106 | A7.7.106 |
| block:p329:000 | 329 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p329:001 | 329 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p329:002 | 329 | 2 | section_code_marker |  | A7.7.107 | A7.7.107 |
| block:p330:000 | 330 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p330:001 | 330 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p330:002 | 330 | 2 | section_code_marker |  | A7.7.108 | A7.7.108 |
| block:p331:000 | 331 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p331:001 | 331 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p331:002 | 331 | 2 | section_code_marker |  | A7.7.109 | A7.7.109 |
| block:p332:000 | 332 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p332:001 | 332 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p332:002 | 332 | 2 | section_code_marker |  | A7.7.110 | A7.7.110 |
| block:p333:000 | 333 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p333:001 | 333 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p333:002 | 333 | 2 | section_code_marker |  | A7.7.111 | A7.7.111 |
| block:p334:000 | 334 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p334:001 | 334 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p334:002 | 334 | 2 | section_code_marker |  | A7.7.112 | A7.7.112 |
| block:p335:000 | 335 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p335:001 | 335 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p335:002 | 335 | 2 | section_code_marker |  | A7.7.113 | A7.7.113 |
| block:p336:000 | 336 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p336:001 | 336 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p336:002 | 336 | 2 | section_code_marker |  | A7.7.114 | A7.7.114 |
| block:p337:000 | 337 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p337:001 | 337 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p337:002 | 337 | 2 | section_code_marker |  | A7.7.115 | A7.7.115 |
| block:p338:000 | 338 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p338:001 | 338 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p338:002 | 338 | 2 | section_code_marker |  | A7.7.116 | A7.7.116 |
| block:p339:000 | 339 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p339:001 | 339 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p339:002 | 339 | 2 | section_code_marker |  | A7.7.117 | A7.7.117 |
| block:p340:000 | 340 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p340:001 | 340 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p340:002 | 340 | 2 | section_code_marker |  | A7.7.118 | A7.7.118 |
| block:p341:000 | 341 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p341:001 | 341 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p341:002 | 341 | 2 | section_code_marker |  | A7.7.119 | A7.7.119 |
| block:p342:000 | 342 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p342:001 | 342 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p342:002 | 342 | 2 | section_code_marker |  | A7.7.120 | A7.7.120 |
| block:p343:000 | 343 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p343:001 | 343 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p343:002 | 343 | 2 | section_code_marker |  | A7.7.121 | A7.7.121 |
| block:p344:000 | 344 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p344:001 | 344 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p344:002 | 344 | 2 | section_code_marker |  | A7.7.122 | A7.7.122 |
| block:p345:000 | 345 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p345:001 | 345 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p345:002 | 345 | 2 | section_code_marker |  | A7.7.123 | A7.7.123 |
| block:p346:000 | 346 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p346:001 | 346 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p346:002 | 346 | 2 | section_code_marker |  | A7.7.124 | A7.7.124 |
| block:p347:000 | 347 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p347:001 | 347 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p347:002 | 347 | 2 | section_code_marker |  | A7.7.125 | A7.7.125 |
| block:p348:000 | 348 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p348:001 | 348 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p349:000 | 349 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p349:001 | 349 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p349:002 | 349 | 2 | section_code_marker |  | A7.7.126 | A7.7.126 |
| block:p350:000 | 350 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p350:001 | 350 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p350:002 | 350 | 2 | section_code_marker |  | A7.7.127 | A7.7.127 |
| block:p351:000 | 351 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p351:001 | 351 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p351:002 | 351 | 2 | section_code_marker |  | A7.7.128 | A7.7.128 |
| block:p352:000 | 352 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p352:001 | 352 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p352:002 | 352 | 2 | section_code_marker |  | A7.7.129 | A7.7.129 |
| block:p353:000 | 353 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p353:001 | 353 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p353:002 | 353 | 2 | section_code_marker |  | A7.7.130 | A7.7.130 |
| block:p354:000 | 354 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p354:001 | 354 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p354:002 | 354 | 2 | section_code_marker |  | A7.7.131 | A7.7.131 |
| block:p355:000 | 355 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p355:001 | 355 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p355:002 | 355 | 2 | section_code_marker |  | A7.7.132 | A7.7.132 |
| block:p356:000 | 356 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p356:001 | 356 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p356:002 | 356 | 2 | section_code_marker |  | A7.7.133 | A7.7.133 |
| block:p357:000 | 357 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p357:001 | 357 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p357:002 | 357 | 2 | section_code_marker |  | A7.7.134 | A7.7.134 |
| block:p358:000 | 358 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p358:001 | 358 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p358:002 | 358 | 2 | section_code_marker |  | A7.7.135 | A7.7.135 |
| block:p359:000 | 359 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p359:001 | 359 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p359:002 | 359 | 2 | section_code_marker |  | A7.7.136 | A7.7.136 |
| block:p360:000 | 360 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p360:001 | 360 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p360:002 | 360 | 2 | section_code_marker |  | A7.7.137 | A7.7.137 |
| block:p361:000 | 361 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p361:001 | 361 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p361:002 | 361 | 2 | section_code_marker |  | A7.7.138 | A7.7.138 |
| block:p362:000 | 362 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p362:001 | 362 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p362:002 | 362 | 2 | section_code_marker |  | A7.7.139 | A7.7.139 |
| block:p363:000 | 363 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p363:001 | 363 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p363:002 | 363 | 2 | section_code_marker |  | A7.7.140 | A7.7.140 |
| block:p364:000 | 364 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p364:001 | 364 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p364:002 | 364 | 2 | section_code_marker |  | A7.7.141 | A7.7.141 |
| block:p365:000 | 365 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p365:001 | 365 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p365:002 | 365 | 2 | section_code_marker |  | A7.7.142 | A7.7.142 |
| block:p366:000 | 366 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p366:001 | 366 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p366:002 | 366 | 2 | section_code_marker |  | A7.7.143 | A7.7.143 |
| block:p367:000 | 367 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p367:001 | 367 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p367:002 | 367 | 2 | section_code_marker |  | A7.7.144 | A7.7.144 |
| block:p368:000 | 368 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p368:001 | 368 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p368:002 | 368 | 2 | section_code_marker |  | A7.7.145 | A7.7.145 |
| block:p369:000 | 369 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p369:001 | 369 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p369:002 | 369 | 2 | section_code_marker |  | A7.7.146 | A7.7.146 |
| block:p370:000 | 370 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p370:001 | 370 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p370:002 | 370 | 2 | section_code_marker |  | A7.7.147 | A7.7.147 |
| block:p371:000 | 371 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p371:001 | 371 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p371:002 | 371 | 2 | section_code_marker |  | A7.7.148 | A7.7.148 |
| block:p372:000 | 372 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p372:001 | 372 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p372:002 | 372 | 2 | section_code_marker |  | A7.7.149 | A7.7.149 |
| block:p373:000 | 373 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p373:001 | 373 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p373:002 | 373 | 2 | section_code_marker |  | A7.7.150 | A7.7.150 |
| block:p374:000 | 374 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p374:001 | 374 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p374:002 | 374 | 2 | section_code_marker |  | A7.7.151 | A7.7.151 |
| block:p375:000 | 375 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p375:001 | 375 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p375:002 | 375 | 2 | section_code_marker |  | A7.7.152 | A7.7.152 |
| block:p376:000 | 376 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p376:001 | 376 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p376:002 | 376 | 2 | section_code_marker |  | A7.7.153 | A7.7.153 |
| block:p377:000 | 377 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p377:001 | 377 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p377:002 | 377 | 2 | section_code_marker |  | A7.7.154 | A7.7.154 |
| block:p378:000 | 378 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p378:001 | 378 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p378:002 | 378 | 2 | section_code_marker |  | A7.7.155 | A7.7.155 |
| block:p379:000 | 379 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p379:001 | 379 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p379:002 | 379 | 2 | section_code_marker |  | A7.7.156 | A7.7.156 |
| block:p380:000 | 380 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p380:001 | 380 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p380:002 | 380 | 2 | section_code_marker |  | A7.7.157 | A7.7.157 |
| block:p381:000 | 381 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p381:001 | 381 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p381:002 | 381 | 2 | section_code_marker |  | A7.7.158 | A7.7.158 |
| block:p382:000 | 382 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p382:001 | 382 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p383:000 | 383 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p383:001 | 383 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p383:002 | 383 | 2 | section_code_marker |  | A7.7.159 | A7.7.159 |
| block:p384:000 | 384 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p384:001 | 384 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p385:000 | 385 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p385:001 | 385 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p385:002 | 385 | 2 | section_code_marker |  | A7.7.160 | A7.7.160 |
| block:p386:000 | 386 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p386:001 | 386 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p386:002 | 386 | 2 | section_code_marker |  | A7.7.161 | A7.7.161 |
| block:p387:000 | 387 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p387:001 | 387 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p388:000 | 388 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p388:001 | 388 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p388:002 | 388 | 2 | section_code_marker |  | A7.7.162 | A7.7.162 |
| block:p389:000 | 389 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p389:001 | 389 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p389:002 | 389 | 2 | section_code_marker |  | A7.7.163 | A7.7.163 |
| block:p390:000 | 390 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p390:001 | 390 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p391:000 | 391 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p391:001 | 391 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p391:002 | 391 | 2 | section_code_marker |  | A7.7.164 | A7.7.164 |
| block:p392:000 | 392 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p392:001 | 392 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p392:002 | 392 | 2 | section_code_marker |  | A7.7.165 | A7.7.165 |
| block:p393:000 | 393 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p393:001 | 393 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p393:002 | 393 | 2 | section_code_marker |  | A7.7.166 | A7.7.166 |
| block:p394:000 | 394 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p394:001 | 394 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p394:002 | 394 | 2 | section_code_marker |  | A7.7.167 | A7.7.167 |
| block:p395:000 | 395 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p395:001 | 395 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p395:002 | 395 | 2 | section_code_marker |  | A7.7.168 | A7.7.168 |
| block:p396:000 | 396 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p396:001 | 396 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p396:002 | 396 | 2 | section_code_marker |  | A7.7.169 | A7.7.169 |
| block:p397:000 | 397 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p397:001 | 397 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p397:002 | 397 | 2 | section_code_marker |  | A7.7.170 | A7.7.170 |
| block:p398:000 | 398 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p398:001 | 398 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p399:000 | 399 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p399:001 | 399 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p399:002 | 399 | 2 | section_code_marker |  | A7.7.171 | A7.7.171 |
| block:p400:000 | 400 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p400:001 | 400 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p400:002 | 400 | 2 | section_code_marker |  | A7.7.172 | A7.7.172 |
| block:p401:000 | 401 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p401:001 | 401 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p401:002 | 401 | 2 | section_code_marker |  | A7.7.173 | A7.7.173 |
| block:p402:000 | 402 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p402:001 | 402 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p402:002 | 402 | 2 | section_code_marker |  | A7.7.174 | A7.7.174 |
| block:p403:000 | 403 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p403:001 | 403 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p404:000 | 404 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p404:001 | 404 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p404:002 | 404 | 2 | section_code_marker |  | A7.7.175 | A7.7.175 |
| block:p405:000 | 405 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p405:001 | 405 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p406:000 | 406 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p406:001 | 406 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p406:002 | 406 | 2 | section_code_marker |  | A7.7.176 | A7.7.176 |
| block:p407:000 | 407 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p407:001 | 407 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p408:000 | 408 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p408:001 | 408 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p408:002 | 408 | 2 | section_code_marker |  | A7.7.177 | A7.7.177 |
| block:p409:000 | 409 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p409:001 | 409 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p409:002 | 409 | 2 | section_code_marker |  | A7.7.178 | A7.7.178 |
| block:p410:000 | 410 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p410:001 | 410 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p410:002 | 410 | 2 | section_code_marker |  | A7.7.179 | A7.7.179 |
| block:p411:000 | 411 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p411:001 | 411 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p411:002 | 411 | 2 | section_code_marker |  | A7.7.180 | A7.7.180 |
| block:p412:000 | 412 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p412:001 | 412 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p412:002 | 412 | 2 | section_code_marker |  | A7.7.181 | A7.7.181 |
| block:p413:000 | 413 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p413:001 | 413 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p413:002 | 413 | 2 | section_code_marker |  | A7.7.182 | A7.7.182 |
| block:p414:000 | 414 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p414:001 | 414 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p414:002 | 414 | 2 | section_code_marker |  | A7.7.183 | A7.7.183 |
| block:p415:000 | 415 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p415:001 | 415 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p415:002 | 415 | 2 | section_code_marker |  | A7.7.184 | A7.7.184 |
| block:p416:000 | 416 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p416:001 | 416 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p416:002 | 416 | 2 | section_code_marker |  | A7.7.185 | A7.7.185 |
| block:p417:000 | 417 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p417:001 | 417 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p417:002 | 417 | 2 | section_code_marker |  | A7.7.186 | A7.7.186 |
| block:p418:000 | 418 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p418:001 | 418 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p418:002 | 418 | 2 | section_code_marker |  | A7.7.187 | A7.7.187 |
| block:p419:000 | 419 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p419:001 | 419 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p419:002 | 419 | 2 | section_code_marker |  | A7.7.188 | A7.7.188 |
| block:p420:000 | 420 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p420:001 | 420 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p420:002 | 420 | 2 | section_code_marker |  | A7.7.189 | A7.7.189 |
| block:p421:000 | 421 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p421:001 | 421 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p421:002 | 421 | 2 | section_code_marker |  | A7.7.190 | A7.7.190 |
| block:p422:000 | 422 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p422:001 | 422 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p422:002 | 422 | 2 | section_code_marker |  | A7.7.191 | A7.7.191 |
| block:p423:000 | 423 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p423:001 | 423 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p423:002 | 423 | 2 | section_code_marker |  | A7.7.192 | A7.7.192 |
| block:p424:000 | 424 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p424:001 | 424 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p424:002 | 424 | 2 | section_code_marker |  | A7.7.193 | A7.7.193 |
| block:p425:000 | 425 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p425:001 | 425 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p425:002 | 425 | 2 | section_code_marker |  | A7.7.194 | A7.7.194 |
| block:p426:000 | 426 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p426:001 | 426 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p426:002 | 426 | 2 | section_code_marker |  | A7.7.195 | A7.7.195 |
| block:p427:000 | 427 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p427:001 | 427 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p427:002 | 427 | 2 | section_code_marker |  | A7.7.196 | A7.7.196 |
| block:p428:000 | 428 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p428:001 | 428 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p428:002 | 428 | 2 | section_code_marker |  | A7.7.197 | A7.7.197 |
| block:p429:000 | 429 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p429:001 | 429 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p429:002 | 429 | 2 | section_code_marker |  | A7.7.198 | A7.7.198 |
| block:p430:000 | 430 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p430:001 | 430 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p430:002 | 430 | 2 | section_code_marker |  | A7.7.199 | A7.7.199 |
| block:p431:000 | 431 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p431:001 | 431 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p431:002 | 431 | 2 | section_code_marker |  | A7.7.200 | A7.7.200 |
| block:p432:000 | 432 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p432:001 | 432 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p432:002 | 432 | 2 | section_code_marker |  | A7.7.201 | A7.7.201 |
| block:p433:000 | 433 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p433:001 | 433 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p433:002 | 433 | 2 | section_code_marker |  | A7.7.202 | A7.7.202 |
| block:p434:000 | 434 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p434:001 | 434 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p434:002 | 434 | 2 | section_code_marker |  | A7.7.203 | A7.7.203 |
| block:p435:000 | 435 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p435:001 | 435 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p435:002 | 435 | 2 | section_code_marker |  | A7.7.204 | A7.7.204 |
| block:p436:000 | 436 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p436:001 | 436 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p436:002 | 436 | 2 | section_code_marker |  | A7.7.205 | A7.7.205 |
| block:p437:000 | 437 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p437:001 | 437 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p437:002 | 437 | 2 | section_code_marker |  | A7.7.206 | A7.7.206 |
| block:p438:000 | 438 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p438:001 | 438 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p438:002 | 438 | 2 | section_code_marker |  | A7.7.207 | A7.7.207 |
| block:p439:000 | 439 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p439:001 | 439 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p439:002 | 439 | 2 | section_code_marker |  | A7.7.208 | A7.7.208 |
| block:p440:000 | 440 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p440:001 | 440 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p440:002 | 440 | 2 | section_code_marker |  | A7.7.209 | A7.7.209 |
| block:p441:000 | 441 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p441:001 | 441 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p441:002 | 441 | 2 | section_code_marker |  | A7.7.210 | A7.7.210 |
| block:p442:000 | 442 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p442:001 | 442 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p442:002 | 442 | 2 | section_code_marker |  | A7.7.211 | A7.7.211 |
| block:p443:000 | 443 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p443:001 | 443 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p443:002 | 443 | 2 | section_code_marker |  | A7.7.212 | A7.7.212 |
| block:p444:000 | 444 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p444:001 | 444 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p444:002 | 444 | 2 | section_code_marker |  | A7.7.213 | A7.7.213 |
| block:p445:000 | 445 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p445:001 | 445 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p445:002 | 445 | 2 | section_code_marker |  | A7.7.214 | A7.7.214 |
| block:p446:000 | 446 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p446:001 | 446 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p446:002 | 446 | 2 | section_code_marker |  | A7.7.215 | A7.7.215 |
| block:p447:000 | 447 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p447:001 | 447 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p447:002 | 447 | 2 | section_code_marker |  | A7.7.216 | A7.7.216 |
| block:p448:000 | 448 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p448:001 | 448 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p448:002 | 448 | 2 | section_code_marker |  | A7.7.217 | A7.7.217 |
| block:p449:000 | 449 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p449:001 | 449 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p449:002 | 449 | 2 | section_code_marker |  | A7.7.218 | A7.7.218 |
| block:p450:000 | 450 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p450:001 | 450 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p450:002 | 450 | 2 | section_code_marker |  | A7.7.219 | A7.7.219 |
| block:p451:000 | 451 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p451:001 | 451 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p451:002 | 451 | 2 | section_code_marker |  | A7.7.220 | A7.7.220 |
| block:p452:000 | 452 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p452:001 | 452 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p452:002 | 452 | 2 | section_code_marker |  | A7.7.221 | A7.7.221 |
| block:p453:000 | 453 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p453:001 | 453 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p453:002 | 453 | 2 | section_code_marker |  | A7.7.222 | A7.7.222 |
| block:p454:000 | 454 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p454:001 | 454 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p454:002 | 454 | 2 | section_code_marker |  | A7.7.223 | A7.7.223 |
| block:p455:000 | 455 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p455:001 | 455 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p455:002 | 455 | 2 | section_code_marker |  | A7.7.224 | A7.7.224 |
| block:p456:000 | 456 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p456:001 | 456 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p456:002 | 456 | 2 | section_code_marker |  | A7.7.225 | A7.7.225 |
| block:p457:000 | 457 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p457:001 | 457 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p457:002 | 457 | 2 | section_code_marker |  | A7.7.226 | A7.7.226 |
| block:p458:000 | 458 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p458:001 | 458 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p459:000 | 459 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p459:001 | 459 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p459:002 | 459 | 2 | section_code_marker |  | A7.7.227 | A7.7.227 |
| block:p460:000 | 460 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p460:001 | 460 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p461:000 | 461 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p461:001 | 461 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p461:002 | 461 | 2 | section_code_marker |  | A7.7.228 | A7.7.228 |
| block:p462:000 | 462 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p462:001 | 462 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p463:000 | 463 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p463:001 | 463 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p463:002 | 463 | 2 | section_code_marker |  | A7.7.229 | A7.7.229 |
| block:p464:000 | 464 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p464:001 | 464 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p465:000 | 465 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p465:001 | 465 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p465:002 | 465 | 2 | section_code_marker |  | A7.7.230 | A7.7.230 |
| block:p466:000 | 466 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p466:001 | 466 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p466:002 | 466 | 2 | section_code_marker |  | A7.7.231 | A7.7.231 |
| block:p467:000 | 467 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p467:001 | 467 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p468:000 | 468 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p468:001 | 468 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p468:002 | 468 | 2 | section_code_marker |  | A7.7.232 | A7.7.232 |
| block:p469:000 | 469 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p469:001 | 469 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p469:002 | 469 | 2 | section_code_marker |  | A7.7.233 | A7.7.233 |
| block:p470:000 | 470 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p470:001 | 470 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p470:002 | 470 | 2 | section_code_marker |  | A7.7.234 | A7.7.234 |
| block:p471:000 | 471 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p471:001 | 471 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p471:002 | 471 | 2 | section_code_marker |  | A7.7.235 | A7.7.235 |
| block:p472:000 | 472 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p472:001 | 472 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p473:000 | 473 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p473:001 | 473 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p473:002 | 473 | 2 | section_code_marker |  | A7.7.236 | A7.7.236 |
| block:p474:000 | 474 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p474:001 | 474 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p475:000 | 475 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p475:001 | 475 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p475:002 | 475 | 2 | section_code_marker |  | A7.7.237 | A7.7.237 |
| block:p476:000 | 476 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p476:001 | 476 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p476:002 | 476 | 2 | section_code_marker |  | A7.7.238 | A7.7.238 |
| block:p477:000 | 477 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p477:001 | 477 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p478:000 | 478 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p478:001 | 478 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p478:002 | 478 | 2 | section_code_marker |  | A7.7.239 | A7.7.239 |
| block:p479:000 | 479 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p479:001 | 479 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p479:002 | 479 | 2 | section_code_marker |  | A7.7.240 | A7.7.240 |
| block:p480:000 | 480 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p480:001 | 480 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p480:002 | 480 | 2 | section_code_marker |  | A7.7.241 | A7.7.241 |
| block:p481:000 | 481 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p481:001 | 481 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p481:002 | 481 | 2 | section_code_marker |  | A7.7.242 | A7.7.242 |
| block:p482:000 | 482 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p482:001 | 482 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p482:002 | 482 | 2 | section_code_marker |  | A7.7.243 | A7.7.243 |
| block:p483:000 | 483 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p483:001 | 483 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p483:002 | 483 | 2 | section_code_marker |  | A7.7.244 | A7.7.244 |
| block:p484:000 | 484 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p484:001 | 484 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p484:002 | 484 | 2 | section_code_marker |  | A7.7.245 | A7.7.245 |
| block:p485:000 | 485 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p485:001 | 485 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p485:002 | 485 | 2 | section_code_marker |  | A7.7.246 | A7.7.246 |
| block:p486:000 | 486 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p486:001 | 486 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p486:002 | 486 | 2 | section_code_marker |  | A7.7.247 | A7.7.247 |
| block:p487:000 | 487 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p487:001 | 487 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p487:002 | 487 | 2 | section_code_marker |  | A7.7.248 | A7.7.248 |
| block:p488:000 | 488 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p488:001 | 488 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p488:002 | 488 | 2 | section_code_marker |  | A7.7.249 | A7.7.249 |
| block:p489:000 | 489 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p489:001 | 489 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p489:002 | 489 | 2 | section_code_marker |  | A7.7.250 | A7.7.250 |
| block:p490:000 | 490 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p490:001 | 490 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p491:000 | 491 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p491:001 | 491 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p491:002 | 491 | 2 | section_code_marker |  | A7.7.251 | A7.7.251 |
| block:p492:000 | 492 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p492:001 | 492 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p492:002 | 492 | 2 | section_code_marker |  | A7.7.252 | A7.7.252 |
| block:p493:000 | 493 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p493:001 | 493 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p493:002 | 493 | 2 | section_code_marker |  | A7.7.253 | A7.7.253 |
| block:p494:000 | 494 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p494:001 | 494 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p495:000 | 495 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p495:001 | 495 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p495:002 | 495 | 2 | section_code_marker |  | A7.7.254 | A7.7.254 |
| block:p496:000 | 496 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p496:001 | 496 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p496:002 | 496 | 2 | section_code_marker |  | A7.7.255 | A7.7.255 |
| block:p497:000 | 497 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p497:001 | 497 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p497:002 | 497 | 2 | section_code_marker |  | A7.7.256 | A7.7.256 |
| block:p498:000 | 498 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p498:001 | 498 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p498:002 | 498 | 2 | section_code_marker |  | A7.7.257 | A7.7.257 |
| block:p499:000 | 499 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p499:001 | 499 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p499:002 | 499 | 2 | section_code_marker |  | A7.7.258 | A7.7.258 |
| block:p500:000 | 500 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p500:001 | 500 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p501:000 | 501 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p501:001 | 501 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p501:002 | 501 | 2 | section_code_marker |  | A7.7.259 | A7.7.259 |
| block:p502:000 | 502 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p502:001 | 502 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p503:000 | 503 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p503:001 | 503 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p503:002 | 503 | 2 | section_code_marker |  | A7.7.260 | A7.7.260 |
| block:p504:000 | 504 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p504:001 | 504 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p504:002 | 504 | 2 | section_code_marker |  | A7.7.261 | A7.7.261 |
| block:p505:000 | 505 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p505:001 | 505 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p505:002 | 505 | 2 | section_code_marker |  | A7.7.262 | A7.7.262 |
| block:p506:000 | 506 | 0 | section_heading |  | A7 | A7 Instruction Details |
| block:p506:001 | 506 | 1 | section_heading |  | A7.7 | A7.7 Alphabetical list of Armv7-M Thumb instructions |
| block:p506:002 | 506 | 2 | section_code_marker |  | A7.7.263 | A7.7.263 |
| block:p510:000 | 510 | 0 | section_heading |  | B1 | B1 System Level Programmers’ Model |
| block:p510:001 | 510 | 1 | section_heading |  | B1.1 | B1.1 Introduction to the system level |
| block:p510:002 | 510 | 2 | section_code_marker |  | B1.1 | B1.1 |
| block:p510:003 | 510 | 3 | chapter_or_part_heading |  |  | Part B of this manual describes the Armv7-M architecture at the system level. |
| block:p510:004 | 510 | 4 | chapter_or_part_heading |  |  | Appendix D3 Deprecated Features in Armv7-M describes deprecated features of the Armv7-M profile. |
| block:p511:000 | 511 | 0 | section_heading |  | B1 | B1 System Level Programmers’ Model |
| block:p511:001 | 511 | 1 | section_heading |  | B1.2 | B1.2 About the Armv7-M memory mapped architecture |
| block:p511:002 | 511 | 2 | section_code_marker |  | B1.2 | B1.2 |
| block:p512:000 | 512 | 0 | section_heading |  | B1 | B1 System Level Programmers’ Model |
| block:p512:001 | 512 | 1 | section_heading |  | B1.3 | B1.3 Overview of system level terminology and operation |
| block:p512:002 | 512 | 2 | section_code_marker |  | B1.3 | B1.3 |
| block:p512:003 | 512 | 3 | section_code_marker |  | B1.3.1 | B1.3.1 |
| block:p512:004 | 512 | 4 | table_caption | Table B1-1 |  | Table B1-1 shows the possible combinations of mode, privilege and stack pointer usage. |
| block:p512:005 | 512 | 5 | table_caption | Table B1-1 |  | Table B1-1 Mode, privilege and stack relationship |
| block:p512:006 | 512 | 6 | pseudocode_signature |  |  | // CurrentModeIsPrivileged() |
| block:p512:007 | 512 | 7 | pseudocode_signature |  |  | boolean CurrentModeIsPrivileged() |
| block:p513:000 | 513 | 0 | section_heading |  | B1 | B1 System Level Programmers’ Model |
| block:p513:001 | 513 | 1 | section_heading |  | B1.3 | B1.3 Overview of system level terminology and operation |
| block:p513:002 | 513 | 2 | section_code_marker |  | B1.3.2 | B1.3.2 |
| block:p514:000 | 514 | 0 | section_heading |  | B1 | B1 System Level Programmers’ Model |
| block:p514:001 | 514 | 1 | section_heading |  | B1.3 | B1.3 Overview of system level terminology and operation |
| block:p515:000 | 515 | 0 | section_heading |  | B1 | B1 System Level Programmers’ Model |
| block:p515:001 | 515 | 1 | section_heading |  | B1.3 | B1.3 Overview of system level terminology and operation |
| block:p515:002 | 515 | 2 | section_code_marker |  | B1.3.3 | B1.3.3 |
| block:p515:003 | 515 | 3 | section_code_marker |  | B1.3.4 | B1.3.4 |
| block:p516:000 | 516 | 0 | section_heading |  | B1 | B1 System Level Programmers’ Model |
| block:p516:001 | 516 | 1 | section_heading |  | B1.4 | B1.4 Registers |
| block:p516:002 | 516 | 2 | section_code_marker |  | B1.4 | B1.4 |
| block:p516:003 | 516 | 3 | section_code_marker |  | B1.4.1 | B1.4.1 |
| block:p516:004 | 516 | 4 | section_code_marker |  | B1.4.2 | B1.4.2 |
| block:p517:000 | 517 | 0 | section_heading |  | B1 | B1 System Level Programmers’ Model |
| block:p517:001 | 517 | 1 | section_heading |  | B1.4 | B1.4 Registers |
| block:p517:002 | 517 | 2 | figure_caption | Figure B1-1 |  | Figure B1-1 shows how the APSR, IPSR, and EPSR combine to form the PSR. |
| block:p517:003 | 517 | 3 | figure_caption | Figure B1-1 |  | Figure B1-1 The PSR register layout |
| block:p518:000 | 518 | 0 | section_heading |  | B1 | B1 System Level Programmers’ Model |
| block:p518:001 | 518 | 1 | section_heading |  | B1.4 | B1.4 Registers |
| block:p518:002 | 518 | 2 | table_caption | Table B1-2 |  | Table B1-2 shows the assignment of the ICI/IT bits. |
| block:p518:003 | 518 | 3 | table_caption | Table B1-2 |  | Table B1-2 ICI/IT bit allocation in the EPSR |
| block:p518:004 | 518 | 4 | table_caption | Table B1-3 |  | Table B1-3 Mnemonics for combinations of xPSR registers |
| block:p519:000 | 519 | 0 | section_heading |  | B1 | B1 System Level Programmers’ Model |
| block:p519:001 | 519 | 1 | section_heading |  | B1.4 | B1.4 Registers |
| block:p519:002 | 519 | 2 | section_code_marker |  | B1.4.3 | B1.4.3 |
| block:p519:003 | 519 | 3 | figure_caption | Figure B1-2 |  | Figure B1-2 The special-purpose mask registers |
| block:p519:004 | 519 | 4 | section_code_marker |  | B1.4.4 | B1.4.4 |
| block:p520:000 | 520 | 0 | section_heading |  | B1 | B1 System Level Programmers’ Model |
| block:p520:001 | 520 | 1 | section_heading |  | B1.4 | B1.4 Registers |
| block:p520:002 | 520 | 2 | section_code_marker |  | B1.4.5 | B1.4.5 |
| block:p520:003 | 520 | 3 | section_code_marker |  | B1.4.6 | B1.4.6 |
| block:p520:004 | 520 | 4 | section_code_marker |  | B1.4.7 | B1.4.7 |
| block:p520:005 | 520 | 5 | chapter_or_part_heading |  |  | Appendix D8 Register Index lists the Armv7-M registers. |
| block:p521:000 | 521 | 0 | section_heading |  | B1 | B1 System Level Programmers’ Model |
| block:p521:001 | 521 | 1 | section_heading |  | B1.4 | B1.4 Registers |
| block:p521:002 | 521 | 2 | pseudocode_signature |  |  | // LookUpSP() |
| block:p521:003 | 521 | 3 | pseudocode_signature |  |  | // R[] - non-assignment form |
| block:p521:004 | 521 | 4 | pseudocode_signature |  |  | // R[] - assignment form |
| block:p522:000 | 522 | 0 | section_heading |  | B1 | B1 System Level Programmers’ Model |
| block:p522:001 | 522 | 1 | section_heading |  | B1.4 | B1.4 Registers |
| block:p522:002 | 522 | 2 | pseudocode_signature |  |  | // BranchTo() |
| block:p523:000 | 523 | 0 | section_heading |  | B1 | B1 System Level Programmers’ Model |
| block:p523:001 | 523 | 1 | section_heading |  | B1.5 | B1.5 Armv7-M exception model |
| block:p523:002 | 523 | 2 | section_code_marker |  | B1.5 | B1.5 |
| block:p523:003 | 523 | 3 | section_code_marker |  | B1.5.1 | B1.5.1 |
| block:p524:000 | 524 | 0 | section_heading |  | B1 | B1 System Level Programmers’ Model |
| block:p524:001 | 524 | 1 | section_heading |  | B1.5 | B1.5 Armv7-M exception model |
| block:p525:000 | 525 | 0 | section_heading |  | B1 | B1 System Level Programmers’ Model |
| block:p525:001 | 525 | 1 | section_heading |  | B1.5 | B1.5 Armv7-M exception model |
| block:p525:002 | 525 | 2 | section_code_marker |  | B1.5.2 | B1.5.2 |
| block:p525:003 | 525 | 3 | table_caption | Table B1-4 |  | Table B1-4 Exception numbers |
| block:p525:004 | 525 | 4 | section_code_marker |  | B1.5.3 | B1.5.3 |
| block:p525:005 | 525 | 5 | table_caption | Table B1-5 |  | Table B1-5 Vector table format |
| block:p526:000 | 526 | 0 | section_heading |  | B1 | B1 System Level Programmers’ Model |
| block:p526:001 | 526 | 1 | section_heading |  | B1.5 | B1.5 Armv7-M exception model |
| block:p526:002 | 526 | 2 | section_code_marker |  | B1.5.4 | B1.5.4 |
| block:p526:003 | 526 | 3 | table_caption | Table B1-6 |  | Table B1-6 Relation between number of priority bits and maximum priority value |
| block:p527:000 | 527 | 0 | section_heading |  | B1 | B1 System Level Programmers’ Model |
| block:p527:001 | 527 | 1 | section_heading |  | B1.5 | B1.5 Armv7-M exception model |
| block:p527:002 | 527 | 2 | table_caption | Table B1-7 |  | Table B1-7 Priority grouping |
| block:p528:000 | 528 | 0 | section_heading |  | B1 | B1 System Level Programmers’ Model |
| block:p528:001 | 528 | 1 | section_heading |  | B1.5 | B1.5 Armv7-M exception model |
| block:p528:002 | 528 | 2 | pseudocode_signature |  |  | // ExecutionPriority() |
| block:p529:000 | 529 | 0 | section_heading |  | B1 | B1 System Level Programmers’ Model |
| block:p529:001 | 529 | 1 | section_heading |  | B1.5 | B1.5 Armv7-M exception model |
| block:p529:002 | 529 | 2 | pseudocode_signature |  |  | integer ExecutionPriority() |
| block:p530:000 | 530 | 0 | section_heading |  | B1 | B1 System Level Programmers’ Model |
| block:p530:001 | 530 | 1 | section_heading |  | B1.5 | B1.5 Armv7-M exception model |
| block:p530:002 | 530 | 2 | section_code_marker |  | B1.5.5 | B1.5.5 |
| block:p530:003 | 530 | 3 | pseudocode_signature |  |  | // TakeReset() |
| block:p531:000 | 531 | 0 | section_heading |  | B1 | B1 System Level Programmers’ Model |
| block:p531:001 | 531 | 1 | section_heading |  | B1.5 | B1.5 Armv7-M exception model |
| block:p531:002 | 531 | 2 | section_code_marker |  | B1.5.6 | B1.5.6 |
| block:p532:000 | 532 | 0 | section_heading |  | B1 | B1 System Level Programmers’ Model |
| block:p532:001 | 532 | 1 | section_heading |  | B1.5 | B1.5 Armv7-M exception model |
| block:p532:002 | 532 | 2 | pseudocode_signature |  |  | // ExceptionEntry() |
| block:p532:003 | 532 | 3 | pseudocode_signature |  |  | // PushStack() |
| block:p533:000 | 533 | 0 | section_heading |  | B1 | B1 System Level Programmers’ Model |
| block:p533:001 | 533 | 1 | section_heading |  | B1.5 | B1.5 Armv7-M exception model |
| block:p533:002 | 533 | 2 | pseudocode_signature |  |  | // ExceptionTaken() |
| block:p534:000 | 534 | 0 | section_heading |  | B1 | B1 System Level Programmers’ Model |
| block:p534:001 | 534 | 1 | section_heading |  | B1.5 | B1.5 Armv7-M exception model |
| block:p534:002 | 534 | 2 | pseudocode_signature |  |  | // ReturnAddress() |
| block:p534:003 | 534 | 3 | pseudocode_signature |  |  | bits(32) ReturnAddress(integer ExceptionType) |
| block:p534:004 | 534 | 4 | pseudocode_signature |  |  | // UpdateFPCCR() |
| block:p535:000 | 535 | 0 | section_heading |  | B1 | B1 System Level Programmers’ Model |
| block:p535:001 | 535 | 1 | section_heading |  | B1.5 | B1.5 Armv7-M exception model |
| block:p535:002 | 535 | 2 | section_code_marker |  | B1.5.7 | B1.5.7 |
| block:p536:000 | 536 | 0 | section_heading |  | B1 | B1 System Level Programmers’ Model |
| block:p536:001 | 536 | 1 | section_heading |  | B1.5 | B1.5 Armv7-M exception model |
| block:p536:002 | 536 | 2 | figure_caption | Figure B1-3 |  | Figure B1-3 shows the frame of information pushed onto the stack on exception entry, and how the processor |
| block:p536:003 | 536 | 3 | figure_caption | Figure B1-3 |  | Figure B1-3 Alignment options when stacking the basic frame |
| block:p537:000 | 537 | 0 | section_heading |  | B1 | B1 System Level Programmers’ Model |
| block:p537:001 | 537 | 1 | section_heading |  | B1.5 | B1.5 Armv7-M exception model |
| block:p538:000 | 538 | 0 | section_heading |  | B1 | B1 System Level Programmers’ Model |
| block:p538:001 | 538 | 1 | section_heading |  | B1.5 | B1.5 Armv7-M exception model |
| block:p538:002 | 538 | 2 | figure_caption | Figure B1-4 |  | Figure B1-4 Alignment options when stacking the Extended frame |
| block:p539:000 | 539 | 0 | section_heading |  | B1 | B1 System Level Programmers’ Model |
| block:p539:001 | 539 | 1 | section_heading |  | B1.5 | B1.5 Armv7-M exception model |
| block:p539:002 | 539 | 2 | section_code_marker |  | B1.5.8 | B1.5.8 |
| block:p539:003 | 539 | 3 | table_caption | Table B1-9 |  | Table B1-9 on page B1-540, for an implementation with the FP extension. |
| block:p539:004 | 539 | 4 | table_caption | Table B1-8 |  | Table B1-8 EXC_RETURN definition of exception return behavior, no FP extension |
| block:p540:000 | 540 | 0 | section_heading |  | B1 | B1 System Level Programmers’ Model |
| block:p540:001 | 540 | 1 | section_heading |  | B1.5 | B1.5 Armv7-M exception model |
| block:p540:002 | 540 | 2 | table_caption | Table B1-9 |  | Table B1-9 EXC_RETURN definition of exception return behavior, with FP extension |
| block:p541:000 | 541 | 0 | section_heading |  | B1 | B1 System Level Programmers’ Model |
| block:p541:001 | 541 | 1 | section_heading |  | B1.5 | B1.5 Armv7-M exception model |
| block:p541:002 | 541 | 2 | pseudocode_signature |  |  | // ExceptionReturn() |
| block:p542:000 | 542 | 0 | section_heading |  | B1 | B1 System Level Programmers’ Model |
| block:p542:001 | 542 | 1 | section_heading |  | B1.5 | B1.5 Armv7-M exception model |
| block:p542:002 | 542 | 2 | pseudocode_signature |  |  | integer ExceptionActiveBitCount() |
| block:p542:003 | 542 | 3 | pseudocode_signature |  |  | // DeActivate() |
| block:p542:004 | 542 | 4 | pseudocode_signature |  |  | // PopStack() |
| block:p543:000 | 543 | 0 | section_heading |  | B1 | B1 System Level Programmers’ Model |
| block:p543:001 | 543 | 1 | section_heading |  | B1.5 | B1.5 Armv7-M exception model |
| block:p543:002 | 543 | 2 | section_code_marker |  | B1.5.9 | B1.5.9 |
| block:p543:003 | 543 | 3 | section_code_marker |  | B1.5.10 | B1.5.10 |
| block:p544:000 | 544 | 0 | section_heading |  | B1 | B1 System Level Programmers’ Model |
| block:p544:001 | 544 | 1 | section_heading |  | B1.5 | B1.5 Armv7-M exception model |
| block:p545:000 | 545 | 0 | section_heading |  | B1 | B1 System Level Programmers’ Model |
| block:p545:001 | 545 | 1 | section_heading |  | B1.5 | B1.5 Armv7-M exception model |
| block:p546:000 | 546 | 0 | section_heading |  | B1 | B1 System Level Programmers’ Model |
| block:p546:001 | 546 | 1 | section_heading |  | B1.5 | B1.5 Armv7-M exception model |
| block:p546:002 | 546 | 2 | section_code_marker |  | B1.5.11 | B1.5.11 |
| block:p547:000 | 547 | 0 | section_heading |  | B1 | B1 System Level Programmers’ Model |
| block:p547:001 | 547 | 1 | section_heading |  | B1.5 | B1.5 Armv7-M exception model |
| block:p547:002 | 547 | 2 | pseudocode_signature |  |  | // LateArrival() |
| block:p548:000 | 548 | 0 | section_heading |  | B1 | B1 System Level Programmers’ Model |
| block:p548:001 | 548 | 1 | section_heading |  | B1.5 | B1.5 Armv7-M exception model |
| block:p548:002 | 548 | 2 | pseudocode_signature |  |  | // DerivedLateArrival() |
| block:p548:003 | 548 | 3 | section_code_marker |  | B1.5.12 | B1.5.12 |
| block:p549:000 | 549 | 0 | section_heading |  | B1 | B1 System Level Programmers’ Model |
| block:p549:001 | 549 | 1 | section_heading |  | B1.5 | B1.5 Armv7-M exception model |
| block:p549:002 | 549 | 2 | pseudocode_signature |  |  | // TailChain() |
| block:p550:000 | 550 | 0 | section_heading |  | B1 | B1 System Level Programmers’ Model |
| block:p550:001 | 550 | 1 | section_heading |  | B1.5 | B1.5 Armv7-M exception model |
| block:p550:002 | 550 | 2 | section_code_marker |  | B1.5.13 | B1.5.13 |
| block:p551:000 | 551 | 0 | section_heading |  | B1 | B1 System Level Programmers’ Model |
| block:p551:001 | 551 | 1 | section_heading |  | B1.5 | B1.5 Armv7-M exception model |
| block:p551:002 | 551 | 2 | section_code_marker |  | B1.5.14 | B1.5.14 |
| block:p552:000 | 552 | 0 | section_heading |  | B1 | B1 System Level Programmers’ Model |
| block:p552:001 | 552 | 1 | section_heading |  | B1.5 | B1.5 Armv7-M exception model |
| block:p553:000 | 553 | 0 | section_heading |  | B1 | B1 System Level Programmers’ Model |
| block:p553:001 | 553 | 1 | section_heading |  | B1.5 | B1.5 Armv7-M exception model |
| block:p554:000 | 554 | 0 | section_heading |  | B1 | B1 System Level Programmers’ Model |
| block:p554:001 | 554 | 1 | section_heading |  | B1.5 | B1.5 Armv7-M exception model |
| block:p555:000 | 555 | 0 | section_heading |  | B1 | B1 System Level Programmers’ Model |
| block:p555:001 | 555 | 1 | section_heading |  | B1.5 | B1.5 Armv7-M exception model |
| block:p555:002 | 555 | 2 | section_code_marker |  | B1.5.15 | B1.5.15 |
| block:p556:000 | 556 | 0 | section_heading |  | B1 | B1 System Level Programmers’ Model |
| block:p556:001 | 556 | 1 | section_heading |  | B1.5 | B1.5 Armv7-M exception model |
| block:p557:000 | 557 | 0 | section_heading |  | B1 | B1 System Level Programmers’ Model |
| block:p557:001 | 557 | 1 | section_heading |  | B1.5 | B1.5 Armv7-M exception model |
| block:p558:000 | 558 | 0 | section_heading |  | B1 | B1 System Level Programmers’ Model |
| block:p558:001 | 558 | 1 | section_heading |  | B1.5 | B1.5 Armv7-M exception model |
| block:p559:000 | 559 | 0 | section_heading |  | B1 | B1 System Level Programmers’ Model |
| block:p559:001 | 559 | 1 | section_heading |  | B1.5 | B1.5 Armv7-M exception model |
| block:p559:002 | 559 | 2 | section_code_marker |  | B1.5.16 | B1.5.16 |
| block:p559:003 | 559 | 3 | section_code_marker |  | B1.5.17 | B1.5.17 |
| block:p560:000 | 560 | 0 | section_heading |  | B1 | B1 System Level Programmers’ Model |
| block:p560:001 | 560 | 1 | section_heading |  | B1.5 | B1.5 Armv7-M exception model |
| block:p560:002 | 560 | 2 | section_code_marker |  | B1.5.18 | B1.5.18 |
| block:p561:000 | 561 | 0 | section_heading |  | B1 | B1 System Level Programmers’ Model |
| block:p561:001 | 561 | 1 | section_heading |  | B1.5 | B1.5 Armv7-M exception model |
| block:p562:000 | 562 | 0 | section_heading |  | B1 | B1 System Level Programmers’ Model |
| block:p562:001 | 562 | 1 | section_heading |  | B1.5 | B1.5 Armv7-M exception model |
| block:p562:002 | 562 | 2 | pseudocode_signature |  |  | boolean EventRegistered() |
| block:p562:003 | 562 | 3 | section_code_marker |  | B1.5.19 | B1.5.19 |
| block:p563:000 | 563 | 0 | section_heading |  | B1 | B1 System Level Programmers’ Model |
| block:p563:001 | 563 | 1 | section_heading |  | B1.5 | B1.5 Armv7-M exception model |
| block:p564:000 | 564 | 0 | section_heading |  | B1 | B1 System Level Programmers’ Model |
| block:p564:001 | 564 | 1 | section_heading |  | B1.6 | B1.6 Floating-point support |
| block:p564:002 | 564 | 2 | section_code_marker |  | B1.6 | B1.6 |
| block:p564:003 | 564 | 3 | section_code_marker |  | B1.6.1 | B1.6.1 |
| block:p564:004 | 564 | 4 | section_code_marker |  | B1.6.2 | B1.6.2 |
| block:p564:005 | 564 | 5 | table_caption | Table B1-10 |  | Table B1-10 shows the register map of the FP extension System register space. |
| block:p564:006 | 564 | 6 | table_caption | Table B1-10 |  | Table B1-10 FP common register block |
| block:p565:000 | 565 | 0 | section_heading |  | B1 | B1 System Level Programmers’ Model |
| block:p565:001 | 565 | 1 | section_heading |  | B1.6 | B1.6 Floating-point support |
| block:p565:002 | 565 | 2 | section_code_marker |  | B1.6.3 | B1.6.3 |
| block:p565:003 | 565 | 3 | pseudocode_signature |  |  | // ExecuteFPCheck() |
| block:p565:004 | 565 | 4 | pseudocode_signature |  |  | // CheckVFPEnabled() |
| block:p566:000 | 566 | 0 | section_heading |  | B1 | B1 System Level Programmers’ Model |
| block:p566:001 | 566 | 1 | section_heading |  | B1.6 | B1.6 Floating-point support |
| block:p566:002 | 566 | 2 | pseudocode_signature |  |  | // PreserveFPState() |
| block:p566:003 | 566 | 3 | pseudocode_signature |  |  | // TakePreserveFPException() |
| block:p567:000 | 567 | 0 | section_heading |  | B1 | B1 System Level Programmers’ Model |
| block:p567:001 | 567 | 1 | section_heading |  | B1.6 | B1.6 Floating-point support |
| block:p568:000 | 568 | 0 | section_heading |  | B1 | B1 System Level Programmers’ Model |
| block:p568:001 | 568 | 1 | section_heading |  | B1.6 | B1.6 Floating-point support |
| block:p570:000 | 570 | 0 | section_heading |  | B2 | B2 System Memory Model |
| block:p570:001 | 570 | 1 | section_heading |  | B2.1 | B2.1 About the system memory model |
| block:p570:002 | 570 | 2 | section_code_marker |  | B2.1 | B2.1 |
| block:p571:000 | 571 | 0 | section_heading |  | B2 | B2 System Memory Model |
| block:p571:001 | 571 | 1 | section_heading |  | B2.2 | B2.2 Caches and branch predictors |
| block:p571:002 | 571 | 2 | section_code_marker |  | B2.2 | B2.2 |
| block:p571:003 | 571 | 3 | section_code_marker |  | B2.2.1 | B2.2.1 |
| block:p572:000 | 572 | 0 | section_heading |  | B2 | B2 System Memory Model |
| block:p572:001 | 572 | 1 | section_heading |  | B2.2 | B2.2 Caches and branch predictors |
| block:p572:002 | 572 | 2 | section_code_marker |  | B2.2.2 | B2.2.2 |
| block:p572:003 | 572 | 3 | section_code_marker |  | B2.2.3 | B2.2.3 |
| block:p573:000 | 573 | 0 | section_heading |  | B2 | B2 System Memory Model |
| block:p573:001 | 573 | 1 | section_heading |  | B2.2 | B2.2 Caches and branch predictors |
| block:p574:000 | 574 | 0 | section_heading |  | B2 | B2 System Memory Model |
| block:p574:001 | 574 | 1 | section_heading |  | B2.2 | B2.2 Caches and branch predictors |
| block:p574:002 | 574 | 2 | section_code_marker |  | B2.2.4 | B2.2.4 |
| block:p574:003 | 574 | 3 | section_code_marker |  | B2.2.5 | B2.2.5 |
| block:p575:000 | 575 | 0 | section_heading |  | B2 | B2 System Memory Model |
| block:p575:001 | 575 | 1 | section_heading |  | B2.2 | B2.2 Caches and branch predictors |
| block:p576:000 | 576 | 0 | section_heading |  | B2 | B2 System Memory Model |
| block:p576:001 | 576 | 1 | section_heading |  | B2.2 | B2.2 Caches and branch predictors |
| block:p576:002 | 576 | 2 | section_code_marker |  | B2.2.6 | B2.2.6 |
| block:p577:000 | 577 | 0 | section_heading |  | B2 | B2 System Memory Model |
| block:p577:001 | 577 | 1 | section_heading |  | B2.2 | B2.2 Caches and branch predictors |
| block:p577:002 | 577 | 2 | section_code_marker |  | B2.2.7 | B2.2.7 |
| block:p578:000 | 578 | 0 | section_heading |  | B2 | B2 System Memory Model |
| block:p578:001 | 578 | 1 | section_heading |  | B2.2 | B2.2 Caches and branch predictors |
| block:p579:000 | 579 | 0 | section_heading |  | B2 | B2 System Memory Model |
| block:p579:001 | 579 | 1 | section_heading |  | B2.2 | B2.2 Caches and branch predictors |
| block:p579:002 | 579 | 2 | table_caption | Table B2-1 |  | Table B2-1 lists these operations. |
| block:p579:003 | 579 | 3 | table_caption | Table B2-1 |  | Table B2-1 Cache and branch predictor maintenance operations |
| block:p580:000 | 580 | 0 | section_heading |  | B2 | B2 System Memory Model |
| block:p580:001 | 580 | 1 | section_heading |  | B2.2 | B2.2 Caches and branch predictors |
| block:p580:002 | 580 | 2 | table_caption | Table B2-1 |  | Table B2-1 Cache and branch predictor maintenance operations (continued) |
| block:p581:000 | 581 | 0 | section_heading |  | B2 | B2 System Memory Model |
| block:p581:001 | 581 | 1 | section_heading |  | B2.2 | B2.2 Caches and branch predictors |
| block:p581:002 | 581 | 2 | section_code_marker |  | B2.2.8 | B2.2.8 |
| block:p581:003 | 581 | 3 | section_code_marker |  | B2.2.9 | B2.2.9 |
| block:p582:000 | 582 | 0 | section_heading |  | B2 | B2 System Memory Model |
| block:p582:001 | 582 | 1 | section_heading |  | B2.3 | B2.3 Pseudocode details of general memory system operations |
| block:p582:002 | 582 | 2 | section_code_marker |  | B2.3 | B2.3 |
| block:p582:003 | 582 | 3 | section_code_marker |  | B2.3.1 | B2.3.1 |
| block:p582:004 | 582 | 4 | section_code_marker |  | B2.3.2 | B2.3.2 |
| block:p583:000 | 583 | 0 | section_heading |  | B2 | B2 System Memory Model |
| block:p583:001 | 583 | 1 | section_heading |  | B2.3 | B2.3 Pseudocode details of general memory system operations |
| block:p583:002 | 583 | 2 | section_code_marker |  | B2.3.3 | B2.3.3 |
| block:p583:003 | 583 | 3 | pseudocode_signature |  |  | // FindPriv() |
| block:p583:004 | 583 | 4 | pseudocode_signature |  |  | boolean FindPriv() |
| block:p583:005 | 583 | 5 | section_code_marker |  | B2.3.4 | B2.3.4 |
| block:p583:006 | 583 | 6 | pseudocode_signature |  |  | // MemA[] |
| block:p583:007 | 583 | 7 | pseudocode_signature |  |  | // MemA_unpriv[] |
| block:p583:008 | 583 | 8 | pseudocode_signature |  |  | // MemA_with_priv[] |
| block:p584:000 | 584 | 0 | section_heading |  | B2 | B2 System Memory Model |
| block:p584:001 | 584 | 1 | section_heading |  | B2.3 | B2.3 Pseudocode details of general memory system operations |
| block:p584:002 | 584 | 2 | section_code_marker |  | B2.3.5 | B2.3.5 |
| block:p584:003 | 584 | 3 | pseudocode_signature |  |  | // MemU[] |
| block:p584:004 | 584 | 4 | pseudocode_signature |  |  | // MemU_unpriv[] |
| block:p584:005 | 584 | 5 | pseudocode_signature |  |  | // MemU_with_priv[] |
| block:p585:000 | 585 | 0 | section_heading |  | B2 | B2 System Memory Model |
| block:p585:001 | 585 | 1 | section_heading |  | B2.3 | B2.3 Pseudocode details of general memory system operations |
| block:p585:002 | 585 | 2 | section_code_marker |  | B2.3.6 | B2.3.6 |
| block:p585:003 | 585 | 3 | pseudocode_signature |  |  | // BigEndianReverse() |
| block:p586:000 | 586 | 0 | section_heading |  | B2 | B2 System Memory Model |
| block:p586:001 | 586 | 1 | section_heading |  | B2.3 | B2.3 Pseudocode details of general memory system operations |
| block:p586:002 | 586 | 2 | section_code_marker |  | B2.3.7 | B2.3.7 |
| block:p586:003 | 586 | 3 | pseudocode_signature |  |  | // SetExclusiveMonitors() |
| block:p586:004 | 586 | 4 | pseudocode_signature |  |  | // ExclusiveMonitorsPass() |
| block:p587:000 | 587 | 0 | section_heading |  | B2 | B2 System Memory Model |
| block:p587:001 | 587 | 1 | section_heading |  | B2.3 | B2.3 Pseudocode details of general memory system operations |
| block:p587:002 | 587 | 2 | section_code_marker |  | B2.3.8 | B2.3.8 |
| block:p587:003 | 587 | 3 | pseudocode_signature |  |  | // CheckPermission() |
| block:p588:000 | 588 | 0 | section_heading |  | B2 | B2 System Memory Model |
| block:p588:001 | 588 | 1 | section_heading |  | B2.3 | B2.3 Pseudocode details of general memory system operations |
| block:p588:002 | 588 | 2 | section_code_marker |  | B2.3.9 | B2.3.9 |
| block:p588:003 | 588 | 3 | pseudocode_signature |  |  | // DefaultTEXDecode() |
| block:p588:004 | 588 | 4 | section_code_marker |  | B2.3.10 | B2.3.10 |
| block:p588:005 | 588 | 5 | pseudocode_signature |  |  | // DefaultMemoryAttributes() |
| block:p589:000 | 589 | 0 | section_heading |  | B2 | B2 System Memory Model |
| block:p589:001 | 589 | 1 | section_heading |  | B2.3 | B2.3 Pseudocode details of general memory system operations |
| block:p589:002 | 589 | 2 | section_code_marker |  | B2.3.11 | B2.3.11 |
| block:p590:000 | 590 | 0 | section_heading |  | B2 | B2 System Memory Model |
| block:p590:001 | 590 | 1 | section_heading |  | B2.3 | B2.3 Pseudocode details of general memory system operations |
| block:p592:000 | 592 | 0 | section_heading |  | B3 | B3 System Address Map |
| block:p592:001 | 592 | 1 | section_heading |  | B3.1 | B3.1 The system address map |
| block:p592:002 | 592 | 2 | section_code_marker |  | B3.1 | B3.1 |
| block:p592:003 | 592 | 3 | table_caption | Table B3-1 |  | Table B3-1 shows the Armv7-M default address map, and the attributes of the memory regions in that map. In this |
| block:p592:004 | 592 | 4 | table_caption | Table B3-1 |  | Table B3-1 Armv7-M address map |
| block:p593:000 | 593 | 0 | section_heading |  | B3 | B3 System Address Map |
| block:p593:001 | 593 | 1 | section_heading |  | B3.1 | B3.1 The system address map |
| block:p593:002 | 593 | 2 | table_caption | Table B3-1 |  | Table B3-1 Armv7-M address map (continued) |
| block:p593:003 | 593 | 3 | table_caption | Table B3-2 |  | Table B3-2 shows the subdivision of this region. |
| block:p593:004 | 593 | 4 | table_caption | Table B3-2 |  | Table B3-2 Subdivision of the System region of the Armv7-M address map |
| block:p594:000 | 594 | 0 | section_heading |  | B3 | B3 System Address Map |
| block:p594:001 | 594 | 1 | section_heading |  | B3.1 | B3.1 The system address map |
| block:p594:002 | 594 | 2 | section_code_marker |  | B3.1.1 | B3.1.1 |
| block:p595:000 | 595 | 0 | section_heading |  | B3 | B3 System Address Map |
| block:p595:001 | 595 | 1 | section_heading |  | B3.2 | B3.2 System Control Space (SCS) |
| block:p595:002 | 595 | 2 | section_code_marker |  | B3.2 | B3.2 |
| block:p595:003 | 595 | 3 | table_caption | Table B3-3 |  | Table B3-3 defines the memory mapping of the SCS register groups. |
| block:p595:004 | 595 | 4 | table_caption | Table B3-3 |  | Table B3-3 SCS address space regions |
| block:p595:005 | 595 | 5 | section_code_marker |  | B3.2.1 | B3.2.1 |
| block:p596:000 | 596 | 0 | section_heading |  | B3 | B3 System Address Map |
| block:p596:001 | 596 | 1 | section_heading |  | B3.2 | B3.2 System Control Space (SCS) |
| block:p596:002 | 596 | 2 | table_caption | Table B3-4 |  | Table B3-4 lists the SCB registers. |
| block:p596:003 | 596 | 3 | section_code_marker |  | B3.2.2 | B3.2.2 |
| block:p596:004 | 596 | 4 | table_caption | Table B3-5 |  | Table B3-5 on page B3-597, for additional SCB registers when the processor implements the FP extension. |
| block:p596:005 | 596 | 5 | table_caption | Table B3-6 |  | Table B3-6 on page B3-597, for registers not in the SCB. |
| block:p596:006 | 596 | 6 | table_caption | Table B3-4 |  | Table B3-4 Summary of SCB registers |
| block:p597:000 | 597 | 0 | section_heading |  | B3 | B3 System Address Map |
| block:p597:001 | 597 | 1 | section_heading |  | B3.2 | B3.2 System Control Space (SCS) |
| block:p597:002 | 597 | 2 | table_caption | Table B3-4 |  | Table B3-4 Summary of SCB registers (continued) |
| block:p597:003 | 597 | 3 | table_caption | Table B3-5 |  | Table B3-5 Summary of additional SCB registers for the FP extension |
| block:p597:004 | 597 | 4 | table_caption | Table B3-6 |  | Table B3-6 Summary of system control and ID registers not in the SCB |
| block:p598:000 | 598 | 0 | section_heading |  | B3 | B3 System Address Map |
| block:p598:001 | 598 | 1 | section_heading |  | B3.2 | B3.2 System Control Space (SCS) |
| block:p598:002 | 598 | 2 | table_caption | Table B3-6 |  | Table B3-6 Summary of system control and ID registers not in the SCB (continued) |
| block:p598:003 | 598 | 3 | table_caption | Table B3-5 |  | Table B3-5 on page B3-597 |
| block:p598:004 | 598 | 4 | section_code_marker |  | B3.2.3 | B3.2.3 |
| block:p598:005 | 598 | 5 | chapter_or_part_heading |  |  | Chapter B4 The CPUID Scheme. |
| block:p599:000 | 599 | 0 | section_heading |  | B3 | B3 System Address Map |
| block:p599:001 | 599 | 1 | section_heading |  | B3.2 | B3.2 System Control Space (SCS) |
| block:p599:002 | 599 | 2 | section_code_marker |  | B3.2.4 | B3.2.4 |
| block:p600:000 | 600 | 0 | section_heading |  | B3 | B3 System Address Map |
| block:p600:001 | 600 | 1 | section_heading |  | B3.2 | B3.2 System Control Space (SCS) |
| block:p601:000 | 601 | 0 | section_heading |  | B3 | B3 System Address Map |
| block:p601:001 | 601 | 1 | section_heading |  | B3.2 | B3.2 System Control Space (SCS) |
| block:p601:002 | 601 | 2 | section_code_marker |  | B3.2.5 | B3.2.5 |
| block:p601:003 | 601 | 3 | section_code_marker |  | B3.2.6 | B3.2.6 |
| block:p602:000 | 602 | 0 | section_heading |  | B3 | B3 System Address Map |
| block:p602:001 | 602 | 1 | section_heading |  | B3.2 | B3.2 System Control Space (SCS) |
| block:p603:000 | 603 | 0 | section_heading |  | B3 | B3 System Address Map |
| block:p603:001 | 603 | 1 | section_heading |  | B3.2 | B3.2 System Control Space (SCS) |
| block:p603:002 | 603 | 2 | section_code_marker |  | B3.2.7 | B3.2.7 |
| block:p604:000 | 604 | 0 | section_heading |  | B3 | B3 System Address Map |
| block:p604:001 | 604 | 1 | section_heading |  | B3.2 | B3.2 System Control Space (SCS) |
| block:p604:002 | 604 | 2 | section_code_marker |  | B3.2.8 | B3.2.8 |
| block:p605:000 | 605 | 0 | section_heading |  | B3 | B3 System Address Map |
| block:p605:001 | 605 | 1 | section_heading |  | B3.2 | B3.2 System Control Space (SCS) |
| block:p605:002 | 605 | 2 | section_code_marker |  | B3.2.9 | B3.2.9 |
| block:p606:000 | 606 | 0 | section_heading |  | B3 | B3 System Address Map |
| block:p606:001 | 606 | 1 | section_heading |  | B3.2 | B3.2 System Control Space (SCS) |
| block:p606:002 | 606 | 2 | section_code_marker |  | B3.2.10 | B3.2.10 |
| block:p606:003 | 606 | 3 | section_code_marker |  | B3.2.11 | B3.2.11 |
| block:p607:000 | 607 | 0 | section_heading |  | B3 | B3 System Address Map |
| block:p607:001 | 607 | 1 | section_heading |  | B3.2 | B3.2 System Control Space (SCS) |
| block:p607:002 | 607 | 2 | section_code_marker |  | B3.2.12 | B3.2.12 |
| block:p607:003 | 607 | 3 | section_code_marker |  | B3.2.13 | B3.2.13 |
| block:p608:000 | 608 | 0 | section_heading |  | B3 | B3 System Address Map |
| block:p608:001 | 608 | 1 | section_heading |  | B3.2 | B3.2 System Control Space (SCS) |
| block:p609:000 | 609 | 0 | section_heading |  | B3 | B3 System Address Map |
| block:p609:001 | 609 | 1 | section_heading |  | B3.2 | B3.2 System Control Space (SCS) |
| block:p609:002 | 609 | 2 | section_code_marker |  | B3.2.14 | B3.2.14 |
| block:p609:003 | 609 | 3 | section_code_marker |  | B3.2.15 | B3.2.15 |
| block:p610:000 | 610 | 0 | section_heading |  | B3 | B3 System Address Map |
| block:p610:001 | 610 | 1 | section_heading |  | B3.2 | B3.2 System Control Space (SCS) |
| block:p611:000 | 611 | 0 | section_heading |  | B3 | B3 System Address Map |
| block:p611:001 | 611 | 1 | section_heading |  | B3.2 | B3.2 System Control Space (SCS) |
| block:p612:000 | 612 | 0 | section_heading |  | B3 | B3 System Address Map |
| block:p612:001 | 612 | 1 | section_heading |  | B3.2 | B3.2 System Control Space (SCS) |
| block:p612:002 | 612 | 2 | section_code_marker |  | B3.2.16 | B3.2.16 |
| block:p613:000 | 613 | 0 | section_heading |  | B3 | B3 System Address Map |
| block:p613:001 | 613 | 1 | section_heading |  | B3.2 | B3.2 System Control Space (SCS) |
| block:p613:002 | 613 | 2 | section_code_marker |  | B3.2.17 | B3.2.17 |
| block:p614:000 | 614 | 0 | section_heading |  | B3 | B3 System Address Map |
| block:p614:001 | 614 | 1 | section_heading |  | B3.2 | B3.2 System Control Space (SCS) |
| block:p614:002 | 614 | 2 | section_code_marker |  | B3.2.18 | B3.2.18 |
| block:p614:003 | 614 | 3 | section_code_marker |  | B3.2.19 | B3.2.19 |
| block:p614:004 | 614 | 4 | section_code_marker |  | B3.2.20 | B3.2.20 |
| block:p615:000 | 615 | 0 | section_heading |  | B3 | B3 System Address Map |
| block:p615:001 | 615 | 1 | section_heading |  | B3.2 | B3.2 System Control Space (SCS) |
| block:p615:002 | 615 | 2 | section_code_marker |  | B3.2.21 | B3.2.21 |
| block:p616:000 | 616 | 0 | section_heading |  | B3 | B3 System Address Map |
| block:p616:001 | 616 | 1 | section_heading |  | B3.2 | B3.2 System Control Space (SCS) |
| block:p617:000 | 617 | 0 | section_heading |  | B3 | B3 System Address Map |
| block:p617:001 | 617 | 1 | section_heading |  | B3.2 | B3.2 System Control Space (SCS) |
| block:p617:002 | 617 | 2 | section_code_marker |  | B3.2.22 | B3.2.22 |
| block:p617:003 | 617 | 3 | section_code_marker |  | B3.2.23 | B3.2.23 |
| block:p618:000 | 618 | 0 | section_heading |  | B3 | B3 System Address Map |
| block:p618:001 | 618 | 1 | section_heading |  | B3.2 | B3.2 System Control Space (SCS) |
| block:p618:002 | 618 | 2 | section_code_marker |  | B3.2.24 | B3.2.24 |
| block:p618:003 | 618 | 3 | section_code_marker |  | B3.2.25 | B3.2.25 |
| block:p619:000 | 619 | 0 | section_heading |  | B3 | B3 System Address Map |
| block:p619:001 | 619 | 1 | section_heading |  | B3.2 | B3.2 System Control Space (SCS) |
| block:p619:002 | 619 | 2 | section_code_marker |  | B3.2.26 | B3.2.26 |
| block:p620:000 | 620 | 0 | section_heading |  | B3 | B3 System Address Map |
| block:p620:001 | 620 | 1 | section_heading |  | B3.3 | B3.3 The system timer, SysTick |
| block:p620:002 | 620 | 2 | section_code_marker |  | B3.3 | B3.3 |
| block:p620:003 | 620 | 3 | section_code_marker |  | B3.3.1 | B3.3.1 |
| block:p621:000 | 621 | 0 | section_heading |  | B3 | B3 System Address Map |
| block:p621:001 | 621 | 1 | section_heading |  | B3.3 | B3.3 The system timer, SysTick |
| block:p621:002 | 621 | 2 | section_code_marker |  | B3.3.2 | B3.3.2 |
| block:p621:003 | 621 | 3 | table_caption | Table B3-7 |  | Table B3-7 summarizes the register support provided within the SCS address map. All listed registers are 32-bits |
| block:p621:004 | 621 | 4 | table_caption | Table B3-7 |  | Table B3-7 SysTick register summary |
| block:p621:005 | 621 | 5 | section_code_marker |  | B3.3.3 | B3.3.3 |
| block:p622:000 | 622 | 0 | section_heading |  | B3 | B3 System Address Map |
| block:p622:001 | 622 | 1 | section_heading |  | B3.3 | B3.3 The system timer, SysTick |
| block:p622:002 | 622 | 2 | section_code_marker |  | B3.3.4 | B3.3.4 |
| block:p622:003 | 622 | 3 | section_code_marker |  | B3.3.5 | B3.3.5 |
| block:p623:000 | 623 | 0 | section_heading |  | B3 | B3 System Address Map |
| block:p623:001 | 623 | 1 | section_heading |  | B3.3 | B3.3 The system timer, SysTick |
| block:p623:002 | 623 | 2 | section_code_marker |  | B3.3.6 | B3.3.6 |
| block:p624:000 | 624 | 0 | section_heading |  | B3 | B3 System Address Map |
| block:p624:001 | 624 | 1 | section_heading |  | B3.4 | B3.4 Nested Vectored Interrupt Controller, NVIC |
| block:p624:002 | 624 | 2 | section_code_marker |  | B3.4 | B3.4 |
| block:p624:003 | 624 | 3 | section_code_marker |  | B3.4.1 | B3.4.1 |
| block:p625:000 | 625 | 0 | section_heading |  | B3 | B3 System Address Map |
| block:p625:001 | 625 | 1 | section_heading |  | B3.4 | B3.4 Nested Vectored Interrupt Controller, NVIC |
| block:p625:002 | 625 | 2 | pseudocode_signature |  |  | boolean WriteToRegField(register RegName, integer FieldNumber) |
| block:p625:003 | 625 | 3 | section_code_marker |  | B3.4.2 | B3.4.2 |
| block:p626:000 | 626 | 0 | section_heading |  | B3 | B3 System Address Map |
| block:p626:001 | 626 | 1 | section_heading |  | B3.4 | B3.4 Nested Vectored Interrupt Controller, NVIC |
| block:p626:002 | 626 | 2 | section_code_marker |  | B3.4.3 | B3.4.3 |
| block:p626:003 | 626 | 3 | table_caption | Table B3-8 |  | Table B3-8 NVIC register summary |
| block:p627:000 | 627 | 0 | section_heading |  | B3 | B3 System Address Map |
| block:p627:001 | 627 | 1 | section_heading |  | B3.4 | B3.4 Nested Vectored Interrupt Controller, NVIC |
| block:p627:002 | 627 | 2 | table_caption | Table B3-9 |  | Table B3-9 Implemented NVIC registers, except NVIC_IPRs |
| block:p627:003 | 627 | 3 | table_caption | Table B3-10 |  | Table B3-10 Implemented NVIC_IPRs |
| block:p628:000 | 628 | 0 | section_heading |  | B3 | B3 System Address Map |
| block:p628:001 | 628 | 1 | section_heading |  | B3.4 | B3.4 Nested Vectored Interrupt Controller, NVIC |
| block:p628:002 | 628 | 2 | table_caption | Table B3-10 |  | Table B3-10 Implemented NVIC_IPRs (continued) |
| block:p628:003 | 628 | 3 | section_code_marker |  | B3.4.4 | B3.4.4 |
| block:p628:004 | 628 | 4 | section_code_marker |  | B3.4.5 | B3.4.5 |
| block:p629:000 | 629 | 0 | section_heading |  | B3 | B3 System Address Map |
| block:p629:001 | 629 | 1 | section_heading |  | B3.4 | B3.4 Nested Vectored Interrupt Controller, NVIC |
| block:p629:002 | 629 | 2 | section_code_marker |  | B3.4.6 | B3.4.6 |
| block:p629:003 | 629 | 3 | section_code_marker |  | B3.4.7 | B3.4.7 |
| block:p630:000 | 630 | 0 | section_heading |  | B3 | B3 System Address Map |
| block:p630:001 | 630 | 1 | section_heading |  | B3.4 | B3.4 Nested Vectored Interrupt Controller, NVIC |
| block:p630:002 | 630 | 2 | section_code_marker |  | B3.4.8 | B3.4.8 |
| block:p630:003 | 630 | 3 | section_code_marker |  | B3.4.9 | B3.4.9 |
| block:p631:000 | 631 | 0 | section_heading |  | B3 | B3 System Address Map |
| block:p631:001 | 631 | 1 | section_heading |  | B3.4 | B3.4 Nested Vectored Interrupt Controller, NVIC |
| block:p632:000 | 632 | 0 | section_heading |  | B3 | B3 System Address Map |
| block:p632:001 | 632 | 1 | section_heading |  | B3.5 | B3.5 Protected Memory System Architecture, PMSAv7 |
| block:p632:002 | 632 | 2 | section_code_marker |  | B3.5 | B3.5 |
| block:p632:003 | 632 | 3 | section_code_marker |  | B3.5.1 | B3.5.1 |
| block:p632:004 | 632 | 4 | table_caption | Table B3-1 |  | Table B3-1 on page B3-592. When the MPU is enabled, the enabled regions define the system address map |
| block:p632:005 | 632 | 5 | section_code_marker |  | B3.5.2 | B3.5.2 |
| block:p633:000 | 633 | 0 | section_heading |  | B3 | B3 System Address Map |
| block:p633:001 | 633 | 1 | section_heading |  | B3.5 | B3.5 Protected Memory System Architecture, PMSAv7 |
| block:p633:002 | 633 | 2 | section_code_marker |  | B3.5.3 | B3.5.3 |
| block:p633:003 | 633 | 3 | pseudocode_signature |  |  | // ValidateAddress() |
| block:p634:000 | 634 | 0 | section_heading |  | B3 | B3 System Address Map |
| block:p634:001 | 634 | 1 | section_heading |  | B3.5 | B3.5 Protected Memory System Architecture, PMSAv7 |
| block:p634:002 | 634 | 2 | pseudocode_signature |  |  | // DefaultPermissions() |
| block:p635:000 | 635 | 0 | section_heading |  | B3 | B3 System Address Map |
| block:p635:001 | 635 | 1 | section_heading |  | B3.5 | B3.5 Protected Memory System Architecture, PMSAv7 |
| block:p635:002 | 635 | 2 | section_code_marker |  | B3.5.4 | B3.5.4 |
| block:p635:003 | 635 | 3 | table_caption | Table B3-11 |  | Table B3-11 summarizes the register support for a Memory Protection Unit (MPU) in the System Control Space. In |
| block:p635:004 | 635 | 4 | table_caption | Table B3-11 |  | Table B3-11 MPU register summary |
| block:p636:000 | 636 | 0 | section_heading |  | B3 | B3 System Address Map |
| block:p636:001 | 636 | 1 | section_heading |  | B3.5 | B3.5 Protected Memory System Architecture, PMSAv7 |
| block:p636:002 | 636 | 2 | table_caption | Table B3-11 |  | Table B3-11 MPU register summary (continued) |
| block:p636:003 | 636 | 3 | section_code_marker |  | B3.5.5 | B3.5.5 |
| block:p637:000 | 637 | 0 | section_heading |  | B3 | B3 System Address Map |
| block:p637:001 | 637 | 1 | section_heading |  | B3.5 | B3.5 Protected Memory System Architecture, PMSAv7 |
| block:p637:002 | 637 | 2 | section_code_marker |  | B3.5.6 | B3.5.6 |
| block:p638:000 | 638 | 0 | section_heading |  | B3 | B3 System Address Map |
| block:p638:001 | 638 | 1 | section_heading |  | B3.5 | B3.5 Protected Memory System Architecture, PMSAv7 |
| block:p638:002 | 638 | 2 | table_caption | Table B3-12 |  | Table B3-12 shows how the MPU_CTRL.HFNMIENA and MPU_CTRL.ENABLE bits affect the handling of these |
| block:p638:003 | 638 | 3 | table_caption | Table B3-12 |  | Table B3-12 Effect of MPU_CTRL settings on unprivileged instructions |
| block:p638:004 | 638 | 4 | table_caption | Table B3-12 |  | Table B3-12 shows whether the MPU configuration or the default memory map determines the attributes for the |
| block:p638:005 | 638 | 5 | section_code_marker |  | B3.5.7 | B3.5.7 |
| block:p639:000 | 639 | 0 | section_heading |  | B3 | B3 System Address Map |
| block:p639:001 | 639 | 1 | section_heading |  | B3.5 | B3.5 Protected Memory System Architecture, PMSAv7 |
| block:p639:002 | 639 | 2 | section_code_marker |  | B3.5.8 | B3.5.8 |
| block:p640:000 | 640 | 0 | section_heading |  | B3 | B3 System Address Map |
| block:p640:001 | 640 | 1 | section_heading |  | B3.5 | B3.5 Protected Memory System Architecture, PMSAv7 |
| block:p640:002 | 640 | 2 | section_code_marker |  | B3.5.9 | B3.5.9 |
| block:p641:000 | 641 | 0 | section_heading |  | B3 | B3 System Address Map |
| block:p641:001 | 641 | 1 | section_heading |  | B3.5 | B3.5 Protected Memory System Architecture, PMSAv7 |
| block:p641:002 | 641 | 2 | table_caption | Table B3-13 |  | Table B3-13 TEX, C, B, and S Encoding |
| block:p641:003 | 641 | 3 | table_caption | Table B3-14 |  | Table B3-14 on page B3-642 for the Cacheability policy |
| block:p642:000 | 642 | 0 | section_heading |  | B3 | B3 System Address Map |
| block:p642:001 | 642 | 1 | section_heading |  | B3.5 | B3.5 Protected Memory System Architecture, PMSAv7 |
| block:p642:002 | 642 | 2 | table_caption | Table B3-14 |  | Table B3-14 Cache policy encoding |
| block:p642:003 | 642 | 3 | table_caption | Table B3-15 |  | Table B3-15 Access permissions field encoding |
| block:p642:004 | 642 | 4 | table_caption | Table B3-16 |  | Table B3-16 shows the encoding of the XN bit. |
| block:p642:005 | 642 | 5 | table_caption | Table B3-16 |  | Table B3-16 Execute Never encoding |
| block:p642:006 | 642 | 6 | section_code_marker |  | B3.5.10 | B3.5.10 |
| block:p644:000 | 644 | 0 | section_heading |  | B4 | B4 The CPUID Scheme |
| block:p644:001 | 644 | 1 | section_heading |  | B4.1 | B4.1 About the CPUID scheme |
| block:p644:002 | 644 | 2 | section_code_marker |  | B4.1 | B4.1 |
| block:p644:003 | 644 | 3 | section_code_marker |  | B4.1.1 | B4.1.1 |
| block:p644:004 | 644 | 4 | section_code_marker |  | B4.1.2 | B4.1.2 |
| block:p644:005 | 644 | 5 | table_caption | Table B4-1 |  | Table B4-1 shows the CPUID registers. These registers are in the System Control Space. |
| block:p644:006 | 644 | 6 | table_caption | Table B4-1 |  | Table B4-1 Processor Feature ID register support in the SCS |
| block:p645:000 | 645 | 0 | section_heading |  | B4 | B4 The CPUID Scheme |
| block:p645:001 | 645 | 1 | section_heading |  | B4.1 | B4.1 About the CPUID scheme |
| block:p645:002 | 645 | 2 | table_caption | Table B4-1 |  | Table B4-1 Processor Feature ID register support in the SCS (continued) |
| block:p646:000 | 646 | 0 | section_heading |  | B4 | B4 The CPUID Scheme |
| block:p646:001 | 646 | 1 | section_heading |  | B4.2 | B4.2 Processor Feature ID Registers |
| block:p646:002 | 646 | 2 | section_code_marker |  | B4.2 | B4.2 |
| block:p646:003 | 646 | 3 | section_code_marker |  | B4.2.1 | B4.2.1 |
| block:p646:004 | 646 | 4 | section_code_marker |  | B4.2.2 | B4.2.2 |
| block:p647:000 | 647 | 0 | section_heading |  | B4 | B4 The CPUID Scheme |
| block:p647:001 | 647 | 1 | section_heading |  | B4.2 | B4.2 Processor Feature ID Registers |
| block:p648:000 | 648 | 0 | section_heading |  | B4 | B4 The CPUID Scheme |
| block:p648:001 | 648 | 1 | section_heading |  | B4.3 | B4.3 Debug Feature ID register |
| block:p648:002 | 648 | 2 | section_code_marker |  | B4.3 | B4.3 |
| block:p648:003 | 648 | 3 | section_code_marker |  | B4.3.1 | B4.3.1 |
| block:p649:000 | 649 | 0 | section_heading |  | B4 | B4 The CPUID Scheme |
| block:p649:001 | 649 | 1 | section_heading |  | B4.4 | B4.4 Auxiliary Feature ID register |
| block:p649:002 | 649 | 2 | section_code_marker |  | B4.4 | B4.4 |
| block:p649:003 | 649 | 3 | section_code_marker |  | B4.4.1 | B4.4.1 |
| block:p650:000 | 650 | 0 | section_heading |  | B4 | B4 The CPUID Scheme |
| block:p650:001 | 650 | 1 | section_heading |  | B4.5 | B4.5 Memory Model Feature Registers |
| block:p650:002 | 650 | 2 | section_code_marker |  | B4.5 | B4.5 |
| block:p650:003 | 650 | 3 | section_code_marker |  | B4.5.1 | B4.5.1 |
| block:p651:000 | 651 | 0 | section_heading |  | B4 | B4 The CPUID Scheme |
| block:p651:001 | 651 | 1 | section_heading |  | B4.5 | B4.5 Memory Model Feature Registers |
| block:p651:002 | 651 | 2 | section_code_marker |  | B4.5.2 | B4.5.2 |
| block:p651:003 | 651 | 3 | section_code_marker |  | B4.5.3 | B4.5.3 |
| block:p652:000 | 652 | 0 | section_heading |  | B4 | B4 The CPUID Scheme |
| block:p652:001 | 652 | 1 | section_heading |  | B4.5 | B4.5 Memory Model Feature Registers |
| block:p652:002 | 652 | 2 | section_code_marker |  | B4.5.4 | B4.5.4 |
| block:p653:000 | 653 | 0 | section_heading |  | B4 | B4 The CPUID Scheme |
| block:p653:001 | 653 | 1 | section_heading |  | B4.6 | B4.6 Instruction Set Attribute Registers |
| block:p653:002 | 653 | 2 | section_code_marker |  | B4.6 | B4.6 |
| block:p653:003 | 653 | 3 | section_code_marker |  | B4.6.1 | B4.6.1 |
| block:p654:000 | 654 | 0 | section_heading |  | B4 | B4 The CPUID Scheme |
| block:p654:001 | 654 | 1 | section_heading |  | B4.6 | B4.6 Instruction Set Attribute Registers |
| block:p654:002 | 654 | 2 | section_code_marker |  | B4.6.2 | B4.6.2 |
| block:p655:000 | 655 | 0 | section_heading |  | B4 | B4 The CPUID Scheme |
| block:p655:001 | 655 | 1 | section_heading |  | B4.6 | B4.6 Instruction Set Attribute Registers |
| block:p655:002 | 655 | 2 | section_code_marker |  | B4.6.3 | B4.6.3 |
| block:p656:000 | 656 | 0 | section_heading |  | B4 | B4 The CPUID Scheme |
| block:p656:001 | 656 | 1 | section_heading |  | B4.6 | B4.6 Instruction Set Attribute Registers |
| block:p657:000 | 657 | 0 | section_heading |  | B4 | B4 The CPUID Scheme |
| block:p657:001 | 657 | 1 | section_heading |  | B4.6 | B4.6 Instruction Set Attribute Registers |
| block:p657:002 | 657 | 2 | section_code_marker |  | B4.6.4 | B4.6.4 |
| block:p658:000 | 658 | 0 | section_heading |  | B4 | B4 The CPUID Scheme |
| block:p658:001 | 658 | 1 | section_heading |  | B4.6 | B4.6 Instruction Set Attribute Registers |
| block:p658:002 | 658 | 2 | section_code_marker |  | B4.6.5 | B4.6.5 |
| block:p659:000 | 659 | 0 | section_heading |  | B4 | B4 The CPUID Scheme |
| block:p659:001 | 659 | 1 | section_heading |  | B4.6 | B4.6 Instruction Set Attribute Registers |
| block:p659:002 | 659 | 2 | section_code_marker |  | B4.6.6 | B4.6.6 |
| block:p660:000 | 660 | 0 | section_heading |  | B4 | B4 The CPUID Scheme |
| block:p660:001 | 660 | 1 | section_heading |  | B4.6 | B4.6 Instruction Set Attribute Registers |
| block:p661:000 | 661 | 0 | section_heading |  | B4 | B4 The CPUID Scheme |
| block:p661:001 | 661 | 1 | section_heading |  | B4.6 | B4.6 Instruction Set Attribute Registers |
| block:p661:002 | 661 | 2 | table_caption | Table B4-2 |  | Table B4-2 Supported synchronization primitives |
| block:p662:000 | 662 | 0 | section_heading |  | B4 | B4 The CPUID Scheme |
| block:p662:001 | 662 | 1 | section_heading |  | B4.7 | B4.7 Floating-point feature identification registers |
| block:p662:002 | 662 | 2 | section_code_marker |  | B4.7 | B4.7 |
| block:p662:003 | 662 | 3 | section_code_marker |  | B4.7.1 | B4.7.1 |
| block:p662:004 | 662 | 4 | section_code_marker |  | B4.7.2 | B4.7.2 |
| block:p663:000 | 663 | 0 | section_heading |  | B4 | B4 The CPUID Scheme |
| block:p663:001 | 663 | 1 | section_heading |  | B4.7 | B4.7 Floating-point feature identification registers |
| block:p663:002 | 663 | 2 | section_code_marker |  | B4.7.3 | B4.7.3 |
| block:p664:000 | 664 | 0 | section_heading |  | B4 | B4 The CPUID Scheme |
| block:p664:001 | 664 | 1 | section_heading |  | B4.7 | B4.7 Floating-point feature identification registers |
| block:p664:002 | 664 | 2 | section_code_marker |  | B4.7.4 | B4.7.4 |
| block:p665:000 | 665 | 0 | section_heading |  | B4 | B4 The CPUID Scheme |
| block:p665:001 | 665 | 1 | section_heading |  | B4.8 | B4.8 Cache Control Identification Registers |
| block:p665:002 | 665 | 2 | section_code_marker |  | B4.8 | B4.8 |
| block:p665:003 | 665 | 3 | section_code_marker |  | B4.8.1 | B4.8.1 |
| block:p665:004 | 665 | 4 | table_caption | Table B4-3 |  | Table B4-3 CtypeX bit assignment values |
| block:p666:000 | 666 | 0 | section_heading |  | B4 | B4 The CPUID Scheme |
| block:p666:001 | 666 | 1 | section_heading |  | B4.8 | B4.8 Cache Control Identification Registers |
| block:p666:002 | 666 | 2 | section_code_marker |  | B4.8.2 | B4.8.2 |
| block:p666:003 | 666 | 3 | table_caption | Table B4-4 |  | Table B4-4 WT, WB, RA and WA bit values |
| block:p667:000 | 667 | 0 | section_heading |  | B4 | B4 The CPUID Scheme |
| block:p667:001 | 667 | 1 | section_heading |  | B4.8 | B4.8 Cache Control Identification Registers |
| block:p667:002 | 667 | 2 | section_code_marker |  | B4.8.3 | B4.8.3 |
| block:p667:003 | 667 | 3 | section_code_marker |  | B4.8.4 | B4.8.4 |
| block:p668:000 | 668 | 0 | section_heading |  | B4 | B4 The CPUID Scheme |
| block:p668:001 | 668 | 1 | section_heading |  | B4.8 | B4.8 Cache Control Identification Registers |
| block:p670:000 | 670 | 0 | section_heading |  | B5 | B5 System Instruction Details |
| block:p670:001 | 670 | 1 | section_heading |  | B5.1 | B5.1 About the Armv7-M system instructions |
| block:p670:002 | 670 | 2 | section_code_marker |  | B5.1 | B5.1 |
| block:p670:003 | 670 | 3 | section_code_marker |  | B5.1.1 | B5.1.1 |
| block:p670:004 | 670 | 4 | table_caption | Table B5-1 |  | Table B5-1 Special register field encoding |
| block:p671:000 | 671 | 0 | section_heading |  | B5 | B5 System Instruction Details |
| block:p671:001 | 671 | 1 | section_heading |  | B5.1 | B5.1 About the Armv7-M system instructions |
| block:p671:002 | 671 | 2 | table_caption | Table B5-2 |  | Table B5-2 shows the possible _<bits> values, and their encodings. |
| block:p671:003 | 671 | 3 | table_caption | Table B5-2 |  | Table B5-2 <bits> encoding on MSR APSR writes |
| block:p672:000 | 672 | 0 | section_heading |  | B5 | B5 System Instruction Details |
| block:p672:001 | 672 | 1 | section_heading |  | B5.2 | B5.2 Armv7-M system instruction descriptions |
| block:p672:002 | 672 | 2 | section_code_marker |  | B5.2 | B5.2 |
| block:p673:000 | 673 | 0 | section_heading |  | B5 | B5 System Instruction Details |
| block:p673:001 | 673 | 1 | section_heading |  | B5.2 | B5.2 Armv7-M system instruction descriptions |
| block:p673:002 | 673 | 2 | section_code_marker |  | B5.2.1 | B5.2.1 |
| block:p674:000 | 674 | 0 | section_heading |  | B5 | B5 System Instruction Details |
| block:p674:001 | 674 | 1 | section_heading |  | B5.2 | B5.2 Armv7-M system instruction descriptions |
| block:p675:000 | 675 | 0 | section_heading |  | B5 | B5 System Instruction Details |
| block:p675:001 | 675 | 1 | section_heading |  | B5.2 | B5.2 Armv7-M system instruction descriptions |
| block:p675:002 | 675 | 2 | section_code_marker |  | B5.2.2 | B5.2.2 |
| block:p676:000 | 676 | 0 | section_heading |  | B5 | B5 System Instruction Details |
| block:p676:001 | 676 | 1 | section_heading |  | B5.2 | B5.2 Armv7-M system instruction descriptions |
| block:p677:000 | 677 | 0 | section_heading |  | B5 | B5 System Instruction Details |
| block:p677:001 | 677 | 1 | section_heading |  | B5.2 | B5.2 Armv7-M system instruction descriptions |
| block:p677:002 | 677 | 2 | section_code_marker |  | B5.2.3 | B5.2.3 |
| block:p678:000 | 678 | 0 | section_heading |  | B5 | B5 System Instruction Details |
| block:p678:001 | 678 | 1 | section_heading |  | B5.2 | B5.2 Armv7-M system instruction descriptions |
| block:p682:000 | 682 | 0 | section_heading |  | C1 | C1 Armv7-M Debug |
| block:p682:001 | 682 | 1 | section_heading |  | C1.1 | C1.1 Introduction to Armv7-M debug |
| block:p682:002 | 682 | 2 | section_code_marker |  | C1.1 | C1.1 |
| block:p683:000 | 683 | 0 | section_heading |  | C1 | C1 Armv7-M Debug |
| block:p683:001 | 683 | 1 | section_heading |  | C1.1 | C1.1 Introduction to Armv7-M debug |
| block:p683:002 | 683 | 2 | table_caption | Table C1-1 |  | Table C1-1 shows the addresses of the debug resources. |
| block:p683:003 | 683 | 3 | table_caption | Table C1-1 |  | Table C1-1 PPB debug related regions |
| block:p683:004 | 683 | 4 | chapter_or_part_heading |  |  | Appendix D4 Debug ITM and DWT Packet Protocol describes the protocol used for ITM and DWT output, and the |
| block:p683:005 | 683 | 5 | section_code_marker |  | C1.1.1 | C1.1.1 |
| block:p683:006 | 683 | 6 | table_caption | Table C1-2 |  | Table C1-2 on page C1-684 shows the bits that provide this information. For descriptions of the register referred to |
| block:p684:000 | 684 | 0 | section_heading |  | C1 | C1 Armv7-M Debug |
| block:p684:001 | 684 | 1 | section_heading |  | C1.1 | C1.1 Introduction to Armv7-M debug |
| block:p684:002 | 684 | 2 | table_caption | Table C1-2 |  | Table C1-2 Determining the debug support in an Armv7-M implementation |
| block:p685:000 | 685 | 0 | section_heading |  | C1 | C1 Armv7-M Debug |
| block:p685:001 | 685 | 1 | section_heading |  | C1.1 | C1.1 Introduction to Armv7-M debug |
| block:p686:000 | 686 | 0 | section_heading |  | C1 | C1 Armv7-M Debug |
| block:p686:001 | 686 | 1 | section_heading |  | C1.2 | C1.2 The Debug Access Port |
| block:p686:002 | 686 | 2 | section_code_marker |  | C1.2 | C1.2 |
| block:p686:003 | 686 | 3 | section_code_marker |  | C1.2.1 | C1.2.1 |
| block:p686:004 | 686 | 4 | section_code_marker |  | C1.2.2 | C1.2.2 |
| block:p686:005 | 686 | 5 | table_caption | Table C1-3 |  | Table C1-3 shows the format of the ROM table. |
| block:p686:006 | 686 | 6 | table_caption | Table C1-3 |  | Table C1-3 Armv7-M DAP accessible ROM table |
| block:p687:000 | 687 | 0 | section_heading |  | C1 | C1 Armv7-M Debug |
| block:p687:001 | 687 | 1 | section_heading |  | C1.2 | C1.2 The Debug Access Port |
| block:p687:002 | 687 | 2 | table_caption | Table C1-3 |  | Table C1-3 Armv7-M DAP accessible ROM table (continued) |
| block:p688:000 | 688 | 0 | section_heading |  | C1 | C1 Armv7-M Debug |
| block:p688:001 | 688 | 1 | section_heading |  | C1.3 | C1.3 Armv7-M debug features |
| block:p688:002 | 688 | 2 | section_code_marker |  | C1.3 | C1.3 |
| block:p688:003 | 688 | 3 | section_code_marker |  | C1.3.1 | C1.3.1 |
| block:p688:004 | 688 | 4 | table_caption | Table C1-4 |  | Table C1-4 Halting debug authentication |
| block:p689:000 | 689 | 0 | section_heading |  | C1 | C1 Armv7-M Debug |
| block:p689:001 | 689 | 1 | section_heading |  | C1.3 | C1.3 Armv7-M debug features |
| block:p689:002 | 689 | 2 | table_caption | Table C1-5 |  | Table C1-5 Non-invasive debug authentication |
| block:p689:003 | 689 | 3 | table_caption | Table C1-6 |  | Table C1-6 and Table C1-7 on page C1-690 show the access permissions when either external debug is disabled or |
| block:p689:004 | 689 | 4 | table_caption | Table C1-6 |  | Table C1-6 shows the DAP access permissions when DBGEN is deasserted and DHCSR.S_HALT == 0. |
| block:p689:005 | 689 | 5 | table_caption | Table C1-6 |  | Table C1-6 DAP access permissions when DBGEN is deasserted |
| block:p690:000 | 690 | 0 | section_heading |  | C1 | C1 Armv7-M Debug |
| block:p690:001 | 690 | 1 | section_heading |  | C1.3 | C1.3 Armv7-M debug features |
| block:p690:002 | 690 | 2 | table_caption | Table C1-7 |  | Table C1-7 shows the DAP PPB access permissions when DBGEN is deasserted and DHCSR.S_HALT == 0. |
| block:p690:003 | 690 | 3 | table_caption | Table C1-7 |  | Table C1-7 DAP PPB access permissions when DBGEN is deasserted |
| block:p691:000 | 691 | 0 | section_heading |  | C1 | C1 Armv7-M Debug |
| block:p691:001 | 691 | 1 | section_heading |  | C1.3 | C1.3 Armv7-M debug features |
| block:p691:002 | 691 | 2 | section_code_marker |  | C1.3.2 | C1.3.2 |
| block:p692:000 | 692 | 0 | section_heading |  | C1 | C1 Armv7-M Debug |
| block:p692:001 | 692 | 1 | section_heading |  | C1.3 | C1.3 Armv7-M debug features |
| block:p693:000 | 693 | 0 | section_heading |  | C1 | C1 Armv7-M Debug |
| block:p693:001 | 693 | 1 | section_heading |  | C1.4 | C1.4 Debug and reset |
| block:p693:002 | 693 | 2 | section_code_marker |  | C1.4 | C1.4 |
| block:p693:003 | 693 | 3 | section_code_marker |  | C1.4.1 | C1.4.1 |
| block:p694:000 | 694 | 0 | section_heading |  | C1 | C1 Armv7-M Debug |
| block:p694:001 | 694 | 1 | section_heading |  | C1.5 | C1.5 Debug event behavior |
| block:p694:002 | 694 | 2 | section_code_marker |  | C1.5 | C1.5 |
| block:p695:000 | 695 | 0 | section_heading |  | C1 | C1 Armv7-M Debug |
| block:p695:001 | 695 | 1 | section_heading |  | C1.5 | C1.5 Debug event behavior |
| block:p695:002 | 695 | 2 | table_caption | Table C1-8 |  | Table C1-8 lists the debug events. |
| block:p695:003 | 695 | 3 | table_caption | Table C1-8 |  | Table C1-8 Debug events |
| block:p695:004 | 695 | 4 | section_code_marker |  | C1.5.1 | C1.5.1 |
| block:p696:000 | 696 | 0 | section_heading |  | C1 | C1 Armv7-M Debug |
| block:p696:001 | 696 | 1 | section_heading |  | C1.5 | C1.5 Debug event behavior |
| block:p696:002 | 696 | 2 | table_caption | Table C1-9 |  | Table C1-9 Debug stepping control using the DHCSR |
| block:p697:000 | 697 | 0 | section_heading |  | C1 | C1 Armv7-M Debug |
| block:p697:001 | 697 | 1 | section_heading |  | C1.5 | C1.5 Debug event behavior |
| block:p697:002 | 697 | 2 | section_code_marker |  | C1.5.2 | C1.5.2 |
| block:p698:000 | 698 | 0 | section_heading |  | C1 | C1 Armv7-M Debug |
| block:p698:001 | 698 | 1 | section_heading |  | C1.5 | C1.5 Debug event behavior |
| block:p698:002 | 698 | 2 | section_code_marker |  | C1.5.3 | C1.5.3 |
| block:p698:003 | 698 | 3 | section_code_marker |  | C1.5.4 | C1.5.4 |
| block:p699:000 | 699 | 0 | section_heading |  | C1 | C1 Armv7-M Debug |
| block:p699:001 | 699 | 1 | section_heading |  | C1.6 | C1.6 Debug system registers |
| block:p699:002 | 699 | 2 | section_code_marker |  | C1.6 | C1.6 |
| block:p699:003 | 699 | 3 | table_caption | Table C1-10 |  | Table C1-10 Debug register summary |
| block:p699:004 | 699 | 4 | section_code_marker |  | C1.6.1 | C1.6.1 |
| block:p700:000 | 700 | 0 | section_heading |  | C1 | C1 Armv7-M Debug |
| block:p700:001 | 700 | 1 | section_heading |  | C1.6 | C1.6 Debug system registers |
| block:p700:002 | 700 | 2 | section_code_marker |  | C1.6.2 | C1.6.2 |
| block:p701:000 | 701 | 0 | section_heading |  | C1 | C1 Armv7-M Debug |
| block:p701:001 | 701 | 1 | section_heading |  | C1.6 | C1.6 Debug system registers |
| block:p702:000 | 702 | 0 | section_heading |  | C1 | C1 Armv7-M Debug |
| block:p702:001 | 702 | 1 | section_heading |  | C1.6 | C1.6 Debug system registers |
| block:p703:000 | 703 | 0 | section_heading |  | C1 | C1 Armv7-M Debug |
| block:p703:001 | 703 | 1 | section_heading |  | C1.6 | C1.6 Debug system registers |
| block:p703:002 | 703 | 2 | table_caption | Table C1-9 |  | Table C1-9 on page C1-696 shows the effect of writes to this bit when the processor is in |
| block:p703:003 | 703 | 3 | section_code_marker |  | C1.6.3 | C1.6.3 |
| block:p704:000 | 704 | 0 | section_heading |  | C1 | C1 Armv7-M Debug |
| block:p704:001 | 704 | 1 | section_heading |  | C1.6 | C1.6 Debug system registers |
| block:p704:002 | 704 | 2 | section_code_marker |  | C1.6.4 | C1.6.4 |
| block:p705:000 | 705 | 0 | section_heading |  | C1 | C1 Armv7-M Debug |
| block:p705:001 | 705 | 1 | section_heading |  | C1.6 | C1.6 Debug system registers |
| block:p706:000 | 706 | 0 | section_heading |  | C1 | C1 Armv7-M Debug |
| block:p706:001 | 706 | 1 | section_heading |  | C1.6 | C1.6 Debug system registers |
| block:p706:002 | 706 | 2 | section_code_marker |  | C1.6.5 | C1.6.5 |
| block:p707:000 | 707 | 0 | section_heading |  | C1 | C1 Armv7-M Debug |
| block:p707:001 | 707 | 1 | section_heading |  | C1.6 | C1.6 Debug system registers |
| block:p708:000 | 708 | 0 | section_heading |  | C1 | C1 Armv7-M Debug |
| block:p708:001 | 708 | 1 | section_heading |  | C1.6 | C1.6 Debug system registers |
| block:p709:000 | 709 | 0 | section_heading |  | C1 | C1 Armv7-M Debug |
| block:p709:001 | 709 | 1 | section_heading |  | C1.7 | C1.7 The Instrumentation Trace Macrocell |
| block:p709:002 | 709 | 2 | section_code_marker |  | C1.7 | C1.7 |
| block:p709:003 | 709 | 3 | chapter_or_part_heading |  |  | Appendix D4 Debug ITM and DWT Packet Protocol, and multiplexes them with hardware event packets from the |
| block:p709:004 | 709 | 4 | section_code_marker |  | C1.7.1 | C1.7.1 |
| block:p710:000 | 710 | 0 | section_heading |  | C1 | C1 Armv7-M Debug |
| block:p710:001 | 710 | 1 | section_heading |  | C1.7 | C1.7 The Instrumentation Trace Macrocell |
| block:p711:000 | 711 | 0 | section_heading |  | C1 | C1 Armv7-M Debug |
| block:p711:001 | 711 | 1 | section_heading |  | C1.7 | C1.7 The Instrumentation Trace Macrocell |
| block:p712:000 | 712 | 0 | section_heading |  | C1 | C1 Armv7-M Debug |
| block:p712:001 | 712 | 1 | section_heading |  | C1.7 | C1.7 The Instrumentation Trace Macrocell |
| block:p713:000 | 713 | 0 | section_heading |  | C1 | C1 Armv7-M Debug |
| block:p713:001 | 713 | 1 | section_heading |  | C1.7 | C1.7 The Instrumentation Trace Macrocell |
| block:p713:002 | 713 | 2 | figure_caption | Figure C1-1 |  | Figure C1-1 shows how the ITM relates to other debug components. |
| block:p713:003 | 713 | 3 | figure_caption | Figure C1-1 |  | Figure C1-1 Relationship between ITM and other debug components |
| block:p713:004 | 713 | 4 | section_code_marker |  | C1.7.2 | C1.7.2 |
| block:p713:005 | 713 | 5 | table_caption | Table C1-11 |  | Table C1-11 shows the ITM registers in address order. All registers are 32-bits wide. |
| block:p713:006 | 713 | 6 | table_caption | Table C1-11 |  | Table C1-11 Register summary |
| block:p714:000 | 714 | 0 | section_heading |  | C1 | C1 Armv7-M Debug |
| block:p714:001 | 714 | 1 | section_heading |  | C1.7 | C1.7 The Instrumentation Trace Macrocell |
| block:p714:002 | 714 | 2 | table_caption | Table C1-11 |  | Table C1-11 Register summary (continued) |
| block:p714:003 | 714 | 3 | section_code_marker |  | C1.7.3 | C1.7.3 |
| block:p714:004 | 714 | 4 | section_code_marker |  | C1.7.4 | C1.7.4 |
| block:p715:000 | 715 | 0 | section_heading |  | C1 | C1 Armv7-M Debug |
| block:p715:001 | 715 | 1 | section_heading |  | C1.7 | C1.7 The Instrumentation Trace Macrocell |
| block:p715:002 | 715 | 2 | table_caption | Table C1-12 |  | Table C1-12 Mapping between ITM_TERs, stimulus ports, and ITM_STIMs |
| block:p715:003 | 715 | 3 | section_code_marker |  | C1.7.5 | C1.7.5 |
| block:p716:000 | 716 | 0 | section_heading |  | C1 | C1 Armv7-M Debug |
| block:p716:001 | 716 | 1 | section_heading |  | C1.7 | C1.7 The Instrumentation Trace Macrocell |
| block:p716:002 | 716 | 2 | section_code_marker |  | C1.7.6 | C1.7.6 |
| block:p717:000 | 717 | 0 | section_heading |  | C1 | C1 Armv7-M Debug |
| block:p717:001 | 717 | 1 | section_heading |  | C1.7 | C1.7 The Instrumentation Trace Macrocell |
| block:p718:000 | 718 | 0 | section_heading |  | C1 | C1 Armv7-M Debug |
| block:p718:001 | 718 | 1 | section_heading |  | C1.7 | C1.7 The Instrumentation Trace Macrocell |
| block:p719:000 | 719 | 0 | section_heading |  | C1 | C1 Armv7-M Debug |
| block:p719:001 | 719 | 1 | section_heading |  | C1.8 | C1.8 The Data Watchpoint and Trace unit |
| block:p719:002 | 719 | 2 | section_code_marker |  | C1.8 | C1.8 |
| block:p719:003 | 719 | 3 | section_code_marker |  | C1.8.1 | C1.8.1 |
| block:p720:000 | 720 | 0 | section_heading |  | C1 | C1 Armv7-M Debug |
| block:p720:001 | 720 | 1 | section_heading |  | C1.8 | C1.8 The Data Watchpoint and Trace unit |
| block:p721:000 | 721 | 0 | section_heading |  | C1 | C1 Armv7-M Debug |
| block:p721:001 | 721 | 1 | section_heading |  | C1.8 | C1.8 The Data Watchpoint and Trace unit |
| block:p721:002 | 721 | 2 | table_caption | Table C1-13 |  | Table C1-13 DWT_FUNCTION register comparison type definition |
| block:p721:003 | 721 | 3 | table_caption | Table C1-14 |  | Table C1-14 on page C1-722 shows the supported address comparison functions. In this table, in the Compared |
| block:p722:000 | 722 | 0 | section_heading |  | C1 | C1 Armv7-M Debug |
| block:p722:001 | 722 | 1 | section_heading |  | C1.8 | C1.8 The Data Watchpoint and Trace unit |
| block:p722:002 | 722 | 2 | table_caption | Table C1-14 |  | Table C1-14 DWT address comparison functions |
| block:p723:000 | 723 | 0 | section_heading |  | C1 | C1 Armv7-M Debug |
| block:p723:001 | 723 | 1 | section_heading |  | C1.8 | C1.8 The Data Watchpoint and Trace unit |
| block:p723:002 | 723 | 2 | pseudocode_signature |  |  | // InstructionAddressMatch() |
| block:p723:003 | 723 | 3 | pseudocode_signature |  |  | // DataAddressMatch() |
| block:p724:000 | 724 | 0 | section_heading |  | C1 | C1 Armv7-M Debug |
| block:p724:001 | 724 | 1 | section_heading |  | C1.8 | C1.8 The Data Watchpoint and Trace unit |
| block:p724:002 | 724 | 2 | table_caption | Table C1-15 |  | Table C1-15 shows the cycle count comparison functions. |
| block:p724:003 | 724 | 3 | table_caption | Table C1-15 |  | Table C1-15 DWT cycle count comparison functions |
| block:p725:000 | 725 | 0 | section_heading |  | C1 | C1 Armv7-M Debug |
| block:p725:001 | 725 | 1 | section_heading |  | C1.8 | C1.8 The Data Watchpoint and Trace unit |
| block:p725:002 | 725 | 2 | table_caption | Table C1-15 |  | Table C1-15 DWT cycle count comparison functions (continued) |
| block:p725:003 | 725 | 3 | pseudocode_signature |  |  | boolean CycCountMatch(integer N) |
| block:p726:000 | 726 | 0 | section_heading |  | C1 | C1 Armv7-M Debug |
| block:p726:001 | 726 | 1 | section_heading |  | C1.8 | C1.8 The Data Watchpoint and Trace unit |
| block:p726:002 | 726 | 2 | table_caption | Table C1-16 |  | Table C1-16 shows the supported data value comparison functions. In the Compared accesses column of this table: |
| block:p726:003 | 726 | 3 | table_caption | Table C1-16 |  | Table C1-16 DWT data value comparison functions |
| block:p727:000 | 727 | 0 | section_heading |  | C1 | C1 Armv7-M Debug |
| block:p727:001 | 727 | 1 | section_heading |  | C1.8 | C1.8 The Data Watchpoint and Trace unit |
| block:p728:000 | 728 | 0 | section_heading |  | C1 | C1 Armv7-M Debug |
| block:p728:001 | 728 | 1 | section_heading |  | C1.8 | C1.8 The Data Watchpoint and Trace unit |
| block:p729:000 | 729 | 0 | section_heading |  | C1 | C1 Armv7-M Debug |
| block:p729:001 | 729 | 1 | section_heading |  | C1.8 | C1.8 The Data Watchpoint and Trace unit |
| block:p730:000 | 730 | 0 | section_heading |  | C1 | C1 Armv7-M Debug |
| block:p730:001 | 730 | 1 | section_heading |  | C1.8 | C1.8 The Data Watchpoint and Trace unit |
| block:p731:000 | 731 | 0 | section_heading |  | C1 | C1 Armv7-M Debug |
| block:p731:001 | 731 | 1 | section_heading |  | C1.8 | C1.8 The Data Watchpoint and Trace unit |
| block:p731:002 | 731 | 2 | section_code_marker |  | C1.8.2 | C1.8.2 |
| block:p731:003 | 731 | 3 | section_code_marker |  | C1.8.3 | C1.8.3 |
| block:p732:000 | 732 | 0 | section_heading |  | C1 | C1 Armv7-M Debug |
| block:p732:001 | 732 | 1 | section_heading |  | C1.8 | C1.8 The Data Watchpoint and Trace unit |
| block:p732:002 | 732 | 2 | table_caption | Table C1-17 |  | Table C1-17 CYCCNT tap bit for POSTCNT timer |
| block:p733:000 | 733 | 0 | section_heading |  | C1 | C1 Armv7-M Debug |
| block:p733:001 | 733 | 1 | section_heading |  | C1.8 | C1.8 The Data Watchpoint and Trace unit |
| block:p733:002 | 733 | 2 | table_caption | Table C1-18 |  | Table C1-18 Effect of a CYCCNT tap bit transition when POSTCNT is zero |
| block:p733:003 | 733 | 3 | table_caption | Table C1-19 |  | Table C1-19 CYCCNT tap bit for synchronization packet timer |
| block:p734:000 | 734 | 0 | section_heading |  | C1 | C1 Armv7-M Debug |
| block:p734:001 | 734 | 1 | section_heading |  | C1.8 | C1.8 The Data Watchpoint and Trace unit |
| block:p734:002 | 734 | 2 | table_caption | Table C1-19 |  | Table C1-19 CYCCNT tap bit for synchronization packet timer (continued) |
| block:p734:003 | 734 | 3 | section_code_marker |  | C1.8.4 | C1.8.4 |
| block:p735:000 | 735 | 0 | section_heading |  | C1 | C1 Armv7-M Debug |
| block:p735:001 | 735 | 1 | section_heading |  | C1.8 | C1.8 The Data Watchpoint and Trace unit |
| block:p735:002 | 735 | 2 | table_caption | Table C1-20 |  | Table C1-20 DWT_CTRL profile counter overflow event enable bits |
| block:p735:003 | 735 | 3 | section_code_marker |  | C1.8.5 | C1.8.5 |
| block:p736:000 | 736 | 0 | section_heading |  | C1 | C1 Armv7-M Debug |
| block:p736:001 | 736 | 1 | section_heading |  | C1.8 | C1.8 The Data Watchpoint and Trace unit |
| block:p736:002 | 736 | 2 | section_code_marker |  | C1.8.6 | C1.8.6 |
| block:p736:003 | 736 | 3 | table_caption | Table C1-21 |  | Table C1-21 shows the DWT registers in address order. An entry of IMP DEF in the Reset column indicates that the |
| block:p736:004 | 736 | 4 | table_caption | Table C1-21 |  | Table C1-21 DWT register summary |
| block:p737:000 | 737 | 0 | section_heading |  | C1 | C1 Armv7-M Debug |
| block:p737:001 | 737 | 1 | section_heading |  | C1.8 | C1.8 The Data Watchpoint and Trace unit |
| block:p737:002 | 737 | 2 | table_caption | Table C1-21 |  | Table C1-21 DWT register summary (continued) |
| block:p737:003 | 737 | 3 | section_code_marker |  | C1.8.7 | C1.8.7 |
| block:p738:000 | 738 | 0 | section_heading |  | C1 | C1 Armv7-M Debug |
| block:p738:001 | 738 | 1 | section_heading |  | C1.8 | C1.8 The Data Watchpoint and Trace unit |
| block:p739:000 | 739 | 0 | section_heading |  | C1 | C1 Armv7-M Debug |
| block:p739:001 | 739 | 1 | section_heading |  | C1.8 | C1.8 The Data Watchpoint and Trace unit |
| block:p740:000 | 740 | 0 | section_heading |  | C1 | C1 Armv7-M Debug |
| block:p740:001 | 740 | 1 | section_heading |  | C1.8 | C1.8 The Data Watchpoint and Trace unit |
| block:p741:000 | 741 | 0 | section_heading |  | C1 | C1 Armv7-M Debug |
| block:p741:001 | 741 | 1 | section_heading |  | C1.8 | C1.8 The Data Watchpoint and Trace unit |
| block:p741:002 | 741 | 2 | section_code_marker |  | C1.8.8 | C1.8.8 |
| block:p741:003 | 741 | 3 | section_code_marker |  | C1.8.9 | C1.8.9 |
| block:p742:000 | 742 | 0 | section_heading |  | C1 | C1 Armv7-M Debug |
| block:p742:001 | 742 | 1 | section_heading |  | C1.8 | C1.8 The Data Watchpoint and Trace unit |
| block:p742:002 | 742 | 2 | section_code_marker |  | C1.8.10 | C1.8.10 |
| block:p742:003 | 742 | 3 | section_code_marker |  | C1.8.11 | C1.8.11 |
| block:p743:000 | 743 | 0 | section_heading |  | C1 | C1 Armv7-M Debug |
| block:p743:001 | 743 | 1 | section_heading |  | C1.8 | C1.8 The Data Watchpoint and Trace unit |
| block:p743:002 | 743 | 2 | section_code_marker |  | C1.8.12 | C1.8.12 |
| block:p744:000 | 744 | 0 | section_heading |  | C1 | C1 Armv7-M Debug |
| block:p744:001 | 744 | 1 | section_heading |  | C1.8 | C1.8 The Data Watchpoint and Trace unit |
| block:p744:002 | 744 | 2 | section_code_marker |  | C1.8.13 | C1.8.13 |
| block:p745:000 | 745 | 0 | section_heading |  | C1 | C1 Armv7-M Debug |
| block:p745:001 | 745 | 1 | section_heading |  | C1.8 | C1.8 The Data Watchpoint and Trace unit |
| block:p745:002 | 745 | 2 | section_code_marker |  | C1.8.14 | C1.8.14 |
| block:p745:003 | 745 | 3 | section_code_marker |  | C1.8.15 | C1.8.15 |
| block:p745:004 | 745 | 4 | section_code_marker |  | C1.8.16 | C1.8.16 |
| block:p746:000 | 746 | 0 | section_heading |  | C1 | C1 Armv7-M Debug |
| block:p746:001 | 746 | 1 | section_heading |  | C1.8 | C1.8 The Data Watchpoint and Trace unit |
| block:p746:002 | 746 | 2 | section_code_marker |  | C1.8.17 | C1.8.17 |
| block:p747:000 | 747 | 0 | section_heading |  | C1 | C1 Armv7-M Debug |
| block:p747:001 | 747 | 1 | section_heading |  | C1.8 | C1.8 The Data Watchpoint and Trace unit |
| block:p748:000 | 748 | 0 | section_heading |  | C1 | C1 Armv7-M Debug |
| block:p748:001 | 748 | 1 | section_heading |  | C1.8 | C1.8 The Data Watchpoint and Trace unit |
| block:p749:000 | 749 | 0 | section_heading |  | C1 | C1 Armv7-M Debug |
| block:p749:001 | 749 | 1 | section_heading |  | C1.9 | C1.9 Embedded Trace Macrocell support |
| block:p749:002 | 749 | 2 | section_code_marker |  | C1.9 | C1.9 |
| block:p750:000 | 750 | 0 | section_heading |  | C1 | C1 Armv7-M Debug |
| block:p750:001 | 750 | 1 | section_heading |  | C1.10 | C1.10 Trace Port Interface Unit |
| block:p750:002 | 750 | 2 | section_code_marker |  | C1.10 | C1.10 |
| block:p750:003 | 750 | 3 | section_code_marker |  | C1.10.1 | C1.10.1 |
| block:p750:004 | 750 | 4 | table_caption | Table C1-22 |  | Table C1-22 shows the required TPIU registers, in address order. All registers are 32-bits wide. An entry of IMP DEF |
| block:p750:005 | 750 | 5 | table_caption | Table C1-22 |  | Table C1-22 Required TPIU registers |
| block:p751:000 | 751 | 0 | section_heading |  | C1 | C1 Armv7-M Debug |
| block:p751:001 | 751 | 1 | section_heading |  | C1.10 | C1.10 Trace Port Interface Unit |
| block:p751:002 | 751 | 2 | table_caption | Table C1-22 |  | Table C1-22 Required TPIU registers (continued) |
| block:p751:003 | 751 | 3 | section_code_marker |  | C1.10.2 | C1.10.2 |
| block:p751:004 | 751 | 4 | section_code_marker |  | C1.10.3 | C1.10.3 |
| block:p752:000 | 752 | 0 | section_heading |  | C1 | C1 Armv7-M Debug |
| block:p752:001 | 752 | 1 | section_heading |  | C1.10 | C1.10 Trace Port Interface Unit |
| block:p752:002 | 752 | 2 | section_code_marker |  | C1.10.4 | C1.10.4 |
| block:p752:003 | 752 | 3 | section_code_marker |  | C1.10.5 | C1.10.5 |
| block:p753:000 | 753 | 0 | section_heading |  | C1 | C1 Armv7-M Debug |
| block:p753:001 | 753 | 1 | section_heading |  | C1.10 | C1.10 Trace Port Interface Unit |
| block:p753:002 | 753 | 2 | section_code_marker |  | C1.10.6 | C1.10.6 |
| block:p754:000 | 754 | 0 | section_heading |  | C1 | C1 Armv7-M Debug |
| block:p754:001 | 754 | 1 | section_heading |  | C1.10 | C1.10 Trace Port Interface Unit |
| block:p755:000 | 755 | 0 | section_heading |  | C1 | C1 Armv7-M Debug |
| block:p755:001 | 755 | 1 | section_heading |  | C1.11 | C1.11 Flash Patch and Breakpoint unit |
| block:p755:002 | 755 | 2 | section_code_marker |  | C1.11 | C1.11 |
| block:p755:003 | 755 | 3 | section_code_marker |  | C1.11.1 | C1.11.1 |
| block:p756:000 | 756 | 0 | section_heading |  | C1 | C1 Armv7-M Debug |
| block:p756:001 | 756 | 1 | section_heading |  | C1.11 | C1.11 Flash Patch and Breakpoint unit |
| block:p756:002 | 756 | 2 | section_code_marker |  | C1.11.2 | C1.11.2 |
| block:p756:003 | 756 | 3 | table_caption | Table C1-23 |  | Table C1-23 shows the FPB registers, in address order. All registers are 32-bits wide. |
| block:p756:004 | 756 | 4 | table_caption | Table C1-23 |  | Table C1-23 Flash Patch and Breakpoint register summary |
| block:p756:005 | 756 | 5 | chapter_or_part_heading |  |  | Appendix D1 Armv7-M CoreSight Infrastructure IDs for more |
| block:p756:006 | 756 | 6 | section_code_marker |  | C1.11.3 | C1.11.3 |
| block:p757:000 | 757 | 0 | section_heading |  | C1 | C1 Armv7-M Debug |
| block:p757:001 | 757 | 1 | section_heading |  | C1.11 | C1.11 Flash Patch and Breakpoint unit |
| block:p758:000 | 758 | 0 | section_heading |  | C1 | C1 Armv7-M Debug |
| block:p758:001 | 758 | 1 | section_heading |  | C1.11 | C1.11 Flash Patch and Breakpoint unit |
| block:p758:002 | 758 | 2 | section_code_marker |  | C1.11.4 | C1.11.4 |
| block:p758:003 | 758 | 3 | section_code_marker |  | C1.11.5 | C1.11.5 |
| block:p759:000 | 759 | 0 | section_heading |  | C1 | C1 Armv7-M Debug |
| block:p759:001 | 759 | 1 | section_heading |  | C1.11 | C1.11 Flash Patch and Breakpoint unit |
| block:p760:000 | 760 | 0 | section_heading |  | C1 | C1 Armv7-M Debug |
| block:p760:001 | 760 | 1 | section_heading |  | C1.11 | C1.11 Flash Patch and Breakpoint unit |
| block:p761:000 | 761 | 0 | section_heading |  | C1 | C1 Armv7-M Debug |
| block:p761:001 | 761 | 1 | section_heading |  | C1.11 | C1.11 Flash Patch and Breakpoint unit |
| block:p762:000 | 762 | 0 | section_heading |  | C1 | C1 Armv7-M Debug |
| block:p762:001 | 762 | 1 | section_heading |  | C1.11 | C1.11 Flash Patch and Breakpoint unit |
| block:p766:000 | 766 | 0 | chapter_or_part_heading |  |  | Appendix D1 Armv7-M CoreSight Infrastructure IDs |
| block:p766:001 | 766 | 1 | section_heading |  | D1.1 | D1.1 CoreSight infrastructure IDs for an Armv7-M implementation |
| block:p766:002 | 766 | 2 | section_code_marker |  | D1.1 | D1.1 |
| block:p766:003 | 766 | 3 | table_caption | Table C1-3 |  | Table C1-3 on page C1-686. The Arm® CoreSightTM Architecture Specification defines the CoreSight architecture |
| block:p766:004 | 766 | 4 | table_caption | Table D1-1 |  | Table D1-1 shows the Component ID and Peripheral ID register formats. |
| block:p766:005 | 766 | 5 | table_caption | Table D1-1 |  | Table D1-1 Component and Peripheral ID register formats |
| block:p767:000 | 767 | 0 | chapter_or_part_heading |  |  | Appendix D1 Armv7-M CoreSight Infrastructure IDs |
| block:p767:001 | 767 | 1 | section_heading |  | D1.1 | D1.1 CoreSight infrastructure IDs for an Armv7-M implementation |
| block:p767:002 | 767 | 2 | table_caption | Table D1-1 |  | Table D1-1 Component and Peripheral ID register formats (continued) |
| block:p767:003 | 767 | 3 | table_caption | Table D1-2 |  | Table D1-2 lists the CoreSight lock access mechanism registers. |
| block:p767:004 | 767 | 4 | table_caption | Table D1-2 |  | Table D1-2 CoreSight Software Lock registers |
| block:p768:000 | 768 | 0 | chapter_or_part_heading |  |  | Appendix D1 Armv7-M CoreSight Infrastructure IDs |
| block:p768:001 | 768 | 1 | section_heading |  | D1.1 | D1.1 CoreSight infrastructure IDs for an Armv7-M implementation |
| block:p770:000 | 770 | 0 | chapter_or_part_heading |  |  | Appendix D2 Legacy Instruction Mnemonics |
| block:p770:001 | 770 | 1 | section_heading |  | D2.1 | D2.1 Thumb instruction mnemonics |
| block:p770:002 | 770 | 2 | section_code_marker |  | D2.1 | D2.1 |
| block:p770:003 | 770 | 3 | table_caption | Table D2-1 |  | Table D2-1 Pre-UAL assembly syntax |
| block:p771:000 | 771 | 0 | chapter_or_part_heading |  |  | Appendix D2 Legacy Instruction Mnemonics |
| block:p771:001 | 771 | 1 | section_heading |  | D2.1 | D2.1 Thumb instruction mnemonics |
| block:p771:002 | 771 | 2 | table_caption | Table D2-1 |  | Table D2-1 Pre-UAL assembly syntax (continued) |
| block:p772:000 | 772 | 0 | chapter_or_part_heading |  |  | Appendix D2 Legacy Instruction Mnemonics |
| block:p772:001 | 772 | 1 | section_heading |  | D2.1 | D2.1 Thumb instruction mnemonics |
| block:p772:002 | 772 | 2 | table_caption | Table D2-1 |  | Table D2-1 Pre-UAL assembly syntax (continued) |
| block:p773:000 | 773 | 0 | chapter_or_part_heading |  |  | Appendix D2 Legacy Instruction Mnemonics |
| block:p773:001 | 773 | 1 | section_heading |  | D2.2 | D2.2 Pre-UAL pseudo-instruction NOP |
| block:p773:002 | 773 | 2 | section_code_marker |  | D2.2 | D2.2 |
| block:p774:000 | 774 | 0 | chapter_or_part_heading |  |  | Appendix D2 Legacy Instruction Mnemonics |
| block:p774:001 | 774 | 1 | section_heading |  | D2.3 | D2.3 Pre-UAL floating-point instruction mnemonics |
| block:p774:002 | 774 | 2 | section_code_marker |  | D2.3 | D2.3 |
| block:p774:003 | 774 | 3 | table_caption | Table D2-2 |  | Table D2-2 lists the UAL equivalents of pre-UAL floating-point instruction mnemonics. |
| block:p774:004 | 774 | 4 | table_caption | Table D2-2 |  | Table D2-2 UAL equivalents of pre-UAL floating-point instruction mnemonics |
| block:p775:000 | 775 | 0 | chapter_or_part_heading |  |  | Appendix D2 Legacy Instruction Mnemonics |
| block:p775:001 | 775 | 1 | section_heading |  | D2.3 | D2.3 Pre-UAL floating-point instruction mnemonics |
| block:p775:002 | 775 | 2 | table_caption | Table D2-2 |  | Table D2-2 UAL equivalents of pre-UAL floating-point instruction mnemonics (continued) |
| block:p775:003 | 775 | 3 | section_code_marker |  | D2.3.1 | D2.3.1 |
| block:p776:000 | 776 | 0 | chapter_or_part_heading |  |  | Appendix D2 Legacy Instruction Mnemonics |
| block:p776:001 | 776 | 1 | section_heading |  | D2.3 | D2.3 Pre-UAL floating-point instruction mnemonics |
| block:p778:000 | 778 | 0 | chapter_or_part_heading |  |  | Appendix D3 Deprecated Features in Armv7-M |
| block:p778:001 | 778 | 1 | section_heading |  | D3.1 | D3.1 Deprecated features of the Armv7-M architecture |
| block:p778:002 | 778 | 2 | section_code_marker |  | D3.1 | D3.1 |
| block:p778:003 | 778 | 3 | section_code_marker |  | D3.1.1 | D3.1.1 |
| block:p778:004 | 778 | 4 | section_code_marker |  | D3.1.2 | D3.1.2 |
| block:p780:000 | 780 | 0 | chapter_or_part_heading |  |  | Appendix D4 Debug ITM and DWT Packet Protocol |
| block:p780:001 | 780 | 1 | section_heading |  | D4.1 | D4.1 About the ITM and DWT packets |
| block:p780:002 | 780 | 2 | section_code_marker |  | D4.1 | D4.1 |
| block:p780:003 | 780 | 3 | section_code_marker |  | D4.1.1 | D4.1.1 |
| block:p780:004 | 780 | 4 | section_code_marker |  | D4.1.2 | D4.1.2 |
| block:p780:005 | 780 | 5 | table_caption | Table D4-1 |  | Table D4-1 ITM and DWT protocol packet categories |
| block:p780:006 | 780 | 6 | section_code_marker |  | D4.1.3 | D4.1.3 |
| block:p781:000 | 781 | 0 | chapter_or_part_heading |  |  | Appendix D4 Debug ITM and DWT Packet Protocol |
| block:p781:001 | 781 | 1 | section_heading |  | D4.1 | D4.1 About the ITM and DWT packets |
| block:p781:002 | 781 | 2 | figure_caption | Figure D4-1 |  | Figure D4-1 shows this convention, and how it relates to data transmission, for a packet with a header byte and two |
| block:p781:003 | 781 | 3 | figure_caption | Figure D4-1 |  | Figure D4-1 Convention for packet descriptions |
| block:p782:000 | 782 | 0 | chapter_or_part_heading |  |  | Appendix D4 Debug ITM and DWT Packet Protocol |
| block:p782:001 | 782 | 1 | section_heading |  | D4.2 | D4.2 Packet descriptions |
| block:p782:002 | 782 | 2 | section_code_marker |  | D4.2 | D4.2 |
| block:p782:003 | 782 | 3 | section_code_marker |  | D4.2.1 | D4.2.1 |
| block:p782:004 | 782 | 4 | figure_caption | Figure D4-2 |  | Figure D4-2 Minimum Synchronization packet format |
| block:p782:005 | 782 | 5 | section_code_marker |  | D4.2.2 | D4.2.2 |
| block:p782:006 | 782 | 6 | table_caption | Table D4-2 |  | Table D4-2 ITM and DWT protocol packet formats |
| block:p783:000 | 783 | 0 | chapter_or_part_heading |  |  | Appendix D4 Debug ITM and DWT Packet Protocol |
| block:p783:001 | 783 | 1 | section_heading |  | D4.2 | D4.2 Packet descriptions |
| block:p783:002 | 783 | 2 | table_caption | Table D4-2 |  | Table D4-2 ITM and DWT protocol packet formats (continued) |
| block:p783:003 | 783 | 3 | section_code_marker |  | D4.2.3 | D4.2.3 |
| block:p783:004 | 783 | 4 | figure_caption | Figure D4-3 |  | Figure D4-3 Overflow packet format |
| block:p783:005 | 783 | 5 | section_code_marker |  | D4.2.4 | D4.2.4 |
| block:p784:000 | 784 | 0 | chapter_or_part_heading |  |  | Appendix D4 Debug ITM and DWT Packet Protocol |
| block:p784:001 | 784 | 1 | section_heading |  | D4.2 | D4.2 Packet descriptions |
| block:p784:002 | 784 | 2 | figure_caption | Figure D4-4 |  | Figure D4-4 shows the packet format. |
| block:p784:003 | 784 | 3 | figure_caption | Figure D4-4 |  | Figure D4-4 LTS1 packet format |
| block:p785:000 | 785 | 0 | chapter_or_part_heading |  |  | Appendix D4 Debug ITM and DWT Packet Protocol |
| block:p785:001 | 785 | 1 | section_heading |  | D4.2 | D4.2 Packet descriptions |
| block:p785:002 | 785 | 2 | figure_caption | Figure D4-5 |  | Figure D4-5 Local timestamp packet for a Local timestamp value of 0b11001001 |
| block:p785:003 | 785 | 3 | figure_caption | Figure D4-6 |  | Figure D4-6 LTS2 packet format |
| block:p785:004 | 785 | 4 | section_code_marker |  | D4.2.5 | D4.2.5 |
| block:p785:005 | 785 | 5 | figure_caption | Figure D4-7 |  | Figure D4-7 on page D4-786 shows the GTS1 packet format. |
| block:p786:000 | 786 | 0 | chapter_or_part_heading |  |  | Appendix D4 Debug ITM and DWT Packet Protocol |
| block:p786:001 | 786 | 1 | section_heading |  | D4.2 | D4.2 Packet descriptions |
| block:p786:002 | 786 | 2 | figure_caption | Figure D4-7 |  | Figure D4-7 GTS1 packet format |
| block:p786:003 | 786 | 3 | figure_caption | Figure D4-8 |  | Figure D4-8 shows the GTS2 packet format for a 48-bit timestamp. The ITM always transmits this as a 5-byte |
| block:p786:004 | 786 | 4 | figure_caption | Figure D4-8 |  | Figure D4-8 GTS2 48-bit timestamp packet format |
| block:p786:005 | 786 | 5 | figure_caption | Figure D4-9 |  | Figure D4-9 shows the GTS2 packet format for a 64-bit timestamp. The ITM always transmits this as a 7-byte |
| block:p786:006 | 786 | 6 | figure_caption | Figure D4-9 |  | Figure D4-9 GTS2 64-bit timestamp packet format |
| block:p786:007 | 786 | 7 | section_code_marker |  | D4.2.6 | D4.2.6 |
| block:p787:000 | 787 | 0 | chapter_or_part_heading |  |  | Appendix D4 Debug ITM and DWT Packet Protocol |
| block:p787:001 | 787 | 1 | section_heading |  | D4.2 | D4.2 Packet descriptions |
| block:p787:002 | 787 | 2 | figure_caption | Figure D4-10 |  | Figure D4-10 Extension packet format |
| block:p787:003 | 787 | 3 | figure_caption | Figure D4-11 |  | Figure D4-11 Extension packet format for stimulus port page number |
| block:p787:004 | 787 | 4 | section_code_marker |  | D4.2.7 | D4.2.7 |
| block:p787:005 | 787 | 5 | table_caption | Table D4-3 |  | Table D4-3 ITM and DWT Instrumentation and Hardware source packet formats |
| block:p788:000 | 788 | 0 | chapter_or_part_heading |  |  | Appendix D4 Debug ITM and DWT Packet Protocol |
| block:p788:001 | 788 | 1 | section_heading |  | D4.2 | D4.2 Packet descriptions |
| block:p788:002 | 788 | 2 | section_code_marker |  | D4.2.8 | D4.2.8 |
| block:p788:003 | 788 | 3 | figure_caption | Figure D4-12 |  | Figure D4-12 Instrumentation packet format |
| block:p788:004 | 788 | 4 | table_caption | Table D4-4 |  | Table D4-4 SS value and payload size |
| block:p788:005 | 788 | 5 | figure_caption | Figure D4-13 |  | Figure D4-13 Instrumentation packet for a halfword write of 0x03A1 |
| block:p789:000 | 789 | 0 | chapter_or_part_heading |  |  | Appendix D4 Debug ITM and DWT Packet Protocol |
| block:p789:001 | 789 | 1 | section_heading |  | D4.2 | D4.2 Packet descriptions |
| block:p789:002 | 789 | 2 | section_code_marker |  | D4.2.9 | D4.2.9 |
| block:p789:003 | 789 | 3 | figure_caption | Figure D4-14 |  | Figure D4-14 shows the packet format. |
| block:p789:004 | 789 | 4 | figure_caption | Figure D4-14 |  | Figure D4-14 Hardware source packet format |
| block:p790:000 | 790 | 0 | chapter_or_part_heading |  |  | Appendix D4 Debug ITM and DWT Packet Protocol |
| block:p790:001 | 790 | 1 | section_heading |  | D4.3 | D4.3 DWT use of Hardware source packets |
| block:p790:002 | 790 | 2 | section_code_marker |  | D4.3 | D4.3 |
| block:p790:003 | 790 | 3 | section_code_marker |  | D4.3.1 | D4.3.1 |
| block:p790:004 | 790 | 4 | figure_caption | Figure D4-15 |  | Figure D4-15 shows the Event counter packet format: |
| block:p790:005 | 790 | 5 | figure_caption | Figure D4-15 |  | Figure D4-15 Event packet format |
| block:p791:000 | 791 | 0 | chapter_or_part_heading |  |  | Appendix D4 Debug ITM and DWT Packet Protocol |
| block:p791:001 | 791 | 1 | section_heading |  | D4.3 | D4.3 DWT use of Hardware source packets |
| block:p791:002 | 791 | 2 | table_caption | Table D4-5 |  | Table D4-5 shows the payload bit assignments. |
| block:p791:003 | 791 | 3 | table_caption | Table D4-5 |  | Table D4-5 Event counter packet payload bit assignments |
| block:p791:004 | 791 | 4 | section_code_marker |  | D4.3.2 | D4.3.2 |
| block:p791:005 | 791 | 5 | figure_caption | Figure D4-16 |  | Figure D4-16 shows the Exception trace packet format. |
| block:p791:006 | 791 | 6 | figure_caption | Figure D4-16 |  | Figure D4-16 Exception trace packet format |
| block:p791:007 | 791 | 7 | table_caption | Table D4-6 |  | Table D4-6 shows the payload bit assignments. |
| block:p791:008 | 791 | 8 | table_caption | Table D4-6 |  | Table D4-6 Exception trace packet payload bit assignments |
| block:p792:000 | 792 | 0 | chapter_or_part_heading |  |  | Appendix D4 Debug ITM and DWT Packet Protocol |
| block:p792:001 | 792 | 1 | section_heading |  | D4.3 | D4.3 DWT use of Hardware source packets |
| block:p792:002 | 792 | 2 | table_caption | Table D4-6 |  | Table D4-6 Exception trace packet payload bit assignments (continued) |
| block:p792:003 | 792 | 3 | section_code_marker |  | D4.3.3 | D4.3.3 |
| block:p792:004 | 792 | 4 | figure_caption | Figure D4-17 |  | Figure D4-17 shows the full Periodic PC sample packet format. |
| block:p792:005 | 792 | 5 | figure_caption | Figure D4-17 |  | Figure D4-17 Periodic PC sample packet format |
| block:p792:006 | 792 | 6 | figure_caption | Figure D4-18 |  | Figure D4-18 shows the Periodic PC sleep packet format. |
| block:p792:007 | 792 | 7 | figure_caption | Figure D4-18 |  | Figure D4-18 Periodic PC sleep packet format |
| block:p793:000 | 793 | 0 | chapter_or_part_heading |  |  | Appendix D4 Debug ITM and DWT Packet Protocol |
| block:p793:001 | 793 | 1 | section_heading |  | D4.3 | D4.3 DWT use of Hardware source packets |
| block:p793:002 | 793 | 2 | section_code_marker |  | D4.3.4 | D4.3.4 |
| block:p793:003 | 793 | 3 | figure_caption | Figure D4-19 |  | Figure D4-19 shows the Data trace packet header format. |
| block:p793:004 | 793 | 4 | figure_caption | Figure D4-19 |  | Figure D4-19 Data trace packet header format |
| block:p794:000 | 794 | 0 | chapter_or_part_heading |  |  | Appendix D4 Debug ITM and DWT Packet Protocol |
| block:p794:001 | 794 | 1 | section_heading |  | D4.3 | D4.3 DWT use of Hardware source packets |
| block:p794:002 | 794 | 2 | table_caption | Table D4-7 |  | Table D4-7 shows how the encoding of the Data trace packet heading assigns discriminator IDs to the different |
| block:p794:003 | 794 | 3 | table_caption | Table D4-7 |  | Table D4-7 Discriminator IDs for Data trace packets |
| block:p794:004 | 794 | 4 | figure_caption | Figure D4-20 |  | Figure D4-20 shows the format of a Data trace packet containing the PC value for the instruction that caused the |
| block:p794:005 | 794 | 5 | figure_caption | Figure D4-20 |  | Figure D4-20 Data trace PC value packet format, IDs 8, 10, 12, or 14 |
| block:p794:006 | 794 | 6 | figure_caption | Figure D4-21 |  | Figure D4-21 shows the format of a Data trace packet containing bits[15:0] of an address. The DWT generates a |
| block:p794:007 | 794 | 7 | figure_caption | Figure D4-21 |  | Figure D4-21 Data trace address packet format, IDs 9, 11, 13, or 15 |
| block:p794:008 | 794 | 8 | figure_caption | Figure D4-22 |  | Figure D4-22 on page D4-795 shows the format of a Data trace packet containing a data value. |
| block:p795:000 | 795 | 0 | chapter_or_part_heading |  |  | Appendix D4 Debug ITM and DWT Packet Protocol |
| block:p795:001 | 795 | 1 | section_heading |  | D4.3 | D4.3 DWT use of Hardware source packets |
| block:p795:002 | 795 | 2 | figure_caption | Figure D4-22 |  | Figure D4-22 Data trace data value packet format, IDs 16-23 |
| block:p796:000 | 796 | 0 | chapter_or_part_heading |  |  | Appendix D4 Debug ITM and DWT Packet Protocol |
| block:p796:001 | 796 | 1 | section_heading |  | D4.3 | D4.3 DWT use of Hardware source packets |
| block:p798:000 | 798 | 0 | chapter_or_part_heading |  |  | Appendix D5 Armv7-R Differences |
| block:p798:001 | 798 | 1 | section_heading |  | D5.1 | D5.1 About the Armv7-M and Armv7-R architecture profiles |
| block:p798:002 | 798 | 2 | section_code_marker |  | D5.1 | D5.1 |
| block:p799:000 | 799 | 0 | chapter_or_part_heading |  |  | Appendix D5 Armv7-R Differences |
| block:p799:001 | 799 | 1 | section_heading |  | D5.2 | D5.2 Endian support |
| block:p799:002 | 799 | 2 | section_code_marker |  | D5.2 | D5.2 |
| block:p800:000 | 800 | 0 | chapter_or_part_heading |  |  | Appendix D5 Armv7-R Differences |
| block:p800:001 | 800 | 1 | section_heading |  | D5.3 | D5.3 Application level support |
| block:p800:002 | 800 | 2 | section_code_marker |  | D5.3 | D5.3 |
| block:p801:000 | 801 | 0 | chapter_or_part_heading |  |  | Appendix D5 Armv7-R Differences |
| block:p801:001 | 801 | 1 | section_heading |  | D5.4 | D5.4 System level support |
| block:p801:002 | 801 | 2 | section_code_marker |  | D5.4 | D5.4 |
| block:p802:000 | 802 | 0 | chapter_or_part_heading |  |  | Appendix D5 Armv7-R Differences |
| block:p802:001 | 802 | 1 | section_heading |  | D5.5 | D5.5 Debug support |
| block:p802:002 | 802 | 2 | section_code_marker |  | D5.5 | D5.5 |
| block:p804:000 | 804 | 0 | chapter_or_part_heading |  |  | Appendix D6 Pseudocode Definition |
| block:p804:001 | 804 | 1 | section_heading |  | D6.1 | D6.1 Instruction encoding diagrams and pseudocode |
| block:p804:002 | 804 | 2 | section_code_marker |  | D6.1 | D6.1 |
| block:p805:000 | 805 | 0 | chapter_or_part_heading |  |  | Appendix D6 Pseudocode Definition |
| block:p805:001 | 805 | 1 | section_heading |  | D6.1 | D6.1 Instruction encoding diagrams and pseudocode |
| block:p805:002 | 805 | 2 | section_code_marker |  | D6.1.1 | D6.1.1 |
| block:p806:000 | 806 | 0 | chapter_or_part_heading |  |  | Appendix D6 Pseudocode Definition |
| block:p806:001 | 806 | 1 | section_heading |  | D6.2 | D6.2 Limitations of pseudocode |
| block:p806:002 | 806 | 2 | section_code_marker |  | D6.2 | D6.2 |
| block:p807:000 | 807 | 0 | chapter_or_part_heading |  |  | Appendix D6 Pseudocode Definition |
| block:p807:001 | 807 | 1 | section_heading |  | D6.3 | D6.3 Data types |
| block:p807:002 | 807 | 2 | section_code_marker |  | D6.3 | D6.3 |
| block:p807:003 | 807 | 3 | section_code_marker |  | D6.3.1 | D6.3.1 |
| block:p807:004 | 807 | 4 | section_code_marker |  | D6.3.2 | D6.3.2 |
| block:p808:000 | 808 | 0 | chapter_or_part_heading |  |  | Appendix D6 Pseudocode Definition |
| block:p808:001 | 808 | 1 | section_heading |  | D6.3 | D6.3 Data types |
| block:p808:002 | 808 | 2 | section_code_marker |  | D6.3.3 | D6.3.3 |
| block:p808:003 | 808 | 3 | section_code_marker |  | D6.3.4 | D6.3.4 |
| block:p808:004 | 808 | 4 | section_code_marker |  | D6.3.5 | D6.3.5 |
| block:p808:005 | 808 | 5 | section_code_marker |  | D6.3.6 | D6.3.6 |
| block:p808:006 | 808 | 6 | section_code_marker |  | D6.3.7 | D6.3.7 |
| block:p809:000 | 809 | 0 | chapter_or_part_heading |  |  | Appendix D6 Pseudocode Definition |
| block:p809:001 | 809 | 1 | section_heading |  | D6.3 | D6.3 Data types |
| block:p809:002 | 809 | 2 | section_code_marker |  | D6.3.8 | D6.3.8 |
| block:p810:000 | 810 | 0 | chapter_or_part_heading |  |  | Appendix D6 Pseudocode Definition |
| block:p810:001 | 810 | 1 | section_heading |  | D6.3 | D6.3 Data types |
| block:p811:000 | 811 | 0 | chapter_or_part_heading |  |  | Appendix D6 Pseudocode Definition |
| block:p811:001 | 811 | 1 | section_heading |  | D6.4 | D6.4 Expressions |
| block:p811:002 | 811 | 2 | section_code_marker |  | D6.4 | D6.4 |
| block:p811:003 | 811 | 3 | section_code_marker |  | D6.4.1 | D6.4.1 |
| block:p811:004 | 811 | 4 | section_code_marker |  | D6.4.2 | D6.4.2 |
| block:p812:000 | 812 | 0 | chapter_or_part_heading |  |  | Appendix D6 Pseudocode Definition |
| block:p812:001 | 812 | 1 | section_heading |  | D6.4 | D6.4 Expressions |
| block:p812:002 | 812 | 2 | section_code_marker |  | D6.4.3 | D6.4.3 |
| block:p813:000 | 813 | 0 | chapter_or_part_heading |  |  | Appendix D6 Pseudocode Definition |
| block:p813:001 | 813 | 1 | section_heading |  | D6.5 | D6.5 Operators and built-in functions |
| block:p813:002 | 813 | 2 | section_code_marker |  | D6.5 | D6.5 |
| block:p813:003 | 813 | 3 | section_code_marker |  | D6.5.1 | D6.5.1 |
| block:p813:004 | 813 | 4 | table_caption | Table D6-1 |  | Table D6-1 shows: |
| block:p813:005 | 813 | 5 | table_caption | Table D6-1 |  | Table D6-1 Conventions for bitstrings with and without do not care bits |
| block:p813:006 | 813 | 6 | section_code_marker |  | D6.5.2 | D6.5.2 |
| block:p813:007 | 813 | 7 | section_code_marker |  | D6.5.3 | D6.5.3 |
| block:p814:000 | 814 | 0 | chapter_or_part_heading |  |  | Appendix D6 Pseudocode Definition |
| block:p814:001 | 814 | 1 | section_heading |  | D6.5 | D6.5 Operators and built-in functions |
| block:p815:000 | 815 | 0 | chapter_or_part_heading |  |  | Appendix D6 Pseudocode Definition |
| block:p815:001 | 815 | 1 | section_heading |  | D6.5 | D6.5 Operators and built-in functions |
| block:p815:002 | 815 | 2 | pseudocode_signature |  |  | // SInt() |
| block:p815:003 | 815 | 3 | pseudocode_signature |  |  | // UInt() |
| block:p816:000 | 816 | 0 | chapter_or_part_heading |  |  | Appendix D6 Pseudocode Definition |
| block:p816:001 | 816 | 1 | section_heading |  | D6.5 | D6.5 Operators and built-in functions |
| block:p816:002 | 816 | 2 | pseudocode_signature |  |  | // Int() |
| block:p816:003 | 816 | 3 | section_code_marker |  | D6.5.4 | D6.5.4 |
| block:p817:000 | 817 | 0 | chapter_or_part_heading |  |  | Appendix D6 Pseudocode Definition |
| block:p817:001 | 817 | 1 | section_heading |  | D6.5 | D6.5 Operators and built-in functions |
| block:p818:000 | 818 | 0 | chapter_or_part_heading |  |  | Appendix D6 Pseudocode Definition |
| block:p818:001 | 818 | 1 | section_heading |  | D6.6 | D6.6 Statements and program structure |
| block:p818:002 | 818 | 2 | section_code_marker |  | D6.6 | D6.6 |
| block:p818:003 | 818 | 3 | section_code_marker |  | D6.6.1 | D6.6.1 |
| block:p819:000 | 819 | 0 | chapter_or_part_heading |  |  | Appendix D6 Pseudocode Definition |
| block:p819:001 | 819 | 1 | section_heading |  | D6.6 | D6.6 Statements and program structure |
| block:p819:002 | 819 | 2 | section_code_marker |  | D6.6.2 | D6.6.2 |
| block:p820:000 | 820 | 0 | chapter_or_part_heading |  |  | Appendix D6 Pseudocode Definition |
| block:p820:001 | 820 | 1 | section_heading |  | D6.6 | D6.6 Statements and program structure |
| block:p821:000 | 821 | 0 | chapter_or_part_heading |  |  | Appendix D6 Pseudocode Definition |
| block:p821:001 | 821 | 1 | section_heading |  | D6.6 | D6.6 Statements and program structure |
| block:p821:002 | 821 | 2 | section_code_marker |  | D6.6.3 | D6.6.3 |
| block:p822:000 | 822 | 0 | chapter_or_part_heading |  |  | Appendix D6 Pseudocode Definition |
| block:p822:001 | 822 | 1 | section_heading |  | D6.7 | D6.7 Miscellaneous helper procedures and functions |
| block:p822:002 | 822 | 2 | section_code_marker |  | D6.7 | D6.7 |
| block:p822:003 | 822 | 3 | section_code_marker |  | D6.7.1 | D6.7.1 |
| block:p822:004 | 822 | 4 | pseudocode_signature |  |  | integer ArchVersion() |
| block:p822:005 | 822 | 5 | section_code_marker |  | D6.7.2 | D6.7.2 |
| block:p822:006 | 822 | 6 | section_code_marker |  | D6.7.3 | D6.7.3 |
| block:p822:007 | 822 | 7 | section_code_marker |  | D6.7.4 | D6.7.4 |
| block:p822:008 | 822 | 8 | section_code_marker |  | D6.7.5 | D6.7.5 |
| block:p822:009 | 822 | 9 | section_code_marker |  | D6.7.6 | D6.7.6 |
| block:p822:010 | 822 | 10 | section_code_marker |  | D6.7.7 | D6.7.7 |
| block:p822:011 | 822 | 11 | section_code_marker |  | D6.7.8 | D6.7.8 |
| block:p822:012 | 822 | 12 | section_code_marker |  | D6.7.9 | D6.7.9 |
| block:p822:013 | 822 | 13 | section_code_marker |  | D6.7.10 | D6.7.10 |
| block:p823:000 | 823 | 0 | chapter_or_part_heading |  |  | Appendix D6 Pseudocode Definition |
| block:p823:001 | 823 | 1 | section_heading |  | D6.7 | D6.7 Miscellaneous helper procedures and functions |
| block:p823:002 | 823 | 2 | section_code_marker |  | D6.7.11 | D6.7.11 |
| block:p823:003 | 823 | 3 | section_code_marker |  | D6.7.12 | D6.7.12 |
| block:p823:004 | 823 | 4 | section_code_marker |  | D6.7.13 | D6.7.13 |
| block:p823:005 | 823 | 5 | section_code_marker |  | D6.7.14 | D6.7.14 |
| block:p823:006 | 823 | 6 | section_code_marker |  | D6.7.15 | D6.7.15 |
| block:p823:007 | 823 | 7 | section_code_marker |  | D6.7.16 | D6.7.16 |
| block:p823:008 | 823 | 8 | section_code_marker |  | D6.7.17 | D6.7.17 |
| block:p823:009 | 823 | 9 | section_code_marker |  | D6.7.18 | D6.7.18 |
| block:p823:010 | 823 | 10 | section_code_marker |  | D6.7.19 | D6.7.19 |
| block:p823:011 | 823 | 11 | section_code_marker |  | D6.7.20 | D6.7.20 |
| block:p824:000 | 824 | 0 | chapter_or_part_heading |  |  | Appendix D6 Pseudocode Definition |
| block:p824:001 | 824 | 1 | section_heading |  | D6.7 | D6.7 Miscellaneous helper procedures and functions |
| block:p824:002 | 824 | 2 | section_code_marker |  | D6.7.21 | D6.7.21 |
| block:p824:003 | 824 | 3 | section_code_marker |  | D6.7.22 | D6.7.22 |
| block:p824:004 | 824 | 4 | pseudocode_signature |  |  | boolean HaveDSPExt() |
| block:p824:005 | 824 | 5 | section_code_marker |  | D6.7.23 | D6.7.23 |
| block:p824:006 | 824 | 6 | pseudocode_signature |  |  | boolean HaveFPExt() |
| block:p824:007 | 824 | 7 | section_code_marker |  | D6.7.24 | D6.7.24 |
| block:p824:008 | 824 | 8 | section_code_marker |  | D6.7.25 | D6.7.25 |
| block:p824:009 | 824 | 9 | section_code_marker |  | D6.7.26 | D6.7.26 |
| block:p824:010 | 824 | 10 | section_code_marker |  | D6.7.27 | D6.7.27 |
| block:p824:011 | 824 | 11 | section_code_marker |  | D6.7.28 | D6.7.28 |
| block:p824:012 | 824 | 12 | section_code_marker |  | D6.7.29 | D6.7.29 |
| block:p824:013 | 824 | 13 | section_code_marker |  | D6.7.30 | D6.7.30 |
| block:p825:000 | 825 | 0 | chapter_or_part_heading |  |  | Appendix D6 Pseudocode Definition |
| block:p825:001 | 825 | 1 | section_heading |  | D6.7 | D6.7 Miscellaneous helper procedures and functions |
| block:p825:002 | 825 | 2 | section_code_marker |  | D6.7.31 | D6.7.31 |
| block:p825:003 | 825 | 3 | section_code_marker |  | D6.7.32 | D6.7.32 |
| block:p825:004 | 825 | 4 | section_code_marker |  | D6.7.33 | D6.7.33 |
| block:p825:005 | 825 | 5 | section_code_marker |  | D6.7.34 | D6.7.34 |
| block:p825:006 | 825 | 6 | section_code_marker |  | D6.7.35 | D6.7.35 |
| block:p825:007 | 825 | 7 | section_code_marker |  | D6.7.36 | D6.7.36 |
| block:p825:008 | 825 | 8 | section_code_marker |  | D6.7.37 | D6.7.37 |
| block:p825:009 | 825 | 9 | pseudocode_signature |  |  | bits(32) ThisInstr() |
| block:p825:010 | 825 | 10 | section_code_marker |  | D6.7.38 | D6.7.38 |
| block:p826:000 | 826 | 0 | chapter_or_part_heading |  |  | Appendix D6 Pseudocode Definition |
| block:p826:001 | 826 | 1 | section_heading |  | D6.7 | D6.7 Miscellaneous helper procedures and functions |
| block:p828:000 | 828 | 0 | chapter_or_part_heading |  |  | Appendix D7 Pseudocode Index |
| block:p828:001 | 828 | 1 | section_heading |  | D7.1 | D7.1 Pseudocode operators and keywords |
| block:p828:002 | 828 | 2 | section_code_marker |  | D7.1 | D7.1 |
| block:p828:003 | 828 | 3 | table_caption | Table D7-1 |  | Table D7-1 lists the pseudocode operators and keywords, and is an index to their descriptions: |
| block:p828:004 | 828 | 4 | table_caption | Table D7-1 |  | Table D7-1 Pseudocode operators and keywords |
| block:p829:000 | 829 | 0 | chapter_or_part_heading |  |  | Appendix D7 Pseudocode Index |
| block:p829:001 | 829 | 1 | section_heading |  | D7.1 | D7.1 Pseudocode operators and keywords |
| block:p829:002 | 829 | 2 | table_caption | Table D7-1 |  | Table D7-1 Pseudocode operators and keywords (continued) |
| block:p830:000 | 830 | 0 | chapter_or_part_heading |  |  | Appendix D7 Pseudocode Index |
| block:p830:001 | 830 | 1 | section_heading |  | D7.1 | D7.1 Pseudocode operators and keywords |
| block:p830:002 | 830 | 2 | table_caption | Table D7-1 |  | Table D7-1 Pseudocode operators and keywords (continued) |
| block:p831:000 | 831 | 0 | chapter_or_part_heading |  |  | Appendix D7 Pseudocode Index |
| block:p831:001 | 831 | 1 | section_heading |  | D7.2 | D7.2 Pseudocode functions and procedures |
| block:p831:002 | 831 | 2 | section_code_marker |  | D7.2 | D7.2 |
| block:p831:003 | 831 | 3 | table_caption | Table D7-2 |  | Table D7-2 lists the pseudocode functions and procedures used in this manual, and is an index to their descriptions: |
| block:p831:004 | 831 | 4 | table_caption | Table D7-2 |  | Table D7-2 Pseudocode functions and procedures |
| block:p832:000 | 832 | 0 | chapter_or_part_heading |  |  | Appendix D7 Pseudocode Index |
| block:p832:001 | 832 | 1 | section_heading |  | D7.2 | D7.2 Pseudocode functions and procedures |
| block:p832:002 | 832 | 2 | table_caption | Table D7-2 |  | Table D7-2 Pseudocode functions and procedures (continued) |
| block:p833:000 | 833 | 0 | chapter_or_part_heading |  |  | Appendix D7 Pseudocode Index |
| block:p833:001 | 833 | 1 | section_heading |  | D7.2 | D7.2 Pseudocode functions and procedures |
| block:p833:002 | 833 | 2 | table_caption | Table D7-2 |  | Table D7-2 Pseudocode functions and procedures (continued) |
| block:p834:000 | 834 | 0 | chapter_or_part_heading |  |  | Appendix D7 Pseudocode Index |
| block:p834:001 | 834 | 1 | section_heading |  | D7.2 | D7.2 Pseudocode functions and procedures |
| block:p834:002 | 834 | 2 | table_caption | Table D7-2 |  | Table D7-2 Pseudocode functions and procedures (continued) |
| block:p835:000 | 835 | 0 | chapter_or_part_heading |  |  | Appendix D7 Pseudocode Index |
| block:p835:001 | 835 | 1 | section_heading |  | D7.2 | D7.2 Pseudocode functions and procedures |
| block:p835:002 | 835 | 2 | table_caption | Table D7-2 |  | Table D7-2 Pseudocode functions and procedures (continued) |
| block:p836:000 | 836 | 0 | chapter_or_part_heading |  |  | Appendix D7 Pseudocode Index |
| block:p836:001 | 836 | 1 | section_heading |  | D7.2 | D7.2 Pseudocode functions and procedures |
| block:p836:002 | 836 | 2 | table_caption | Table D7-2 |  | Table D7-2 Pseudocode functions and procedures (continued) |
| block:p837:000 | 837 | 0 | chapter_or_part_heading |  |  | Appendix D7 Pseudocode Index |
| block:p837:001 | 837 | 1 | section_heading |  | D7.2 | D7.2 Pseudocode functions and procedures |
| block:p837:002 | 837 | 2 | table_caption | Table D7-2 |  | Table D7-2 Pseudocode functions and procedures (continued) |
| block:p838:000 | 838 | 0 | chapter_or_part_heading |  |  | Appendix D7 Pseudocode Index |
| block:p838:001 | 838 | 1 | section_heading |  | D7.2 | D7.2 Pseudocode functions and procedures |
| block:p838:002 | 838 | 2 | table_caption | Table D7-2 |  | Table D7-2 Pseudocode functions and procedures (continued) |
| block:p839:000 | 839 | 0 | chapter_or_part_heading |  |  | Appendix D7 Pseudocode Index |
| block:p839:001 | 839 | 1 | section_heading |  | D7.2 | D7.2 Pseudocode functions and procedures |
| block:p839:002 | 839 | 2 | table_caption | Table D7-2 |  | Table D7-2 Pseudocode functions and procedures (continued) |
| block:p840:000 | 840 | 0 | chapter_or_part_heading |  |  | Appendix D7 Pseudocode Index |
| block:p840:001 | 840 | 1 | section_heading |  | D7.2 | D7.2 Pseudocode functions and procedures |
| block:p842:000 | 842 | 0 | chapter_or_part_heading |  |  | Appendix D8 Register Index |
| block:p842:001 | 842 | 1 | section_heading |  | D8.1 | D8.1 Arm core registers |
| block:p842:002 | 842 | 2 | section_code_marker |  | D8.1 | D8.1 |
| block:p842:003 | 842 | 3 | table_caption | Table D8-1 |  | Table D8-1 provides an index to the main descriptions of the Arm core registers defined in Armv7-M. |
| block:p842:004 | 842 | 4 | table_caption | Table D8-1 |  | Table D8-1 Arm core register index |
| block:p843:000 | 843 | 0 | chapter_or_part_heading |  |  | Appendix D8 Register Index |
| block:p843:001 | 843 | 1 | section_heading |  | D8.2 | D8.2 Floating-point Extension registers |
| block:p843:002 | 843 | 2 | section_code_marker |  | D8.2 | D8.2 |
| block:p843:003 | 843 | 3 | section_code_marker |  | D8.2.1 | D8.2.1 |
| block:p843:004 | 843 | 4 | section_code_marker |  | D8.2.2 | D8.2.2 |
| block:p844:000 | 844 | 0 | chapter_or_part_heading |  |  | Appendix D8 Register Index |
| block:p844:001 | 844 | 1 | section_heading |  | D8.3 | D8.3 Memory mapped System registers |
| block:p844:002 | 844 | 2 | section_code_marker |  | D8.3 | D8.3 |
| block:p844:003 | 844 | 3 | table_caption | Table D8-2 |  | Table D8-2 provides an index to the main descriptions of the memory mapped system control registers defined in |
| block:p844:004 | 844 | 4 | table_caption | Table D8-2 |  | Table D8-2 Memory-mapped System register index |
| block:p845:000 | 845 | 0 | chapter_or_part_heading |  |  | Appendix D8 Register Index |
| block:p845:001 | 845 | 1 | section_heading |  | D8.3 | D8.3 Memory mapped System registers |
| block:p845:002 | 845 | 2 | table_caption | Table D8-2 |  | Table D8-2 Memory-mapped System register index (continued) |
| block:p846:000 | 846 | 0 | chapter_or_part_heading |  |  | Appendix D8 Register Index |
| block:p846:001 | 846 | 1 | section_heading |  | D8.3 | D8.3 Memory mapped System registers |
| block:p846:002 | 846 | 2 | table_caption | Table D8-2 |  | Table D8-2 Memory-mapped System register index (continued) |
| block:p847:000 | 847 | 0 | chapter_or_part_heading |  |  | Appendix D8 Register Index |
| block:p847:001 | 847 | 1 | section_heading |  | D8.4 | D8.4 Memory-mapped debug registers |
| block:p847:002 | 847 | 2 | section_code_marker |  | D8.4 | D8.4 |
| block:p847:003 | 847 | 3 | table_caption | Table D8-3 |  | Table D8-3 provides an index to the main descriptions of the memory mapped debug registers defined in the |
| block:p847:004 | 847 | 4 | chapter_or_part_heading |  |  | Appendix D1 Armv7-M CoreSight Infrastructure IDs. |
| block:p847:005 | 847 | 5 | table_caption | Table D8-3 |  | Table D8-3 Memory-mapped debug register index |
| block:p848:000 | 848 | 0 | chapter_or_part_heading |  |  | Appendix D8 Register Index |
| block:p848:001 | 848 | 1 | section_heading |  | D8.4 | D8.4 Memory-mapped debug registers |
| block:p848:002 | 848 | 2 | table_caption | Table D8-3 |  | Table D8-3 Memory-mapped debug register index (continued) |
| block:p849:000 | 849 | 0 | chapter_or_part_heading |  |  | Glossary |
| block:p850:000 | 850 | 0 | chapter_or_part_heading |  |  | Glossary |
| block:p851:000 | 851 | 0 | chapter_or_part_heading |  |  | Glossary |
| block:p852:000 | 852 | 0 | chapter_or_part_heading |  |  | Glossary |
| block:p853:000 | 853 | 0 | chapter_or_part_heading |  |  | Glossary |
| block:p854:000 | 854 | 0 | chapter_or_part_heading |  |  | Glossary |
| block:p855:000 | 855 | 0 | chapter_or_part_heading |  |  | Glossary |
| block:p856:000 | 856 | 0 | chapter_or_part_heading |  |  | Glossary |
| block:p857:000 | 857 | 0 | chapter_or_part_heading |  |  | Glossary |
| block:p858:000 | 858 | 0 | chapter_or_part_heading |  |  | Glossary |

## 14. Validation Report

```json
{
  "source_pdf_sha256_matches_manifest": true,
  "page_count_matches_manifest": true,
  "all_pages_have_page_index": true,
  "all_pages_have_fallback_chunk": true,
  "d4_context_correction_checks": {
    "Table D4-1": true,
    "Table D4-5": true,
    "Figure D4-2": true,
    "Figure D4-3": true,
    "Figure D4-5": true,
    "Figure D4-6": true,
    "Figure D4-7": true,
    "Figure D4-8": true,
    "Figure D4-9": true,
    "Figure D4-10": true,
    "Figure D4-11": true
  },
  "pseudocode_required_symbols_have_definition_routes": {
    "AddWithCarry()": [
      28
    ],
    "ASR_C()": [
      26
    ],
    "LSR_C()": [
      26,
      27,
      183
    ],
    "ROR_C()": [
      26
    ],
    "ALUWritePC()": [
      30
    ],
    "BXWritePC()": [
      30,
      31
    ],
    "ConditionPassed()": [
      178,
      822
    ]
  },
  "notes": [
    "Manifest stores routing, page/chunk ids, hashes, captions, and symbol metadata only; it intentionally does not copy full PDF body text.",
    "Same-page section boundary fixes are applied for Appendix D4 by local heading/caption order.",
    "Pseudocode routes now keep index_pages and definition_pages separately where a definition/reference page is available."
  ]
}
```

## 15. Machine-readable JSON

- JSON file: `Armv7-M_Architecture_Reference_Manual_Retrieval_Manifest.json`
- JSON sha256: `4077aa3becbe484c4601d8d8000311b7bd0c635fc8b7f1f780337c5f7206d9c6`