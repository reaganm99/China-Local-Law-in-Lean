import Std

/- 《博尔塔拉蒙古自治州博尔塔拉河流域生态环境保护条例》
博尔塔拉蒙古自治州人民代表大会常务委员会 · 索引公布日 2020-12-25，施行日 2021-03-01
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017699a5cd431f5a
-/

namespace LocalLaw.«新疆维吾尔自治区».«博尔塔拉蒙古自治州».«博尔塔拉蒙古自治州博尔塔拉河流域生态环境保护条例»

/- 原文
第十二条　博河流域各类规划应当符合国土空间规划、博河流域生态环境保护总体规划的要求，依法进行规划环境影响评价。各类规划之间应当相互衔接，实行多规合一。
编制各类规划以及按照规划进行的资源开发等建设项目，涉及公民、法人和其他组织利益的，有关主管部门应当通过听证会等形式听取利害关系人的意见。
-/

/- 第二款听取利害关系人意见。编制流域规划或按规划进行资源开发等建设项目，涉及公民、法人或其他组织利益的，有关主管部门应当通过听证会等形式听取意见。 -/
def mustHearInterestedParties
    (preparingPlan projectUnderPlan affectsCitizen affectsLegalPerson affectsOtherOrganization : Bool) : Bool :=
  (preparingPlan || projectUnderPlan) && (affectsCitizen || affectsLegalPerson || affectsOtherOrganization)

theorem planning_or_project_requires_hearing_when_interests_affected
    (preparingPlan projectUnderPlan affectsCitizen affectsLegalPerson affectsOtherOrganization : Bool) :
    mustHearInterestedParties preparingPlan projectUnderPlan affectsCitizen affectsLegalPerson affectsOtherOrganization = true ↔
      (preparingPlan = true ∨ projectUnderPlan = true) ∧
      (affectsCitizen = true ∨ affectsLegalPerson = true ∨ affectsOtherOrganization = true) := by
  cases preparingPlan <;> cases projectUnderPlan <;> cases affectsCitizen <;>
    cases affectsLegalPerson <;> cases affectsOtherOrganization <;> decide

example : mustHearInterestedParties false true false true false = true := by decide
example : mustHearInterestedParties true false false false false = false := by decide
example : mustHearInterestedParties false false true false false = false := by decide

/- 原文
第二十条　县（市）级以上人民政府水行政主管部门对取用水总量已达到或者超过控制指标的区域，暂停审批新增取水；对取用水总量接近控制指标的区域，限制审批新增取水。
-/

/- 新增取水审批管控。取用水总量达到或超过控制指标时暂停审批，低于但接近指标时限制审批。条文未量化接近程度，以布尔事实输入。 -/
inductive WithdrawalApprovalControl where
  | suspended
  | restricted
  | noMeasureUnderThisArticle
  deriving DecidableEq

def withdrawalApprovalControl (total limit : Nat) (nearLimit : Bool) : WithdrawalApprovalControl :=
  if limit ≤ total then .suspended
  else if nearLimit then .restricted
  else .noMeasureUnderThisArticle

theorem withdrawal_approval_suspended_at_or_above_limit
    (total limit : Nat) (nearLimit : Bool) (reached : limit ≤ total) :
    withdrawalApprovalControl total limit nearLimit = .suspended := by
  simp [withdrawalApprovalControl, reached]

example : withdrawalApprovalControl 100 100 true = .suspended := by decide
example : withdrawalApprovalControl 99 100 true = .restricted := by decide
example : withdrawalApprovalControl 80 100 false = .noMeasureUnderThisArticle := by decide

end LocalLaw.«新疆维吾尔自治区».«博尔塔拉蒙古自治州».«博尔塔拉蒙古自治州博尔塔拉河流域生态环境保护条例»
