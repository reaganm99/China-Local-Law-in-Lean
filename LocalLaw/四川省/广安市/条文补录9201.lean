import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《广安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4798321e4a
原文节选
第五十条（节选）　公园绿地服务半径覆盖率，是指公园绿地服务半径覆盖的居住用地面积占居住用地总面积的百分比。
术语与末尾属类同一对象核对
-/
def check_95a3f9332520_50 : Rule :=
  ⟨"公园绿地服务半径覆盖率", "公园绿地服务半径覆盖的居住用地面积占居住用地总面积", "百分比", none⟩
theorem rule_95a3f9332520_50 (e : Evidence) :
    positive (review check_95a3f9332520_50 e) ↔ confirmed check_95a3f9332520_50 e :=
  positive_iff check_95a3f9332520_50 e
example : tests check_95a3f9332520_50 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
