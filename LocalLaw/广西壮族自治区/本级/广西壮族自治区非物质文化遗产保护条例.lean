import Std

/- 《广西壮族自治区非物质文化遗产保护条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2016-11-30
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb4b372ae1
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区非物质文化遗产保护条例»

/- 原文
第十九条　县级以上人民政府文化主管部门应当组织专家评审小组和专家评审委员会，对被推荐、建议、申请列入本级非物质文化遗产代表性项目名录的项目进行评审。
评审工作应当遵循公开、公平、公正的原则。
专家评审小组和专家评审委员会的成员不得少于五名，专家评审小组的成员不得同时担任专家评审委员会的成员。初评意见应当经专家评审小组成员过半数通过。专家评审委员会对初评意见进行审议，提出审议意见。
-/

/- 第三款评审人数、回避及初评表决。两个评审机构各至少五名成员，成员不得重叠，初评意见获得小组成员严格过半数赞成。本模型同时排除超出组员人数的票数。 -/
def meetsReviewCompositionAndVote (panel committee approvals : Nat)
    (membersOverlap : Bool) : Prop :=
  5 ≤ panel ∧ 5 ≤ committee ∧ membersOverlap = false ∧
    approvals ≤ panel ∧ panel < 2 * approvals

theorem threeVotesSufficeWithFiveMembers :
    meetsReviewCompositionAndVote 5 5 3 false := by
  unfold meetsReviewCompositionAndVote
  decide

example : meetsReviewCompositionAndVote 6 7 4 false := by
  unfold meetsReviewCompositionAndVote
  decide

example : ¬ meetsReviewCompositionAndVote 6 7 3 false := by
  unfold meetsReviewCompositionAndVote
  decide

/- 原文
第三十一条　县级以上人民政府及其有关部门应当根据非物质文化遗产的不同状况和特点，实行分级、分类保护，对濒临消失的或者本地区特有且历史文化价值较高的非物质文化遗产代表性项目，予以重点保护。
-/

/- 代表性项目的重点保护条件。濒临消失的代表性项目应重点保护，本地区特有且历史文化价值较高的代表性项目也应重点保护。 -/
def requiresPriorityProtection (representative atRisk locallyUnique highValue : Bool) : Prop :=
  representative = true ∧ (atRisk = true ∨ (locallyUnique = true ∧ highValue = true))

theorem atRiskRepresentativeProjectGetsPriority (locallyUnique highValue : Bool) :
    requiresPriorityProtection true true locallyUnique highValue :=
  ⟨rfl, Or.inl rfl⟩

example : requiresPriorityProtection true false true true := by
  unfold requiresPriorityProtection
  decide

example : ¬ requiresPriorityProtection true false true false := by
  unfold requiresPriorityProtection
  decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区非物质文化遗产保护条例»
