import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《巴中市城乡污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477fdc287797
原文节选
第四十二条（节选）　城乡污水处理设施建设、运行以及污水收集率、集中处理率、综合利用率等情况纳入年度环境状况和环境保护目标完成情况报告内容，由市、县级人民政府向本级人民代表大会或者人民代表大会常务委员会报告。
办理事项与权限核对
-/
def check_fde7b61664bb_42 : Rule :=
  ⟨"城乡污水处理设施建设、运行以及污水收集率、集中处理率、综合利用率等情况纳入年度环境状况和环境保护目标完成情况报告内容，", "市、县级人民政府", none, "向本级人民代表大会或者人民代表大会常务委员会报告", false⟩
theorem rule_fde7b61664bb_42 (e : Evidence) :
    review check_fde7b61664bb_42 e = seen check_fde7b61664bb_42 ↔
    e.scope check_fde7b61664bb_42.context = .yes ∧ e.linked = .yes ∧
    e.actor check_fde7b61664bb_42.principal = .yes ∧ e.competent check_fde7b61664bb_42.principal check_fde7b61664bb_42.act = .yes ∧
    partnerStatus check_fde7b61664bb_42 e = .yes ∧ e.recorded check_fde7b61664bb_42.act = .yes :=
  seen_iff check_fde7b61664bb_42 e
example : tests check_fde7b61664bb_42 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《巴中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173506a50a01db8
原文节选
第三十六条（节选）　社会服务的具体实施办法，由市人民政府制定。
办理事项与权限核对
-/
def check_fcefaa2f431f_36 : Rule :=
  ⟨"社会服务的具体实施办法，", "市人民政府", none, "制定", false⟩
theorem rule_fcefaa2f431f_36 (e : Evidence) :
    review check_fcefaa2f431f_36 e = seen check_fcefaa2f431f_36 ↔
    e.scope check_fcefaa2f431f_36.context = .yes ∧ e.linked = .yes ∧
    e.actor check_fcefaa2f431f_36.principal = .yes ∧ e.competent check_fcefaa2f431f_36.principal check_fcefaa2f431f_36.act = .yes ∧
    partnerStatus check_fcefaa2f431f_36 e = .yes ∧ e.recorded check_fcefaa2f431f_36.act = .yes :=
  seen_iff check_fcefaa2f431f_36 e
example : tests check_fcefaa2f431f_36 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
