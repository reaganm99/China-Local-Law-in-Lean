import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《威海市生活垃圾资源化利用规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02405d73f7d8d
原文节选
第九条（节选）　可回收物，由资源化利用企业进行回收利用。
办理事项与权限核对
-/
def check_4bcd00716b3e_9 : Rule :=
  ⟨"可回收物，", "资源化利用企业", none, "进行回收利用", false⟩
theorem rule_4bcd00716b3e_9 (e : Evidence) :
    review check_4bcd00716b3e_9 e = seen check_4bcd00716b3e_9 ↔
    e.scope check_4bcd00716b3e_9.context = .yes ∧ e.linked = .yes ∧
    e.actor check_4bcd00716b3e_9.principal = .yes ∧ e.competent check_4bcd00716b3e_9.principal check_4bcd00716b3e_9.act = .yes ∧
    partnerStatus check_4bcd00716b3e_9 e = .yes ∧ e.recorded check_4bcd00716b3e_9.act = .yes :=
  seen_iff check_4bcd00716b3e_9 e
example : tests check_4bcd00716b3e_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
