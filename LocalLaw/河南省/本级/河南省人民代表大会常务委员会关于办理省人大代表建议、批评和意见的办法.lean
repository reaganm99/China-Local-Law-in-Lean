import Std

/- 《河南省人民代表大会常务委员会关于办理省人大代表建议、批评和意见的办法》
河南省人民代表大会常务委员会 · 国家库快照版本 2c90e5b9688824190168ffe8e4f7143e
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ffe8e4f7143e
-/

namespace LocalLaw.«河南省».«本级».«河南省人民代表大会常务委员会关于办理省人大代表建议、批评和意见的办法»

/- 原文
第四条　代表提出的建议、批评和意见，在省人民代表大会会议期间，由大会秘书处按其内容，分别交有关机关、组织研究办理，并负责答复代表；在闭会期间，由省人大常委会代表工作机构负责交办。
承办单位收到代表建议、批评和意见后，对不属于本单位办理的，十日内退回交办机关，由交办机关重新确定承办单位。各承办单位不得自行转交。
-/

/- 收件后的交办权限核对。不属本单位办理的，十日内退回交办机关，由交办机关重新确定承办单位，禁止自行转交。 -/
def validReturn (outsideAssignment returnedToAssigningBody selfTransferred : Bool)
    (elapsedDays : Nat) : Bool :=
  outsideAssignment && returnedToAssigningBody && !selfTransferred && decide (elapsedDays ≤ 10)

theorem returnRequirements (days : Nat) :
    validReturn true true false days = true ↔ days ≤ 10 := by
  simp [validReturn]

example : validReturn true true false 10 = true := by decide
example : validReturn true true false 11 = false := by decide
example : validReturn true true true 5 = false := by decide

/- 原文
第八条　承办单位收到代表建议、批评和意见后，应及时研究办理，并在三个月内办理完毕并答复代表；个别情况复杂，三个月内无法办完的，应在限期内向代表解释清楚，至迟在六个月内办理完毕并答复代表。
-/

/- 代表建议、批评和意见的办理及答复期限。通常三个月内办完并答复。个别复杂且三个月无法办完的，须限期内向代表解释，并至迟六个月办完并答复。 -/
def meetsReplyDeadline (complex unableWithinThree explainedWithinLimit : Bool)
    (completionMonths replyMonths : Nat) : Bool :=
  (decide (completionMonths ≤ 3) && decide (replyMonths ≤ 3)) ||
    (complex && unableWithinThree && explainedWithinLimit &&
      decide (completionMonths ≤ 6) && decide (replyMonths ≤ 6))

theorem extendedDeadlineRequirements (completion reply : Nat)
    (h : 3 < completion) :
    meetsReplyDeadline true true true completion reply = true ↔
      completion ≤ 6 ∧ reply ≤ 6 := by
  have late : ¬ completion ≤ 3 := Nat.not_le_of_gt h
  simp [meetsReplyDeadline, late]

example : meetsReplyDeadline false false false 3 3 = true := by decide
example : meetsReplyDeadline true true true 5 6 = true := by decide
example : meetsReplyDeadline true true true 5 7 = false := by decide
example : meetsReplyDeadline true true false 5 6 = false := by decide

end LocalLaw.«河南省».«本级».«河南省人民代表大会常务委员会关于办理省人大代表建议、批评和意见的办法»
