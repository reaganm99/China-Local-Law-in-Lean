import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《江门市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e949358472bb5
原文节选
第三条（节选）　本条例所称扬尘污染，是指在建设工程施工、建（构）筑物拆除、预拌混凝土和预拌砂浆生产、物料运输和堆放、道路养护和保洁、绿化作业、矿产开采、农业生产等活动中以及因土地裸露产生颗粒物对大气造成的污染。
术语与末尾属类同一对象核对
-/
def check_03891d383d89_3 : Rule :=
  ⟨"扬尘污染", "在建设工程施工、建（构）筑物拆除、预拌混凝土和预拌砂浆生产、物料运输和堆放、道路养护和保洁、绿化作业、矿产开采、农业生产等活动中以及因土地裸露产生颗粒物对大气造成", "污染", none⟩
theorem rule_03891d383d89_3 (e : Evidence) :
    positive (review check_03891d383d89_3 e) ↔ confirmed check_03891d383d89_3 e :=
  positive_iff check_03891d383d89_3 e
example : tests check_03891d383d89_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
