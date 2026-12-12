import Std

/- 《泰州市水环境保护条例》
泰州市人民代表大会常务委员会 · 索引公布日 2016-08-11
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf52ff0f39
-/

namespace LocalLaw.«江苏省».«泰州市».«泰州市水环境保护条例»

/- 原文
第十一条　市、县级市（区）人民政府应当在饮（备）用水水源保护区和准保护区的边界，设立符合国家有关标准的明确的地理界标和明显的警示标志。
市、县级市（区）人民政府应当在饮（备）用水水源一级保护区设置隔离设施，实行封闭式管理。
禁止任何单位和个人擅自改变、破坏饮（备）用水水源保护区和准保护区的地理界标、警示标志以及隔离设施。
-/

/- 饮（备）用水水源保护标志及一级保护区管理。市、县级市（区）人民政府须在保护区和准保护区边界设立符合相应要求的界标和警示标志，并在一级保护区设置隔离设施、实行封闭式管理。 -/
def Article11GovernmentProtectionDutiesMet
    (boundaryMarkersCompliant warningSignsCompliant levelOneProtectionZone
      isolationFacilitiesInstalled closedManagementImplemented : Bool) : Bool :=
  boundaryMarkersCompliant && warningSignsCompliant &&
    (!levelOneProtectionZone || (isolationFacilitiesInstalled && closedManagementImplemented))

theorem levelOneSourceProtectionAlsoRequiresClosedManagement (isolationFacilitiesInstalled : Bool) :
    Article11GovernmentProtectionDutiesMet true true true isolationFacilitiesInstalled false =
      false := by
  cases isolationFacilitiesInstalled <;> rfl

example : Article11GovernmentProtectionDutiesMet true true true true true = true := by rfl
example : Article11GovernmentProtectionDutiesMet true true true true false = false := by rfl
example : Article11GovernmentProtectionDutiesMet false true false false false = false := by rfl

/- 原文
第三十七条　企业事业单位和其他生产经营者有下列违法行为之一，受到罚款处罚，并被责令改正后，仍拒不改正的，依法作出处罚决定的行政机关应当自责令改正之日的次日起，按照原处罚数额按日连续处罚：
（一）超过国家或者地方标准排放水污染物；
（二）超过重点水污染物排放总量控制指标排放水污染物；
（三）以逃避监管方式排放水污染物。
-/

/- 水环境违法行为的按日连续处罚。出现所列任一违法排放行为，受到罚款处罚并被责令改正后仍拒不改正的，由原处罚机关自责令改正次日起按原处罚数额按日连续处罚。 -/
def Article37DailyPenalty
    (excessDischarge excessTotalDischarge evasiveDischarge fined orderedToCorrect
      stillRefusesCorrection : Bool)
    (correctionOrderDay originalFine : Nat) : Option (Nat × Nat) :=
  if (excessDischarge || excessTotalDischarge || evasiveDischarge) && fined &&
      orderedToCorrect && stillRefusesCorrection then
    some (correctionOrderDay + 1, originalFine)
  else
    none

theorem dailyWaterPollutionPenaltyStartsDayAfterOrder
    (excessTotalDischarge evasiveDischarge : Bool) (correctionOrderDay originalFine : Nat) :
    Article37DailyPenalty true excessTotalDischarge evasiveDischarge true true true
      correctionOrderDay originalFine = some (correctionOrderDay + 1, originalFine) := by
  rfl

example : Article37DailyPenalty false false true true true true 7 600 = some (8, 600) := by rfl
example : Article37DailyPenalty true false false true true false 7 600 = none := by rfl
example : Article37DailyPenalty false true false true false true 7 600 = none := by rfl

end LocalLaw.«江苏省».«泰州市».«泰州市水环境保护条例»
