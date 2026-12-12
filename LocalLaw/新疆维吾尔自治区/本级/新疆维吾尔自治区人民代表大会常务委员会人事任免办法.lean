import Std

/- 《新疆维吾尔自治区人民代表大会常务委员会人事任免办法》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2018-05-20，施行日 2018-05-20
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf701677c75387c18e9
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区人民代表大会常务委员会人事任免办法»

/- 原文
第十九条　自治区人大常委会通过人事任免案、撤销职务案时，采用无记名投票（含电子表决器）方式，也可采用其他方式。常委会组成人员对提请任免的人选可以表示赞成、反对或者弃权。表决人事任免案、撤销职务案由常委会全体组成人员的过半数通过。表决结果由会议主持人当场宣布。
-/

/- 人事任免案和撤销职务案的表决票数。同意票须超过常委会全体组成人员人数的一半。 -/
def proposalPasses (totalMembers affirmativeVotes : Nat) : Bool :=
  decide (totalMembers < 2 * affirmativeVotes)

theorem exactHalfDoesNotPass (affirmativeVotes : Nat) :
    proposalPasses (2 * affirmativeVotes) affirmativeVotes = false := by
  simp [proposalPasses]

example : proposalPasses 10 6 = true := by decide
example : proposalPasses 10 5 = false := by decide

/- 原文
第三十七条　自治区人大常委会五分之一以上的组成人员书面联名，可以提出撤销由常委会任命的地方国家机关工作人员职务的议案，由主任会议决定是否提请常委会会议审议。主任会议决定提请常委会会议审议的，被提出撤销职务的人员可以到会陈述意见或者提交书面意见；主任会议决定不提请常委会会议审议的，向提出议案的组成人员予以说明。
-/

/- 书面联名撤职议案的提出条件。涉及常委会任命的地方国家机关工作人员，书面联名人数达到常委会组成人员五分之一以上即可提出撤职议案。 -/
def maySubmitRemovalMotion (written appointedByCommittee : Bool)
    (totalMembers signatories : Nat) : Bool :=
  written && appointedByCommittee && decide (totalMembers ≤ 5 * signatories)

theorem oneFifthMaySubmitRemovalMotion (signatories : Nat) :
    maySubmitRemovalMotion true true (5 * signatories) signatories = true := by
  simp [maySubmitRemovalMotion]

example : maySubmitRemovalMotion true true 50 10 = true := by decide
example : maySubmitRemovalMotion true true 50 9 = false := by decide
example : maySubmitRemovalMotion false true 50 10 = false := by decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区人民代表大会常务委员会人事任免办法»
