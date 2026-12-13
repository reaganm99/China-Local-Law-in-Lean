import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《广安市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4dfc631ed5
原文节选
第五条（节选）　市容环境卫生工作实行责任区制度，责任区域由县级人民政府市容环境卫生主管部门会同街道办事处、乡镇人民政府划定。
会同办理事项与权限核对
-/
def check_74345f4028a3_5 : Rule :=
  ⟨"市容环境卫生工作实行责任区制度，责任区域", "县级人民政府市容环境卫生主管部门", some "街道办事处、乡镇人民政府", "划定", false⟩
theorem rule_74345f4028a3_5 (e : Evidence) :
    review check_74345f4028a3_5 e = seen check_74345f4028a3_5 ↔
    e.scope check_74345f4028a3_5.context = .yes ∧ e.linked = .yes ∧
    e.actor check_74345f4028a3_5.principal = .yes ∧ e.competent check_74345f4028a3_5.principal check_74345f4028a3_5.act = .yes ∧
    partnerStatus check_74345f4028a3_5 e = .yes ∧ e.recorded check_74345f4028a3_5.act = .yes :=
  seen_iff check_74345f4028a3_5 e
example : tests check_74345f4028a3_5 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .partnerMissing, .pending, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
