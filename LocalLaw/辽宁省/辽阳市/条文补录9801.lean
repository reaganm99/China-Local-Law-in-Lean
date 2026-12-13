import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《辽阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b48490083
原文节选
第三十条（节选）　文明行为记录及相应异议、消除程序由市精神文明建设工作指导机构会同有关部门制定。
会同办理事项与权限核对
-/
def check_94b247d91894_30 : Rule :=
  ⟨"文明行为记录及相应异议、消除程序", "市精神文明建设工作指导机构", some "有关部门", "制定", false⟩
theorem rule_94b247d91894_30 (e : Evidence) :
    review check_94b247d91894_30 e = seen check_94b247d91894_30 ↔
    e.scope check_94b247d91894_30.context = .yes ∧ e.linked = .yes ∧
    e.actor check_94b247d91894_30.principal = .yes ∧ e.competent check_94b247d91894_30.principal check_94b247d91894_30.act = .yes ∧
    partnerStatus check_94b247d91894_30 e = .yes ∧ e.recorded check_94b247d91894_30.act = .yes :=
  seen_iff check_94b247d91894_30 e
example : tests check_94b247d91894_30 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .partnerMissing, .pending, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
