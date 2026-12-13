import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《吴忠市村庄规划条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176658024227a0e
原文节选
第三条（节选）　本条例所称村庄是指农村村民居住和从事各种生产活动的聚居点，包括行政村、自然村。
释义及其明列示例核对
-/
def check_d03d68c0bed9_3 : Rule :=
  ⟨"村庄", "农村村民居住和从事各种生产活动", "聚居点", some "行政村、自然村"⟩
theorem rule_d03d68c0bed9_3 (e : Evidence) :
    positive (review check_d03d68c0bed9_3 e) ↔ confirmed check_d03d68c0bed9_3 e :=
  positive_iff check_d03d68c0bed9_3 e
example : tests check_d03d68c0bed9_3 =
    [.explicitlyListed, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .reviewList, .reviewList, .missingCondition] := by rfl

end LocalLaw.Supplement
