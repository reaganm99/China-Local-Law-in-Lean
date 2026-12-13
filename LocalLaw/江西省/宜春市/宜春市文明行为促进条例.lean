import Std

/- 《宜春市文明行为促进条例》
宜春市人民代表大会常务委员会 · 索引公布日 2020-12-08，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e0979252c7c
-/

namespace LocalLaw.«江西省».«宜春市».«宜春市文明行为促进条例»

/- 原文
第三十三条　单位和个人有权通过口头、信函、电子邮件、拨打12345政府服务热线等方式投诉、举报不文明行为，对不履行或者不适当履行文明行为促进工作职责的单位及其工作人员，提出意见和建议。
接到投诉、举报和意见建议的部门，应当依法及时调查处理，对举报人、投诉人的身份信息等应当予以保密。
-/

/- 接到不文明行为投诉或者举报的部门。部门应当依法及时调查处理，并对投诉人、举报人的身份信息等予以保密。 -/
def complaintOrReportDuties (receivedComplaint receivedReport : Bool) : Bool × Bool :=
  let duty := receivedComplaint || receivedReport
  (duty, duty)

theorem reportTriggersInvestigationAndConfidentiality (receivedComplaint : Bool) :
    complaintOrReportDuties receivedComplaint true = (true, true) := by
  cases receivedComplaint <;> rfl

example : complaintOrReportDuties true false = (true, true) := rfl
example : complaintOrReportDuties false false = (false, false) := rfl

/- 原文
第三十六条　违反本条例规定实施不文明行为，当事人主动消除或者减轻违法行为危害后果的，应当依法从轻或者减轻行政处罚；违法行为轻微并及时纠正，没有造成危害后果的，不予行政处罚。
-/

/- 违反本条例实施的不文明行为，限不予行政处罚分支。违法行为轻微、及时纠正且未造成危害后果的，不予行政处罚。 -/
def qualifiesForNoPenalty (minor correctedPromptly causedHarm : Bool) : Bool :=
  minor && correctedPromptly && !causedHarm

theorem harmBlocksThisNoPenaltyGround (minor correctedPromptly : Bool) :
    qualifiesForNoPenalty minor correctedPromptly true = false := by
  simp [qualifiesForNoPenalty]

example : qualifiesForNoPenalty true true false = true := rfl
example : qualifiesForNoPenalty true false false = false := rfl

end LocalLaw.«江西省».«宜春市».«宜春市文明行为促进条例»
