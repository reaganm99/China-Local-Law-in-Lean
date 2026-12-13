import Std

/- 《乌海市住宅物业管理条例》
乌海市人民代表大会常务委员会 · 索引公布日 2022-06-02，施行日 2022-07-01
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816bb0b2ea26aa
-/

namespace LocalLaw.«内蒙古自治区».«乌海市».«乌海市住宅物业管理条例»

/- 原文
第二十六条　业主共同决定由物业服务人提供物业管理的，可以授权业主委员会或者物业管理委员会进行招标，继续聘用原物业服务人的除外。
业主与物业服务人对收费标准不能达成一致意见的，双方应当委托专业评估机构评估。双方对委托专业评估机构意见不一致的，由市、区人民政府住宅物业行政主管部门指定专业评估机构评估。
鼓励业主通过市住宅物业行政主管部门建立的招投标平台选聘物业服务人。
-/

/- 收费标准争议。区分双方委托评估与主管部门指定评估 -/
inductive AssessmentRoute where
  | noAssessmentRequiredByThisClause
  | jointEngagement
  | designationByCityOrDistrictAuthority
  deriving DecidableEq

def assessmentRoute (feeAgreement engagementAgreement : Bool) : AssessmentRoute :=
  if feeAgreement then .noAssessmentRequiredByThisClause
  else if engagementAgreement then .jointEngagement
  else .designationByCityOrDistrictAuthority

theorem assessmentRouteOnFeeDispute (engagementAgreement : Bool) :
    assessmentRoute false engagementAgreement =
      (if engagementAgreement then AssessmentRoute.jointEngagement
        else AssessmentRoute.designationByCityOrDistrictAuthority) := by
  rfl

example : assessmentRoute false true = .jointEngagement := by decide
example : assessmentRoute false false = .designationByCityOrDistrictAuthority := by decide
example : assessmentRoute true false ≠ .designationByCityOrDistrictAuthority := by decide

/- 原文
第四十条　专项维修资金属于业主所有，应当用于共用部位、共用设施设备保修期满后维修、更新和改造，不得挪作他用。
专项维修资金由人民政府住宅物业行政主管部门代管，存入银行专用账户。
市人民政府住宅物业行政主管部门应当优化专项维修资金使用流程，简化申请材料，缩短审核时限。建立紧急维修事项清单，符合清单内容的，业主委员会可直接申请使用维修资金，尚未产生业主委员会的，由镇人民政府、街道办事处或社区组织代为维修，并从维修资金中列支相关费用。因排水、消防设施、电梯等紧急事项使用维修资金的，维修工程完成后，应当公开维修资金使用总额及业主分摊情况。
-/

/- 紧急维修事项的维修资金申请。符合紧急维修事项清单的，业主委员会可直接申请使用维修资金，尚无业主委员会的由规定主体代修并列支 -/
inductive EmergencyRepairRoute where
  | outsideListedProcedure
  | committeeDirectApplication
  | substituteRepairChargedToFund
  deriving DecidableEq

def emergencyRepairRoute (onEmergencyList hasOwnersCommittee : Bool) :
    EmergencyRepairRoute :=
  if !onEmergencyList then .outsideListedProcedure
  else if hasOwnersCommittee then .committeeDirectApplication
  else .substituteRepairChargedToFund

theorem listedRepairWithoutCommittee (onEmergencyList : Bool) :
    emergencyRepairRoute onEmergencyList false = .substituteRepairChargedToFund ↔
      onEmergencyList = true := by
  cases onEmergencyList <;> decide

example : emergencyRepairRoute true false = .substituteRepairChargedToFund := by decide
example : emergencyRepairRoute true true = .committeeDirectApplication := by decide
example : emergencyRepairRoute false true ≠ .committeeDirectApplication := by decide

end LocalLaw.«内蒙古自治区».«乌海市».«乌海市住宅物业管理条例»
