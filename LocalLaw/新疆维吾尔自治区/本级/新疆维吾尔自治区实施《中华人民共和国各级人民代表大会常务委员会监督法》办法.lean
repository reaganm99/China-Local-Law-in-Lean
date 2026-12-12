import Std

/- 《新疆维吾尔自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2025-07-30，施行日 2025-09-01
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a6a5c7936fa7
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法»

/- 原文
第五十条　常务委员会会议审议议案和报告时，出席会议的常务委员会组成人员和列席会议的专门委员会组成人员、本级人民代表大会代表，可以向本级人民政府及其有关部门、监察委员会、人民法院或者人民检察院提出询问。询问可以口头提出，也可以书面提出。
本级人民政府及其有关部门、监察委员会、人民法院或者人民检察院负责人，应当当场答复询问。当场不能答复的，应当说明原因，可以在会议结束后十日内书面答复。
-/

/- 会议询问答复。核对当场答复和会后书面答复两条路径。采用后一路径时，须有当场不能答复的情形、已说明原因且在会议结束后十日内书面答复。仅核对这两种做法，不把书面答复当作无条件的义务。 -/
def AnswerProcedure (answeredImmediately cannotAnswerImmediately reasonGiven written : Bool)
    (daysAfterMeeting : Nat) : Prop :=
  answeredImmediately = true ∨
    (cannotAnswerImmediately = true ∧ reasonGiven = true ∧ written = true ∧ daysAfterMeeting ≤ 10)

theorem later_answer_requires_reason (cannotAnswerImmediately reasonGiven written : Bool)
    (daysAfterMeeting : Nat)
    (h : AnswerProcedure false cannotAnswerImmediately reasonGiven written daysAfterMeeting) :
    reasonGiven = true := by
  rcases h with impossible | later
  · cases impossible
  · exact later.2.1

example : AnswerProcedure false true true true 10 := by unfold AnswerProcedure; decide
example : ¬ AnswerProcedure false true true true 11 := by unfold AnswerProcedure; decide

/- 原文
第五十七条　提出质询案的常务委员会组成人员过半数对受质询机关的答复不满意的，可以提出要求，经主任会议决定，由受质询的机关再作答复。
-/

/- 质询再答复。提出质询案的成员过半数对答复不满意，可以提出再答复要求。机关再答复须经过主任会议决定。 -/
def ReplyAgainProcedure (proposers dissatisfied : Nat) (requested approved : Bool) : Prop :=
  dissatisfied ≤ proposers ∧ proposers < 2 * dissatisfied ∧
    requested = true ∧ approved = true

theorem exact_half_insufficient (proposers dissatisfied : Nat) (requested approved : Bool)
    (h : proposers = 2 * dissatisfied) :
    ¬ ReplyAgainProcedure proposers dissatisfied requested approved := by
  intro valid
  have majority := valid.2.1
  omega

example : ReplyAgainProcedure 6 4 true true := by unfold ReplyAgainProcedure; decide
example : ¬ ReplyAgainProcedure 6 3 true true := by unfold ReplyAgainProcedure; decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法»
