import Std

/- 《宁夏回族自治区人民代表大会常务委员会人事任免工作条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2018-04-03，施行日 2018-04-03
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723b4e29485afd
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区人民代表大会常务委员会人事任免工作条例»

/- 原文
第十条　提请常务委员会任命的国家机关工作人员未获通过的，根据工作需要和本人条件，经进一步考察了解后，提名人可以再次提名。再次提名仍未通过的，本届内不得再提名为同一职务的人选。
-/

/- 未获通过后的再次提名。工作需要、本人条件及进一步考察是再次提名的条件，同届同一职务已有两次未通过时禁止再次提名。 -/
def mayRenominate (needed suitable examined failedTwice : Bool) : Bool :=
  needed && suitable && examined && !failedTwice

theorem twoFailuresBarRenomination (needed suitable examined : Bool) :
    mayRenominate needed suitable examined true = false := by
  simp [mayRenominate]

example : mayRenominate true true true false = true := by decide
example : mayRenominate true true false false = false := by decide

/- 原文
第三十四条　表决时常务委员会组成人员可以赞成，可以反对，也可以弃权。
表决须经常务委员会全体组成人员过半数赞成方为通过。
表决结果由会议主持人当场宣布。
-/

/- 常务委员会表决门槛。通过所需赞成票须超过常务委员会全体组成人员半数。 -/
def votePasses (members yesVotes : Nat) : Prop :=
  members < 2 * yesVotes

theorem halfDoesNotPass (yesVotes : Nat) :
    ¬ votePasses (2 * yesVotes) yesVotes := by
  simp [votePasses]

example : votePasses 10 6 := by unfold votePasses; decide
example : ¬ votePasses 10 5 := by unfold votePasses; decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区人民代表大会常务委员会人事任免工作条例»
