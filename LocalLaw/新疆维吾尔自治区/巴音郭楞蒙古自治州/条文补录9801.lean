import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《巴音郭楞蒙古自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914b560b6b21e4
原文节选
第四十二条（节选）　宣誓仪式由主席团组织。
办理事项与权限核对
-/
def check_ff1f610a09ca_42 : Rule :=
  ⟨"宣誓仪式", "主席团", none, "组织", false⟩
theorem rule_ff1f610a09ca_42 (e : Evidence) :
    review check_ff1f610a09ca_42 e = seen check_ff1f610a09ca_42 ↔
    e.scope check_ff1f610a09ca_42.context = .yes ∧ e.linked = .yes ∧
    e.actor check_ff1f610a09ca_42.principal = .yes ∧ e.competent check_ff1f610a09ca_42.principal check_ff1f610a09ca_42.act = .yes ∧
    partnerStatus check_ff1f610a09ca_42 e = .yes ∧ e.recorded check_ff1f610a09ca_42.act = .yes :=
  seen_iff check_ff1f610a09ca_42 e
example : tests check_ff1f610a09ca_42 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《巴音郭楞蒙古自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914b560b6b21e4
原文节选
第五十八条（节选）　自治州人民代表大会会议表决议案采用无记名按表决器方式、举手表决或者其他方式，具体由主席团决定。
办理事项与权限核对
-/
def check_ff1f610a09ca_58 : Rule :=
  ⟨"自治州人民代表大会会议表决议案采用无记名按表决器方式、举手表决或者其他方式，具体", "主席团", none, "决定", false⟩
theorem rule_ff1f610a09ca_58 (e : Evidence) :
    review check_ff1f610a09ca_58 e = seen check_ff1f610a09ca_58 ↔
    e.scope check_ff1f610a09ca_58.context = .yes ∧ e.linked = .yes ∧
    e.actor check_ff1f610a09ca_58.principal = .yes ∧ e.competent check_ff1f610a09ca_58.principal check_ff1f610a09ca_58.act = .yes ∧
    partnerStatus check_ff1f610a09ca_58 e = .yes ∧ e.recorded check_ff1f610a09ca_58.act = .yes :=
  seen_iff check_ff1f610a09ca_58 e
example : tests check_ff1f610a09ca_58 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
