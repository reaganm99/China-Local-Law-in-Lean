import Std

/- 《淄博市农业综合开发项目管护办法》
淄博市人民代表大会常务委员会 · 索引公布日 2006-04-03
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d18195111f
-/

namespace LocalLaw.«山东省».«淄博市».«淄博市农业综合开发项目管护办法»

/- 原文
第九条　土地治理项目的机井、水渠、管线、电器、泵机等水利设施由受益农户共同负责管护。
-/

/- 土地治理项目水利设施。受益农户共同负责管护。 -/
def jointCareRequired (landImprovement waterFacility beneficiary : Bool) : Bool :=
  landImprovement && waterFacility && beneficiary

theorem jointCareForBeneficiaryHouseholds :
    jointCareRequired true true true = true := rfl

example : jointCareRequired false true true = false := rfl
example : jointCareRequired true true false = false := rfl

end LocalLaw.«山东省».«淄博市».«淄博市农业综合开发项目管护办法»
