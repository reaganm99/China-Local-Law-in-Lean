import Std

/- 《运城市涑水河流域生态修复与保护条例》
运城市人民代表大会常务委员会 · 索引公布日 2018-12-10，施行日 2019-02-01
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169dbf9a1fd6e10
-/

namespace LocalLaw.«山西省».«运城市».«运城市涑水河流域生态修复与保护条例»

/- 原文
第七条　市、县（市、区）、乡（镇）人民政府应当分级分段设立河长，负责组织领导本行政区域内涑水河及其支流的水资源保护、河湖水域岸线管理保护、水污染防治、水环境治理、水生态修复和执法监管等工作。
-/

/- 涑水河及其支流的河长设置。市、县（市、区）、乡（镇）各级人民政府均应按级别和河段设立河长。 -/
def riverChiefCoverage
    (citySegments countySegments townshipSegments : List Bool) : Bool :=
  citySegments.all id && countySegments.all id && townshipSegments.all id

theorem missing_township_segment_fails (citySegments countySegments remaining : List Bool) :
    riverChiefCoverage citySegments countySegments (false :: remaining) = false := by
  simp [riverChiefCoverage]

example : riverChiefCoverage [true] [true, true] [true] = true := by decide
example : riverChiefCoverage [true] [true, false] [true] = false := by decide

/- 原文
第二十七条　涑水河流域内排污企业不得超过水污染物排放标准或者超过重点水污染物排放总量控制指标排放水污染物。
-/

/- 涑水河流域内排污企业排放水污染物。企业不得超过排放标准或适用的重点水污染物排放总量控制指标。 -/
def prohibitedWaterDischarge
    (dischargeMeasure standard dischargedTotal : Nat) (quota : Option Nat) : Bool :=
  decide (standard < dischargeMeasure) ||
    match quota with
    | none => false
    | some limit => decide (limit < dischargedTotal)

theorem applicable_quota_exceedance_prohibited
    (dischargeMeasure standard dischargedTotal limit : Nat)
    (excess : limit < dischargedTotal) :
    prohibitedWaterDischarge dischargeMeasure standard dischargedTotal (some limit) = true := by
  simp [prohibitedWaterDischarge, excess]

example : prohibitedWaterDischarge 4 4 8 (some 8) = false := by decide
example : prohibitedWaterDischarge 4 4 9 (some 8) = true := by decide
example : prohibitedWaterDischarge 5 4 8 none = true := by decide

end LocalLaw.«山西省».«运城市».«运城市涑水河流域生态修复与保护条例»
