import Std

/- 《镇江市扬尘污染防治条例》
镇江市人民代表大会常务委员会 · 索引公布日 2026-08-12，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f1d7c92963
-/

namespace LocalLaw.«江苏省».«镇江市».«镇江市扬尘污染防治条例»

/- 原文
第十二条　运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆和船舶应当采取密闭或者其他有效措施防止物料遗撒造成扬尘污染，并按照规定路线行驶。
前款规定的车辆应当符合规定条件，保持车牌号清晰，安装、使用符合国家标准的卫星定位、行车安全信息设备。
-/

/- 运输所列物料的车辆和船舶。运输须兼具有效防遗撒措施与规定路线，车辆另有专门条件 -/
def transportComplies (roadVehicle sealed otherEffective prescribedRoute qualified plateClear compliantEquipment : Bool) : Bool :=
  (sealed || otherEffective) && prescribedRoute &&
    (!roadVehicle || (qualified && plateClear && compliantEquipment))

theorem offRouteFails (roadVehicle sealed otherEffective qualified plateClear equipment : Bool) :
    transportComplies roadVehicle sealed otherEffective false qualified plateClear equipment = false := by
  simp [transportComplies]

example : transportComplies false false true true false false false = true := by decide
example : transportComplies true true false true true false true = false := by decide

/- 原文
第十三条　建筑垃圾消纳场应当实施单元、分层作业，采取覆盖、固化、绿化、道路硬化或者其他有效防尘措施，配置冲洗设施并清洗车辆。
-/

/- 建筑垃圾消纳场。单元分层作业、防尘措施、冲洗设施和实际洗车须同时具备 -/
def disposalSiteComplies (unitLayerWork dustControl washFacility vehiclesWashed : Bool) : Bool :=
  unitLayerWork && dustControl && washFacility && vehiclesWashed

theorem noVehicleWashingFails (unitLayerWork dustControl washFacility : Bool) :
    disposalSiteComplies unitLayerWork dustControl washFacility false = false := by
  simp [disposalSiteComplies]

example : disposalSiteComplies true true true true = true := by decide
example : disposalSiteComplies true true true false = false := by decide

end LocalLaw.«江苏省».«镇江市».«镇江市扬尘污染防治条例»
