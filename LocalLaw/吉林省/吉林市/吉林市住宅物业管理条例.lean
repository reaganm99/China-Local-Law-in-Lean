import Std

/- 《吉林市住宅物业管理条例》
吉林市人民代表大会常务委员会 · 索引公布日 2025-10-10，施行日 2025-10-10
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a04603d7b5bd9
-/

namespace LocalLaw.«吉林省».«吉林市».«吉林市住宅物业管理条例»

/- 原文
第八条　房屋的所有权人为业主。本条例所称业主还包括其他符合法律、法规规定的单位或者个人。
-/

/- 业主范围。房屋所有权人及其他符合法律、法规规定的单位或个人均为业主。 -/
def isPropertyOwner (hasTitle otherwiseLegallyQualified : Bool) : Bool :=
  hasTitle || otherwiseLegallyQualified

theorem otherQualifiedOwner : isPropertyOwner false true = true := by rfl

example : isPropertyOwner true false = true := by decide
example : isPropertyOwner false false = false := by decide

/- 原文
第十九条　协议选聘前期物业服务人的，需经物业所在地的县（市、区）人民政府物业主管部门批准。
-/

/- 协议选聘前期物业服务人。协议选聘须经物业所在地县市区人民政府物业主管部门批准。 -/
inductive PropertyApproval where
  | none | otherAuthority | localCountyPropertyAuthority

def satisfiesAgreementSelection (byAgreement : Bool) (approval : PropertyApproval) : Bool :=
  match approval with
  | .localCountyPropertyAuthority => true
  | _ => !byAgreement

theorem localApprovalRequired : satisfiesAgreementSelection true .otherAuthority = false := by rfl

example : satisfiesAgreementSelection true .localCountyPropertyAuthority = true := by decide
example : satisfiesAgreementSelection true .none = false := by decide

/- 原文
第二十四条　物业服务人应当按照相关规定制定安全防范应急预案，落实安全责任，建立共用部位和共用设施设备的日常巡查、检查制度。
物业管理区域内出现下列情形之一的，物业服务人应当采取应急措施，立即向相关部门、街道办事处、乡镇人民政府或者专业经营单位报告，并协助做好处置工作：
（一）发生火灾、水患、爆炸、自然灾害等危及人身、建筑物安全或者造成人员伤亡的；
（二）发生群体性安全、卫生事件或者重大人身伤亡事件；
（三）发现擅自变动建筑主体和承重结构、违法搭建建筑物、构筑物或者私挖地下空间等严重危及房屋使用安全的行为；
（四）建筑物及其附属设施存在安全隐患，严重危及业主、物业使用人以及建筑物安全；
（五）其他严重影响业主、物业使用人正常生活和危及人身安全的事件。
-/

/- 物业服务人的报告与协助义务。物业管理区域内发生本条列举情形之一，物业服务人须立即向条列接受主体报告并协助处置。 -/
inductive ReportRecipient where
  | relevantDepartment | subdistrictOffice | townshipGovernment | professionalOperator | other

def propertyIncidentDuties (inManagedArea listedIncident : Bool) : Bool × Bool :=
  (inManagedArea && listedIncident, inManagedArea && listedIncident)

def validIncidentRecipient (recipient : ReportRecipient) : Bool :=
  match recipient with
  | .other => false
  | _ => true

theorem incidentRequiresReportAndAssistance : propertyIncidentDuties true true = (true, true) := by rfl

example : propertyIncidentDuties false true = (false, false) := by decide
example : validIncidentRecipient .townshipGovernment = true := by decide
example : validIncidentRecipient .other = false := by decide

/- 原文
第三十九条　本条例自公告之日起施行。
-/

/- 施行日。按档案公告日2025年10月10日纳入起算，当日前一日不纳入。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def propertyStartReached (dateYYYYMMDD : Nat) : Bool :=
  decide (20251010 ≤ dateYYYYMMDD)

theorem propertyAnnouncementIncluded : propertyStartReached 20251010 = true := by decide

example : propertyStartReached 20251011 = true := by decide
example : propertyStartReached 20251009 = false := by decide

end LocalLaw.«吉林省».«吉林市».«吉林市住宅物业管理条例»
