import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《烟台市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a102fafd52d38
原文节选
第三条（节选）　道路停车泊位，是指在城市道路范围内用交通标志、标线设置的供机动车临时或者限时停放的泊位，包括车行道停车泊位和人行道停车泊位。
释义及其明列示例核对
-/
def check_1bd7a1e7e2e0_3 : Rule :=
  ⟨"道路停车泊位", "在城市道路范围内用交通标志、标线设置的供机动车临时或者限时停放", "泊位", some "车行道停车泊位和人行道停车泊位"⟩
theorem rule_1bd7a1e7e2e0_3 (e : Evidence) :
    positive (review check_1bd7a1e7e2e0_3 e) ↔ confirmed check_1bd7a1e7e2e0_3 e :=
  positive_iff check_1bd7a1e7e2e0_3 e
example : tests check_1bd7a1e7e2e0_3 =
    [.explicitlyListed, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .reviewList, .reviewList, .missingCondition] := by rfl

end LocalLaw.Supplement
