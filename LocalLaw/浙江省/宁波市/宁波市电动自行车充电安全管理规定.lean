import Std

/- 《宁波市电动自行车充电安全管理规定》
宁波市人民代表大会常务委员会 · 索引公布日 2023-10-11，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bd0e0264032f3
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市电动自行车充电安全管理规定»

/- 原文
第五条　机关、团体、企业、事业等单位，住宅小区以外居住人员较为集中的集体宿舍、公寓等场所的管理责任人应当设置符合安全要求的充电设施。
公共场所设置的集中充电设施，应当具备过充断开、过流保护、短路保护等功能，按照规范配备监控、报警、灭火等设备；在室内场所设置的，还应当采取防火防烟分隔措施。
-/

/- 第一款中集中居住场所的管理责任。住宅小区以外且居住人员较为集中的集体宿舍、公寓等场所，其管理责任人负有设置充电设施的义务 -/
def residentialSiteProvisionDuty
    (isSiteManager isCollectiveResidence outsideResidentialCompound residentsConcentrated : Bool) :
    Bool :=
  isSiteManager && isCollectiveResidence && outsideResidentialCompound && residentsConcentrated

theorem responsibleManagerOfConcentratedResidence :
    residentialSiteProvisionDuty true true true true = true := by decide

example : residentialSiteProvisionDuty true true true false = false := by decide
example : residentialSiteProvisionDuty true true false true = false := by decide
example : residentialSiteProvisionDuty false true true true = false := by decide

/- 原文
第十条　电动三轮车、电动摩托车的充电行为及其监督管理，依照本规定执行。
-/

/- 参照车型的适用事项。电动三轮车和电动摩托车的充电行为及充电监督管理适用本规定 -/
inductive VehicleForExtension where
  | electricTricycle
  | electricMotorcycle
  | other
  deriving DecidableEq

inductive MatterForExtension where
  | charging
  | chargingOversight
  | other
  deriving DecidableEq

def appliesByChargingExtension (vehicle : VehicleForExtension) (matter : MatterForExtension) :
    Bool :=
  (decide (vehicle = .electricTricycle) || decide (vehicle = .electricMotorcycle)) &&
    (decide (matter = .charging) || decide (matter = .chargingOversight))

theorem chargingOversightIncludedForBoth :
    appliesByChargingExtension .electricTricycle .chargingOversight = true ∧
    appliesByChargingExtension .electricMotorcycle .chargingOversight = true := by decide

example : appliesByChargingExtension .electricMotorcycle .charging = true := by decide
example : appliesByChargingExtension .electricTricycle .other = false := by decide
example : appliesByChargingExtension .other .charging = false := by decide

end LocalLaw.«浙江省».«宁波市».«宁波市电动自行车充电安全管理规定»
