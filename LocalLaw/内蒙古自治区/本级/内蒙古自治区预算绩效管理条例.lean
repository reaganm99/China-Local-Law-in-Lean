import Std

/- 《内蒙古自治区预算绩效管理条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2024-09-27，施行日 2024-11-01
https://flk.npc.gov.cn/detail?id=ff808181927f127601928f14aee22764
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区预算绩效管理条例»

/- 原文
第十三条　旗县级以上人民政府财政部门应当加强新增重大政策和项目预算审核，必要时可以组织第三方机构独立开展绩效评估，审核和评估结果作为预算安排的重要参考依据。
-/

/- 新增重大政策和项目预算。旗县级以上财政部门对新增重大事项强化审核，必要时可组织第三方独立评估。 -/
def requiresEnhancedReview (eligibleAuthority newItem major : Bool) : Bool :=
  eligibleAuthority && newItem && major

def mayCommissionIndependentAssessment
    (eligibleAuthority newItem major necessary : Bool) : Bool :=
  requiresEnhancedReview eligibleAuthority newItem major && necessary

theorem reviewStillRequiredWithoutThirdParty :
    requiresEnhancedReview true true true = true ∧
    mayCommissionIndependentAssessment true true true false = false := by decide

example : mayCommissionIndependentAssessment true true true true = true := by decide
example : mayCommissionIndependentAssessment true false true true = false := by decide

/- 原文
第二十三条　旗县级以上人民政府财政部门对于绩效运行重点监控中发现的问题和风险进行研判，存在严重问题的政策、项目应当暂缓或者停止预算拨款，督促及时整改落实。
-/

/- 绩效运行重点监控。重点监控发现严重问题的政策或项目应暂缓或停止拨款。 -/
inductive FundingStep where
  | continuePayment | deferPayment | stopPayment
  deriving DecidableEq

def fundingStepMeetsRestriction
    (foundInPriorityMonitoring serious : Bool) (step : FundingStep) : Bool :=
  if foundInPriorityMonitoring && serious then
    decide (step = .deferPayment ∨ step = .stopPayment)
  else true

theorem seriousFindingBarsContinuedFunding :
    fundingStepMeetsRestriction true true .deferPayment = true ∧
    fundingStepMeetsRestriction true true .continuePayment = false := by decide

example : fundingStepMeetsRestriction true true .stopPayment = true := by decide
example : fundingStepMeetsRestriction true false .continuePayment = true := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区预算绩效管理条例»
