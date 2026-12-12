import Std

/- 《新疆维吾尔自治区执行《中华人民共和国收养法》的补充规定》
新疆维吾尔自治区人民代表大会常务委员会 · 国家库快照版本 2c90e5ba6a291d8f016d6ce997516185
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6ce997516185
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区执行《中华人民共和国收养法》的补充规定»

/- 原文
第二条　少数民族收养人可以收养两名子女。
-/

/- 少数民族收养人数。本条允许少数民族收养人收养两名子女。模型只判断两名子女的申请是否落在本条许可范围。 -/
def twoChildPermissionApplies (minorityAdopter : Bool) (childrenToAdopt : Nat) : Bool :=
  minorityAdopter && childrenToAdopt == 2

theorem twoChildrenWithinArticleTwo :
    twoChildPermissionApplies true 2 = true := by decide

example : twoChildPermissionApplies false 2 = false := by decide
example : twoChildPermissionApplies true 3 = false := by decide

/- 原文
第三条　收养孤儿、残疾儿童或者社会福利机构抚养的查找不到生父母的弃婴和儿童，可以不受收养人无子女和收养两名子女的限制。
-/

/- 收养人数及无子女要求的例外。对象为孤儿、残疾儿童，或由社会福利机构抚养且查找不到生父母的弃婴或儿童时，可以不受无子女和收养两名子女的限制。 -/
def adoptionLimitsException (orphan childWithDisability abandonedInfantOrChild
    inSocialWelfareCare birthParentsUntraceable : Bool) : Bool :=
  orphan || childWithDisability ||
    (abandonedInfantOrChild && inSocialWelfareCare && birthParentsUntraceable)

theorem institutionalCareException :
    adoptionLimitsException false false true true true = true := by decide

example : adoptionLimitsException true false false false false = true := by decide
example : adoptionLimitsException false false true false true = false := by decide
example : adoptionLimitsException false false true true false = false := by decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区执行《中华人民共和国收养法》的补充规定»
