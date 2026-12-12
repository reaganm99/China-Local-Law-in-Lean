import Std

/- 《南京市人民代表大会常务委员会讨论决定重大事项的规定》
南京市人民代表大会常务委员会 · 索引公布日 2023-10-10，施行日 2023-10-10
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6ec91c210c65
-/

namespace LocalLaw.«江苏省».«南京市».«南京市人民代表大会常务委员会讨论决定重大事项的规定»

/- 原文
第五条　除市人民代表大会交付的外，提请市人大常委会讨论、决定的重大事项的议案或者报告，可以由下列主体提出：
（一）市人大常委会主任会议（以下简称主任会议）；
（二）市人民政府、市监察委员会、市中级人民法院、市人民检察院；
（三）市人民代表大会各专门委员会；
（四）市人大常委会组成人员五人以上联名。
-/

/- 非市人民代表大会交付的重大事项。市人大常委会组成人员可以五人以上联名提出。 -/
def memberProposalMeetsThreshold (members : Nat) : Bool :=
  decide (5 ≤ members)

theorem fiveMembersMayJointlySubmit : memberProposalMeetsThreshold 5 = true := by decide

example : memberProposalMeetsThreshold 6 = true := by decide
example : memberProposalMeetsThreshold 4 = false := by decide

/- 原文
第六条　拟提请市人大常委会审议的重大事项，应当在每年年初提出议题，经主任会议讨论通过后，列入市人大常委会年度工作计划。特殊情况需要增加的，经主任会议同意可以提请市人大常委会审议。
向市人大常委会提出的重大事项议案、报告，应当在市人大常委会会议举行十日前送交市人大常委会办公厅。
-/

/- 重大事项的议题安排与材料送交。常规议题须年初提出并经主任会议讨论通过，特殊增补须经主任会议同意，议案和报告须至少提前十日送交。 -/
def agendaAndDeliveryReady
    (raisedAtStart approvedForAnnualPlan specialAddition approvedForAddition : Bool)
    (daysBeforeMeeting : Nat) : Bool :=
  ((raisedAtStart && approvedForAnnualPlan) || (specialAddition && approvedForAddition)) &&
    decide (10 ≤ daysBeforeMeeting)

theorem specialAdditionWithTimelyDelivery :
    agendaAndDeliveryReady false false true true 10 = true := by decide

example : agendaAndDeliveryReady true true false false 11 = true := by decide
example : agendaAndDeliveryReady true true false false 9 = false := by decide
example : agendaAndDeliveryReady false false true false 10 = false := by decide

end LocalLaw.«江苏省».«南京市».«南京市人民代表大会常务委员会讨论决定重大事项的规定»
