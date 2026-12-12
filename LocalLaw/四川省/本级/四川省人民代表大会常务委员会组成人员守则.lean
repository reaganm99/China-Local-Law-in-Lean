import Std

/- 《四川省人民代表大会常务委员会组成人员守则》
四川省人民代表大会常务委员会 · 索引公布日 2023-07-25，施行日 2023-07-25
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a266268fe1063
-/

namespace LocalLaw.«四川省».«本级».«四川省人民代表大会常务委员会组成人员守则»

/- 原文
第十二条　常务委员会组成人员在常务委员会会议举行前，应当就会议议题进行调查研究，做好审议准备。
常务委员会会议举行时，常务委员会组成人员应当认真审议各项议案、报告和其他议题，围绕会议确定的议题发表意见。
-/

/- 会议前调查研究和审议准备。会议举行前须就议题进行调查研究并做好审议准备。 -/
def meetingPrepared (researchedTopic readyForReview : Bool) : Bool :=
  researchedTopic && readyForReview

theorem preparation_requires_research_and_readiness (researchedTopic readyForReview : Bool) :
    meetingPrepared researchedTopic readyForReview = true ↔
      researchedTopic = true ∧ readyForReview = true := by
  cases researchedTopic <;> cases readyForReview <;> decide

example : meetingPrepared true true = true := by decide
example : meetingPrepared true false = false := by decide

/- 原文
第十四条　常务委员会组成人员应当密切联系人大代表和人民群众，每位常务委员会组成人员应当固定联系三名以上人大代表，充分听取、吸纳和反映他们的意见和建议。
-/

/- 固定联系代表的数量要求。每位组成人员应固定联系至少三名人大代表。 -/
def meetsContactMinimum (fixedContacts : Nat) : Prop :=
  3 ≤ fixedContacts

theorem fewer_than_three_fails_contact_minimum (fixedContacts : Nat)
    (belowMinimum : fixedContacts < 3) : ¬ meetsContactMinimum fixedContacts := by
  unfold meetsContactMinimum
  omega

example : meetsContactMinimum 3 := by unfold meetsContactMinimum; decide
example : ¬ meetsContactMinimum 2 := by unfold meetsContactMinimum; decide

end LocalLaw.«四川省».«本级».«四川省人民代表大会常务委员会组成人员守则»
