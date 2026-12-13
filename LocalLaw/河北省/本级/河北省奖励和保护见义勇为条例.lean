import Std

/- 《河北省奖励和保护见义勇为条例》
河北省人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016128189a3a5954
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128189a3a5954
-/

namespace LocalLaw.«河北省».«本级».«河北省奖励和保护见义勇为条例»

/- 原文
第二十一条　奖励和宣传见义勇为行为应当公开进行。但见义勇为行为人及其近亲属要求保密或者因其他原因需要保密的除外。
-/

/- 奖励和宣传的公开例外。行为人及其近亲属要求保密，或因其他原因需要保密时，适用公开原则的例外。 -/
def publicRewardAndPromotion (requestedSecrecy otherSecrecy : Bool) : Bool :=
  !(requestedSecrecy || otherSecrecy)

theorem otherSecrecyBlocksPublicity (requestedSecrecy : Bool) :
    publicRewardAndPromotion requestedSecrecy true = false := by
  cases requestedSecrecy <;> rfl

example : publicRewardAndPromotion false false = true := by decide
example : publicRewardAndPromotion true false = false := by decide

/- 原文
第二十八条　见义勇为行为人因实施见义勇为行为造成家庭生活困难，符合城乡最低生活保障条件的，纳入最低生活保障范围，还可以向民政部门和综治机构申请相应的专项救助和临时救助，确保其家庭生活水平不低于当地居民平均标准。
-/

/- 见义勇为造成家庭生活困难的最低生活保障。因实施见义勇为造成家庭生活困难且符合城乡最低生活保障条件时，按本条纳入最低生活保障范围。 -/
def subsistenceInclusion (hardshipCausedByAct eligible : Bool) : Bool :=
  hardshipCausedByAct && eligible

theorem inclusionRequiresEligibility (hardshipCausedByAct eligible : Bool)
    (included : subsistenceInclusion hardshipCausedByAct eligible = true) :
    eligible = true := by
  cases hardshipCausedByAct <;> cases eligible <;> simp_all [subsistenceInclusion]

example : subsistenceInclusion true true = true := by decide
example : subsistenceInclusion true false = false := by decide

end LocalLaw.«河北省».«本级».«河北省奖励和保护见义勇为条例»
