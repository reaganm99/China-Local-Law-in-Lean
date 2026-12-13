import Std

/- 《内蒙古自治区保障农民工工资支付条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2025-05-29，施行日 2025-07-01
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cb844a3495e
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区保障农民工工资支付条例»

/- 原文
第二十条　建设单位与施工总承包单位或者承包单位与分包单位因工程数量、质量、造价等产生争议的，建设单位不得因争议拒绝、减缓拨付工程款中的人工费用，施工总承包单位也不得因争议拒绝、减缓代发农民工工资。
-/

/- 工程争议下的拨付和代发。建设单位不得以规定的工程争议为由拒绝或减缓拨付人工费用，施工总承包单位不得以此拒绝或减缓代发农民工工资 -/
inductive PaymentStep
  | ownerLaborCostTransfer | generalContractorWageDisbursement | other

inductive PaymentAction
  | refuse | delay | proceed

def prohibitedForProjectDispute (coveredDispute basedOnDispute : Bool)
    (step : PaymentStep) (action : PaymentAction) : Bool :=
  coveredDispute && basedOnDispute && (match step, action with
    | .ownerLaborCostTransfer, .refuse | .ownerLaborCostTransfer, .delay
    | .generalContractorWageDisbursement, .refuse
    | .generalContractorWageDisbursement, .delay => true
    | _, _ => false)

theorem delayCannotBeBasedOnDispute :
    prohibitedForProjectDispute true true .ownerLaborCostTransfer .delay = true ∧
    prohibitedForProjectDispute true true .generalContractorWageDisbursement .delay = true := by
  decide

example : prohibitedForProjectDispute true true .generalContractorWageDisbursement .refuse = true := by decide
example : prohibitedForProjectDispute true false .ownerLaborCostTransfer .delay = false := by decide

/- 原文
第四十条　旗县级以上人民政府人力资源社会保障行政部门，通过书面、电话、短信等能够确认拖欠农民工工资的用人单位或者个人收悉的方式，通知其在指定的时间内到指定的地点配合解决支付农民工工资，其拒不按时到指定的地点配合解决或者明确表示拒不支付工资的，欠薪线索由人力资源社会保障行政部门移送公安机关。
-/

/- 通知后移送欠薪线索。以可确认收悉的方式通知欠薪单位或者个人按指定时间地点配合后，拒不按时到场配合或明确拒付的，由人社部门移送欠薪线索 -/
def mustReferWageArrears (coveredNotice refusesTimelyCooperation explicitlyRefusesPayment : Bool) : Bool :=
  coveredNotice && (refusesTimelyCooperation || explicitlyRefusesPayment)

theorem explicitRefusalTriggersReferral (refusesTimelyCooperation : Bool) :
    mustReferWageArrears true refusesTimelyCooperation true = true := by
  cases refusesTimelyCooperation <;> decide

example : mustReferWageArrears true true false = true := by decide
example : mustReferWageArrears true false false = false := by decide
example : mustReferWageArrears false true false = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区保障农民工工资支付条例»
