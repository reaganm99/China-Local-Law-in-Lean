import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《惠州西湖风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174206c1bc46e2a
原文节选
第二十一条（节选）　禁入区域范围由风景名胜区管理机构划定，并向社会公布。
办理事项与权限核对
-/
def check_ac2da1bd71ad_21 : Rule :=
  ⟨"禁入区域范围", "风景名胜区管理机构", none, "划定，并向社会公布", false⟩
theorem rule_ac2da1bd71ad_21 (e : Evidence) :
    review check_ac2da1bd71ad_21 e = seen check_ac2da1bd71ad_21 ↔
    e.scope check_ac2da1bd71ad_21.context = .yes ∧ e.linked = .yes ∧
    e.actor check_ac2da1bd71ad_21.principal = .yes ∧ e.competent check_ac2da1bd71ad_21.principal check_ac2da1bd71ad_21.act = .yes ∧
    partnerStatus check_ac2da1bd71ad_21 e = .yes ∧ e.recorded check_ac2da1bd71ad_21.act = .yes :=
  seen_iff check_ac2da1bd71ad_21 e
example : tests check_ac2da1bd71ad_21 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
