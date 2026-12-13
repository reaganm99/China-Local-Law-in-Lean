import Std

/- 《邯郸市大气污染防治条例》
邯郸市人民代表大会常务委员会 · 索引公布日 2021-08-18，施行日 2021-10-01
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f0de2ec0fd3
-/

namespace LocalLaw.«河北省».«邯郸市».«邯郸市大气污染防治条例»

/- 原文
第八条　市、县（市、区）人民政府可以根据大气污染防治需要，划定高污染燃料禁燃区。高污染燃料禁燃区范围内除集中供热和重点企业原料用煤外，禁止储存、销售和使用高污染燃料。
-/

/- 第八条第二句。高污染燃料禁燃区内，集中供热和重点企业原料用煤是储存、销售和使用高污染燃料禁令的列明例外。 -/
def highPollutionFuelProhibition8 (inDesignatedZone highPollutionFuel
    storageSaleOrUse centralHeating coalAsKeyEnterpriseInput : Bool) : Bool :=
  inDesignatedZone && highPollutionFuel && storageSaleOrUse &&
    !(centralHeating || coalAsKeyEnterpriseInput)

theorem listedFuelExceptionRemovesArticle8Prohibition (centralHeating coalAsKeyEnterpriseInput : Bool)
    (exceptionApplies : (centralHeating || coalAsKeyEnterpriseInput) = true) :
    highPollutionFuelProhibition8 true true true centralHeating coalAsKeyEnterpriseInput = false := by
  simp [highPollutionFuelProhibition8, exceptionApplies]

example : highPollutionFuelProhibition8 true true true false false = true := rfl
example : highPollutionFuelProhibition8 true true true false true = false := rfl
example : highPollutionFuelProhibition8 false true true false false = false := rfl

/- 原文
第二十五条　冀南新区、邯郸经济技术开发区管委会根据本条例规定，负责托管区域内大气污染防治工作。
-/

/- 第二十五条。冀南新区、邯郸经济技术开发区管委会依本条例分别负责各自托管区域内的大气污染防治工作。 -/
inductive PollutionAuthority25 where
  | jinanNewArea | handanDevelopmentZone | other

def entrustedPollutionRemit25 (authority : PollutionAuthority25)
    (insideOwnEntrustedArea workIsAirPollutionPrevention : Bool) : Bool :=
  let listedAuthority := match authority with
    | .jinanNewArea | .handanDevelopmentZone => true
    | .other => false
  listedAuthority && insideOwnEntrustedArea && workIsAirPollutionPrevention

theorem outsideEntrustedAreaHasNoArticle25Remit (authority : PollutionAuthority25)
    (workIsAirPollutionPrevention : Bool) :
    entrustedPollutionRemit25 authority false workIsAirPollutionPrevention = false := by
  cases authority <;> rfl

example : entrustedPollutionRemit25 .jinanNewArea true true = true := rfl
example : entrustedPollutionRemit25 .handanDevelopmentZone true false = false := rfl
example : entrustedPollutionRemit25 .other true true = false := rfl

end LocalLaw.«河北省».«邯郸市».«邯郸市大气污染防治条例»
