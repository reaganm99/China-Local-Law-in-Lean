import Std

/- 《昌吉回族自治州城乡人居环境绿化条例》
昌吉回族自治州人民代表大会常务委员会 · 索引公布日 2019-12-20，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc68a75920ff
-/

namespace LocalLaw.«新疆维吾尔自治区».«昌吉回族自治州».«昌吉回族自治州城乡人居环境绿化条例»

/- 原文
第二十七条　县（市）人民政府应当按照上一年度城乡人居环境绿化设施量和绿化养护定额，安排下一年度公共绿化的养护经费，养护经费应当专款专用。
县（市）人民政府应当根据行政村管护工作量，配备一到两名林木管护员。林木管护员由县（市）林业和草原主管部门管理，管护员工资从养护经费中列支。
-/

/- 县（市）公共绿化养护经费与行政村管护员配备。次年经费按上年设施量和养护定额安排，专款专用；按村管护工作量配备一至两人，工资从养护经费列支。 -/
def villageMaintenanceCompliant (usesPreviousYearFacilityCount usesMaintenanceQuota
    earmarked wagesFromMaintenanceFunds : Bool) (staffCount : Nat) : Prop :=
  usesPreviousYearFacilityCount = true ∧ usesMaintenanceQuota = true ∧
    earmarked = true ∧ wagesFromMaintenanceFunds = true ∧ 1 ≤ staffCount ∧ staffCount ≤ 2

theorem staffingCannotExceedTwo (staffCount : Nat)
    (h : villageMaintenanceCompliant true true true true staffCount) : staffCount ≤ 2 :=
  h.2.2.2.2.2

example : villageMaintenanceCompliant true true true true 2 := by unfold villageMaintenanceCompliant; decide
example : ¬ villageMaintenanceCompliant true true true true 3 := by unfold villageMaintenanceCompliant; decide

/- 原文
第三十二条　任何单位和个人不得擅自占用城市绿地。
临时占用城市绿地的期限不得超过一年。因特殊原因确需继续临时占用绿地的，应当提前一个月办理延长临时占用绿地的审批手续，延长时间不得超过一年。占用期满后，应当按照规定期限恢复绿化原状。
-/

/- 通常情形下城市绿地临时占用及其延长。初次临时占用最长一年；延长须有特殊原因且确需继续，提前一个月办理审批手续，延长最长一年。 -/
def temporaryGreenSpaceExtensionCompliant (specialReason continuedNeed
    filedAtLeastOneMonthBefore : Bool) (initialMonths extendedMonths : Nat) : Prop :=
  specialReason = true ∧ continuedNeed = true ∧ filedAtLeastOneMonthBefore = true ∧
    initialMonths ≤ 12 ∧ extendedMonths ≤ 12

theorem extensionOverOneYearFails (initialMonths extendedMonths : Nat)
    (h : 12 < extendedMonths) :
    ¬ temporaryGreenSpaceExtensionCompliant true true true initialMonths extendedMonths := by
  intro compliant
  exact (Nat.not_le_of_lt h) compliant.2.2.2.2

example : temporaryGreenSpaceExtensionCompliant true true true 12 12 := by unfold temporaryGreenSpaceExtensionCompliant; decide
example : ¬ temporaryGreenSpaceExtensionCompliant true true false 6 3 := by unfold temporaryGreenSpaceExtensionCompliant; decide

end LocalLaw.«新疆维吾尔自治区».«昌吉回族自治州».«昌吉回族自治州城乡人居环境绿化条例»
