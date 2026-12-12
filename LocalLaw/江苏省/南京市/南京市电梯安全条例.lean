import Std

/- 《南京市电梯安全条例》
南京市人民代表大会常务委员会 · 索引公布日 2021-09-30，施行日 2021-11-01
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5d46020369c
-/

namespace LocalLaw.«江苏省».«南京市».«南京市电梯安全条例»

/- 原文
第十七条　电梯制造单位或者电梯销售单位应当对其制造安装、销售经营的电梯承担保修责任。在保修期内提供涉及电梯质量问题的修理服务，不得收取修理或者更换零部件费用，法律、法规另有规定的除外。最低保修期限为自电梯安装监督检验合格之日起五年。
-/

/- 最低保修期限及保修期内免费修理。以安装监督检验合格为起算点，最低保修期为五年。保修期内涉及质量问题的修理不得收取修理费或零部件更换费，法律、法规另有规定除外。 -/
def minimumWarrantyYears (yearsFromPassingInspection : Nat) : Bool :=
  decide (5 ≤ yearsFromPassingInspection)

def warrantyChargeForbidden (underWarranty qualityIssue legalException : Bool) : Bool :=
  underWarranty && qualityIssue && !legalException

theorem coveredQualityRepairCannotBeCharged :
    warrantyChargeForbidden true true false = true := by decide

example : minimumWarrantyYears 5 = true := by decide
example : minimumWarrantyYears 4 = false := by decide
example : warrantyChargeForbidden true true true = false := by decide

/- 原文
第四十五条　市场监管行政主管部门应当制定年度电梯安全监督检查计划，对下列在用电梯实施重点安全监督检查：
（一）公众聚集场所的电梯；
（二）易燃易爆危险场所使用的防爆电梯；
（三）超高层建筑的电梯；
（四）困人故障率高且发生过安全事故的电梯；
（五）困人故障率高且使用期限超过十五年的高层建筑电梯；
（六）其他应当实施重点安全监督检查的电梯。
-/

/- 在用电梯重点监督检查范围。在用电梯满足任一法定情形即实施重点监督检查。其中高层建筑电梯须同时满足困人故障率高与使用超过十五年，才能单独依据第五项纳入。 -/
def priorityElevatorInspection (inUse publicVenue hazardousExplosionProof superHighRise
    highEntrapmentRate priorAccident highRise otherGround : Bool) (yearsInUse : Nat) : Bool :=
  inUse && (publicVenue || hazardousExplosionProof || superHighRise ||
    (highEntrapmentRate && priorAccident) ||
    (highEntrapmentRate && highRise && decide (15 < yearsInUse)) || otherGround)

theorem olderHighRiseWithHighEntrapmentRatePrioritized (yearsInUse : Nat)
    (older : 15 < yearsInUse) :
    priorityElevatorInspection true false false false true false true false yearsInUse = true := by
  simp [priorityElevatorInspection, older]

example : priorityElevatorInspection true false false false true false true false 16 = true := by decide
example : priorityElevatorInspection true false false false true false true false 15 = false := by decide

end LocalLaw.«江苏省».«南京市».«南京市电梯安全条例»
