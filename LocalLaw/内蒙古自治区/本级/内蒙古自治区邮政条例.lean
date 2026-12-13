import Std

/- 《内蒙古自治区邮政条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2022-11-23，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420bb137323a
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区邮政条例»

/- 原文
第三十三条　《快递业务经营许可证》记载事项发生变化的，经营快递业务的企业应当向作出行政许可决定的邮政管理部门提出申请；邮政管理部门依法办理变更手续。
-/

/- 快递经营许可变更申请。许可证记载事项变化时，经营快递业务的企业向原许可决定部门提出申请。 -/
def meetsAmendmentFilingRule (itemsChanged filed originalOffice : Bool) : Bool :=
  !itemsChanged || (filed && originalOffice)

theorem otherOfficeDoesNotMeetFilingRule (filed : Bool) :
    meetsAmendmentFilingRule true filed false = false := by
  cases filed <;> decide

example : meetsAmendmentFilingRule true true true = true := by decide
example : meetsAmendmentFilingRule true false true = false := by decide

/- 原文
第四十三条　快递企业凭自治区邮政管理部门的有关文件，向公安交通管理部门申请核发快递揽收、投递车辆通行证。凭通行证，快递揽收、投递车辆可以在市区通行、停靠。
-/

/- 快递揽收与投递车辆通行证。快递企业凭自治区邮政管理部门文件向公安交通管理部门申请通行证，持证车辆可以在市区通行、停靠。 -/
def qualifiesToApply (courierEnterprise postalDocuments trafficPoliceOffice : Bool) : Bool :=
  courierEnterprise && postalDocuments && trafficPoliceOffice

def urbanTravelAndStoppingAllowed (collectionOrDeliveryVehicle hasPermit : Bool) : Bool :=
  collectionOrDeliveryVehicle && hasPermit

theorem applicationDocumentsDoNotReplacePermit :
    qualifiesToApply true true true = true ∧
      urbanTravelAndStoppingAllowed true false = false := by decide

example : urbanTravelAndStoppingAllowed true true = true := by decide
example : qualifiesToApply true true false = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区邮政条例»
