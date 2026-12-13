import Std

/- 《秦皇岛市电力设施保护条例》
秦皇岛市人民代表大会常务委员会 · 索引公布日 2024-07-30，施行日 2024-07-30
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169ae26dc405a
-/

namespace LocalLaw.«河北省».«秦皇岛市».«秦皇岛市电力设施保护条例»

/- 原文
第六条　电力设施受国家法律、法规保护。任何单位和个人都有保护电力设施安全的义务，有权制止危害、破坏电力设施的行为，并及时向电力行政主管部门、公安机关或者电力企业投诉、举报。
电力行政主管部门和电力企业应当建立投诉、举报受理制度，公开投诉、举报电话和电子邮箱等联系方式，对投诉、举报及时作出处理。
-/

/- 第二款受理制度与公开义务。电力行政主管部门和电力企业均须建立受理制度、公开联系方式并及时处理 -/
def complaintHandlingCompliant (systemEstablished contactsPublic timely : Bool) : Bool :=
  systemEstablished && contactsPublic && timely

theorem complaintHandlingRequiresTimeliness (timely : Bool) :
    complaintHandlingCompliant true true timely = timely := rfl

example : complaintHandlingCompliant true true true = true := rfl
example : complaintHandlingCompliant true true false = false := rfl

/- 原文
第三十二条　电力企业以及其他电力设施所有权人或者管理人违反本条例规定，引发安全事故，造成他人损失的，应当承担赔偿责任。
-/

/- 条例规定的赔偿责任要件。电力企业及其他设施所有权人、管理人违反条例规定且引发安全事故并造成他人损失时承担赔偿责任 -/
def compensationTriggered (coveredActor violation causedAccident thirdPartyLoss : Bool) : Bool :=
  coveredActor && violation && causedAccident && thirdPartyLoss

theorem noCompensationUnderArticleWithoutLoss (coveredActor violation causedAccident : Bool) :
    compensationTriggered coveredActor violation causedAccident false = false := by
  simp [compensationTriggered]

example : compensationTriggered true true true true = true := rfl
example : compensationTriggered true true true false = false := rfl

end LocalLaw.«河北省».«秦皇岛市».«秦皇岛市电力设施保护条例»
