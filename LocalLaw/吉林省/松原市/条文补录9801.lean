import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《松原市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6e3d7e792297
原文节选
第十八条（节选）　跨区域处置建筑垃圾的，由市城市管理部门进行调配。
办理事项与权限核对
-/
def check_3ab3ac688d78_18 : Rule :=
  ⟨"跨区域处置建筑垃圾的，", "市城市管理部门", none, "进行调配", false⟩
theorem rule_3ab3ac688d78_18 (e : Evidence) :
    review check_3ab3ac688d78_18 e = seen check_3ab3ac688d78_18 ↔
    e.scope check_3ab3ac688d78_18.context = .yes ∧ e.linked = .yes ∧
    e.actor check_3ab3ac688d78_18.principal = .yes ∧ e.competent check_3ab3ac688d78_18.principal check_3ab3ac688d78_18.act = .yes ∧
    partnerStatus check_3ab3ac688d78_18 e = .yes ∧ e.recorded check_3ab3ac688d78_18.act = .yes :=
  seen_iff check_3ab3ac688d78_18 e
example : tests check_3ab3ac688d78_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
