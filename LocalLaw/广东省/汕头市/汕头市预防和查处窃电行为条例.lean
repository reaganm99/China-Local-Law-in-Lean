import Std

/- 《汕头市预防和查处窃电行为条例》
汕头市人民代表大会常务委员会 · 索引公布日 2006-10-17
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6481f2569
-/

namespace LocalLaw.«广东省».«汕头市».«汕头市预防和查处窃电行为条例»

/- 原文
第六条　供电企业在电力行政主管部门的监督下，具体承担本供电营业区内预防窃电和用电检查工作，负责向窃电用户追缴窃电电费及违约使用电费，并配合电力行政主管部门和公安、工商、质量技术监督等部门查处窃电案件。
-/

/- 供电企业职责。供电企业受电力行政主管部门监督，承担本营业区预防和用电检查，并负责追缴两项费用及配合查处。 -/
inductive SupplierDuty
  | prevention | inspection | recoverElectricityCharge | recoverBreachCharge | assistInvestigation

def assignedSupplierDuty (underSupervision inServiceArea : Bool) : SupplierDuty → Bool
  | .prevention | .inspection => underSupervision && inServiceArea
  | .recoverElectricityCharge | .recoverBreachCharge | .assistInvestigation => underSupervision

theorem inspectionRequiresServiceArea (supervised : Bool) :
    assignedSupplierDuty supervised false .inspection = false := by
  simp [assignedSupplierDuty]

example : assignedSupplierDuty true true .inspection = true := rfl
example : assignedSupplierDuty false true .inspection = false := rfl

/- 原文
第二十二条　窃电电费按照窃电量乘以当时目录电价计算。违约使用电费以窃电电费的一至三倍计算。
-/

/- 费用计算。窃电电费为窃电量乘当时目录电价，违约使用电费为前项费用的一至三倍。以有理数表示数值，按闭区间判断倍数。 -/
def electricityCharge (quantity tariff : Rat) : Rat := quantity * tariff

def validBreachMultiplier (multiplier : Rat) : Bool :=
  decide (1 ≤ multiplier ∧ multiplier ≤ 3)

def breachCharge (quantity tariff multiplier : Rat) : Option Rat :=
  if validBreachMultiplier multiplier then some (electricityCharge quantity tariff * multiplier)
  else none

theorem breachMultiplierEndpoints :
    validBreachMultiplier 1 = true ∧ validBreachMultiplier 3 = true := by decide

example : breachCharge 4 2 (3 / 2) = some 12 := by decide +kernel
example : breachCharge 4 2 4 = none := by decide +kernel

end LocalLaw.«广东省».«汕头市».«汕头市预防和查处窃电行为条例»
