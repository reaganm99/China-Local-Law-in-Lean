import Std

/- 《广西壮族自治区建设工程质量管理条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2016-11-30，施行日 2016-11-30
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5424c0124ce
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区建设工程质量管理条例»

/- 原文
第四条　对建设工程质量的监督，按报建管理权限实行分级管理。
业主应当向审批该工程的建设行政主管部门或者有关主管部门办理工程质量监督手续。
抢险救灾及其他临时性房屋建筑和农民自建1层的住宅，可以不办理工程质量监督手续。
-/

/- 工程质量监督手续例外。抢险救灾及其他临时性房屋建筑、农民自建一层住宅可以免办。 -/
def supervisionExemption (emergencyTemporary otherTemporary farmerBuiltDwelling : Bool)
    (storeys : Nat) : Bool :=
  emergencyTemporary || otherTemporary || (farmerBuiltDwelling && storeys == 1)

theorem twoStoreyHomeNotExempt : supervisionExemption false false true 2 = false := by
  decide

example : supervisionExemption true false false 2 = true := by decide
example : supervisionExemption false false true 1 = true := by decide
example : supervisionExemption false false false 1 = false := by decide

/- 原文
第二十二条　对工程中使用的主要建筑材料、构配件、设备，施工单位必须送具有相应资格的质检单位检验、测试合格后方可使用。使用进口的建筑材料、构配件、设备的，必须符合国家有关标准，并持有商检部门签发的商检合格证书。
施工单位有权拒绝业主要求使用的不合格建筑材料、构配件、设备。
-/

/- 施工单位使用主要建筑材料、构配件、设备。须经有资格的质检单位检验、测试合格。进口品还须符合国家有关标准且持有商检合格证书。 -/
def principalItemEligible
    (qualifiedInspection passed imported meetsNationalStandards certificate : Bool) : Bool :=
  qualifiedInspection && passed && (!imported || (meetsNationalStandards && certificate))

theorem importWithoutCertificateIneligible
    (qualifiedInspection passed meetsNationalStandards : Bool) :
    principalItemEligible qualifiedInspection passed true meetsNationalStandards false = false := by
  cases qualifiedInspection <;> cases passed <;> cases meetsNationalStandards <;> decide

example : principalItemEligible true true true true true = true := by decide
example : principalItemEligible false true false false false = false := by decide
example : principalItemEligible true true false false false = true := by decide

/- 原文
第三十二条　工程在保修期内出现质量缺陷，业主或者房屋建筑所有人应当向施工单位发出返修通知。施工单位自接到返修通知书之日起，必须在10日内到达现场与业主或者房屋建筑所有人共同商议返修内容。未能按期到达现场的，业主或者房屋建筑所有人有权自行返修，所发生的费用按有关规定负担。施工单位无故延误维修导致损失扩大的，应当对扩大损失部分承担赔偿责任。
-/

/- 保修期质量缺陷的自行返修。在保修期内发生质量缺陷，施工单位收到返修通知书后未在十日内到达现场，业主或房屋建筑所有人有权自行返修。 -/
def mayRepairIndependently
    (defectDuringWarranty noticeReceived : Bool) (daysElapsed : Nat)
    (arrivedWithinTenDays : Bool) : Bool :=
  defectDuringWarranty && noticeReceived && decide (10 ≤ daysElapsed) && !arrivedWithinTenDays

theorem arrivalWithinTenDaysPrecludesTrigger (daysElapsed : Nat) :
    mayRepairIndependently true true daysElapsed true = false := by
  simp [mayRepairIndependently]

example : mayRepairIndependently true true 11 false = true := by decide
example : mayRepairIndependently true true 9 false = false := by decide
example : mayRepairIndependently true false 11 false = false := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区建设工程质量管理条例»
