import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《四川省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873be7431b1
原文节选
第十二条（节选）　管辖权有争议的土地违法案件，由争议双方共同的上一级国土资源行政主管部门指定管辖。
办理事项与权限核对
-/
def check_adafe324f6f5_12 : Rule :=
  ⟨"管辖权有争议的土地违法案件，", "争议双方共同的上一级国土资源行政主管部门", none, "指定管辖", false⟩
theorem rule_adafe324f6f5_12 (e : Evidence) :
    review check_adafe324f6f5_12 e = seen check_adafe324f6f5_12 ↔
    e.scope check_adafe324f6f5_12.context = .yes ∧ e.linked = .yes ∧
    e.actor check_adafe324f6f5_12.principal = .yes ∧ e.competent check_adafe324f6f5_12.principal check_adafe324f6f5_12.act = .yes ∧
    partnerStatus check_adafe324f6f5_12 e = .yes ∧ e.recorded check_adafe324f6f5_12.act = .yes :=
  seen_iff check_adafe324f6f5_12 e
example : tests check_adafe324f6f5_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
