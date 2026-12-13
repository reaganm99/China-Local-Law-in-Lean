import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《七台河市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183d3ffcc155ca1
原文节选
第三条（节选）　道路停车泊位，是指依法在道路上施划设置的临时性停车泊位，包括车行道停车泊位和人行道停车泊位。
释义及其明列示例核对
-/
def check_db33760e3529_3 : Rule :=
  ⟨"道路停车泊位", "依法在道路上施划设置", "临时性停车泊位", some "车行道停车泊位和人行道停车泊位"⟩
theorem rule_db33760e3529_3 (e : Evidence) :
    positive (review check_db33760e3529_3 e) ↔ confirmed check_db33760e3529_3 e :=
  positive_iff check_db33760e3529_3 e
example : tests check_db33760e3529_3 =
    [.explicitlyListed, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .reviewList, .reviewList, .missingCondition] := by rfl

/- 《七台河市煤矸石污染环境防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143c05f4d6c75
原文节选
第三条（节选）　本条例所称煤矸石，是指煤炭采选企业在开拓掘进、采煤和煤炭洗选等生产过程中排出的固体废物。
术语与末尾属类同一对象核对
-/
def check_2a112754cd8e_3 : Rule :=
  ⟨"煤矸石", "煤炭采选企业在开拓掘进、采煤和煤炭洗选等生产过程中排出", "固体废物", none⟩
theorem rule_2a112754cd8e_3 (e : Evidence) :
    positive (review check_2a112754cd8e_3 e) ↔ confirmed check_2a112754cd8e_3 e :=
  positive_iff check_2a112754cd8e_3 e
example : tests check_2a112754cd8e_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
