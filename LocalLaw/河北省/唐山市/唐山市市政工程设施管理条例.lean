import Std

/- 《唐山市市政工程设施管理条例》
唐山市人民代表大会常务委员会 · 索引公布日 2025-12-01，施行日 2025-12-01
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024e5b621782
-/

namespace LocalLaw.«河北省».«唐山市».«唐山市市政工程设施管理条例»

/- 原文
第三十一条　从事工业、建筑、餐饮、医疗等活动的单位或者个体工商户向城镇排水设施排水的，应当持有关排水资料、图纸和自然资源和规划部门的批准文件，到行政审批部门办理污水排入排水管网许可，并按照有关规定交纳污水处理费等费用。行政审批部门应当将办理信息推送至市政工程设施主管部门。
-/

/- 规定范围内的排水户办理许可和缴费。排水户须持排水资料、图纸和规划批准文件向行政审批部门办理许可，并按规定缴费 -/
def dischargeAdministration (covered materials drawings planningApproval permit fees : Bool) : Bool :=
  !covered || (materials && drawings && planningApproval && permit && fees)

theorem missingPlanningApprovalPreventsCompliance (materials drawings permit fees : Bool) :
    dischargeAdministration true materials drawings false permit fees = false := by
  simp [dischargeAdministration]

example : dischargeAdministration true true true true true true = true := by decide
example : dischargeAdministration true true false true true true = false := by decide

/- 原文
第三十三条　使用城市排水、防洪设施的单位或者个人，因使用不当或者水质超标造成城市排水、防洪设施损坏或者堵塞的，维修费用由责任者承担。
-/

/- 设施使用者承担维修费用的触发条件。设施使用不当或水质超标，且该行为造成设施损坏或堵塞时，由责任者承担维修费用 -/
def bearsRepairCost (facilityUser misuse excessQuality causation damage blockage : Bool) : Bool :=
  facilityUser && (misuse || excessQuality) && causation && (damage || blockage)

theorem noResultPrecludesRepairCost (user misuse excessQuality causation : Bool) :
    bearsRepairCost user misuse excessQuality causation false false = false := by
  simp [bearsRepairCost]

example : bearsRepairCost true false true true false true = true := by decide
example : bearsRepairCost true true false false true false = false := by decide

end LocalLaw.«河北省».«唐山市».«唐山市市政工程设施管理条例»
