import Std

/- 《宁夏回族自治区人民代表大会及其常务委员会立法程序规定》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2024-03-26，施行日 2024-03-26
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec1c33f350c0d
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区人民代表大会及其常务委员会立法程序规定»

/- 原文
第七条　一个代表团或者代表十人以上联名，可以向自治区人民代表大会提出法规案，由主席团决定是否列入会议议程，或者先交有关专门委员会审议、提出是否列入会议议程的意见，再由主席团决定是否列入会议议程。
专门委员会审议的时候，可以邀请提案人列席会议，发表意见。
-/

/- 第一款联名提案资格。代表团可以提出法规案，代表联名时须至少十人。 -/
def canSubmitAssemblyBill (byDelegation : Bool) (jointRepresentatives : Nat) : Prop :=
  byDelegation = true ∨ 10 ≤ jointRepresentatives

theorem jointProposalThreshold (jointRepresentatives : Nat) :
    canSubmitAssemblyBill false jointRepresentatives ↔ 10 ≤ jointRepresentatives := by
  simp [canSubmitAssemblyBill]

example : canSubmitAssemblyBill true 0 := by unfold canSubmitAssemblyBill; decide
example : canSubmitAssemblyBill false 10 := by unfold canSubmitAssemblyBill; decide
example : ¬ canSubmitAssemblyBill false 9 := by unfold canSubmitAssemblyBill; decide

/- 原文
第二十条　列入常务委员会会议议程的法规案，除特殊情况外，应当在会议举行的七日前将法规草案发给常务委员会组成人员。
常务委员会会议审议法规案时，应当邀请有关的自治区人民代表大会代表列席会议。
-/

/- 第一款草案分发期限。已列入常务委员会会议议程的法规案，一般应至少提前七日分发草案，特殊情况除外。 -/
def circulationDeadlineMet
    (onAgenda specialCase : Bool) (daysBeforeMeeting : Option Nat) : Prop :=
  onAgenda = false ∨ specialCase = true ∨
    match daysBeforeMeeting with
    | some days => 7 ≤ days
    | none => False

theorem ordinaryCirculationDeadline (days : Nat) :
    circulationDeadlineMet true false (some days) ↔ 7 ≤ days := by
  simp [circulationDeadlineMet]

example : circulationDeadlineMet true false (some 7) := by unfold circulationDeadlineMet; decide
example : ¬ circulationDeadlineMet true false (some 6) := by unfold circulationDeadlineMet; decide
example : circulationDeadlineMet true true none := by unfold circulationDeadlineMet; decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区人民代表大会及其常务委员会立法程序规定»
