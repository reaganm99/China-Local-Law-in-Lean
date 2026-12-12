import Std

/- 《浙江省见义勇为人员奖励和保障条例》
浙江省人民代表大会常务委员会 · 索引公布日 2020-11-27，施行日 2020-11-27
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176843db29103b1
-/

namespace LocalLaw.«浙江省».«本级».«浙江省见义勇为人员奖励和保障条例»

/- 原文
第十三条　表彰、奖励见义勇为人员应当公开进行，受表彰、奖励人员要求保密或者有关部门认为应当为其保密的除外。
-/

/- 表彰奖励的公开程序。获奖人要求保密或有关部门认定应保密时，不适用公开要求 -/
def mustPublicizeAward (recipientRequestsPrivacy departmentRequiresPrivacy : Bool) : Bool :=
  !(recipientRequestsPrivacy || departmentRequiresPrivacy)

theorem awardPrivacyByDepartment (requestsPrivacy : Bool) :
    mustPublicizeAward requestsPrivacy true = false := by
  cases requestsPrivacy <;> decide

example : mustPublicizeAward false false = true := by decide
example : mustPublicizeAward true false = false := by decide

/- 原文
第十九条　受到二等功以上奖励的见义勇为人员和见义勇为牺牲人员的配偶、子女，享有就业、入学等方面的优先待遇。
-/

/- 就业、入学等方面优先待遇的人员范围。奖励达二等功以上的见义勇为人员本人，以及见义勇为牺牲人员的配偶或子女，符合本条规定的范围 -/
inductive RescuerRelationship where
  | self | spouse | child | other

def hasBraveryPriority (relationship : RescuerRelationship)
    (rescuerDiedInAct secondClassOrHigher : Bool) : Bool :=
  match relationship with
  | .self => secondClassOrHigher
  | .spouse | .child => rescuerDiedInAct
  | .other => false

theorem deceasedRescuerChildHasPriority (secondClassOrHigher : Bool) :
    hasBraveryPriority .child true secondClassOrHigher = true := by
  rfl

example : hasBraveryPriority .self false true = true := by decide
example : hasBraveryPriority .spouse false true = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省见义勇为人员奖励和保障条例»
