import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《金华市养犬管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016556a468a0067f
原文节选
第九条（节选）　大型犬、烈性犬的标准及名录，由市综合行政执法部门会同市畜牧兽医主管部门确定，并向社会公布。
会同办理事项与权限核对
-/
def check_4b009fa80391_9 : Rule :=
  ⟨"大型犬、烈性犬的标准及名录，", "市综合行政执法部门", some "市畜牧兽医主管部门", "确定，并向社会公布", false⟩
theorem rule_4b009fa80391_9 (e : Evidence) :
    review check_4b009fa80391_9 e = seen check_4b009fa80391_9 ↔
    e.scope check_4b009fa80391_9.context = .yes ∧ e.linked = .yes ∧
    e.actor check_4b009fa80391_9.principal = .yes ∧ e.competent check_4b009fa80391_9.principal check_4b009fa80391_9.act = .yes ∧
    partnerStatus check_4b009fa80391_9 e = .yes ∧ e.recorded check_4b009fa80391_9.act = .yes :=
  seen_iff check_4b009fa80391_9 e
example : tests check_4b009fa80391_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .partnerMissing, .pending, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
