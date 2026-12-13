import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《双鸭山市赫哲族鱼皮技艺保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a006a146d51a2
原文节选
第六条（节选）　专项资金使用和管理的具体办法，由县人民政府文化广电和旅游主管部门会同财政部门制定。
会同办理事项与权限核对
-/
def check_deaf38dfb11d_6 : Rule :=
  ⟨"专项资金使用和管理的具体办法，", "县人民政府文化广电和旅游主管部门", some "财政部门", "制定", false⟩
theorem rule_deaf38dfb11d_6 (e : Evidence) :
    review check_deaf38dfb11d_6 e = seen check_deaf38dfb11d_6 ↔
    e.scope check_deaf38dfb11d_6.context = .yes ∧ e.linked = .yes ∧
    e.actor check_deaf38dfb11d_6.principal = .yes ∧ e.competent check_deaf38dfb11d_6.principal check_deaf38dfb11d_6.act = .yes ∧
    partnerStatus check_deaf38dfb11d_6 e = .yes ∧ e.recorded check_deaf38dfb11d_6.act = .yes :=
  seen_iff check_deaf38dfb11d_6 e
example : tests check_deaf38dfb11d_6 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .partnerMissing, .pending, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
