import Std

/- 《上海市促进家庭农场发展条例》
上海市人民代表大会常务委员会 · 索引公布日 2023-12-28，施行日 2023-12-28
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d78670c271a17
-/

namespace LocalLaw.«上海市».«上海市促进家庭农场发展条例»

/- 原文
第七条　家庭农场应当通过农村土地经营权公开流转平台获取农村土地经营权，并签订土地经营权流转合同，明确流转期限、土地用途、流转价格等内容。推广使用农村土地经营权流转合同示范文本。
家庭农场依法取得流转期限为五年以上土地经营权的，可以持取得土地经营权的相关材料以及其他必要材料申请土地经营权首次登记。
-/

/- 第二款土地经营权首次登记申请。家庭农场依法取得流转期限至少五年的土地经营权，且备有取得该权利的相关材料和其他必要材料时，可以申请首次登记。 -/
def mayApplyFirstRegistration (years : Nat) (lawfullyAcquired acquisitionMaterials otherMaterials : Bool) : Bool :=
  decide (5 ≤ years) && lawfullyAcquired && acquisitionMaterials && otherMaterials

theorem firstRegistrationConditions (years : Nat) :
    mayApplyFirstRegistration years true true true = decide (5 ≤ years) := by
  simp [mayApplyFirstRegistration]

example : mayApplyFirstRegistration 5 true true true = true := by decide
example : mayApplyFirstRegistration 4 true true true = false := by decide
example : mayApplyFirstRegistration 6 true true false = false := by decide

end LocalLaw.«上海市».«上海市促进家庭农场发展条例»
