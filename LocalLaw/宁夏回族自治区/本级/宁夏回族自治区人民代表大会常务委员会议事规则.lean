import Std

/- 《宁夏回族自治区人民代表大会常务委员会议事规则》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2022-07-29，施行日 2022-09-01
https://flk.npc.gov.cn/detail?id=ff808181822581440182a08f706d354a
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区人民代表大会常务委员会议事规则»

/- 原文
第八条　常务委员会会议有常务委员会全体组成人员的过半数出席，始得举行。
遇有特殊情况，经主任会议决定，常务委员会组成人员可以通过网络视频方式出席会议。
-/

/- 会议出席与开会人数。全体组成人员过半数出席方能举行会议；特殊情况下经主任会议决定可采用网络视频方式出席。 -/
def meetingAttendanceSufficient (total attending : Nat)
    (usesVideo specialCase directorsApproved : Bool) : Prop :=
  total < 2 * attending ∧
    (usesVideo = false ∨ (specialCase = true ∧ directorsApproved = true))

theorem halfAttendanceInsufficient (attending : Nat) (usesVideo specialCase approved : Bool) :
    ¬ meetingAttendanceSufficient (2 * attending) attending usesVideo specialCase approved := by
  intro h
  exact (Nat.lt_irrefl _) h.1

example : meetingAttendanceSufficient 30 16 true true true := by
  unfold meetingAttendanceSufficient
  decide

example : ¬ meetingAttendanceSufficient 30 16 true true false := by
  unfold meetingAttendanceSufficient
  decide

/- 原文
第三十六条　在常务委员会会议期间，常务委员会组成人员五人以上联名，可以向常务委员会书面提出对自治区人民政府及其部门、自治区监察委员会、自治区高级人民法院、自治区人民检察院的质询案。
质询案必须写明质询对象、质询的问题和内容。
-/

/- 会议期间书面提出质询案。法定机关是质询对象，五名以上组成人员在会议期间联名书面提出，写明对象、问题和内容。 -/
def inquiryMayBeFiled (signers : Nat)
    (duringSession written eligibleTarget statesTarget statesQuestion statesContent : Bool) : Prop :=
  5 ≤ signers ∧ duringSession = true ∧ written = true ∧ eligibleTarget = true ∧
    statesTarget = true ∧ statesQuestion = true ∧ statesContent = true

theorem fourSignersInsufficient (session written target identified question content : Bool) :
    ¬ inquiryMayBeFiled 4 session written target identified question content := by
  intro h
  exact (by decide : ¬ 5 ≤ 4) h.1

example : inquiryMayBeFiled 5 true true true true true true := by
  unfold inquiryMayBeFiled
  decide

example : ¬ inquiryMayBeFiled 7 true true true true true false := by
  unfold inquiryMayBeFiled
  decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区人民代表大会常务委员会议事规则»
