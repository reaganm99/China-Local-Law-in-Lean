import Std

/- 《滁州市市区饮用水水源保护条例》
滁州市人民代表大会常务委员会 · 施行日 2017-01-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eaf7552a81
-/

namespace LocalLaw.«安徽省».«滁州市».«滁州市市区饮用水水源保护条例»

/- 原文
第八条　市人民政府每年向市人大常委会报告饮用水水源保护工作方案和任务完成情况。
县、区人民政府每年年初向市人民政府报告饮用水水源保护工作计划，每半年报告一次饮用水水源保护工作开展情况。
-/

/- 市和县区政府报告。市政府向市人大常委会按年报告方案和任务完成情况，县区政府向市政府在年初报告工作计划并每半年报告开展情况 -/
def cityReportingComplete (annualPlan annualCompletion : Bool) : Bool :=
  annualPlan && annualCompletion

def districtReportingComplete (startOfYearPlan firstHalfProgress secondHalfProgress : Bool) : Prop :=
  startOfYearPlan = true ∧ firstHalfProgress = true ∧ secondHalfProgress = true

theorem districtReportsCoverBothHalfYears (plan firstHalf secondHalf : Bool)
    (complete : districtReportingComplete plan firstHalf secondHalf) :
    firstHalf = true ∧ secondHalf = true :=
  complete.2

example : districtReportingComplete true true true := ⟨rfl, rfl, rfl⟩
example : ¬ districtReportingComplete true true false := fun h => Bool.noConfusion h.2.2

/- 原文
第十条　饮用水水源一级保护区内的水质，适用国家《地表水环境质量标准》Ⅱ类标准；二级保护区内的水质，适用国家《地表水环境质量标准》Ⅲ类标准。
-/

/- 两级保护区水质标准。一级保护区适用Ⅱ类标准，二级保护区适用Ⅲ类标准 -/
inductive WaterZone where
  | primary | secondary
  deriving DecidableEq

inductive StandardClass where
  | classII | classIII
  deriving DecidableEq

def requiredStandard : WaterZone → StandardClass
  | .primary => .classII
  | .secondary => .classIII

theorem classThreeIdentifiesSecondaryZone (zone : WaterZone)
    (standard : requiredStandard zone = .classIII) :
    zone = .secondary := by
  cases zone <;> simp [requiredStandard] at standard ⊢

example : requiredStandard .primary = .classII := rfl
example : requiredStandard .secondary ≠ .classII := by decide

end LocalLaw.«安徽省».«滁州市».«滁州市市区饮用水水源保护条例»


/- 《滁州市市区饮用水水源保护条例》
滁州市人民代表大会常务委员会 · 施行日 2017-01-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eaf7552a81
-/

namespace LocalLaw.«安徽省».«滁州市».«滁州市市区饮用水水源保护条例».Extra11

/- 原文
第十一条　市、县、区人民政府环境保护、水行政、交通运输部门按照职责权限在饮用水水源保护区的边界设立明确的地理界标和明显的警示标志，并在饮用水水源一级保护区周边生活生产活动频繁区域设置防护隔离设施。
禁止任何单位和个人破坏、擅自改变饮用水水源保护区地理界标、警示标志和防护隔离设施。
-/

/- 饮用水水源保护区边界的地理界标和警示标志。市、县、区人民政府的环境保护、水行政和交通运输部门按职责权限在保护区边界设立明确地理界标和明显警示标志。单位和个人不得破坏或擅自改变这两类标志。 -/
inductive GovernmentLevel where
  | city | county | district | other
  deriving DecidableEq
inductive Department where
  | environment | water | transport | other
  deriving DecidableEq
inductive BoundaryMarker where
  | geographic | warning | other
  deriving DecidableEq
def requiredMarker (marker : BoundaryMarker) : Bool :=
  decide (marker = .geographic ∨ marker = .warning)
def mustInstallMarker (level : GovernmentLevel) (department : Department)
    (withinAuthority atReserveBoundary : Bool) (marker : BoundaryMarker) : Bool :=
  decide (level ≠ .other ∧ department ≠ .other) &&
    withinAuthority && atReserveBoundary && requiredMarker marker
def markerInterferenceProhibited (marker : BoundaryMarker)
    (damaged changedWithoutAuthorization : Bool) : Bool :=
  requiredMarker marker && (damaged || changedWithoutAuthorization)
theorem county_water_department_duty_depends_on_authority (authority : Bool) :
    mustInstallMarker .county .water authority true .warning = authority := by
  cases authority <;> decide
example : mustInstallMarker .district .environment true true .geographic = true := by decide
example : mustInstallMarker .district .environment true false .geographic = false := by decide
example : markerInterferenceProhibited .warning false true = true := by decide
example : markerInterferenceProhibited .warning false false = false := by decide

end LocalLaw.«安徽省».«滁州市».«滁州市市区饮用水水源保护条例».Extra11
