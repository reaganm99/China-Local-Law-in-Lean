import Std

/- 《雅安市新村聚居点管理条例》
雅安市人民代表大会常务委员会 · 索引公布日 2017-04-01，施行日 2017-07-20
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e90f271f8
-/

namespace LocalLaw.«四川省».«雅安市».«雅安市新村聚居点管理条例»

/- 原文
第二条　本市行政区域内"4•20"芦山强烈地震灾后建设的新村聚居点管理，适用本条例。
-/

/- 直接适用范围。直接适用于雅安市内芦山地震灾后建设的新村聚居点管理 -/
def settlementManagementCovered (inYaan isNewVillageSettlement builtAfterEarthquake : Bool) : Bool :=
  inYaan && isNewVillageSettlement && builtAfterEarthquake

theorem postEarthquakeSettlementCovered :
    settlementManagementCovered true true true = true := rfl
example : settlementManagementCovered true true false = false := rfl
example : settlementManagementCovered false true true = false := rfl

/- 原文
第十六条　新村聚居点居民自有的房屋及其附属设施，依照法律法规和居民管理公约使用、管理和维护。
其他房屋及其附属设施，依据物权权限使用、管理和维护。
-/

/- 房屋及附属设施。居民自有房屋及其附属设施适用法律法规和居民管理公约，其他房屋及其附属设施按物权权限 -/
inductive PropertyManagementBasis where
  | lawsAndResidentCovenant | propertyRightsAuthority

def propertyManagementBasis (residentOwned : Bool) : PropertyManagementBasis :=
  if residentOwned then .lawsAndResidentCovenant else .propertyRightsAuthority

theorem residentOwnershipDeterminesBasis :
    propertyManagementBasis true = .lawsAndResidentCovenant := rfl
example : propertyManagementBasis true = .lawsAndResidentCovenant := rfl
example : propertyManagementBasis false = .propertyRightsAuthority := rfl

/- 原文
第四十二条　雅安市行政区域内"4•20"芦山强烈地震前建设的新村聚居点可以参照本条例进行管理。
-/

/- 参照管理。本市芦山地震前建设的新村聚居点可以参照条例管理 -/
def settlementMayRefer (inYaan isNewVillageSettlement builtBeforeEarthquake : Bool) : Bool :=
  inYaan && isNewVillageSettlement && builtBeforeEarthquake

theorem preEarthquakeSettlementMayRefer :
    settlementMayRefer true true true = true := rfl
example : settlementMayRefer true false true = false := rfl
example : settlementMayRefer true true false = false := rfl

end LocalLaw.«四川省».«雅安市».«雅安市新村聚居点管理条例»
