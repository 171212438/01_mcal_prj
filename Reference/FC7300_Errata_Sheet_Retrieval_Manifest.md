# FC7300 Errata Sheet Rev.4.8 - Engineering Retrieval Manifest

> Purpose: routing map for ChatGPT / RAG / Agent / engineering QA over the uploaded source PDF. The manifest stores page ranges, indexes, hashes, chunk IDs and retrieval keys; it does not replace the source PDF text.

## 1. Source Document

| Field | Value |
| --- | --- |
| doc_id | FC7300_ERRATA_V4_8 |
| file_name | FC7300_Errata_Sheet.pdf |
| title | FC7300 Errata Sheet |
| revision | 4.8 |
| document_code | ET-FC7300-V4.8-Y26M04 |
| confidentiality | Flagchip Confidential and Proprietary |
| page_count | 54|
| file_size_bytes | 1860120|
| file_sha256 | 1ed7bb53be7cfa055113c5e869b00f0c67127924a49069542bf801cdab1e11ca|
| manifest_json_sha256_excluding_self_field | 24de216b42f6596a0491cf09332e44ca85fb70a30eb2d972bf7ea239d426ec80|
| delivered_manifest_json_sha256 | 2a65905a73a1e2750fdf558334a5650db18b3e18d43c9c7dd9d2dae547ce1ccd|

## 2. Coverage Summary

| Metric | Value |
| --- | --- |
| coverage_level | document-region/section/page/table/visual-block/errata-item/synopsys-item/id-mapping/revision/topic/chunk-routing |
| complete_page_coverage | True |
| complete_retrieval_coverage | True |
| page_count | 54 |
| document_region_count | 7 |
| section_count | 53 |
| errata_item_count | 45 |
| device_errata_item_count | 21 |
| enet_synopsys_item_count | 24 |
| errata_id_mapping_count | 20 |
| table_count | 3 |
| visual_block_count | 4 |
| topic_route_count | 12 |
| revision_history_entry_count | 16 |
| page_index_count | 54 |
| page_fallback_chunk_count | 54 |
| chunk_count | 202 |
| missing_pages_from_page_index | [] |
| missing_pages_from_page_fallback_chunks | [] |
| pages_without_nonfallback_route | [] |
| range_model | overlapping page ranges allowed; page may map to multiple errata items/tables/visual blocks/sections |

## 3. Retrieval Policy
1. Known limitations, deviations, risks and workaround questions route to this Errata Sheet first.
2. When an item targets a module behavior or peripheral configuration, retrieve the full errata item page_range, not only the heading page.
3. When a page contains more than one erratum or a continuation plus a new heading, use the page_index multi-value mapping and item chunk_id to preserve overlap.
4. For ENET items, do not infer individual workaround availability from the summary table alone; use each item's workaround_type and workaround_preview.
5. For electrical, timing, package and pinout questions, route to FC7300 Data Sheet and cross-check this Errata Sheet before final engineering decisions.
6. For register bit fields, base addresses and detailed module behavior, route from the errata item to the FC7300 Reference Manual.

## 4. Document Region Index

| id | region | page_range | retrieval_use | chunk_id |
| --- | --- | --- | --- | --- |
| region_cover | Cover / Document Identity | 1 | title and revision route | chunk_region_cover |
| region_toc | Table of Contents | 2-3 | chapter, errata item, ENET Synopsys item routing | chunk_region_toc |
| region_introduction_summary | Introduction / Summary / Arm-related Errata | 4-5 | errata conventions, summary status, A/N meaning, high-level item list | chunk_region_introduction_summary |
| region_errata_id_mapping | Errata ID Mapping | 5-6 | previous-current errata ID cross-reference | chunk_region_errata_id_mapping |
| region_device_errata | Device Errata | 7-24 | detailed non-ENET errata descriptions and workarounds | chunk_region_device_errata |
| region_enet_errata | ENET Synopsys Errata | 25-53 | detailed ENET DWC_ether_qos limitations, consequences, workarounds and reproduction methods | chunk_region_enet_errata |
| region_revision_history | Revision History | 54 | document revision traceability | chunk_region_revision_history |

## 5. Errata Item Index

| section | item_id | module | page_range | severity | summary_status | workaround_type | title / summary | chunk_id |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 2.1 | ERR_BOOTROM_3523112 | BOOTROM | 7-8 |  | A | available | SCG registers restored to reset values after ROM boot-related Standby wakeup | chunk_erratum_ERR_BOOTROM_3523112 |
| 2.2 | ERR_CMU_3414113 | CMU | 8 |  | A | available | CMU error status flag may be cleared in period mode | chunk_erratum_ERR_CMU_3414113 |
| 2.3 | ERR_CMU_3415112 | CMU | 9 |  | A | available | MIS event may occur when disabling CMU at the sample point | chunk_erratum_ERR_CMU_3415112 |
| 2.4 | ERR_CPM_3515112 | CPM | 9-10 |  | A | available | CPM register may change unexpectedly after non-CPM PPB write | chunk_erratum_ERR_CPM_3515112 |
| 2.5 | ERR_Debug_3514112 | Debug | 10-11 |  | A | available | Debug mode reset may cause lockstep error | chunk_erratum_ERR_Debug_3514112 |
| 2.6 | ERR_Debug_3514113 | Debug | 11 |  | A | available | ROM table does not record external Arm components | chunk_erratum_ERR_Debug_3514113 |
| 2.7 | ERR_Debug_3615113 | Debug | 12 |  | A | available | JTAG-to-SWD switching may drive PTA10 low when PTA10 is ALT7 | chunk_erratum_ERR_Debug_3615113 |
| 2.8 | ERR_DMA_3614113 | DMA | 12-13 |  | A | available | DMA Monitor may incorrectly set DMA_MON_ERR_STATUS flags while DMA CFG registers are read | chunk_erratum_ERR_DMA_3614113 |
| 2.9 | ERR_FCSMU_3614114 | FCSMU | 14 |  | A | available | FCSMU handshake FSM may get stuck when reset occurs during FCSMU register read | chunk_erratum_ERR_FCSMU_3614114 |
| 2.10 | ERR_FLEXCAN_3519112 | FLEXCAN | 14-16 |  | A | available | Enhanced Rx FIFO may lose a frame when MB is locked or C/S write occurs | chunk_erratum_ERR_FLEXCAN_3519112 |
| 2.11 | ERR_FLEXCAN_3519113 | FLEXCAN | 16-17 |  | A | available | MB0-MB7 cannot be used for reception when Enhanced Rx FIFO is enabled | chunk_erratum_ERR_FLEXCAN_3519113 |
| 2.12 | ERR_INTM_3514114 | INTM | 17 |  | A | available | INTM inactive counter may stop counting at 1 | chunk_erratum_ERR_INTM_3514114 |
| 2.13 | ERR_Memory_3614115 | Memory | 18 |  | A | available | Backdoor access to CPU0 ITCM/DTCM during CPU0 Sleep or Deep Sleep has incorrect behavior | chunk_erratum_ERR_Memory_3614115 |
| 2.14 | ERR_MSC_3515113 | MSC | 18-19 |  | A | available | MSC may fail to receive consecutive upstream frames with short interframe interval | chunk_erratum_ERR_MSC_3515113 |
| 2.15 | ERR_RGM_3522113 | RGM | 19-20 |  | A | available | Chip may stay in repeated reset when RESET_B AON_CLK filter is enabled with certain RC value | chunk_erratum_ERR_RGM_3522113 |
| 2.16 | ERR_RGM_3614116 | RGM | 20 |  | A | available | Unexpected bus errors with CPUx core-only reset and delay reset | chunk_erratum_ERR_RGM_3614116 |
| 2.17 | ERR_RGM_3614117 | RGM | 21 |  | A | available | RGM timeout function cannot operate when system clock is lost | chunk_erratum_ERR_RGM_3614117 |
| 2.18 | ERR_SCG_3519115 | SCG | 21-22 |  | A | available | SCG may not record or respond to errors when DIVCORE and DIVBUS ratios are equal but not 1 | chunk_erratum_ERR_SCG_3519115 |
| 2.19 | ERR_SCG_3614118 | SCG | 22 |  | A | available | Unexpected SCG CRC errors when Automatic Trim and CRC are both enabled | chunk_erratum_ERR_SCG_3614118 |
| 2.20 | ERR_SCG_3715113 | SCG | 22-23 |  | A | available | Potential PLL lock failure due to asynchronous reset in pre-divider logic | chunk_erratum_ERR_SCG_3715113 |
| 2.21 | ERR_STCU_3614119 | STCU | 23-24 |  | A | available | Second consecutive PIN RESET may fail to trigger STCU self-test | chunk_erratum_ERR_STCU_3614119 |
| 2.22.1 | SYNOPSYS_4171346 | ENET | 25 | B2-Medium | A | available | Incorrect VLAN Tag Filter Fail Based Receive Queuing Ignores RA Bit of MAC_Packet_Filter Register | chunk_erratum_SYNOPSYS_4171346 |
| 2.22.2 | SYNOPSYS_3900281 | ENET | 25-27 | B2-Medium | A | available | MAC_System_Time_Higher_Word_Seconds Register Value Updated by DWC_ether_qos is Not Synchronized to the Transmit Timestamping Functions | chunk_erratum_SYNOPSYS_3900281 |
| 2.22.3 | SYNOPSYS_3876182 | ENET | 27-28 | B2-Medium | A | available | MAC Unable to Identify PTP SYNC and Follow_Up Messages with Peer Delay Reserved Multicast Address in the 802.1AS Mixed Mode Operation | chunk_erratum_SYNOPSYS_3876182 |
| 2.22.4 | SYNOPSYS_3873623 | ENET | 28-29 | B3-High | A | available | Un-Correctable FSM Timeout Safety Interrupt Incorrectly Generated for Long Waiting FSM States in the Normal Operation | chunk_erratum_SYNOPSYS_3873623 |
| 2.22.5 | SYNOPSYS_3683170 | ENET | 29-30 | B2-Medium | A | conditional_or_partially_unavailable | Incorrect Routing of Rx Packet or Incorrect Splitting of Header Payload When CDC Delay is Different in the Asynchronous FIFOs Between Receiver Clock and Application Clock | chunk_erratum_SYNOPSYS_3683170 |
| 2.22.6 | SYNOPSYS_3413311 | ENET | 30-32 | B2-Medium | A | available | Incorrect Handling of Application Bus Error in Certain Boundary Conditions | chunk_erratum_SYNOPSYS_3413311 |
| 2.22.7 | SYNOPSYS_3380358 | ENET | 32-33 | B2-Medium | A | not_required_per_source | Pre-Emptable Traffic is Incorrectly Blocked Even When the Available Express Traffic Cannot be Scheduled | chunk_erratum_SYNOPSYS_3380358 |
| 2.22.8 | SYNOPSYS_3379533 | ENET | 33-34 | B2-Medium | A | not_applicable | Larger Interpacket Gap When WRR Algorithm is Selected for Scheduling Packets from Transmit Queues | chunk_erratum_SYNOPSYS_3379533 |
| 2.22.9 | SYNOPSYS_3368939 | ENET | 34-35 | B2-Medium | A | available | Incorrect Packet Size Related Head-Of-Line Blocking Error When Gates of Gate Control List are Closed | chunk_erratum_SYNOPSYS_3368939 |
| 2.22.10 | SYNOPSYS_3340890 | ENET | 35-37 | B2-Medium | A | partial_or_mixed | Flexible PPS Output Incorrectly Generated on Target Time Error or When Fine Correction Method is Enabled in the External Timestamping Mode, and Sub-Nano Second not Supported in the Binary Rollover Mode | chunk_erratum_SYNOPSYS_3340890 |
| 2.22.11 | SYNOPSYS_3338201 | ENET | 37-38 | B2-Medium | A | available | Unintended CSR Byte Update due to Missing Byte-Enable Qualification | chunk_erratum_SYNOPSYS_3338201 |
| 2.22.12 | SYNOPSYS_3309847 | ENET | 38 | B2-Medium | A | conditional_or_partially_unavailable | MAC Incorrectly Discards the Received Packets When Preamble Byte Does not Precede SFD or SMD | chunk_erratum_SYNOPSYS_3309847 |
| 2.22.13 | SYNOPSYS_3294970 | ENET | 39-40 | B3-High | A | none | DMA Halts Operation or Incorrect or no Corrupt Packet on Detecting Uncorrectable Safety Error | chunk_erratum_SYNOPSYS_3294970 |
| 2.22.14 | SYNOPSYS_3290261 | ENET | 40-41 | B2-Medium | A | available | Scheduled Transmit Packet not Sent in the Allotted Slot or the Remaining Fragment of a Preempted Packet Incorrectly Dropped due to Scheduling Timeout in the EST GCL | chunk_erratum_SYNOPSYS_3290261 |
| 2.22.15 | SYNOPSYS_3290231 | ENET | 41-42 | B2-Medium | A | available | Transmit MMC Counters Incorrectly Updated for Frame Preemption Packets When the Accumulated Byte Counter Overruns | chunk_erratum_SYNOPSYS_3290231 |
| 2.22.16 | SYNOPSYS_3288309 | ENET | 42-43 | B2-Medium | A | available | Transmission Status not Updated in the Status Register for Back-to-Back Frame Preemption Verify or Respond Packets | chunk_erratum_SYNOPSYS_3288309 |
| 2.22.17 | SYNOPSYS_6129927 | ENET | 43-44 | B2-Medium | A | available | Last Instruction Index Status of Flexible Receive Parser Updated in Incorrect Field of the Receive Descriptor | chunk_erratum_SYNOPSYS_6129927 |
| 2.22.18 | SYNOPSYS_3275809 | ENET | 44-45 | B1-Low | A | not_applicable | Incorrect Description of MAC_Address0_High Register in the Databook | chunk_erratum_SYNOPSYS_3275809 |
| 2.22.19 | SYNOPSYS_4974260 | ENET | 45-46 | B2-Medium | A | available | DMA Incorrectly Fetches Invalid Descriptors When Tail Pointer is Updated with Same Address | chunk_erratum_SYNOPSYS_4974260 |
| 2.22.20 | SYNOPSYS_5121311 | ENET | 46-47 | B2-Medium | A | available | IEEE 802.1Qav CBS Algorithm Does Not Include Minimum IPG of Packet in Credit Computation | chunk_erratum_SYNOPSYS_5121311 |
| 2.22.21 | SYNOPSYS_5584644 | ENET | 47-49 | B2-Medium | A | available | Extraneous Transmit IPG when EST Feature Enabled | chunk_erratum_SYNOPSYS_5584644 |
| 2.22.22 | SYNOPSYS_5575379 | ENET | 49-50 | B2-Medium | A | available | Incorrect Execution of EST GCL Iterations When Extended Gate Control Enabled | chunk_erratum_SYNOPSYS_5575379 |
| 2.22.23 | SYNOPSYS_5938448 | ENET | 51-52 | B2-Medium | A | available | Receive DMA-MTL Interface Halts When Descriptor is not Available for Timestamp Status Write | chunk_erratum_SYNOPSYS_5938448 |
| 2.22.24 | SYNOPSYS_3542857 | ENET | 52-53 | B2-Medium | A | available | Gate Control List Switching is Incorrect for Intermediate Cycles When CTR is Less Than GCL Execution Time | chunk_erratum_SYNOPSYS_3542857 |

## 6. ENET Synopsys Workaround Type Index

| section | Synopsys ID | page_range | severity | workaround_type | status_meaning | title |
| --- | --- | --- | --- | --- | --- | --- |
| 2.22.1 | 4171346 | 25 | B2-Medium | available | Workaround or software mitigation available | Incorrect VLAN Tag Filter Fail Based Receive Queuing Ignores RA Bit of MAC_Packet_Filter Register |
| 2.22.2 | 3900281 | 25-27 | B2-Medium | available | Workaround or software mitigation available | MAC_System_Time_Higher_Word_Seconds Register Value Updated by DWC_ether_qos is Not Synchronized to the Transmit Timestamping Functions |
| 2.22.3 | 3876182 | 27-28 | B2-Medium | available | Workaround or software mitigation available | MAC Unable to Identify PTP SYNC and Follow_Up Messages with Peer Delay Reserved Multicast Address in the 802.1AS Mixed Mode Operation |
| 2.22.4 | 3873623 | 28-29 | B3-High | available | Workaround or software mitigation available | Un-Correctable FSM Timeout Safety Interrupt Incorrectly Generated for Long Waiting FSM States in the Normal Operation |
| 2.22.5 | 3683170 | 29-30 | B2-Medium | conditional_or_partially_unavailable | Conditional mitigation; source says no workaround for some cases | Incorrect Routing of Rx Packet or Incorrect Splitting of Header Payload When CDC Delay is Different in the Asynchronous FIFOs Between Receiver Clock and Application Clock |
| 2.22.6 | 3413311 | 30-32 | B2-Medium | available | Workaround or software mitigation available | Incorrect Handling of Application Bus Error in Certain Boundary Conditions |
| 2.22.7 | 3380358 | 32-33 | B2-Medium | not_required_per_source | Workaround not required per item text | Pre-Emptable Traffic is Incorrectly Blocked Even When the Available Express Traffic Cannot be Scheduled |
| 2.22.8 | 3379533 | 33-34 | B2-Medium | not_applicable | Workaround not applicable per item text | Larger Interpacket Gap When WRR Algorithm is Selected for Scheduling Packets from Transmit Queues |
| 2.22.9 | 3368939 | 34-35 | B2-Medium | available | Workaround or software mitigation available | Incorrect Packet Size Related Head-Of-Line Blocking Error When Gates of Gate Control List are Closed |
| 2.22.10 | 3340890 | 35-37 | B2-Medium | partial_or_mixed | Some workaround text available; one or more subcases are marked Not Applicable | Flexible PPS Output Incorrectly Generated on Target Time Error or When Fine Correction Method is Enabled in the External Timestamping Mode, and Sub-Nano Second not Supported in the Binary Rollover Mode |
| 2.22.11 | 3338201 | 37-38 | B2-Medium | available | Workaround or software mitigation available | Unintended CSR Byte Update due to Missing Byte-Enable Qualification |
| 2.22.12 | 3309847 | 38 | B2-Medium | conditional_or_partially_unavailable | Conditional mitigation; source says no workaround for some cases | MAC Incorrectly Discards the Received Packets When Preamble Byte Does not Precede SFD or SMD |
| 2.22.13 | 3294970 | 39-40 | B3-High | none | No workaround in item text | DMA Halts Operation or Incorrect or no Corrupt Packet on Detecting Uncorrectable Safety Error |
| 2.22.14 | 3290261 | 40-41 | B2-Medium | available | Workaround or software mitigation available | Scheduled Transmit Packet not Sent in the Allotted Slot or the Remaining Fragment of a Preempted Packet Incorrectly Dropped due to Scheduling Timeout in the EST GCL |
| 2.22.15 | 3290231 | 41-42 | B2-Medium | available | Workaround or software mitigation available | Transmit MMC Counters Incorrectly Updated for Frame Preemption Packets When the Accumulated Byte Counter Overruns |
| 2.22.16 | 3288309 | 42-43 | B2-Medium | available | Workaround or software mitigation available | Transmission Status not Updated in the Status Register for Back-to-Back Frame Preemption Verify or Respond Packets |
| 2.22.17 | 6129927 | 43-44 | B2-Medium | available | Workaround or software mitigation available | Last Instruction Index Status of Flexible Receive Parser Updated in Incorrect Field of the Receive Descriptor |
| 2.22.18 | 3275809 | 44-45 | B1-Low | not_applicable | Workaround not applicable per item text | Incorrect Description of MAC_Address0_High Register in the Databook |
| 2.22.19 | 4974260 | 45-46 | B2-Medium | available | Workaround or software mitigation available | DMA Incorrectly Fetches Invalid Descriptors When Tail Pointer is Updated with Same Address |
| 2.22.20 | 5121311 | 46-47 | B2-Medium | available | Workaround or software mitigation available | IEEE 802.1Qav CBS Algorithm Does Not Include Minimum IPG of Packet in Credit Computation |
| 2.22.21 | 5584644 | 47-49 | B2-Medium | available | Workaround or software mitigation available | Extraneous Transmit IPG when EST Feature Enabled |
| 2.22.22 | 5575379 | 49-50 | B2-Medium | available | Workaround or software mitigation available | Incorrect Execution of EST GCL Iterations When Extended Gate Control Enabled |
| 2.22.23 | 5938448 | 51-52 | B2-Medium | available | Workaround or software mitigation available | Receive DMA-MTL Interface Halts When Descriptor is not Available for Timestamp Status Write |
| 2.22.24 | 3542857 | 52-53 | B2-Medium | available | Workaround or software mitigation available | Gate Control List Switching is Incorrect for Intermediate Cycles When CTR is Less Than GCL Execution Time |

## 7. Errata ID Mapping - Previous vs Current

| Previous ID | Current ID | page_range | chunk_id |
| --- | --- | --- | --- |
| ERR_BOOTROM_001 | ERR_BOOTROM_3523112 | 6 | chunk_mapping_ERR_BOOTROM_001_to_ERR_BOOTROM_3523112 |
| ERR_CMU_001 | ERR_CMU_3414113 | 6 | chunk_mapping_ERR_CMU_001_to_ERR_CMU_3414113 |
| ERR_CMU_002 | ERR_CMU_3415112 | 6 | chunk_mapping_ERR_CMU_002_to_ERR_CMU_3415112 |
| ERR_CPM_001 | ERR_CPM_3515112 | 6 | chunk_mapping_ERR_CPM_001_to_ERR_CPM_3515112 |
| ERR_Debug_001 | ERR_Debug_3514112 | 6 | chunk_mapping_ERR_Debug_001_to_ERR_Debug_3514112 |
| ERR_Debug_002 | ERR_Debug_3514113 | 6 | chunk_mapping_ERR_Debug_002_to_ERR_Debug_3514113 |
| ERR_Debug_003 | ERR_Debug_3615113 | 6 | chunk_mapping_ERR_Debug_003_to_ERR_Debug_3615113 |
| ERR_DMA_001 | ERR_DMA_3614113 | 6 | chunk_mapping_ERR_DMA_001_to_ERR_DMA_3614113 |
| ERR_FCSMU_001 | ERR_FCSMU_3614114 | 6 | chunk_mapping_ERR_FCSMU_001_to_ERR_FCSMU_3614114 |
| ERR_FLEXCAN_001 | ERR_FLEXCAN_3519112 | 6 | chunk_mapping_ERR_FLEXCAN_001_to_ERR_FLEXCAN_3519112 |
| ERR_FLEXCAN_002 | ERR_FLEXCAN_3519113 | 6 | chunk_mapping_ERR_FLEXCAN_002_to_ERR_FLEXCAN_3519113 |
| ERR_INTM_001 | ERR_INTM_3514114 | 6 | chunk_mapping_ERR_INTM_001_to_ERR_INTM_3514114 |
| ERR_Memory_001 | ERR_Memory_3614115 | 6 | chunk_mapping_ERR_Memory_001_to_ERR_Memory_3614115 |
| ERR_MSC_001 | ERR_MSC_3515113 | 6 | chunk_mapping_ERR_MSC_001_to_ERR_MSC_3515113 |
| ERR_RGM_001 | ERR_RGM_3522113 | 6 | chunk_mapping_ERR_RGM_001_to_ERR_RGM_3522113 |
| ERR_RGM_002 | ERR_RGM_3614116 | 6 | chunk_mapping_ERR_RGM_002_to_ERR_RGM_3614116 |
| ERR_RGM_003 | ERR_RGM_3614117 | 6 | chunk_mapping_ERR_RGM_003_to_ERR_RGM_3614117 |
| ERR_SCG_001 | ERR_SCG_3519115 | 6 | chunk_mapping_ERR_SCG_001_to_ERR_SCG_3519115 |
| ERR_SCG_002 | ERR_SCG_3614118 | 6 | chunk_mapping_ERR_SCG_002_to_ERR_SCG_3614118 |
| ERR_STCU_001 | ERR_STCU_3614119 | 6 | chunk_mapping_ERR_STCU_001_to_ERR_STCU_3614119 |

## 8. Table and Visual Block Index

### 8.1 Table Index
| table_id | label | title | page_range | chunk_id |
| --- | --- | --- | --- | --- |
| FC7300_ERRATA_table_summary | Unnumbered Summary Table | Identified device limitations summary | 4-5 | chunk_table_summary |
| FC7300_ERRATA_table_001 | Table 1 | Errata ID Mapping | 6 | chunk_table_errata_id_mapping |
| FC7300_ERRATA_table_revision_history | Revision History Table | Revision History | 54 | chunk_table_revision_history |

### 8.2 Visual Block Index
| visual_id | title | page_range | related_items | chunk_id |
| --- | --- | --- | --- | --- |
| visual_CMU_period_counter_clear_issue | CMU period counter / flag clear issue diagram | 8 | ERR_CMU_3414113 | chunk_visual_CMU_period_counter_clear_issue |
| visual_FLEXCAN_enhanced_rx_fifo_affected_mbs | FLEXCAN Enhanced Rx FIFO affected MBs table/diagram | 15 | ERR_FLEXCAN_3519112 | chunk_visual_FLEXCAN_enhanced_rx_fifo_affected_mbs |
| visual_MSC_interframe_waveform | MSC upstream interframe waveform diagram | 18 | ERR_MSC_3515113 | chunk_visual_MSC_interframe_waveform |
| visual_MSC_SPI_LU_workaround_path | MSC workaround using SPI, LU, GPIO and TRGSEL block diagram | 19 | ERR_MSC_3515113 | chunk_visual_MSC_SPI_LU_workaround_path |

## 9. Module Cross-check Map

| module | page_range | errata_refs | rule |
| --- | --- | --- | --- |
| BOOTROM | 7-8 | ERR_BOOTROM_3523112 7-8 | Any engineering answer involving BOOTROM behavior, configuration, safety, reset, low-power, debug, timing or workaround decisions must check these errata first. |
| CMU | 8-9 | ERR_CMU_3414113 8, ERR_CMU_3415112 9 | Any engineering answer involving CMU behavior, configuration, safety, reset, low-power, debug, timing or workaround decisions must check these errata first. |
| CPM | 9-10 | ERR_CPM_3515112 9-10 | Any engineering answer involving CPM behavior, configuration, safety, reset, low-power, debug, timing or workaround decisions must check these errata first. |
| DMA | 12-13 | ERR_DMA_3614113 12-13 | Any engineering answer involving DMA behavior, configuration, safety, reset, low-power, debug, timing or workaround decisions must check these errata first. |
| Debug | 10-12 | ERR_Debug_3514112 10-11, ERR_Debug_3514113 11, ERR_Debug_3615113 12 | Any engineering answer involving Debug behavior, configuration, safety, reset, low-power, debug, timing or workaround decisions must check these errata first. |
| ENET | 25-53 | SYNOPSYS_4171346 25, SYNOPSYS_3900281 25-27, SYNOPSYS_3876182 27-28, SYNOPSYS_3873623 28-29, SYNOPSYS_3683170 29-30, SYNOPSYS_3413311 30-32, SYNOPSYS_3380358 32-33, SYNOPSYS_3379533 33-34, SYNOPSYS_3368939 34-35, SYNOPSYS_3340890 35-37, SYNOPSYS_3338201 37-38, SYNOPSYS_3309847 38, SYNOPSYS_3294970 39-40, SYNOPSYS_3290261 40-41, SYNOPSYS_3290231 41-42, SYNOPSYS_3288309 42-43, SYNOPSYS_6129927 43-44, SYNOPSYS_3275809 44-45, SYNOPSYS_4974260 45-46, SYNOPSYS_5121311 46-47, SYNOPSYS_5584644 47-49, SYNOPSYS_5575379 49-50, SYNOPSYS_5938448 51-52, SYNOPSYS_3542857 52-53 | Any engineering answer involving ENET behavior, configuration, safety, reset, low-power, debug, timing or workaround decisions must check these errata first. |
| FCSMU | 14 | ERR_FCSMU_3614114 14 | Any engineering answer involving FCSMU behavior, configuration, safety, reset, low-power, debug, timing or workaround decisions must check these errata first. |
| FLEXCAN | 14-17 | ERR_FLEXCAN_3519112 14-16, ERR_FLEXCAN_3519113 16-17 | Any engineering answer involving FLEXCAN behavior, configuration, safety, reset, low-power, debug, timing or workaround decisions must check these errata first. |
| INTM | 17 | ERR_INTM_3514114 17 | Any engineering answer involving INTM behavior, configuration, safety, reset, low-power, debug, timing or workaround decisions must check these errata first. |
| MSC | 18-19 | ERR_MSC_3515113 18-19 | Any engineering answer involving MSC behavior, configuration, safety, reset, low-power, debug, timing or workaround decisions must check these errata first. |
| Memory | 18 | ERR_Memory_3614115 18 | Any engineering answer involving Memory behavior, configuration, safety, reset, low-power, debug, timing or workaround decisions must check these errata first. |
| RGM | 19-21 | ERR_RGM_3522113 19-20, ERR_RGM_3614116 20, ERR_RGM_3614117 21 | Any engineering answer involving RGM behavior, configuration, safety, reset, low-power, debug, timing or workaround decisions must check these errata first. |
| SCG | 21-23 | ERR_SCG_3519115 21-22, ERR_SCG_3614118 22, ERR_SCG_3715113 22-23 | Any engineering answer involving SCG behavior, configuration, safety, reset, low-power, debug, timing or workaround decisions must check these errata first. |
| STCU | 23-24 | ERR_STCU_3614119 23-24 | Any engineering answer involving STCU behavior, configuration, safety, reset, low-power, debug, timing or workaround decisions must check these errata first. |

## 10. Topic Route Index

| topic | page_range | primary_errata | keywords |
| --- | --- | --- | --- |
| bootrom_standby_scg_register_restore | 7-8 | ERR_BOOTROM_3523112 | BootROM, Secure Boot, ISP, Standby wakeup, SCG_CCR, SCG_PLL0CSR |
| cmu_flag_clear_or_mis_event | 8-9 | ERR_CMU_3414113, ERR_CMU_3415112 | CMU, MIS, LOC, period mode, SAMPLE, REF_WINDOW |
| cpm_ppb_register_side_effect | 9-10 | ERR_CPM_3515112 | CPM, PPB, dummy read, 0xE0080020 |
| debug_lockstep_rom_table_jtag_swd | 10-12 | ERR_Debug_3514112, ERR_Debug_3514113, ERR_Debug_3615113 | debug, DWT, DWT_CYCCNT, ROM table, CoreSight, JTAG, SWD, PTA10 |
| dma_monitor_dma_cfg_reads | 12-13 | ERR_DMA_3614113 | DMA Monitor, DMA_MON_ERR_STATUS, DMA_CFG, transfer |
| flexcan_enhanced_rx_fifo | 14-17 | ERR_FLEXCAN_3519112, ERR_FLEXCAN_3519113 | FLEXCAN, Enhanced Rx FIFO, message buffer, MB0-MB7, C/S |
| memory_cpu0_tcm_backdoor_sleep | 18 | ERR_Memory_3614115 | CPU0, ITCM, DTCM, Sleep, Deep Sleep, ECC, CSC0_CCM0_CFG |
| msc_upstream_short_interframe | 18-19 | ERR_MSC_3515113 | MSC, upstream, interframe, SPI, LU, TRGSEL |
| rgm_reset_timeout_core_only_delay | 19-21 | ERR_RGM_3522113, ERR_RGM_3614116, ERR_RGM_3614117 | RGM, RESET_B, AON_CLK, core-only reset, delay reset, timeout, system clock lost |
| scg_crc_autotrim_pll_predivider | 21-23 | ERR_SCG_3519115, ERR_SCG_3614118, ERR_SCG_3715113 | SCG, DIVCORE, DIVBUS, CRC, Automatic Trim, PLL, PREDIV, FOSC bypass |
| stcu_pin_reset_self_test | 23-24 | ERR_STCU_3614119 | STCU, PIN RESET, self-test, LBIST, MBIST, RST_TRIG |
| enet_vlan_ptp_dma_est_mtl_mmc | 25-53 | SYNOPSYS_4171346, SYNOPSYS_3900281, SYNOPSYS_3876182, SYNOPSYS_3873623, SYNOPSYS_3683170, SYNOPSYS_3413311, SYNOPSYS_3380358, SYNOPSYS_3379533, SYNOPSYS_3368939, SYNOPSYS_3340890, SYNOPSYS_3338201, SYNOPSYS_3309847, SYNOPSYS_3294970, SYNOPSYS_3290261, SYNOPSYS_3290231, SYNOPSYS_3288309, SYNOPSYS_6129927, SYNOPSYS_3275809, SYNOPSYS_4974260, SYNOPSYS_5121311, SYNOPSYS_5584644, SYNOPSYS_5575379, SYNOPSYS_5938448, SYNOPSYS_3542857 | ENET, DWC_ether_qos, VLAN, PTP, DMA, MTL, EST, GCL, MMC, CBS, timestamp |

## 11. Revision History Index

| revision | date | page_range | changes | chunk_id |
| --- | --- | --- | --- | --- |
| 1.0 | 2024/03/22 | 54 | Official release | chunk_revision_1_0 |
| 2.0 | 2024/04/24 | 54 | Added errata ERR_CPM_001 and ERR_MSC_001 | chunk_revision_2_0 |
| 3.0 | 2024/08/22 | 54 | Added ERR_FLEXCAN_001, ERR_FELXCAN_002 and ERR_SCG_001 | chunk_revision_3_0 |
| 3.1 | 2024/09/18 | 54 | Updated workaround description in Section 2.9 ERR_FLEXCAN_001 | chunk_revision_3_1 |
| 3.2 | 2024/11/05 | 54 | Updated description in Section 2.9 ERR_FLEXCAN_001 | chunk_revision_3_2 |
| 3.3 | 2024/11/28 | 54 | Added ERR_RGM_001 | chunk_revision_3_3 |
| 3.4 | 2024/12/16 | 54 | Added item 4 to Note in Section 2.6 ERR_CPM_001; added ERR_BOOTROM_001 | chunk_revision_3_4 |
| 4.0 | 2025/03/10 | 54 | Added ERR_SCG_002, ERR_DMA_001 and ERR_STCU_001 | chunk_revision_4_0 |
| 4.1 | 2025/03/20 | 54 | Added ERR_RGM_002 and ERR_FCSMU_001 | chunk_revision_4_1 |
| 4.2 | 2025/03/24 | 54 | Added ERR_RGM_003 and ERR_Memory_001 | chunk_revision_4_2 |
| 4.3 | 2025/04/13 | 54 | Added ENET erratum Synopsys ID 6129927 | chunk_revision_4_3 |
| 4.4 | 2025/04/22 | 54 | Added ENET errata Synopsys IDs 3630627, 3340878, 3275809, 4974260, 5121311, 5584644, and 5575379 | chunk_revision_4_4 |
| 4.5 | 2025/04/27 | 54 | Removed ENET errata 3630627 and 3340878 because impacted configurations are not supported; added ERR_Debug_003 | chunk_revision_4_5 |
| 4.6 | 2025/06/10 | 54 | Sorted errata alphabetically, added Chinese descriptions, fixed typos in ERR_Debug_001, editorial changes | chunk_revision_4_6 |
| 4.7 | 2025/12/12 | 54 | Added ENET errata Synopsys IDs 5938448 and 3542857 | chunk_revision_4_7 |
| 4.8 | 2026/04/20 | 54 | Added ERR_SCG_3715113; updated all errata IDs for consistency across chip variants and referenced Section 1.4 ID mapping table | chunk_revision_4_8 |

## 12. Full Page Coverage Index

Each PDF page has a fallback chunk and may also route to document regions, sections, errata items, tables, visual blocks and revision-history entries. Multiple values are intentional and preserve cross-page/overlap coverage.

| page | regions | sections | errata_on_page | tables | visual_blocks | revisions | fallback_chunk_id | text_sha256 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | region_cover | [] | [] | [] | [] | [] | chunk_page_FC7300_ERRATA_V4_8_001 | ab588036f2fce726 |
| 2 | region_toc | [] | [] | [] | [] | [] | chunk_page_FC7300_ERRATA_V4_8_002 | 448eb9e4216555c9 |
| 3 | region_toc | [] | [] | [] | [] | [] | chunk_page_FC7300_ERRATA_V4_8_003 | 3622aeebea6fb532 |
| 4 | region_introduction_summary | 1, 1.1, 1.2 | [] | FC7300_ERRATA_table_summary | [] | [] | chunk_page_FC7300_ERRATA_V4_8_004 | 8a2429cac973b32b |
| 5 | region_introduction_summary, region_errata_id_mapping | 1, 1.2, 1.3, 1.4 | [] | FC7300_ERRATA_table_summary | [] | [] | chunk_page_FC7300_ERRATA_V4_8_005 | 863c1fcdff2a8cb0 |
| 6 | region_errata_id_mapping | 1, 1.4 | [] | FC7300_ERRATA_table_001 | [] | [] | chunk_page_FC7300_ERRATA_V4_8_006 | 3e8a9a167f29385e |
| 7 | region_device_errata | 2, 2.1 | ERR_BOOTROM_3523112 | [] | [] | [] | chunk_page_FC7300_ERRATA_V4_8_007 | c813ac6f68e04abe |
| 8 | region_device_errata | 2, 2.1, 2.2 | ERR_BOOTROM_3523112, ERR_CMU_3414113 | [] | visual_CMU_period_counter_clear_issue | [] | chunk_page_FC7300_ERRATA_V4_8_008 | 11e2ef1c155e253e |
| 9 | region_device_errata | 2, 2.3, 2.4 | ERR_CMU_3415112, ERR_CPM_3515112 | [] | [] | [] | chunk_page_FC7300_ERRATA_V4_8_009 | 3e459218811d59ff |
| 10 | region_device_errata | 2, 2.4, 2.5 | ERR_CPM_3515112, ERR_Debug_3514112 | [] | [] | [] | chunk_page_FC7300_ERRATA_V4_8_010 | fb6221296264f40c |
| 11 | region_device_errata | 2, 2.5, 2.6 | ERR_Debug_3514112, ERR_Debug_3514113 | [] | [] | [] | chunk_page_FC7300_ERRATA_V4_8_011 | ac7b5fd00088abc1 |
| 12 | region_device_errata | 2, 2.7, 2.8 | ERR_Debug_3615113, ERR_DMA_3614113 | [] | [] | [] | chunk_page_FC7300_ERRATA_V4_8_012 | 4022b69687e02975 |
| 13 | region_device_errata | 2, 2.8 | ERR_DMA_3614113 | [] | [] | [] | chunk_page_FC7300_ERRATA_V4_8_013 | 7041329297a7d9de |
| 14 | region_device_errata | 2, 2.9, 2.10 | ERR_FCSMU_3614114, ERR_FLEXCAN_3519112 | [] | [] | [] | chunk_page_FC7300_ERRATA_V4_8_014 | 96659fc110ed61e0 |
| 15 | region_device_errata | 2, 2.10 | ERR_FLEXCAN_3519112 | [] | visual_FLEXCAN_enhanced_rx_fifo_affected_mbs | [] | chunk_page_FC7300_ERRATA_V4_8_015 | a58a45481b16d005 |
| 16 | region_device_errata | 2, 2.10, 2.11 | ERR_FLEXCAN_3519112, ERR_FLEXCAN_3519113 | [] | [] | [] | chunk_page_FC7300_ERRATA_V4_8_016 | 1bb586834e103107 |
| 17 | region_device_errata | 2, 2.11, 2.12 | ERR_FLEXCAN_3519113, ERR_INTM_3514114 | [] | [] | [] | chunk_page_FC7300_ERRATA_V4_8_017 | 9a69147b10b85924 |
| 18 | region_device_errata | 2, 2.13, 2.14 | ERR_Memory_3614115, ERR_MSC_3515113 | [] | visual_MSC_interframe_waveform | [] | chunk_page_FC7300_ERRATA_V4_8_018 | 0c4f28c2f21d03a9 |
| 19 | region_device_errata | 2, 2.14, 2.15 | ERR_MSC_3515113, ERR_RGM_3522113 | [] | visual_MSC_SPI_LU_workaround_path | [] | chunk_page_FC7300_ERRATA_V4_8_019 | 17dccdcd99d1d6d6 |
| 20 | region_device_errata | 2, 2.15, 2.16 | ERR_RGM_3522113, ERR_RGM_3614116 | [] | [] | [] | chunk_page_FC7300_ERRATA_V4_8_020 | a23998d822eb0ff1 |
| 21 | region_device_errata | 2, 2.17, 2.18 | ERR_RGM_3614117, ERR_SCG_3519115 | [] | [] | [] | chunk_page_FC7300_ERRATA_V4_8_021 | 97e48771e242357e |
| 22 | region_device_errata | 2, 2.18, 2.19, 2.20 | ERR_SCG_3519115, ERR_SCG_3614118, ERR_SCG_3715113 | [] | [] | [] | chunk_page_FC7300_ERRATA_V4_8_022 | 0b0a53507762b457 |
| 23 | region_device_errata | 2, 2.20, 2.21 | ERR_SCG_3715113, ERR_STCU_3614119 | [] | [] | [] | chunk_page_FC7300_ERRATA_V4_8_023 | 986b7147722622b9 |
| 24 | region_device_errata | 2, 2.21 | ERR_STCU_3614119 | [] | [] | [] | chunk_page_FC7300_ERRATA_V4_8_024 | c7ac5903a39e2eba |
| 25 | region_enet_errata | 2, 2.22, 2.22.1, 2.22.2 | SYNOPSYS_4171346, SYNOPSYS_3900281 | [] | [] | [] | chunk_page_FC7300_ERRATA_V4_8_025 | 902ef2c12f342f20 |
| 26 | region_enet_errata | 2, 2.22, 2.22.2 | SYNOPSYS_3900281 | [] | [] | [] | chunk_page_FC7300_ERRATA_V4_8_026 | 02a33084f57917ef |
| 27 | region_enet_errata | 2, 2.22, 2.22.2, 2.22.3 | SYNOPSYS_3900281, SYNOPSYS_3876182 | [] | [] | [] | chunk_page_FC7300_ERRATA_V4_8_027 | aed11b2cec3c08c2 |
| 28 | region_enet_errata | 2, 2.22, 2.22.3, 2.22.4 | SYNOPSYS_3876182, SYNOPSYS_3873623 | [] | [] | [] | chunk_page_FC7300_ERRATA_V4_8_028 | cd4834764d835845 |
| 29 | region_enet_errata | 2, 2.22, 2.22.4, 2.22.5 | SYNOPSYS_3873623, SYNOPSYS_3683170 | [] | [] | [] | chunk_page_FC7300_ERRATA_V4_8_029 | 06e645101e824305 |
| 30 | region_enet_errata | 2, 2.22, 2.22.5, 2.22.6 | SYNOPSYS_3683170, SYNOPSYS_3413311 | [] | [] | [] | chunk_page_FC7300_ERRATA_V4_8_030 | 59cda783dd2be9d1 |
| 31 | region_enet_errata | 2, 2.22, 2.22.6 | SYNOPSYS_3413311 | [] | [] | [] | chunk_page_FC7300_ERRATA_V4_8_031 | d5c8ecb9fa943389 |
| 32 | region_enet_errata | 2, 2.22, 2.22.6, 2.22.7 | SYNOPSYS_3413311, SYNOPSYS_3380358 | [] | [] | [] | chunk_page_FC7300_ERRATA_V4_8_032 | e6732ca8b13624e5 |
| 33 | region_enet_errata | 2, 2.22, 2.22.7, 2.22.8 | SYNOPSYS_3380358, SYNOPSYS_3379533 | [] | [] | [] | chunk_page_FC7300_ERRATA_V4_8_033 | 67d74a1100a45b92 |
| 34 | region_enet_errata | 2, 2.22, 2.22.8, 2.22.9 | SYNOPSYS_3379533, SYNOPSYS_3368939 | [] | [] | [] | chunk_page_FC7300_ERRATA_V4_8_034 | 87146943d1b09b8d |
| 35 | region_enet_errata | 2, 2.22, 2.22.9, 2.22.10 | SYNOPSYS_3368939, SYNOPSYS_3340890 | [] | [] | [] | chunk_page_FC7300_ERRATA_V4_8_035 | 81e5856879cdb57e |
| 36 | region_enet_errata | 2, 2.22, 2.22.10 | SYNOPSYS_3340890 | [] | [] | [] | chunk_page_FC7300_ERRATA_V4_8_036 | acd3f0750fecc373 |
| 37 | region_enet_errata | 2, 2.22, 2.22.10, 2.22.11 | SYNOPSYS_3340890, SYNOPSYS_3338201 | [] | [] | [] | chunk_page_FC7300_ERRATA_V4_8_037 | bee340033fda2e48 |
| 38 | region_enet_errata | 2, 2.22, 2.22.11, 2.22.12 | SYNOPSYS_3338201, SYNOPSYS_3309847 | [] | [] | [] | chunk_page_FC7300_ERRATA_V4_8_038 | 7d5000befc6349a5 |
| 39 | region_enet_errata | 2, 2.22, 2.22.13 | SYNOPSYS_3294970 | [] | [] | [] | chunk_page_FC7300_ERRATA_V4_8_039 | ea70395894ae073f |
| 40 | region_enet_errata | 2, 2.22, 2.22.13, 2.22.14 | SYNOPSYS_3294970, SYNOPSYS_3290261 | [] | [] | [] | chunk_page_FC7300_ERRATA_V4_8_040 | 0e5f2830b02e9f36 |
| 41 | region_enet_errata | 2, 2.22, 2.22.14, 2.22.15 | SYNOPSYS_3290261, SYNOPSYS_3290231 | [] | [] | [] | chunk_page_FC7300_ERRATA_V4_8_041 | 98a8ab7d04608457 |
| 42 | region_enet_errata | 2, 2.22, 2.22.15, 2.22.16 | SYNOPSYS_3290231, SYNOPSYS_3288309 | [] | [] | [] | chunk_page_FC7300_ERRATA_V4_8_042 | 6f23457cdf108e33 |
| 43 | region_enet_errata | 2, 2.22, 2.22.16, 2.22.17 | SYNOPSYS_3288309, SYNOPSYS_6129927 | [] | [] | [] | chunk_page_FC7300_ERRATA_V4_8_043 | df3c3fada3e8f0ff |
| 44 | region_enet_errata | 2, 2.22, 2.22.17, 2.22.18 | SYNOPSYS_6129927, SYNOPSYS_3275809 | [] | [] | [] | chunk_page_FC7300_ERRATA_V4_8_044 | 11d50fed6c659959 |
| 45 | region_enet_errata | 2, 2.22, 2.22.18, 2.22.19 | SYNOPSYS_3275809, SYNOPSYS_4974260 | [] | [] | [] | chunk_page_FC7300_ERRATA_V4_8_045 | d3c1c2f92b300c9e |
| 46 | region_enet_errata | 2, 2.22, 2.22.19, 2.22.20 | SYNOPSYS_4974260, SYNOPSYS_5121311 | [] | [] | [] | chunk_page_FC7300_ERRATA_V4_8_046 | 413fe5ead0ec01fe |
| 47 | region_enet_errata | 2, 2.22, 2.22.20, 2.22.21 | SYNOPSYS_5121311, SYNOPSYS_5584644 | [] | [] | [] | chunk_page_FC7300_ERRATA_V4_8_047 | 0664e1cfe028f57c |
| 48 | region_enet_errata | 2, 2.22, 2.22.21 | SYNOPSYS_5584644 | [] | [] | [] | chunk_page_FC7300_ERRATA_V4_8_048 | e7a53e1fc08181ba |
| 49 | region_enet_errata | 2, 2.22, 2.22.21, 2.22.22 | SYNOPSYS_5584644, SYNOPSYS_5575379 | [] | [] | [] | chunk_page_FC7300_ERRATA_V4_8_049 | e74f195f275e2b3a |
| 50 | region_enet_errata | 2, 2.22, 2.22.22 | SYNOPSYS_5575379 | [] | [] | [] | chunk_page_FC7300_ERRATA_V4_8_050 | 52e15d5478530b5c |
| 51 | region_enet_errata | 2, 2.22, 2.22.23 | SYNOPSYS_5938448 | [] | [] | [] | chunk_page_FC7300_ERRATA_V4_8_051 | 05e098a168520481 |
| 52 | region_enet_errata | 2, 2.22, 2.22.23, 2.22.24 | SYNOPSYS_5938448, SYNOPSYS_3542857 | [] | [] | [] | chunk_page_FC7300_ERRATA_V4_8_052 | 9d75d311cae07e9e |
| 53 | region_enet_errata | 2, 2.22, 2.22.24 | SYNOPSYS_3542857 | [] | [] | [] | chunk_page_FC7300_ERRATA_V4_8_053 | e8b0a596cef36d5a |
| 54 | region_revision_history | REVISION_HISTORY | [] | FC7300_ERRATA_table_revision_history | [] | 1.0, 2.0, 3.0, 3.1, 3.2, 3.3, 3.4, 4.0, 4.1, 4.2, 4.3, 4.4, 4.5, 4.6, 4.7, 4.8 | chunk_page_FC7300_ERRATA_V4_8_054 | 7fbc092b5ba79534 |

## 13. Page Fallback Chunk Index

| page | chunk_id | text_sha256 |
| --- | --- | --- |
| 1 | chunk_page_FC7300_ERRATA_V4_8_001 | ab588036f2fce726 |
| 2 | chunk_page_FC7300_ERRATA_V4_8_002 | 448eb9e4216555c9 |
| 3 | chunk_page_FC7300_ERRATA_V4_8_003 | 3622aeebea6fb532 |
| 4 | chunk_page_FC7300_ERRATA_V4_8_004 | 8a2429cac973b32b |
| 5 | chunk_page_FC7300_ERRATA_V4_8_005 | 863c1fcdff2a8cb0 |
| 6 | chunk_page_FC7300_ERRATA_V4_8_006 | 3e8a9a167f29385e |
| 7 | chunk_page_FC7300_ERRATA_V4_8_007 | c813ac6f68e04abe |
| 8 | chunk_page_FC7300_ERRATA_V4_8_008 | 11e2ef1c155e253e |
| 9 | chunk_page_FC7300_ERRATA_V4_8_009 | 3e459218811d59ff |
| 10 | chunk_page_FC7300_ERRATA_V4_8_010 | fb6221296264f40c |
| 11 | chunk_page_FC7300_ERRATA_V4_8_011 | ac7b5fd00088abc1 |
| 12 | chunk_page_FC7300_ERRATA_V4_8_012 | 4022b69687e02975 |
| 13 | chunk_page_FC7300_ERRATA_V4_8_013 | 7041329297a7d9de |
| 14 | chunk_page_FC7300_ERRATA_V4_8_014 | 96659fc110ed61e0 |
| 15 | chunk_page_FC7300_ERRATA_V4_8_015 | a58a45481b16d005 |
| 16 | chunk_page_FC7300_ERRATA_V4_8_016 | 1bb586834e103107 |
| 17 | chunk_page_FC7300_ERRATA_V4_8_017 | 9a69147b10b85924 |
| 18 | chunk_page_FC7300_ERRATA_V4_8_018 | 0c4f28c2f21d03a9 |
| 19 | chunk_page_FC7300_ERRATA_V4_8_019 | 17dccdcd99d1d6d6 |
| 20 | chunk_page_FC7300_ERRATA_V4_8_020 | a23998d822eb0ff1 |
| 21 | chunk_page_FC7300_ERRATA_V4_8_021 | 97e48771e242357e |
| 22 | chunk_page_FC7300_ERRATA_V4_8_022 | 0b0a53507762b457 |
| 23 | chunk_page_FC7300_ERRATA_V4_8_023 | 986b7147722622b9 |
| 24 | chunk_page_FC7300_ERRATA_V4_8_024 | c7ac5903a39e2eba |
| 25 | chunk_page_FC7300_ERRATA_V4_8_025 | 902ef2c12f342f20 |
| 26 | chunk_page_FC7300_ERRATA_V4_8_026 | 02a33084f57917ef |
| 27 | chunk_page_FC7300_ERRATA_V4_8_027 | aed11b2cec3c08c2 |
| 28 | chunk_page_FC7300_ERRATA_V4_8_028 | cd4834764d835845 |
| 29 | chunk_page_FC7300_ERRATA_V4_8_029 | 06e645101e824305 |
| 30 | chunk_page_FC7300_ERRATA_V4_8_030 | 59cda783dd2be9d1 |
| 31 | chunk_page_FC7300_ERRATA_V4_8_031 | d5c8ecb9fa943389 |
| 32 | chunk_page_FC7300_ERRATA_V4_8_032 | e6732ca8b13624e5 |
| 33 | chunk_page_FC7300_ERRATA_V4_8_033 | 67d74a1100a45b92 |
| 34 | chunk_page_FC7300_ERRATA_V4_8_034 | 87146943d1b09b8d |
| 35 | chunk_page_FC7300_ERRATA_V4_8_035 | 81e5856879cdb57e |
| 36 | chunk_page_FC7300_ERRATA_V4_8_036 | acd3f0750fecc373 |
| 37 | chunk_page_FC7300_ERRATA_V4_8_037 | bee340033fda2e48 |
| 38 | chunk_page_FC7300_ERRATA_V4_8_038 | 7d5000befc6349a5 |
| 39 | chunk_page_FC7300_ERRATA_V4_8_039 | ea70395894ae073f |
| 40 | chunk_page_FC7300_ERRATA_V4_8_040 | 0e5f2830b02e9f36 |
| 41 | chunk_page_FC7300_ERRATA_V4_8_041 | 98a8ab7d04608457 |
| 42 | chunk_page_FC7300_ERRATA_V4_8_042 | 6f23457cdf108e33 |
| 43 | chunk_page_FC7300_ERRATA_V4_8_043 | df3c3fada3e8f0ff |
| 44 | chunk_page_FC7300_ERRATA_V4_8_044 | 11d50fed6c659959 |
| 45 | chunk_page_FC7300_ERRATA_V4_8_045 | d3c1c2f92b300c9e |
| 46 | chunk_page_FC7300_ERRATA_V4_8_046 | 413fe5ead0ec01fe |
| 47 | chunk_page_FC7300_ERRATA_V4_8_047 | 0664e1cfe028f57c |
| 48 | chunk_page_FC7300_ERRATA_V4_8_048 | e7a53e1fc08181ba |
| 49 | chunk_page_FC7300_ERRATA_V4_8_049 | e74f195f275e2b3a |
| 50 | chunk_page_FC7300_ERRATA_V4_8_050 | 52e15d5478530b5c |
| 51 | chunk_page_FC7300_ERRATA_V4_8_051 | 05e098a168520481 |
| 52 | chunk_page_FC7300_ERRATA_V4_8_052 | 9d75d311cae07e9e |
| 53 | chunk_page_FC7300_ERRATA_V4_8_053 | e8b0a596cef36d5a |
| 54 | chunk_page_FC7300_ERRATA_V4_8_054 | 7fbc092b5ba79534 |

## 14. Validation

| Check | Result |
| --- | --- |
| all_pages_indexed | True |
| all_pages_have_fallback_chunk | True |
| missing_pages_from_page_index | [] |
| missing_pages_from_page_fallback_chunks | [] |
| pages_without_nonfallback_route | [] |
| device_errata_detail_pages_without_errata_item_route | [] |
| document_regions_cover_all_pages | True |
| errata_id_mapping_count | 20 |
| errata_item_count | 45 |
| device_errata_item_count | 21 |
| enet_synopsys_item_count | 24 |
| table_count | 3 |
| visual_block_count | 4 |
| revision_history_entry_count | 16 |
| complete_page_coverage | True |
| complete_retrieval_coverage | True |

## 15. Answer Contract

```yaml
errata_answer_contract:
  conclusion: direct engineering answer
  location: [source_document, revision, section_or_errata_id, page_range]
  limitation: description and impacted conditions
  workaround: workaround_type and relevant workaround text from source PDF
  cross_check: [data_sheet, reference_manual, sdk_user_guide] when applicable
  notes: use page_range and chunk_id to retrieve source PDF text/visual content; do not rely on summary status alone for ENET items
```

## 16. Notes
- This manifest stores routing metadata, page ranges, chunk IDs, hashes, and retrieval keys. It does not replace the source PDF text.
- The PDF Section 1.3 points Arm-related Errata to attachments. Such attachments are not embedded in the uploaded PDF and are outside this source-document manifest.
- Rendered pages were generated for visual sanity checks; table and visual block routes are included for the non-textual diagrams most relevant to errata retrieval.
