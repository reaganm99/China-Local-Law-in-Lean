import Std

/- 《镇江市农村公路条例》
镇江市人民代表大会常务委员会 · 索引公布日 2018-11-29，施行日 2019-03-01
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e01388444443
-/

namespace LocalLaw.«江苏省».«镇江市».«镇江市农村公路条例»

/- 原文
第二十八条　在农村公路建筑控制区内，除农村公路保护和养护需要外，禁止修建建筑物和地面构筑物。农村公路建筑控制区划定前已经合法修建的建筑物和地面构筑物，不得扩建。
因农村公路建设或者保障公路运行安全等原因需要拆除建筑物和地面构筑物的，应当依法给予补偿。
-/

/- 控制区新建禁令。控制区内新建建筑物或地面构筑物，因公路保护或养护需要的除外。 -/
def newConstructionProhibited (inControlZone protectionNeed maintenanceNeed : Bool) : Bool :=
  inControlZone && !(protectionNeed || maintenanceNeed)

theorem roadProtectionExemptsNewConstruction (maintenanceNeed : Bool) :
    newConstructionProhibited true true maintenanceNeed = false := by
  cases maintenanceNeed <;> decide

example : newConstructionProhibited true false false = true := by decide
example : newConstructionProhibited true false true = false := by decide

/- 原文
第二十九条　因损坏农村公路支付的赔偿费、补偿费，应当用于受损公路的修复、养护。
-/

/- 农村公路损害赔偿费与补偿费的用途。因损坏农村公路支付的赔偿费和补偿费，应当用于受损公路修复或养护。 -/
inductive PaymentUse where
  | repair
  | maintenance
  | other

def paymentUseComplies (onDamagedRoad : Bool) (use : PaymentUse) : Bool :=
  match use with
  | .repair | .maintenance => onDamagedRoad
  | .other => false

theorem repairUseRequiresDamagedRoad (onDamagedRoad : Bool)
    (h : paymentUseComplies onDamagedRoad .repair = true) : onDamagedRoad = true := by
  exact h

example : paymentUseComplies true .maintenance = true := by decide
example : paymentUseComplies false .repair = false := by decide

end LocalLaw.«江苏省».«镇江市».«镇江市农村公路条例»
