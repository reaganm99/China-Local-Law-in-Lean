import Std

/- 《广西壮族自治区人民代表大会代表建议、批评和意见工作条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2020-11-26，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff8080817703add201771a19ffdb2582
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区人民代表大会代表建议、批评和意见工作条例»

/- 原文
第三十条　承办单位应当自代表建议、批评和意见交办之日起三个月内将办理情况书面答复代表；遇有特殊情况，或者代表建议、批评和意见涉及面广、处理难度大的，应当自代表建议、批评和意见交办之日起六个月内书面答复代表。
代表提出或者经代表同意，代表建议、批评和意见可以由承办单位研究参考，不再书面答复。
-/

/- 书面答复期限及研究参考例外。通常自交办之日起三个月内书面答复。特殊情况或者涉及面广且处理难度大时为六个月。依代表提出或同意采用研究参考方式时，无需书面答复。 -/
def writtenReplyDeadline (requestedReference consentedReference handledAsReference specialCase wideScope difficult : Bool) : Option Nat :=
  if handledAsReference && (requestedReference || consentedReference) then none
  else if specialCase || (wideScope && difficult) then some 6
  else some 3

theorem specialCaseHasSixMonthDeadline (requested consented wide difficult : Bool) :
    writtenReplyDeadline requested consented false true wide difficult = some 6 := by
  rfl

example : writtenReplyDeadline false false false false true false = some 3 := by decide
example : writtenReplyDeadline false false false false true true = some 6 := by decide
example : writtenReplyDeadline false true true true false false = none := by decide
example : writtenReplyDeadline false false true true false false = some 6 := by decide

/- 原文
第四十七条　在自治区人民代表大会会议期间，代表可以就代表建议、批评和意见的办理工作向承办单位提出询问；代表十人以上联名可以就代表建议、批评和意见的办理工作书面提出对承办单位的质询案。
在自治区人民代表大会常务委员会会议期间，自治区人民代表大会常务委员会组成人员五人以上联名可以就代表建议、批评和意见办理工作书面提出对承办单位的质询案。
-/

/- 办理工作书面质询案。自治区人民代表大会和其常务委员会会议期间，由相应身份人员达到规定人数并书面联名，方符合书面质询案的提出条件。 -/
def canSubmitWrittenInquiry
    (duringMeeting committeeMeeting signersHaveRequiredRole inWriting : Bool)
    (signers : Nat) : Prop :=
  duringMeeting = true ∧ signersHaveRequiredRole = true ∧ inWriting = true ∧
    (if committeeMeeting then 5 else 10) ≤ signers

theorem fiveCommitteeMembersCanSubmitInquiry :
    canSubmitWrittenInquiry true true true true 5 := by
  unfold canSubmitWrittenInquiry
  decide

example : canSubmitWrittenInquiry true false true true 10 := by
  unfold canSubmitWrittenInquiry
  decide
example : ¬ canSubmitWrittenInquiry true false true true 9 := by
  unfold canSubmitWrittenInquiry
  decide
example : ¬ canSubmitWrittenInquiry true true false true 5 := by
  unfold canSubmitWrittenInquiry
  decide
example : ¬ canSubmitWrittenInquiry true true true false 5 := by
  unfold canSubmitWrittenInquiry
  decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区人民代表大会代表建议、批评和意见工作条例»
