import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《曲靖市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181799def980179ad35154e1505
原文节选
第八条（节选）　市城市综合管理部门和麒麟区、沾益区、马龙区的城市综合管理部门在城市管理领域的执法范围及调整由市人民政府按照法定权限确定并向社会公布。
办理事项与权限核对
-/
def check_41f9608dc501_8 : Rule :=
  ⟨"市城市综合管理部门和麒麟区、沾益区、马龙区的城市综合管理部门在城市管理领域的执法范围及调整", "市人民政府", none, "按照法定权限确定并向社会公布", false⟩
theorem rule_41f9608dc501_8 (e : Evidence) :
    review check_41f9608dc501_8 e = seen check_41f9608dc501_8 ↔
    e.scope check_41f9608dc501_8.context = .yes ∧ e.linked = .yes ∧
    e.actor check_41f9608dc501_8.principal = .yes ∧ e.competent check_41f9608dc501_8.principal check_41f9608dc501_8.act = .yes ∧
    partnerStatus check_41f9608dc501_8 e = .yes ∧ e.recorded check_41f9608dc501_8.act = .yes :=
  seen_iff check_41f9608dc501_8 e
example : tests check_41f9608dc501_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
