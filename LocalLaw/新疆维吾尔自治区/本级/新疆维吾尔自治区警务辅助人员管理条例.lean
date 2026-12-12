import Std

/- 《新疆维吾尔自治区警务辅助人员管理条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2021-09-28，施行日 2021-11-01
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7466f3a93e85
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区警务辅助人员管理条例»

/- 原文
第十七条　除法律、法规另有规定外，人民警察的配偶、直系血亲、三代以内旁系血亲以及近姻亲，不得被招聘到该人民警察同一部门，或者有直接管理、直接利害关系的岗位。
-/

/- 招聘岗位的亲属回避。列明亲属与同一部门或直接关系岗位相结合时触发限制，法律法规另有规定的除外。 -/
def recruitmentRestricted (spouse lineal collateralWithinThree closeByMarriage sameDept directManagement directInterest legalException : Bool) : Bool :=
  (spouse || lineal || collateralWithinThree || closeByMarriage) &&
    (sameDept || directManagement || directInterest) && !legalException

theorem recruitmentRestrictionYieldsToException (a b c d e f g : Bool) :
    recruitmentRestricted a b c d e f g true = false := by
  simp [recruitmentRestricted]

example : recruitmentRestricted false false true false false true false false = true := by decide
example : recruitmentRestricted true false false false false false false false = false := by decide

/- 原文
第四十三条　辅警具有法律、法规规定或者合同、劳务派遣协议约定的解除劳动关系的情形，用人单位可以依法解除劳动合同或者退回劳务派遣单位。
-/

/- 解除劳动关系或退回派遣单位的依据。规定或约定的解除劳动关系情形须至少存在一项，方触发本条所述依法解除或退回的处理权限。 -/
def hasTerminationGround (law regulation laborContract dispatchAgreement : Bool) : Bool :=
  law || regulation || laborContract || dispatchAgreement

theorem dispatchAgreementGroundSuffices (law regulation laborContract : Bool) :
    hasTerminationGround law regulation laborContract true = true := by
  simp [hasTerminationGround]

example : hasTerminationGround false false true false = true := by decide
example : hasTerminationGround false false false false = false := by decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区警务辅助人员管理条例»
