import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《开封市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec07b9e877f42
原文节选
第十五条（节选）　现有居住区绿地和单位附属绿地的绿化建设，由物业等居住区管理机构和本单位负责。
办理事项与权限核对
-/
def check_025ff1eca78b_15 : Rule :=
  ⟨"现有居住区绿地和单位附属绿地的绿化建设，", "物业等居住区管理机构和本单位", none, "负责", false⟩
theorem rule_025ff1eca78b_15 (e : Evidence) :
    review check_025ff1eca78b_15 e = seen check_025ff1eca78b_15 ↔
    e.scope check_025ff1eca78b_15.context = .yes ∧ e.linked = .yes ∧
    e.actor check_025ff1eca78b_15.principal = .yes ∧ e.competent check_025ff1eca78b_15.principal check_025ff1eca78b_15.act = .yes ∧
    partnerStatus check_025ff1eca78b_15 e = .yes ∧ e.recorded check_025ff1eca78b_15.act = .yes :=
  seen_iff check_025ff1eca78b_15 e
example : tests check_025ff1eca78b_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
