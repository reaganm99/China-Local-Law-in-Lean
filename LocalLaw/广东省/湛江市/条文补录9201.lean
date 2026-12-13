import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《湛江市湖光岩景区保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bdb87a38f30b0
原文节选
第四十四条（节选）　（二）景区外围保护地带，是指湖光岩景区总体规划中的建设控制区。
分项释义同一对象核对
-/
def check_d16a7ba4c34c_44 : Rule :=
  ⟨"景区外围保护地带", "湖光岩景区总体规划中", "建设控制区", none⟩
theorem rule_d16a7ba4c34c_44 (e : Evidence) :
    positive (review check_d16a7ba4c34c_44 e) ↔ confirmed check_d16a7ba4c34c_44 e :=
  positive_iff check_d16a7ba4c34c_44 e
example : tests check_d16a7ba4c34c_44 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《湛江市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eafde7d7392e
原文节选
第三条（节选）　本条例所称电动自行车，是指以车载蓄电池作为辅助能源，能实现电助动或者电驱动功能的两轮自行车。
术语与末尾属类同一对象核对
-/
def check_78d00f07eaef_3 : Rule :=
  ⟨"电动自行车", "以车载蓄电池作为辅助能源，能实现电助动或者电驱动功能", "两轮自行车", none⟩
theorem rule_78d00f07eaef_3 (e : Evidence) :
    positive (review check_78d00f07eaef_3 e) ↔ confirmed check_78d00f07eaef_3 e :=
  positive_iff check_78d00f07eaef_3 e
example : tests check_78d00f07eaef_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
