import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《安顺市村寨规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017848672182677b
原文节选
第四十三条（节选）　本条例所称村寨，是指本市行政区域内的农村村民生活和从事各种生产的聚居点。
术语与末尾属类同一对象核对
-/
def check_e20c5a812fd7_43 : Rule :=
  ⟨"村寨", "本市行政区域内的农村村民生活和从事各种生产", "聚居点", none⟩
theorem rule_e20c5a812fd7_43 (e : Evidence) :
    positive (review check_e20c5a812fd7_43 e) ↔ confirmed check_e20c5a812fd7_43 e :=
  positive_iff check_e20c5a812fd7_43 e
example : tests check_e20c5a812fd7_43 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
