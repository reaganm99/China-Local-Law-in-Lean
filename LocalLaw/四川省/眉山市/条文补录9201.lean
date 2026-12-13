import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《眉山市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820a6be624c
原文节选
第六十三条（节选）　本条例所称法规案，是指依照法定权限和程序向市人民代表大会及其常务委员会提出的制定、修改或者废止法规的议案。
术语与末尾属类同一对象核对
-/
def check_6fd0924362eb_63 : Rule :=
  ⟨"法规案", "依照法定权限和程序向市人民代表大会及其常务委员会提出的制定、修改或者废止法规", "议案", none⟩
theorem rule_6fd0924362eb_63 (e : Evidence) :
    positive (review check_6fd0924362eb_63 e) ↔ confirmed check_6fd0924362eb_63 e :=
  positive_iff check_6fd0924362eb_63 e
example : tests check_6fd0924362eb_63 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
