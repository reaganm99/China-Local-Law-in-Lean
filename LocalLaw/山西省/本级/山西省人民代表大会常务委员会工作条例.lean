import Std

/- 《山西省人民代表大会常务委员会工作条例》
山西省人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016128728807308c
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128728807308c
-/

namespace LocalLaw.«山西省».«本级».«山西省人民代表大会常务委员会工作条例»

/- 原文
第六条　常务委员会负责召集省人民代表大会会议，主持省人民代表大会的预备会议。
常务委员会应当在省人民代表大会会议举行30日前，将开会日期和会议建议议程通知省人民代表大会代表。
临时召集的省人民代表大会会议不适用前款的规定。
-/

/- 省人大会议预先通知。非临时召集时，须提前至少30日向代表通知日期和建议议程。 -/
def satisfiesSessionNotice (speciallyConvene dateAndAgendaNotified : Bool) (daysBefore : Nat) : Bool :=
  speciallyConvene || (dateAndAgendaNotified && decide (30 ≤ daysBefore))

theorem ordinarySessionDay29Fails : satisfiesSessionNotice false true 29 = false := by decide

example : satisfiesSessionNotice false true 30 = true := by decide
example : satisfiesSessionNotice false false 31 = false := by decide
example : satisfiesSessionNotice true false 0 = true := by decide

/- 原文
第二十五条　常务委员会会议审议议案或有关工作报告时，常务委员会组成人员有权对省人民政府及其所属工作部门、省高级人民法院、省人民检察院提出询问;被询问机关的负责人应当到会回答询问。
-/

/- 常委会会议审议时的询问。常委会组成人员在会议审议议案或有关工作报告时，可询问列明机关。有符合该范围的询问时，被询问机关负责人须到会回答。 -/
def hasInquiryRight (isMember deliberatingBill deliberatingWorkReport isListedAgency : Bool) : Bool :=
  isMember && (deliberatingBill || deliberatingWorkReport) && isListedAgency

def headMustAttendAndAnswer (inquiryMade isMember deliberatingBill deliberatingWorkReport isListedAgency : Bool) : Bool :=
  inquiryMade && hasInquiryRight isMember deliberatingBill deliberatingWorkReport isListedAgency

theorem listedAgencyMustAnswer : headMustAttendAndAnswer true true false true true = true := by decide

example : headMustAttendAndAnswer true true true false true = true := by decide
example : headMustAttendAndAnswer true true false false true = false := by decide
example : headMustAttendAndAnswer true true false true false = false := by decide

end LocalLaw.«山西省».«本级».«山西省人民代表大会常务委员会工作条例»
