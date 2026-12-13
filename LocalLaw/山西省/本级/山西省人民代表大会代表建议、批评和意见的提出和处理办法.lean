import Std

/- 《山西省人民代表大会代表建议、批评和意见的提出和处理办法》
山西省人民代表大会 · 索引公布日 2021-01-23，施行日 2021-03-01
https://flk.npc.gov.cn/detail?id=ff8081817b338e72017b37db7c1f083a
-/

namespace LocalLaw.«山西省».«本级».«山西省人民代表大会代表建议、批评和意见的提出和处理办法»

/- 原文
第三十一条　承办单位对代表建议、批评和意见的答复，应当送人事代表工作委员会；属于省人民政府职权范围内的，还应当送省人民政府办公厅。
-/

/- 承办单位答复的送达。答复均须送人事代表工作委员会，属于省政府职权范围的还须送省政府办公厅。 -/
def replyDeliveryComplete (inGovernmentScope sentToCommittee sentToGeneralOffice : Bool) : Bool :=
  sentToCommittee && (!inGovernmentScope || sentToGeneralOffice)

theorem governmentReplyNeedsBothRecipients (committee office : Bool) :
    replyDeliveryComplete true committee office = true ↔ committee = true ∧ office = true := by
  cases committee <;> cases office <;> decide

example : replyDeliveryComplete false true false = true := by decide
example : replyDeliveryComplete true true false = false := by decide
example : replyDeliveryComplete false false true = false := by decide

/- 原文
第三十六条　省人民代表大会常务委员会应当建立"省人大代表建议直通车"制度。
人事代表工作委员会应当对代表在省人民代表大会闭会期间提出的或者其他需要重点办理的建议、批评和意见，通过"省人大代表建议直通车"的形式交有关机关、组织重点办理。
-/

/- 人事代表工作委员会交办建议。闭会期间提出或者其他需要重点办理的代表建议、批评和意见，通过直通车交有关机关、组织重点办理。 -/
def requiresDirectReferral (submittedDuringRecess otherwiseNeedsPriority : Bool) : Bool :=
  submittedDuringRecess || otherwiseNeedsPriority

theorem eitherGroundTriggersDirectReferral (recess priority : Bool) :
    requiresDirectReferral recess priority = true ↔ recess = true ∨ priority = true := by
  cases recess <;> cases priority <;> decide

example : requiresDirectReferral true false = true := by decide
example : requiresDirectReferral false true = true := by decide
example : requiresDirectReferral false false = false := by decide

end LocalLaw.«山西省».«本级».«山西省人民代表大会代表建议、批评和意见的提出和处理办法»
