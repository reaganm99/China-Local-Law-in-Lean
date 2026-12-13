import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《自贡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538ce23934c1
原文节选
第三十七条（节选）　社会服务的具体办法，由市人民政府制定。
办理事项与权限核对
-/
def check_268e43b731d9_37 : Rule :=
  ⟨"社会服务的具体办法，", "市人民政府", none, "制定", false⟩
theorem rule_268e43b731d9_37 (e : Evidence) :
    review check_268e43b731d9_37 e = seen check_268e43b731d9_37 ↔
    e.scope check_268e43b731d9_37.context = .yes ∧ e.linked = .yes ∧
    e.actor check_268e43b731d9_37.principal = .yes ∧ e.competent check_268e43b731d9_37.principal check_268e43b731d9_37.act = .yes ∧
    partnerStatus check_268e43b731d9_37 e = .yes ∧ e.recorded check_268e43b731d9_37.act = .yes :=
  seen_iff check_268e43b731d9_37 e
example : tests check_268e43b731d9_37 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
