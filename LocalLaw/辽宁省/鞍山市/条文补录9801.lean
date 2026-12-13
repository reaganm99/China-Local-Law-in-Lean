import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《鞍山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8c64af41285
原文节选
第三十条（节选）　冬季扫雪工作由市、县、区市容和环境卫生行政主管部门和镇政府负责组织。
办理事项与权限核对
-/
def check_04c0d6be4552_30 : Rule :=
  ⟨"冬季扫雪工作", "市、县、区市容和环境卫生行政主管部门和镇政府", none, "负责组织", false⟩
theorem rule_04c0d6be4552_30 (e : Evidence) :
    review check_04c0d6be4552_30 e = seen check_04c0d6be4552_30 ↔
    e.scope check_04c0d6be4552_30.context = .yes ∧ e.linked = .yes ∧
    e.actor check_04c0d6be4552_30.principal = .yes ∧ e.competent check_04c0d6be4552_30.principal check_04c0d6be4552_30.act = .yes ∧
    partnerStatus check_04c0d6be4552_30 e = .yes ∧ e.recorded check_04c0d6be4552_30.act = .yes :=
  seen_iff check_04c0d6be4552_30 e
example : tests check_04c0d6be4552_30 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
