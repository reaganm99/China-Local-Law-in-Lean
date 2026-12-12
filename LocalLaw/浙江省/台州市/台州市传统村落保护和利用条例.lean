import Std

/- 《台州市传统村落保护和利用条例》
台州市人民代表大会常务委员会 · 索引公布日 2018-12-14，施行日 2019-03-01
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168e5a5b7c50d4a
-/

namespace LocalLaw.«浙江省».«台州市».«台州市传统村落保护和利用条例»

/- 原文
第十九条　传统建筑的维护修缮，由所有权人负责，所有权人与使用权人另有约定的除外；没有所有权人的，由村民委员会负责。县（市、区）人民政府可以制定具体办法对维护修缮给予财政补助、贷款贴息、奖励。
传统建筑有灭失危险，所有权人、使用权人或者村民委员会不具备维护修缮能力的，县（市、区）人民政府应当及时组织维护修缮。
-/

/- 传统建筑灭失危险下的组织修缮。同时出现灭失危险和相应责任主体缺乏维护修缮能力时，县级政府须及时组织修缮 -/
def countyMustOrganizeTimelyRepair (atRiskOfLoss responsiblePartyCanRepair : Bool) : Bool :=
  atRiskOfLoss && !responsiblePartyCanRepair

theorem noLossDangerNoEmergencyRepairDuty (responsiblePartyCanRepair : Bool) :
    countyMustOrganizeTimelyRepair false responsiblePartyCanRepair = false := rfl

example : countyMustOrganizeTimelyRepair true false = true := rfl
example : countyMustOrganizeTimelyRepair true true = false := rfl

/- 原文
第三十三条　建立传统村落保护监督员制度。传统村落所在县（市、区）人民政府应当聘请传统村落保护专家、村民担任监督员。
鼓励建立传统村落保护志愿者服务队伍，引导公众参与传统村落保护和宣传工作。
-/

/- 传统村落保护监督员聘任。传统村落所在县级政府应当聘请保护专家和村民担任监督员 -/
def supervisorAppointmentDutyMet (appointedProtectionExpert appointedVillager : Bool) : Bool :=
  appointedProtectionExpert && appointedVillager

theorem expertAloneDoesNotMeetAppointmentDuty :
    supervisorAppointmentDutyMet true false = false := rfl

example : supervisorAppointmentDutyMet true true = true := rfl
example : supervisorAppointmentDutyMet false true = false := rfl

end LocalLaw.«浙江省».«台州市».«台州市传统村落保护和利用条例»
