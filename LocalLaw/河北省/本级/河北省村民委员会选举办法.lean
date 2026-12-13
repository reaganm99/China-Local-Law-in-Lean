import Std

/- 《河北省村民委员会选举办法》
河北省人民代表大会常务委员会 · 索引公布日 2020-07-30，施行日 2020-07-30
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b99e5520bf8
-/

namespace LocalLaw.«河北省».«本级».«河北省村民委员会选举办法»

/- 原文
第七条　村成立村民选举委员会，主持村民委员会选举工作。
村民选举委员会由主任、副主任和委员共五至九人组成，具体人数由村民会议或者村民代表会议确定。村民选举委员会成员由村民会议、村民代表会议或者村民小组会议推选产生，其中应当有妇女成员。
村民选举委员会成员应当具有较好的政治思想素质，办事公道，作风正派，有一定的文化水平和较强的工作能力。
-/

/- 村民选举委员会组成的两项客观要求。主任、副主任和委员总人数为五至九人，且委员会有妇女成员 -/
def CommitteeComposition (members : Nat) (hasWoman : Bool) : Prop :=
  5 ≤ members ∧ members ≤ 9 ∧ hasWoman = true

theorem oversizedCommitteeFailsComposition (members : Nat) (h : 9 < members) :
    ¬ CommitteeComposition members true := by
  intro hComposition
  exact (Nat.not_lt_of_ge hComposition.2.1) h

example : CommitteeComposition 5 true := by unfold CommitteeComposition; decide
example : CommitteeComposition 9 true := by unfold CommitteeComposition; decide
example : ¬ CommitteeComposition 10 true := by unfold CommitteeComposition; decide
example : ¬ CommitteeComposition 7 false := by unfold CommitteeComposition; decide

/- 原文
第三十九条　村民委员会成员要求辞去职务的，应当以书面形式向村民委员会提出，经村民会议或者村民代表会议讨论确认后，报乡级人民政府和县级人民政府民政部门备案。
-/

/- 村民委员会成员辞职手续。成员书面向村民委员会提出，由村民会议或村民代表会议讨论确认后，向乡级人民政府及县级人民政府民政部门备案 -/
def ResignationProcedure (writtenToCommittee villageMeetingConfirmed
    representativeMeetingConfirmed filedAfterWithTownship filedAfterWithCountyCivilAffairs : Bool) : Prop :=
  writtenToCommittee = true ∧
    (villageMeetingConfirmed = true ∨ representativeMeetingConfirmed = true) ∧
    filedAfterWithTownship = true ∧ filedAfterWithCountyCivilAffairs = true

theorem representativeConfirmationStillRequiresBothFilings
    (confirmedByVillage township county : Bool) :
    ResignationProcedure true confirmedByVillage true township county ↔
      township = true ∧ county = true := by
  simp [ResignationProcedure]

example : ResignationProcedure true false true true true := by unfold ResignationProcedure; decide
example : ResignationProcedure true true false true true := by unfold ResignationProcedure; decide
example : ¬ ResignationProcedure true false true true false := by unfold ResignationProcedure; decide
example : ¬ ResignationProcedure false true true true true := by unfold ResignationProcedure; decide

end LocalLaw.«河北省».«本级».«河北省村民委员会选举办法»
