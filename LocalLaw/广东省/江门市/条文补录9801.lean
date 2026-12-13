import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《江门市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c76acbb34dd
原文节选
第二十三条（节选）　实行物业管理的居民住宅区建筑外立面共有部位维护的费用，保修期内，由建设单位负责。
办理事项与权限核对
-/
def check_46c3ea00d35f_23 : Rule :=
  ⟨"实行物业管理的居民住宅区建筑外立面共有部位维护的费用，保修期内，", "建设单位", none, "负责", false⟩
theorem rule_46c3ea00d35f_23 (e : Evidence) :
    review check_46c3ea00d35f_23 e = seen check_46c3ea00d35f_23 ↔
    e.scope check_46c3ea00d35f_23.context = .yes ∧ e.linked = .yes ∧
    e.actor check_46c3ea00d35f_23.principal = .yes ∧ e.competent check_46c3ea00d35f_23.principal check_46c3ea00d35f_23.act = .yes ∧
    partnerStatus check_46c3ea00d35f_23 e = .yes ∧ e.recorded check_46c3ea00d35f_23.act = .yes :=
  seen_iff check_46c3ea00d35f_23 e
example : tests check_46c3ea00d35f_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
