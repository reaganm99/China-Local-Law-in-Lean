import Std

/- 《淮安市住宅小区电动自行车充电安全管理条例》
淮安市人民代表大会常务委员会 · 索引公布日 2024-10-01，施行日 2024-11-01
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b328f11319e4
-/

namespace LocalLaw.«江苏省».«淮安市».«淮安市住宅小区电动自行车充电安全管理条例»

/- 原文
第四条　住宅小区电动自行车集中充电费用包括电费和服务费。电费执行居民用电价格；服务费按照国家和省有关规定合理确定，实行明码标价。
-/

/- 集中充电费用。电费采用居民用电价格，服务费按国家和省有关规定合理确定并明码标价 -/
def chargingPriceCompliant
    (residentialElectricityRate serviceFeeProperlySet serviceFeeDisplayed : Bool) : Bool :=
  residentialElectricityRate && serviceFeeProperlySet && serviceFeeDisplayed

theorem chargingPriceRequiresServicePriceDisclosure
    (residentialElectricityRate serviceFeeProperlySet : Bool) :
    chargingPriceCompliant residentialElectricityRate serviceFeeProperlySet false = false := by
  cases residentialElectricityRate <;> cases serviceFeeProperlySet <;> decide

example : chargingPriceCompliant true true true = true := by decide
example : chargingPriceCompliant true false true = false := by decide

/- 原文
第九条　商住楼、公寓、集体宿舍等场所的电动自行车充电行为及其监督管理，参照本条例执行。
电动摩托车、电动三轮车充电行为及其监督管理，参照本条例执行。
-/

/- 两款参照适用规定。第一款按场所类型规定电动自行车充电行为及其监督管理参照执行，第二款规定电动摩托车和电动三轮车的相同行为及管理参照执行 -/
inductive ChargingVehicle where
  | electricBicycle
  | electricMotorcycle
  | electricTricycle
  | other

def chargingRulesApplyByReference (vehicle : ChargingVehicle) (comparableSite : Bool) : Bool :=
  match vehicle with
  | .electricBicycle => comparableSite
  | .electricMotorcycle | .electricTricycle => true
  | .other => false

theorem otherElectricVehicleReference (comparableSite : Bool) :
    chargingRulesApplyByReference .electricMotorcycle comparableSite = true ∧
    chargingRulesApplyByReference .electricTricycle comparableSite = true := by
  exact ⟨rfl, rfl⟩

example : chargingRulesApplyByReference .electricBicycle true = true := by decide
example : chargingRulesApplyByReference .electricBicycle false = false := by decide

end LocalLaw.«江苏省».«淮安市».«淮安市住宅小区电动自行车充电安全管理条例»
