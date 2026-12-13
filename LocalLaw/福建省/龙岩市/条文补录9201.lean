import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《龙岩市实施河长制条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b7a087a4e03
原文节选
第三条（节选）　本条例所称河长制，是指在河湖的相应水域设立河长，由其负责组织领导相应水域的管理、保护和治理工作，建立健全以党政领导负责制为核心的责任体系，构建责任明确、协调有序、监管严格、保护有力的机制。
术语与末尾属类同一对象核对
-/
def check_7a4ff55686e5_3 : Rule :=
  ⟨"河长制", "在河湖的相应水域设立河长，由其负责组织领导相应水域的管理、保护和治理工作，建立健全以党政领导负责制为核心的责任体系，构建责任明确、协调有序、监管严格、保护有力", "机制", none⟩
theorem rule_7a4ff55686e5_3 (e : Evidence) :
    positive (review check_7a4ff55686e5_3 e) ↔ confirmed check_7a4ff55686e5_3 e :=
  positive_iff check_7a4ff55686e5_3 e
example : tests check_7a4ff55686e5_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《龙岩市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7af4e40aff
原文节选
第三条（节选）　本条例所称扬尘污染是指在建设工程施工（含装饰装修工程施工，建筑物、构筑物拆除），物料混合、装卸、运输与堆存，绿化作业，公共场所和道路保洁，矿产资源开采和加工，工业生产等活动以及土地裸露产生的粉尘颗粒物对大气环境造成的污染。
术语与末尾属类同一对象核对
-/
def check_87d2ab12bcb9_3 : Rule :=
  ⟨"扬尘污染", "在建设工程施工（含装饰装修工程施工，建筑物、构筑物拆除），物料混合、装卸、运输与堆存，绿化作业，公共场所和道路保洁，矿产资源开采和加工，工业生产等活动以及土地裸露产生的粉尘颗粒物对大气环境造成", "污染", none⟩
theorem rule_87d2ab12bcb9_3 (e : Evidence) :
    positive (review check_87d2ab12bcb9_3 e) ↔ confirmed check_87d2ab12bcb9_3 e :=
  positive_iff check_87d2ab12bcb9_3 e
example : tests check_87d2ab12bcb9_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《龙岩市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b7785174df1
原文节选
第三条（节选）　本条例所称文明行为，是指遵守宪法和法律、法规，符合社会主义道德要求，体现社会主义核心价值观，遵循公序良俗，引领社会风尚，有益于他人和社会的言行举止。
术语与末尾属类同一对象核对
-/
def check_6e514d429798_3 : Rule :=
  ⟨"文明行为", "遵守宪法和法律、法规，符合社会主义道德要求，体现社会主义核心价值观，遵循公序良俗，引领社会风尚，有益于他人和社会", "言行举止", none⟩
theorem rule_6e514d429798_3 (e : Evidence) :
    positive (review check_6e514d429798_3 e) ↔ confirmed check_6e514d429798_3 e :=
  positive_iff check_6e514d429798_3 e
example : tests check_6e514d429798_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《龙岩市汀江保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7e91850b06
原文节选
第五十三条（节选）　本条例所称汀江干流，是指汀江源头至广东大埔三河坝，流经长汀县、武平县、上杭县、永定区的汀江主河段。
术语与末尾属类同一对象核对
-/
def check_e2176cbef33e_53 : Rule :=
  ⟨"汀江干流", "汀江源头至广东大埔三河坝，流经长汀县、武平县、上杭县、永定区", "汀江主河段", none⟩
theorem rule_e2176cbef33e_53 (e : Evidence) :
    positive (review check_e2176cbef33e_53 e) ↔ confirmed check_e2176cbef33e_53 e :=
  positive_iff check_e2176cbef33e_53 e
example : tests check_e2176cbef33e_53 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
