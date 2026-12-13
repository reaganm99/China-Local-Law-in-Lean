import Std

/- 《玉树藏族自治州城镇管理条例》
玉树藏族自治州人民代表大会常务委员会 · 索引公布日 2020-08-01，施行日 2020-09-01
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740fbd1cd25a2c
-/

namespace LocalLaw.«青海省».«玉树藏族自治州».«玉树藏族自治州城镇管理条例»

/- 原文
第二十九条　在城镇区域内承运煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的，应当按照规定路线、时段、速度遮盖或者密闭运输，不得泄漏、遗撒，污染路面。
-/

/- 城镇区域内承运条文所列散装、流体物料。运输须遵守规定路线、时段和速度，采取遮盖或者密闭措施，且不得泄漏、遗撒或污染路面。 -/
def bulkTransportCompliant (routeOk timeOk speedOk covered sealed leaked spilled roadPolluted : Bool) : Bool :=
  routeOk && timeOk && speedOk && (covered || sealed) &&
    !leaked && !spilled && !roadPolluted

theorem spillageDefeatsTransportCompliance (routeOk timeOk speedOk covered sealed leaked roadPolluted : Bool) :
    bulkTransportCompliant routeOk timeOk speedOk covered sealed leaked true roadPolluted = false := by
  simp [bulkTransportCompliant]

example : bulkTransportCompliant true true true false true false false false = true := by decide
example : bulkTransportCompliant true true true false false false false false = false := by decide

/- 原文
第四十五条　县（市）人民政府根据城镇管理工作需要，在不影响城镇容貌和环境卫生、消防安全、道路通行和居民生活的前提下，可以划定临时设摊经营区域，由城镇管理主管部门负责监督管理。
在临时设摊经营区域摆设摊点的经营者，应当按照城镇管理主管部门规定的地点、时段、范围和卫生等管理要求，文明有序经营。
-/

/- 县（市）政府划定临时设摊经营区域，以及区域内摊点经营。划区须基于城镇管理需要，并符合城镇容貌、环境卫生、消防安全、道路通行及居民生活方面的前提。区内经营须遵守规定地点、时段、范围、卫生等要求并保持文明有序。 -/
def temporaryStallDesignationAllowed (needed appearanceOk sanitationOk fireSafetyOk accessOk residentsOk : Bool) : Bool :=
  needed && appearanceOk && sanitationOk && fireSafetyOk && accessOk && residentsOk

def temporaryStallOperationCompliant (placeOk timeOk areaOk hygieneOk otherRequirementsOk orderly : Bool) : Bool :=
  placeOk && timeOk && areaOk && hygieneOk && otherRequirementsOk && orderly

theorem roadObstructionPrecludesStallDesignation (needed appearanceOk sanitationOk fireSafetyOk residentsOk : Bool) :
    temporaryStallDesignationAllowed needed appearanceOk sanitationOk fireSafetyOk false residentsOk = false := by
  simp [temporaryStallDesignationAllowed]

example : temporaryStallDesignationAllowed true true true true true true = true := by decide
example : temporaryStallDesignationAllowed true true true true false true = false := by decide
example : temporaryStallOperationCompliant true true true true true true = true := by decide
example : temporaryStallOperationCompliant true false true true true true = false := by decide

end LocalLaw.«青海省».«玉树藏族自治州».«玉树藏族自治州城镇管理条例»


/- 《玉树藏族自治州城镇管理条例》
玉树藏族自治州人民代表大会常务委员会 · 索引公布日 2020-08-01，施行日 2020-09-01
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740fbd1cd25a2c
-/

namespace LocalLaw.«青海省».«玉树藏族自治州».«玉树藏族自治州城镇管理条例».Extra34

/- 原文
第三十四条　运输危险化学品的车辆，应当按照规定的时段和路线运行，运行途中不得随意停车。
禁止在居民区、集市等人口稠密处以及学校、机关、水源保护地、风景名胜区等地停放装载剧毒、易燃易爆物品的车辆。
-/

/- 列明地点禁止停放危险货物车辆。人口稠密处及学校机关水源地景区等地点禁止停放装载剧毒或易燃易爆物品车辆 -/
def hazardousCargoParkingBan (vehicleParked listedSensitiveLocation highlyToxicCargo flammableOrExplosiveCargo : Bool) : Bool :=
  vehicleParked && listedSensitiveLocation && (highlyToxicCargo || flammableOrExplosiveCargo)

theorem hazardousCargoParkingBanBoundary :
    hazardousCargoParkingBan true true true true = true ∧ hazardousCargoParkingBan true false true true = false := by decide

example : hazardousCargoParkingBan true true true true = true := by decide
example : hazardousCargoParkingBan true false true true = false := by decide

end LocalLaw.«青海省».«玉树藏族自治州».«玉树藏族自治州城镇管理条例».Extra34
