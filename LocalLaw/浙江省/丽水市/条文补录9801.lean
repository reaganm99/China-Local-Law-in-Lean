import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《丽水市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533baf47e7c73
原文节选
第三十条（节选）　居家养老服务补助的具体办法，由民政部门会同财政部门制定。
会同办理事项与权限核对
-/
def check_30d928cca349_30 : Rule :=
  ⟨"居家养老服务补助的具体办法，", "民政部门", some "财政部门", "制定", false⟩
theorem rule_30d928cca349_30 (e : Evidence) :
    review check_30d928cca349_30 e = seen check_30d928cca349_30 ↔
    e.scope check_30d928cca349_30.context = .yes ∧ e.linked = .yes ∧
    e.actor check_30d928cca349_30.principal = .yes ∧ e.competent check_30d928cca349_30.principal check_30d928cca349_30.act = .yes ∧
    partnerStatus check_30d928cca349_30 e = .yes ∧ e.recorded check_30d928cca349_30.act = .yes :=
  seen_iff check_30d928cca349_30 e
example : tests check_30d928cca349_30 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .partnerMissing, .pending, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
