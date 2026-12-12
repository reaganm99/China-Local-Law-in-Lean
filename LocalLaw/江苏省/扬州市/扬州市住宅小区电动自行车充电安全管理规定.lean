import Std

/- 《扬州市住宅小区电动自行车充电安全管理规定》
扬州市人民代表大会常务委员会 · 索引公布日 2024-08-06，施行日 2024-10-01
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d888931331a
-/

namespace LocalLaw.«江苏省».«扬州市».«扬州市住宅小区电动自行车充电安全管理规定»

/- 原文
第九条　机关、团体、企业、事业等单位按照标准设置电动自行车充电设施，为职工提供充电便利。
-/

/- 单位为职工提供充电便利。对单位设置充电设施的标准及服务对象作合取检查 -/
def employeeCharging (meetsStandard servesEmployees : Bool) : Bool :=
  meetsStandard && servesEmployees

theorem employeeChargingFromBoth (standard employees : Bool)
    (hs : standard = true) (he : employees = true) :
    employeeCharging standard employees = true := by
  simp [employeeCharging, hs, he]

example : employeeCharging true true = true := by decide
example : employeeCharging false true = false := by decide
example : employeeCharging true false = false := by decide

/- 原文
第十一条　扬州经济技术开发区管理委员会、扬州市生态科技新城管理委员会、扬州市蜀冈—瘦西湖风景名胜区管理委员会等各类功能区管理机构按照其职责，做好管理区域内的住宅小区电动自行车充电安全相关工作。
电动摩托车、电动三轮车的充电行为及其监督管理，参照本规定执行。
居住人员集中的集体宿舍、公寓等场所的电动自行车充电行为及其监督管理，参照本规定执行。
-/

/- 第二、三款，充电行为参照执行。电动摩托车、电动三轮车以及人员集中居住场所的电动自行车进入参照范围 -/
inductive ChargingVehicle where
  | electricMotorcycle | electricTricycle | electricBicycle | other

def appliesByReference (vehicle : ChargingVehicle) (concentratedResidence : Bool) : Bool :=
  match vehicle with
  | .electricMotorcycle | .electricTricycle => true
  | .electricBicycle => concentratedResidence
  | .other => false

theorem motorcycleReferenceIndependentOfVenue (venue : Bool) :
    appliesByReference .electricMotorcycle venue = true := rfl

example : appliesByReference .electricBicycle true = true := by decide
example : appliesByReference .electricBicycle false = false := by decide

end LocalLaw.«江苏省».«扬州市».«扬州市住宅小区电动自行车充电安全管理规定»
