import Std

/- 《大同市人民代表大会常务委员会议事规则》
大同市人民代表大会常务委员会 · 索引公布日 2024-11-27，施行日 2024-11-27
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194073cbbb22917
-/

namespace LocalLaw.«山西省».«大同市».«大同市人民代表大会常务委员会议事规则»

/- 原文
第十八条　提请常务委员会会议审议的议案，应当在会议召开十日前将议案文本和说明提交常务委员会。本市地方性法规对相关议案提交时间另有规定的，从其规定。
临时召集的常务委员会会议不适用前款规定。
-/

/- 议案的文本、说明与提交期限。一般会议须提交议案文本和说明；有专门规定时代入该期限，通常提前十日；临时召集时本条第一款不适用 -/
def satisfiesSubmissionRule (temporary hasText hasExplanation : Bool)
    (specialNoticeDays : Option Nat) (daysBeforeMeeting : Nat) : Bool :=
  temporary || (hasText && hasExplanation &&
    decide (specialNoticeDays.getD 10 ≤ daysBeforeMeeting))

theorem ordinarySubmissionAtTenDays :
    satisfiesSubmissionRule false true true none 10 = true := by decide

example : satisfiesSubmissionRule false true true none 9 = false := by decide
example : satisfiesSubmissionRule false true true (some 5) 5 = true := by decide
example : satisfiesSubmissionRule true false false none 0 = true := by decide
example : satisfiesSubmissionRule false true false none 11 = false := by decide

/- 原文
第三十五条　常务委员会组成人员审议议案和报告，在全体会议上的发言时间，不超过二十分钟；在联组会议上的发言时间不超过三十分钟；对同一问题的再次发言时间，不超过十分钟。经会议主持人同意的，发言时间可以适当延长。
列席人员在联组会议的发言时间，参照前款的规定执行。
-/

/- 组成人员审议议案和报告时的发言时长。全体会议首次发言二十分钟，联组会议首次发言三十分钟，同一问题再次发言十分钟；以主持人实际同意的适当延长分钟数作为输入 -/
def speechTimeLimit (jointMeeting repeatIssue : Bool) (approvedExtraMinutes : Nat) : Nat :=
  (if repeatIssue then 10 else if jointMeeting then 30 else 20) + approvedExtraMinutes

theorem repeatSpeechWithoutExtension (jointMeeting : Bool) (minutes : Nat) :
    minutes ≤ speechTimeLimit jointMeeting true 0 ↔ minutes ≤ 10 := by
  rfl

example : 30 ≤ speechTimeLimit true false 0 := by decide
example : ¬ (21 ≤ speechTimeLimit false false 0) := by decide
example : 12 ≤ speechTimeLimit true true 2 := by decide
example : ¬ (11 ≤ speechTimeLimit true true 0) := by decide

end LocalLaw.«山西省».«大同市».«大同市人民代表大会常务委员会议事规则»
