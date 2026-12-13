import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《邵阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e3395ec810812
原文节选
第四十五条（节选）　本条例所称主要支流是指流域面积超过一百平方公里的支流，包括夫夷水、赧水、蓼水河、平溪、黄泥江、辰水河、石马江、邵水、檀江、大洋江等。
释义及其明列示例核对
-/
def check_35b2af2797c6_45 : Rule :=
  ⟨"主要支流", "流域面积超过一百平方公里", "支流", some "夫夷水、赧水、蓼水河、平溪、黄泥江、辰水河、石马江、邵水、檀江、大洋江等"⟩
theorem rule_35b2af2797c6_45 (e : Evidence) :
    positive (review check_35b2af2797c6_45 e) ↔ confirmed check_35b2af2797c6_45 e :=
  positive_iff check_35b2af2797c6_45 e
example : tests check_35b2af2797c6_45 =
    [.explicitlyListed, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .reviewList, .reviewList, .missingCondition] := by rfl

end LocalLaw.Supplement
