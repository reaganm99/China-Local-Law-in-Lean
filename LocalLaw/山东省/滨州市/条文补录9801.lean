import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《滨州市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea1648a77a48
原文节选
第二十四条（节选）　采暖期结束后，经价格、供热主管部门审核后，由财政部门对供热企业进行补贴。
办理事项与权限核对
-/
def check_5d7cb166ef77_24 : Rule :=
  ⟨"采暖期结束后，经价格、供热主管部门审核后，", "财政部门对供热企业", none, "进行补贴", false⟩
theorem rule_5d7cb166ef77_24 (e : Evidence) :
    review check_5d7cb166ef77_24 e = seen check_5d7cb166ef77_24 ↔
    e.scope check_5d7cb166ef77_24.context = .yes ∧ e.linked = .yes ∧
    e.actor check_5d7cb166ef77_24.principal = .yes ∧ e.competent check_5d7cb166ef77_24.principal check_5d7cb166ef77_24.act = .yes ∧
    partnerStatus check_5d7cb166ef77_24 e = .yes ∧ e.recorded check_5d7cb166ef77_24.act = .yes :=
  seen_iff check_5d7cb166ef77_24 e
example : tests check_5d7cb166ef77_24 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
