import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《广元市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba77c766f0b1f
原文节选
第十九条（节选）　运营维护责任人不明确的，由使用人负责运营维护。
办理事项与权限核对
-/
def check_f0810309e45a_19 : Rule :=
  ⟨"运营维护责任人不明确的，", "使用人", none, "负责运营维护", false⟩
theorem rule_f0810309e45a_19 (e : Evidence) :
    review check_f0810309e45a_19 e = seen check_f0810309e45a_19 ↔
    e.scope check_f0810309e45a_19.context = .yes ∧ e.linked = .yes ∧
    e.actor check_f0810309e45a_19.principal = .yes ∧ e.competent check_f0810309e45a_19.principal check_f0810309e45a_19.act = .yes ∧
    partnerStatus check_f0810309e45a_19 e = .yes ∧ e.recorded check_f0810309e45a_19.act = .yes :=
  seen_iff check_f0810309e45a_19 e
example : tests check_f0810309e45a_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
