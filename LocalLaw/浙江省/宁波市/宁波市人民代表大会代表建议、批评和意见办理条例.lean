import Std

/- 《宁波市人民代表大会代表建议、批评和意见办理条例》
宁波市人民代表大会常务委员会 · 索引公布日 2017-01-23
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286fa0182dc2
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市人民代表大会代表建议、批评和意见办理条例»

/- 原文
第八条　代表建议、批评和意见应当实事求是，简明扼要，做到有情况、有分析、有具体意见。
代表建议、批评和意见应当一事一件，一般应使用统一印制的代表建议、批评和意见专用纸，并由代表亲笔签名；在代表身份得到电子认证前提下，也可以通过市人大常委会代表建议、批评和意见专用网提出。
-/

/- 第二款电子提出方式。代表身份得到电子认证时，可以通过市人大常委会代表建议、批评和意见专用网提出 -/
def OnlineSubmissionMeetsChannelRequirements
    (identityElectronicallyAuthenticated viaDesignatedSite : Bool) : Prop :=
  identityElectronicallyAuthenticated = true ∧ viaDesignatedSite = true

theorem no_authentication_blocks_online_submission :
    ¬ OnlineSubmissionMeetsChannelRequirements false true := by
  unfold OnlineSubmissionMeetsChannelRequirements
  decide

example : OnlineSubmissionMeetsChannelRequirements true true := by
  unfold OnlineSubmissionMeetsChannelRequirements
  decide

example : ¬ OnlineSubmissionMeetsChannelRequirements true false := by
  unfold OnlineSubmissionMeetsChannelRequirements
  decide

/- 原文
第十三条　代表建议、批评和意见需要两个以上单位共同研究办理的，交办时应当确定主办单位和协办单位，由主办单位会同协办单位研究办理。
-/

/- 共同研究办理的交办要求。需要两个以上单位共同研究办理时，交办须确定主办单位及协办单位 -/
def JointAssignmentMeetsDesignationRequirement
    (requiredUnitCount : Nat) (leadDesignated assistantDesignated : Bool) : Prop :=
  2 ≤ requiredUnitCount → leadDesignated = true ∧ assistantDesignated = true

theorem joint_assignment_requires_assisting_unit
    (requiredUnitCount : Nat) (leadDesignated assistantDesignated : Bool)
    (count : 2 ≤ requiredUnitCount)
    (assignment : JointAssignmentMeetsDesignationRequirement
      requiredUnitCount leadDesignated assistantDesignated) :
    assistantDesignated = true :=
  (assignment count).2

example : JointAssignmentMeetsDesignationRequirement 2 true true := by
  unfold JointAssignmentMeetsDesignationRequirement
  decide

example : ¬ JointAssignmentMeetsDesignationRequirement 2 true false := by
  unfold JointAssignmentMeetsDesignationRequirement
  decide

end LocalLaw.«浙江省».«宁波市».«宁波市人民代表大会代表建议、批评和意见办理条例»


/- 《宁波市人民代表大会代表建议、批评和意见办理条例》
宁波市人民代表大会常务委员会 · 索引公布日 2017-01-23
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286fa0182dc2
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市人民代表大会代表建议、批评和意见办理条例».Extra2

/- 原文
第二条　本条例所称代表建议、批评和意见，是指代表在市人民代表大会会议期间和闭会期间向市人民代表大会及其常务委员会提出的对各方面工作的建议、批评和意见，以及市人民代表大会主席团对代表作为议案提出，但不符合议案基本要求，决定作为建议、批评和意见处理的。
-/

/- 代表建议、批评和意见的定义。代表直接向市人大或其常委会提出，或者由市人大主席团决定转作建议、批评和意见。 -/
def Qualifies (directFromDeputy toCongressOrStandingCommittee
    motionFromDeputy failsMotionRequirements presidiumReclassifies : Bool) : Prop :=
  (directFromDeputy = true ∧ toCongressOrStandingCommittee = true) ∨
  (motionFromDeputy = true ∧ failsMotionRequirements = true ∧ presidiumReclassifies = true)
theorem qualifies_iff (a b c d e : Bool) :
    Qualifies a b c d e ↔ (a && b || c && d && e) = true := by
  unfold Qualifies
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> decide
example : Qualifies false false true true true := by unfold Qualifies; decide
example : ¬ Qualifies false true true true false := by unfold Qualifies; decide

end LocalLaw.«浙江省».«宁波市».«宁波市人民代表大会代表建议、批评和意见办理条例».Extra2
