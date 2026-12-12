import Std

/- 《内蒙古自治区人民代表大会常务委员会任免工作办法》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2025-09-30，施行日 2025-11-01
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a299c090710d2
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区人民代表大会常务委员会任免工作办法»

/- 原文
第二十五条　撤职案应当写明撤职的对象和理由，并提供有关的材料。
撤职案在提请表决前，被提出撤职的人员有权在常务委员会会议上提出申辩意见，或者书面提出申辩意见，由主任会议决定印发常务委员会会议。
撤职案的表决采用无记名投票的方式，由常务委员会全体组成人员的过半数通过。
-/

/- 撤职案的表决方式及通过票数。表决采用无记名投票，赞成票应超过全体组成人员人数的一半。 -/
def removalVotePasses (secretBallot : Bool) (votesFor totalMembers : Nat) : Bool :=
  secretBallot && decide (totalMembers < 2 * votesFor)

theorem halfOfAllMembersDoesNotPassRemoval (votesFor : Nat) :
    removalVotePasses true votesFor (2 * votesFor) = false := by
  simp [removalVotePasses]

example : removalVotePasses true 6 10 = true := by decide
example : removalVotePasses false 6 10 = false := by decide

/- 原文
第三十一条　提请常务委员会任命的国家机关工作人员，在两次常务委员会会议上均未获通过的，不得再提请任命同一职务。
-/

/- 同一职务的再次提请。国家机关工作人员的任命案在两次常委会会议上均未获通过后，禁止再提请任命同一职务。失败次数仅统计有关任命案在常委会会议上未获通过的次数。 -/
def renominationBarred (failures : Nat) (samePosition : Bool) : Bool :=
  decide (2 ≤ failures) && samePosition

theorem twoFailuresBarSamePosition (samePosition : Bool) :
    renominationBarred 2 samePosition = samePosition := by rfl

example : renominationBarred 2 true = true := by decide
example : renominationBarred 1 true = false := by decide

/- 原文
第三十七条　新的一届自治区人民政府领导人员依法选举产生后，自治区主席应当在两个月内提请常务委员会决定任命自治区人民政府秘书长、厅长、委员会主任等政府组成人员。凡未提请重新任命的人员，其职务自行终止，不再办理免职手续。
-/

/- 新一届自治区政府领导人员依法选举产生后的提请。在该条适用的换届情形下，用自依法选举产生起的月数检查政府组成人员的提请日期，并对未提请重新任命者标记职务自行终止及无须办理免职手续。 -/
def newGovernmentNominationTimely (monthsElapsed : Nat) : Bool :=
  decide (monthsElapsed ≤ 2)

def originalOfficeEndsWithoutRemoval (renominated : Bool) : Bool :=
  !renominated

theorem noRenominationEndsOfficeWithoutRemoval :
    originalOfficeEndsWithoutRemoval false = true := by rfl

example : newGovernmentNominationTimely 2 = true := by decide
example : newGovernmentNominationTimely 3 = false := by decide
example : originalOfficeEndsWithoutRemoval true = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区人民代表大会常务委员会任免工作办法»
