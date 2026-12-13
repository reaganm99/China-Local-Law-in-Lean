import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《四平市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401684b439bf50a6f
原文节选
第十六条（节选）　养护管理责任人不明确的，由市、区人民政府确定。
办理事项与权限核对
-/
def check_3161adc50523_16 : Rule :=
  ⟨"养护管理责任人不明确的，", "市、区人民政府", none, "确定", false⟩
theorem rule_3161adc50523_16 (e : Evidence) :
    review check_3161adc50523_16 e = seen check_3161adc50523_16 ↔
    e.scope check_3161adc50523_16.context = .yes ∧ e.linked = .yes ∧
    e.actor check_3161adc50523_16.principal = .yes ∧ e.competent check_3161adc50523_16.principal check_3161adc50523_16.act = .yes ∧
    partnerStatus check_3161adc50523_16 e = .yes ∧ e.recorded check_3161adc50523_16.act = .yes :=
  seen_iff check_3161adc50523_16 e
example : tests check_3161adc50523_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《四平市市区住宅小区物业管理监督规定》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7b6d9df74932
原文节选
第六条（节选）　前期物业服务收费实行政府指导价，具体标准由市价格主管部门会同市住房和城乡建设主管部门制定并公布。
会同办理事项与权限核对
-/
def check_b7b2a3de0bfb_6 : Rule :=
  ⟨"前期物业服务收费实行政府指导价，具体标准", "市价格主管部门", some "市住房和城乡建设主管部门", "制定并公布", false⟩
theorem rule_b7b2a3de0bfb_6 (e : Evidence) :
    review check_b7b2a3de0bfb_6 e = seen check_b7b2a3de0bfb_6 ↔
    e.scope check_b7b2a3de0bfb_6.context = .yes ∧ e.linked = .yes ∧
    e.actor check_b7b2a3de0bfb_6.principal = .yes ∧ e.competent check_b7b2a3de0bfb_6.principal check_b7b2a3de0bfb_6.act = .yes ∧
    partnerStatus check_b7b2a3de0bfb_6 e = .yes ∧ e.recorded check_b7b2a3de0bfb_6.act = .yes :=
  seen_iff check_b7b2a3de0bfb_6 e
example : tests check_b7b2a3de0bfb_6 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .partnerMissing, .pending, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
