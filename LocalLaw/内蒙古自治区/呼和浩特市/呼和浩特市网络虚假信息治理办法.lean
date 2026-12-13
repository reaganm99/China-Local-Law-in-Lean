import Std

/- 《呼和浩特市网络虚假信息治理办法》
呼和浩特市人民代表大会常务委员会 · 索引公布日 2026-08-03，施行日 2026-09-01
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c5b1d433e7
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市网络虚假信息治理办法»

/- 原文
第十六条　网信部门和有关主管部门应当对网络信息内容服务平台履行网络信息内容管理主体责任情况开展监督检查，发现网络信息内容服务平台存在网络虚假信息的，应当要求网络信息内容服务平台停止传输，依法采取删除、屏蔽、断开链接等处置措施。
网络信息内容服务平台对网信部门和有关部门依法实施的监督检查和处置措施，应当予以配合。
-/

/- 第二款的平台配合义务。网信部门或者有关部门依法实施监督检查或处置措施时，网络信息内容服务平台应当配合。 -/
inductive DepartmentAction where
  | inspection
  | handlingMeasure
  | other

def platformCooperationDuty (competentDepartment lawfullyConducted : Bool)
    (action : DepartmentAction) : Bool :=
  competentDepartment && lawfullyConducted &&
    (match action with
      | .inspection | .handlingMeasure => true
      | .other => false)

theorem platformMustCooperateWithLawfulDepartmentAction (action : DepartmentAction)
    (covered : action = .inspection ∨ action = .handlingMeasure) :
    platformCooperationDuty true true action = true := by
  rcases covered with rfl | rfl <;> rfl

example : platformCooperationDuty true true .inspection = true := by decide
example : platformCooperationDuty true true .handlingMeasure = true := by decide
example : platformCooperationDuty true false .inspection = false := by decide
example : platformCooperationDuty false true .handlingMeasure = false := by decide

/- 原文
第二十三条　违反本办法规定的行为，《中华人民共和国网络安全法》、国务院《互联网信息服务管理办法》等有关法律、法规已经作出具体处罚规定的，从其规定。
-/

/- 已有具体处罚规定时的适用规则。行为违反本办法且有关法律、法规已有具体处罚规定时，从其规定。 -/
def followExistingPenaltyRule (breach hasSpecificPenaltyInRelevantLaw : Bool) : Bool :=
  breach && hasSpecificPenaltyInRelevantLaw

theorem existingSpecificPenaltyRuleAppliesWhenBothConditionsHold
    (breach hasSpecificPenaltyInRelevantLaw : Bool) :
    followExistingPenaltyRule breach hasSpecificPenaltyInRelevantLaw = true ↔
      breach = true ∧ hasSpecificPenaltyInRelevantLaw = true := by
  cases breach <;> cases hasSpecificPenaltyInRelevantLaw <;> decide

example : followExistingPenaltyRule true true = true := by decide
example : followExistingPenaltyRule true false = false := by decide
example : followExistingPenaltyRule false true = false := by decide

end LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市网络虚假信息治理办法»


/- 《呼和浩特市网络虚假信息治理办法》
呼和浩特市人民代表大会常务委员会 · 索引公布日 2026-08-03，施行日 2026-09-01
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c5b1d433e7
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市网络虚假信息治理办法».Extra3

/- 原文
第三条　网络虚假信息治理工作坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，贯彻总体国家安全观，以培育和践行社会主义核心价值观为根本，形成党委领导、政府管理、企业履责、社会监督、网民自律等多主体参与，经济、法律、技术等多种手段相结合的综合治网格局。
-/

/- 治理组织原则。条文规定党的领导、工作主线、总体国家安全观和核心价值观，以及多主体与多手段治理安排。 -/
def falseInformationGovernance (partyLeadership nationalCommunityAwareness overallNationalSecurity coreSocialistValues partyCommitteeLeadership governmentManagement enterpriseResponsibility publicOversight userSelfRegulation combinedEconomicLegalTechnicalApproach : Bool) : Bool :=
  partyLeadership && nationalCommunityAwareness && overallNationalSecurity && coreSocialistValues && partyCommitteeLeadership && governmentManagement && enterpriseResponsibility && publicOversight && userSelfRegulation && combinedEconomicLegalTechnicalApproach

theorem falseInformationGovernanceIff (partyLeadership nationalCommunityAwareness overallNationalSecurity coreSocialistValues partyCommitteeLeadership governmentManagement enterpriseResponsibility publicOversight userSelfRegulation combinedEconomicLegalTechnicalApproach : Bool) :
    falseInformationGovernance partyLeadership nationalCommunityAwareness overallNationalSecurity coreSocialistValues partyCommitteeLeadership governmentManagement enterpriseResponsibility publicOversight userSelfRegulation combinedEconomicLegalTechnicalApproach = true ↔ partyLeadership = true ∧ nationalCommunityAwareness = true ∧ overallNationalSecurity = true ∧ coreSocialistValues = true ∧ partyCommitteeLeadership = true ∧ governmentManagement = true ∧ enterpriseResponsibility = true ∧ publicOversight = true ∧ userSelfRegulation = true ∧ combinedEconomicLegalTechnicalApproach = true := by
  simp [falseInformationGovernance, Bool.and_eq_true, and_assoc]

example : falseInformationGovernance true true true true true true true true true true = true := by decide
example : falseInformationGovernance false true true true true true true true true true = false := by decide
example : falseInformationGovernance true false true true true true true true true true = false := by decide
example : falseInformationGovernance true true false true true true true true true true = false := by decide
example : falseInformationGovernance true true true false true true true true true true = false := by decide
example : falseInformationGovernance true true true true false true true true true true = false := by decide
example : falseInformationGovernance true true true true true false true true true true = false := by decide
example : falseInformationGovernance true true true true true true false true true true = false := by decide
example : falseInformationGovernance true true true true true true true false true true = false := by decide
example : falseInformationGovernance true true true true true true true true false true = false := by decide
example : falseInformationGovernance true true true true true true true true true false = false := by decide

end LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市网络虚假信息治理办法».Extra3
