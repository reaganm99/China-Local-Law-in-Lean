import Std

/- 《南京市水库保护条例》
南京市人民代表大会常务委员会 · 索引公布日 2025-02-11，施行日 2025-03-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c5fbc815134
-/

namespace LocalLaw.«江苏省».«南京市».«南京市水库保护条例»

/- 原文
第十二条　市、区人民政府和江北新区管理机构应当组织有关部门按照下列规定划定水库大坝的保护范围，并向社会公布：
（一）中型水库大坝管理范围线以外五十米内的地带；
（二）小型水库大坝管理范围线以外四十米内的地带。
-/

/- 中型和小型水库大坝管理范围线外的保护距离。以范围线外的正距离计算，中型大坝保护距离为五十米以内，小型为四十米以内。以整厘米表示示例距离。 -/
inductive DamSize where
  | medium | small

def protectionDistanceCm : DamSize → Nat
  | .medium => 5000
  | .small => 4000

def withinDamProtection (size : DamSize) (distanceCm : Nat) : Bool :=
  decide (0 < distanceCm) && decide (distanceCm ≤ protectionDistanceCm size)

theorem fiftyMetersWithinMediumProtectionOnly :
    withinDamProtection .medium 5000 = true ∧ withinDamProtection .small 5000 = false := by
  decide

example : withinDamProtection .small 4000 = true := by decide
example : withinDamProtection .medium 5001 = false := by decide

/- 原文
第十九条　水库在死水位以上汛期限制水位以下运行时，水库管理单位应当优先保证居民生活用水，兼顾农业和工业生产用水、生态环境用水。
水库水位低于死水位时，除居民生活用水外，不得向库外调水。
-/

/- 水库水位严格低于死水位时的库外调水限制。水位低于死水位且调水用途为非居民生活用水时，适用本条库外调水禁令。 -/
def outwardTransferProhibited (waterLevel deadWaterLevel : Int) (domesticUse : Bool) : Bool :=
  decide (waterLevel < deadWaterLevel) && !domesticUse

theorem domesticUseExceptedBelowDeadWaterLevel (waterLevel deadWaterLevel : Int) :
    outwardTransferProhibited waterLevel deadWaterLevel true = false := by
  simp [outwardTransferProhibited]

example : outwardTransferProhibited 9 10 false = true := by decide
example : outwardTransferProhibited 10 10 false = false := by decide

end LocalLaw.«江苏省».«南京市».«南京市水库保护条例»
