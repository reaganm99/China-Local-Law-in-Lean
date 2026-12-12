import Std

/- 《广西壮族自治区投资促进条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2021-07-28，施行日 2021-09-01
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c18bce71751
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区投资促进条例»

/- 原文
第十七条　投资建设列入国家或者自治区批准的相关规划的审批类项目，不需要办理项目建议书批复手续，可以直接进入可行性研究阶段。对不增加用地的技改项目实行承诺备案制。
-/

/- 项目审批。列入国家或者自治区批准的相关规划的审批类项目，可以免办项目建议书批复并直接进入可行性研究 -/
def mayEnterFeasibilityDirectly (approvalClass nationalPlan regionalPlan : Bool) : Bool :=
  approvalClass && (nationalPlan || regionalPlan)

theorem plannedApprovalProjectQualifies (nationalPlan regionalPlan : Bool)
    (listed : nationalPlan = true ∨ regionalPlan = true) :
    mayEnterFeasibilityDirectly true nationalPlan regionalPlan = true := by
  rcases listed with h | h <;> simp [mayEnterFeasibilityDirectly, h]

example : mayEnterFeasibilityDirectly true false true = true := by decide
example : mayEnterFeasibilityDirectly false true true = false := by decide
example : mayEnterFeasibilityDirectly true false false = false := by decide

/- 原文
第二十条　县级以上人民政府及其有关部门应当简化投资用地预审手续，取消补充耕地、征地补偿费等用地预审前置条件。
重大投资项目用地可以单独申报；分期实施的，可以根据项目可行性研究报告或者备案表批复的分期实施方案进行分期申报。
-/

/- 重大投资项目分期用地申报。分期实施的重大投资项目可以依据项目可行性研究报告或者备案表批复的分期实施方案分期申报 -/
def mayApplyForLandInPhases (major phased reportApproved filingApproved : Bool) : Bool :=
  major && phased && (reportApproved || filingApproved)

theorem phasedApplicationRequiresApprovedPlan (major phased : Bool) :
    mayApplyForLandInPhases major phased false false = false := by
  simp [mayApplyForLandInPhases]

example : mayApplyForLandInPhases true true false true = true := by decide
example : mayApplyForLandInPhases true false true false = false := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区投资促进条例»
