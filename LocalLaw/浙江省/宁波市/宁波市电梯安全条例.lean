import Std

/- 《宁波市电梯安全条例》
宁波市人民代表大会常务委员会 · 索引公布日 2020-10-10，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bb8bd7eb789c
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市电梯安全条例»

/- 原文
第二条　本市行政区域内电梯的生产（包括设计、制造、安装、改造、修理）、使用、维护保养、检验、检测、监测、应急救援和监督管理等活动，适用本条例。
本条例所称电梯，包括乘客电梯、载货电梯、自动扶梯、自动人行道等，具体范围按照国家规定的特种设备目录执行。
非公共场所安装且仅供单一家庭使用的电梯，不适用本条例。
-/

/- 条例适用范围及家用例外。对本市行政区域内目录所及电梯的列举活动，非公共场所与单一家庭专用同时成立时排除适用 -/
def elevatorRegulationApplies
    (inCity coveredElevatorActivity nonpublicLocation singleHousehold : Bool) : Bool :=
  inCity && coveredElevatorActivity && !(nonpublicLocation && singleHousehold)

theorem residentialExceptionRequiresBoth (nonpublicLocation singleHousehold : Bool)
    (h : elevatorRegulationApplies true true nonpublicLocation singleHousehold = false) :
    nonpublicLocation = true ∧ singleHousehold = true := by
  cases nonpublicLocation <;> cases singleHousehold <;>
    simp_all [elevatorRegulationApplies]

example : elevatorRegulationApplies true true true true = false := by decide
example : elevatorRegulationApplies true true true false = true := by decide

/- 原文
第二十二条　电梯使用单位对电梯进行修理、改造、更新的，应当事先编制施工方案，明确施工理由、内容、经费预算以及分摊比例、施工单位选择方式等，征得电梯所有权人同意后方可施工；电梯使用单位与电梯所有权人意见不一致的，由区县（市）市场监督管理部门或者当地镇（乡）人民政府、街道办事处协调处理。
电梯所有权人可以查阅电梯相关费用收支情况，电梯使用管理、维护保养记录和检验、检测、安全评估报告，监督电梯使用单位、维护保养单位等履行电梯安全相关义务。
-/

/- 施工前方案与同意。电梯使用单位修理、改造、更新时，施工前须编制具备所列要素的施工方案并征得所有权人同意 -/
structure ElevatorWorkPlan where
  hasReason : Bool
  hasScope : Bool
  hasBudget : Bool
  hasCostShares : Bool
  hasContractorSelectionMethod : Bool

def satisfiesPriorWorkConditions (plan : ElevatorWorkPlan) (ownerConsent : Bool) : Bool :=
  plan.hasReason && plan.hasScope && plan.hasBudget && plan.hasCostShares &&
    plan.hasContractorSelectionMethod && ownerConsent

theorem completePlanStillRequiresOwnerConsent (plan : ElevatorWorkPlan)
    (h : satisfiesPriorWorkConditions plan true = true) :
    satisfiesPriorWorkConditions plan false = false ∧
      ∀ consent, satisfiesPriorWorkConditions plan consent = consent := by
  unfold satisfiesPriorWorkConditions at h ⊢
  simp only [Bool.and_true] at h
  simp [h]

example : satisfiesPriorWorkConditions ⟨true, true, true, true, true⟩ true = true := by decide
example : satisfiesPriorWorkConditions ⟨true, true, true, true, false⟩ true = false := by decide
example : satisfiesPriorWorkConditions ⟨true, true, true, true, true⟩ false = false := by decide

end LocalLaw.«浙江省».«宁波市».«宁波市电梯安全条例»
