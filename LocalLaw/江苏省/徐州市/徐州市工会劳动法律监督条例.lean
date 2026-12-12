import Std

/- 《徐州市工会劳动法律监督条例》
徐州市人民代表大会常务委员会 · 索引公布日 2022-01-20，施行日 2022-03-01
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc520e274d7a
-/

namespace LocalLaw.«江苏省».«徐州市».«徐州市工会劳动法律监督条例»

/- 原文
第十一条　对违反劳动法律、法规，侵犯劳动者合法权益行为的举报和投诉，工会应当登记受理，及时处理并反馈。
在举报人受到打击报复时，工会应当维护其合法权益。
-/

/- 工会处理举报投诉及维护举报人权益。举报投诉涉及违反劳动法律法规且侵犯劳动者合法权益时，工会负登记受理、及时处理和反馈义务。受打击报复的举报人另受权益保护。 -/
def handlingRequired (reportOrComplaint violatesLaborLaw infringesWorkerRights : Bool) : Bool :=
  reportOrComplaint && violatesLaborLaw && infringesWorkerRights

def retaliationProtectionRequired (isReporter suffersRetaliation : Bool) : Bool :=
  isReporter && suffersRetaliation

theorem qualifyingComplaintRequiresHandlingWithoutRetaliation :
    handlingRequired true true true = true ∧ retaliationProtectionRequired true false = false := by
  decide

example : handlingRequired true false true = false := by decide
example : retaliationProtectionRequired true true = true := by decide

/- 原文
第二十条　劳动者对用人单位违反劳动法律、法规，侵犯其合法权益行为提起仲裁或者诉讼的，工会应当对其提供支持和帮助。
-/

/- 工会对劳动者仲裁或者诉讼的支持和帮助。劳动者因用人单位违反劳动法律法规且侵犯其合法权益提起仲裁或诉讼时，工会应当支持和帮助。 -/
def unionSupportRequired (employerViolatesLaborLaw infringesClaimantRights
    workerInitiatesArbitration workerInitiatesLitigation : Bool) : Bool :=
  employerViolatesLaborLaw && infringesClaimantRights &&
    (workerInitiatesArbitration || workerInitiatesLitigation)

theorem arbitrationOrLitigationTriggersUnionSupport :
    unionSupportRequired true true true false = true ∧
    unionSupportRequired true true false true = true := by
  decide

example : unionSupportRequired true true false true = true := by decide
example : unionSupportRequired true false true false = false := by decide

end LocalLaw.«江苏省».«徐州市».«徐州市工会劳动法律监督条例»
