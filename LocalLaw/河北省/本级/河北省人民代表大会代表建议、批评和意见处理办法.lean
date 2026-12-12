import Std

/- 《河北省人民代表大会代表建议、批评和意见处理办法》
河北省人民代表大会常务委员会 · 索引公布日 2020-06-02，施行日 2020-06-02
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762636778853a6
-/

namespace LocalLaw.«河北省».«本级».«河北省人民代表大会代表建议、批评和意见处理办法»

/- 原文
第十四条　根据代表建议、批评和意见涉及的内容，由省人大常委会交由省人民政府、省监察委员会、省高级人民法院、省人民检察院和其他机关、组织研究办理并负责答复。
代表本人提出或者经与代表沟通同意，代表建议、批评和意见可以交由承办单位研究参阅，不再书面答复。
-/

/- 第二款研究参阅程序。代表本人提出或者经沟通同意时，可以交承办单位研究参阅，采用该程序时不再书面答复 -/
def referenceReviewPermitted (representativeRequested agreedAfterConsultation : Bool) : Bool :=
  representativeRequested || agreedAfterConsultation

def writtenReplyRequiredForRoute (assignedForReferenceReview : Bool) : Bool :=
  !assignedForReferenceReview

theorem referenceReviewWithoutRequest (agreedAfterConsultation : Bool) :
    referenceReviewPermitted false agreedAfterConsultation = agreedAfterConsultation := by
  rfl

example : referenceReviewPermitted true false = true := by decide
example : referenceReviewPermitted false true = true := by decide
example : referenceReviewPermitted false false = false := by decide
example : writtenReplyRequiredForRoute true = false := by decide

/- 原文
第十六条　代表建议、批评和意见需要两个以上单位共同研究办理的，由有关单位会同办理或者分别办理。对会同办理的代表建议、批评和意见，交办时应当确定主办单位和会办单位。
-/

/- 两单位以上的办理方式及会同交办。共同研究办理涉及两个以上单位时，可以会同办理或者分别办理；采用会同办理时，交办须确定主办单位和会办单位 -/
def meetsJointAssignmentRequirement
    (unitCount : Nat) (jointHandling leadAssigned cooperatingAssigned : Bool) : Bool :=
  if 2 ≤ unitCount ∧ jointHandling = true then
    leadAssigned && cooperatingAssigned
  else true

theorem jointAssignmentRequiresBoth (unitCount : Nat) (h : 2 ≤ unitCount)
    (leadAssigned cooperatingAssigned : Bool) :
    meetsJointAssignmentRequirement unitCount true leadAssigned cooperatingAssigned = true ↔
      leadAssigned = true ∧ cooperatingAssigned = true := by
  simp [meetsJointAssignmentRequirement, h]

example : meetsJointAssignmentRequirement 2 true true true = true := by decide
example : meetsJointAssignmentRequirement 2 true true false = false := by decide
example : meetsJointAssignmentRequirement 3 false false false = true := by decide

end LocalLaw.«河北省».«本级».«河北省人民代表大会代表建议、批评和意见处理办法»
