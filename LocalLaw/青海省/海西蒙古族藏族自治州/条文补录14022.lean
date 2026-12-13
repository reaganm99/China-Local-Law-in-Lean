import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《海西蒙古族藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282936256c08
原文节选
第四十三条（节选）　专业性强、影响重大或者跨区域的违法案件，可以由州城镇管理主管部门直接查处或者牵头查处。
可选办理事项与权限核对
-/
def check_0a398d4df8c8_43 : Rule :=
  ⟨"专业性强、影响重大或者跨区域的违法案件，可以", "州城镇管理主管部门", none, "直接查处或者牵头查处", true⟩
theorem rule_0a398d4df8c8_43 (e : Evidence) :
    review check_0a398d4df8c8_43 e = seen check_0a398d4df8c8_43 ↔
    e.scope check_0a398d4df8c8_43.context = .yes ∧ e.linked = .yes ∧
    e.actor check_0a398d4df8c8_43.principal = .yes ∧ e.competent check_0a398d4df8c8_43.principal check_0a398d4df8c8_43.act = .yes ∧
    partnerStatus check_0a398d4df8c8_43 e = .yes ∧ e.recorded check_0a398d4df8c8_43.act = .yes :=
  seen_iff check_0a398d4df8c8_43 e
example : tests check_0a398d4df8c8_43 =
    [.optionUsed, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .optionUsed, .optionUsed, .optionNotUsed, .pending] := by rfl

end LocalLaw.Supplement
