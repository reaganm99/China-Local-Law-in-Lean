import Std

/- 《南京市城市道路设施管理条例》
南京市人民代表大会常务委员会 · 索引公布日 2017-07-27，施行日 2017-10-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288dfc9a4456
-/

namespace LocalLaw.«江苏省».«南京市».«南京市城市道路设施管理条例»

/- 原文
第八条　下列建设工程因施工需要临时占用城市道路设施的，建设单位和个人应当持建设工程规划许可证，向城市道路设施行政主管部门申请办理临时占用城市道路设施手续：
（一）新建、改建、扩建的市政工程；
（二）新建、改建、扩建的沿街房屋建筑；
（三）超出挖掘批准范围的挖掘工程。
-/

/- 施工临时占用手续。三类建设工程因施工需要临时占用城市道路设施时，建设单位和个人应持建设工程规划许可证申请办理手续。 -/
inductive RoadWorks where
  | municipalNewAlteredOrExpanded
  | roadsideBuildingNewAlteredOrExpanded
  | excavationBeyondApprovedScope
  | other

def temporaryOccupancyPlanningPermitRequired (work : RoadWorks)
    (constructionNeedsTemporaryOccupancy : Bool) : Bool :=
  constructionNeedsTemporaryOccupancy &&
    match work with
    | .municipalNewAlteredOrExpanded | .roadsideBuildingNewAlteredOrExpanded
    | .excavationBeyondApprovedScope => true
    | .other => false

theorem works_occupancy_permit (work : RoadWorks) (needsOccupancy : Bool) :
    temporaryOccupancyPlanningPermitRequired work needsOccupancy = true ↔
      needsOccupancy = true ∧ (work = .municipalNewAlteredOrExpanded ∨
        work = .roadsideBuildingNewAlteredOrExpanded ∨ work = .excavationBeyondApprovedScope) := by
  cases work <;> cases needsOccupancy <;> simp [temporaryOccupancyPlanningPermitRequired]

example : temporaryOccupancyPlanningPermitRequired .excavationBeyondApprovedScope true = true := rfl
example : temporaryOccupancyPlanningPermitRequired .roadsideBuildingNewAlteredOrExpanded false = false := rfl
example : temporaryOccupancyPlanningPermitRequired .other true = false := rfl

/- 原文
第二十五条　住宅小区建设、房地产开发需征用城市道路设施的，建设单位应当补足同等面积道路，无法补足道路面积的，应当向城市道路设施行政主管部门缴纳补偿费用。
-/

/- 道路面积补足和费用补偿。住宅小区建设或房地产开发需征用城市道路设施时，建设单位应补足同等道路面积，无法补足时应缴纳补偿费用。 -/
inductive RoadAreaObligation where
  | replaceEquivalentArea
  | payCompensation
  deriving DecidableEq

def roadAreaObligation (residentialConstruction realEstateDevelopment
    needsRoadFacilities canReplaceEquivalentArea : Bool) : Option RoadAreaObligation :=
  if (residentialConstruction || realEstateDevelopment) && needsRoadFacilities then
    if canReplaceEquivalentArea then some .replaceEquivalentArea else some .payCompensation
  else none

theorem road_area_compensation (residential development requisition replacement : Bool) :
    roadAreaObligation residential development requisition replacement = some .payCompensation ↔
      (residential = true ∨ development = true) ∧ requisition = true ∧ replacement = false := by
  cases residential <;> cases development <;> cases requisition <;> cases replacement <;>
    simp [roadAreaObligation]

example : roadAreaObligation false true true false = some .payCompensation := rfl
example : roadAreaObligation true false true true = some .replaceEquivalentArea := rfl
example : roadAreaObligation true false false false = none := rfl

end LocalLaw.«江苏省».«南京市».«南京市城市道路设施管理条例»


/- 《南京市城市道路设施管理条例》
南京市人民代表大会常务委员会 · 索引公布日 2017-07-27，施行日 2017-10-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288dfc9a4456
-/

namespace LocalLaw.«江苏省».«南京市».«南京市城市道路设施管理条例».Extra30

/- 原文
第三十条　违反本条例第十六条第一款、第二十三条第二款规定的，责令停工，并处以挖掘修复费一至三倍的罚款，但最高不超过二万元。
-/

/- 全文。责令停工并处挖掘修复费一至三倍罚款，最高两万元。 -/
def roadRepairPenaltyRange30 (violates16_1 violates23_2 : Bool) (repairFee : Nat) : Option (Nat × Nat) :=
  if violates16_1 || violates23_2 then some (min 20000 repairFee, min 20000 (3 * repairFee))
  else none
theorem roadRepairPenalty30 : roadRepairPenaltyRange30 true false 9000 = some (9000, 20000) := by decide
example : roadRepairPenaltyRange30 false true 1000 = some (1000, 3000) := by decide
example : roadRepairPenaltyRange30 false false 1000 = none := by decide

end LocalLaw.«江苏省».«南京市».«南京市城市道路设施管理条例».Extra30
