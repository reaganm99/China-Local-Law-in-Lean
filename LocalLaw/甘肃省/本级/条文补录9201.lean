import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《甘肃省地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3d5848a0bdd
原文节选
第三条（节选）　本条例所称地震安全性评价，是指根据对新建、改建、扩建建设工程场地条件和场地周围的地震活动与地震地质环境的分析，按照工程设防的风险水准，给出与工程抗震设防要求相应的地震烈度和地震动参数，以及场地的地震地质灾害预测结果。
术语与末尾属类同一对象核对
-/
def check_d934c067feff_3 : Rule :=
  ⟨"地震安全性评价", "根据对新建、改建、扩建建设工程场地条件和场地周围的地震活动与地震地质环境的分析，按照工程设防的风险水准，给出与工程抗震设防要求相应的地震烈度和地震动参数，以及场地", "地震地质灾害预测结果", none⟩
theorem rule_d934c067feff_3 (e : Evidence) :
    positive (review check_d934c067feff_3 e) ↔ confirmed check_d934c067feff_3 e :=
  positive_iff check_d934c067feff_3 e
example : tests check_d934c067feff_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《甘肃省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10b375f429f0
原文节选
第六十二条（节选）　（一）数据，是指任何以电子或者其他方式对信息的记录。
分项释义同一对象核对
-/
def check_178da1c14f8d_62 : Rule :=
  ⟨"数据", "任何以电子或者其他方式对信息", "记录", none⟩
theorem rule_178da1c14f8d_62 (e : Evidence) :
    positive (review check_178da1c14f8d_62 e) ↔ confirmed check_178da1c14f8d_62 e :=
  positive_iff check_178da1c14f8d_62 e
example : tests check_178da1c14f8d_62 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《甘肃省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184643424c279d1
原文节选
第三条（节选）　本条例所称档案，是指过去和现在的机关、团体、企业事业单位和其他组织以及个人从事经济、政治、文化、社会、生态文明、外事、科技等方面活动直接形成的对国家和社会具有保存价值的各种文字、图表、声像等不同形式的历史记录。
术语与末尾属类同一对象核对
-/
def check_bc9a48e43f00_3 : Rule :=
  ⟨"档案", "过去和现在的机关、团体、企业事业单位和其他组织以及个人从事经济、政治、文化、社会、生态文明、外事、科技等方面活动直接形成的对国家和社会具有保存价值的各种文字、图表、声像等不同形式", "历史记录", none⟩
theorem rule_bc9a48e43f00_3 (e : Evidence) :
    positive (review check_bc9a48e43f00_3 e) ↔ confirmed check_bc9a48e43f00_3 e :=
  positive_iff check_bc9a48e43f00_3 e
example : tests check_bc9a48e43f00_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《甘肃省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b2330eab5348
原文节选
第三条（节选）　本条例所称气象灾害，是指因干旱、大风、沙尘暴、暴雨（雪）、寒潮、冰雹、雷电、低温、高温、霜冻、大雾、干热风等天气气候事件造成的灾害。
术语与末尾属类同一对象核对
-/
def check_fbe069d32dbf_3 : Rule :=
  ⟨"气象灾害", "因干旱、大风、沙尘暴、暴雨（雪）、寒潮、冰雹、雷电、低温、高温、霜冻、大雾、干热风等天气气候事件造成", "灾害", none⟩
theorem rule_fbe069d32dbf_3 (e : Evidence) :
    positive (review check_fbe069d32dbf_3 e) ↔ confirmed check_fbe069d32dbf_3 e :=
  positive_iff check_fbe069d32dbf_3 e
example : tests check_fbe069d32dbf_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《甘肃省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cf939b7a62abb
原文节选
第三十八条（节选）　（二）港口，是指具有船舶进出、停泊、靠泊，旅客上下，货物装卸、驳运、储存等功能，具有相应的码头设施，由一定范围的水域和陆域组成的区域。
分项释义同一对象核对
-/
def check_644bd831af48_38 : Rule :=
  ⟨"港口", "具有船舶进出、停泊、靠泊，旅客上下，货物装卸、驳运、储存等功能，具有相应的码头设施，由一定范围的水域和陆域组成", "区域", none⟩
theorem rule_644bd831af48_38 (e : Evidence) :
    positive (review check_644bd831af48_38 e) ↔ confirmed check_644bd831af48_38 e :=
  positive_iff check_644bd831af48_38 e
example : tests check_644bd831af48_38 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《甘肃省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181809e38220180a68655fe1570
原文节选
第六十八条（节选）　（三）农村客运，是指县级行政区域内或者毗邻县间，起讫地至少有一端在乡村且主要服务于农村居民的旅客运输。
分项释义同一对象核对
-/
def check_1e792596ecdc_68 : Rule :=
  ⟨"农村客运", "县级行政区域内或者毗邻县间，起讫地至少有一端在乡村且主要服务于农村居民", "旅客运输", none⟩
theorem rule_1e792596ecdc_68 (e : Evidence) :
    positive (review check_1e792596ecdc_68 e) ↔ confirmed check_1e792596ecdc_68 e :=
  positive_iff check_1e792596ecdc_68 e
example : tests check_1e792596ecdc_68 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《甘肃省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128121bc952a7
原文节选
第三条（节选）　本条例所称集体合同，是指职工一方与用人单位就劳动报酬、工作时间、休息休假、劳动安全卫生、保险福利等事项通过双方集体协商订立的书面协议。
术语与末尾属类同一对象核对
-/
def check_b260650b176f_3 : Rule :=
  ⟨"集体合同", "职工一方与用人单位就劳动报酬、工作时间、休息休假、劳动安全卫生、保险福利等事项通过双方集体协商订立", "书面协议", none⟩
theorem rule_b260650b176f_3 (e : Evidence) :
    positive (review check_b260650b176f_3 e) ↔ confirmed check_b260650b176f_3 e :=
  positive_iff check_b260650b176f_3 e
example : tests check_b260650b176f_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
