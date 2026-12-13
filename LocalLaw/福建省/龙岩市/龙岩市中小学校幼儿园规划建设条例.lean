import Std

/- 《龙岩市中小学校幼儿园规划建设条例》
龙岩市人民代表大会常务委员会 · 索引公布日 2019-09-27，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dfb2a190f4f9c
-/

namespace LocalLaw.«福建省».«龙岩市».«龙岩市中小学校幼儿园规划建设条例»

/- 原文
第二十四条　校内建筑因安全问题或学校发展需要拆除重建的，不超过原有高度或者超过原有高度但不影响周边采光、日照的，简化审批手续。
-/

/- 校内建筑拆除重建的简化审批。因安全问题或学校发展需要重建，且新高度不超原高度或超高但不影响周边采光和日照时，简化审批 -/
def simplifiedRebuildApproval (onCampus demolitionAndRebuild safetyIssue schoolDevelopment : Bool)
    (oldHeight newHeight : Nat) (affectsLighting affectsSunlight : Bool) : Prop :=
  onCampus = true ∧ demolitionAndRebuild = true ∧
    (safetyIssue = true ∨ schoolDevelopment = true) ∧
    (newHeight ≤ oldHeight ∨
      (oldHeight < newHeight ∧ affectsLighting = false ∧ affectsSunlight = false))

theorem tallerSchoolRebuildCanQualify (oldHeight newHeight : Nat)
    (safetyIssue : Bool) (higher : oldHeight < newHeight) :
    simplifiedRebuildApproval true true safetyIssue true oldHeight newHeight false false :=
  ⟨rfl, rfl, Or.inr rfl, Or.inr ⟨higher, rfl, rfl⟩⟩

example : simplifiedRebuildApproval true true true false 12 12 false false := by
  unfold simplifiedRebuildApproval
  decide

example : ¬ simplifiedRebuildApproval true true false true 12 13 false true := by
  unfold simplifiedRebuildApproval
  decide

/- 原文
第三十一条　开发建设单位违反本条例规定，有下列情形之一的，由市、县（市、区）人民政府确定的主管部门按照有关法律、法规的规定处理；构成犯罪的，依法追究刑事责任：
（一）擅自改变配建中小学校、幼儿园建设用地用途的；
（二）未按照规划同步进行中小学校、幼儿园配套建设的；
（三）使用不合格或者对人体有毒有害建筑材料，建筑工程不符合质量标准的；
（四）未经规划条件核实和验收合格，擅自将校舍、设施、场地投入使用的；
（五）未将配建的中小学校、幼儿园的校舍、设施、场地及相关建设资料在规定期限内无条件移交的。
-/

/- 第（一）、（二）、（五）项的行政处理触发条件。开发建设单位有擅改配建用地用途、未按规划同步配建或未按期无条件移交的情形之一时，由确定的主管部门依法处理 -/
def listedDevelopmentViolationRequiresHandling (developer changedUse missedConcurrentConstruction
    missedUnconditionalHandover : Bool) : Bool :=
  developer && (changedUse || missedConcurrentConstruction || missedUnconditionalHandover)

theorem missedConcurrentConstructionTriggersHandling (changedUse missedUnconditionalHandover : Bool) :
    listedDevelopmentViolationRequiresHandling true changedUse true missedUnconditionalHandover = true := by
  cases changedUse <;> cases missedUnconditionalHandover <;> decide

example : listedDevelopmentViolationRequiresHandling true false false true = true := by decide
example : listedDevelopmentViolationRequiresHandling true false false false = false := by decide

end LocalLaw.«福建省».«龙岩市».«龙岩市中小学校幼儿园规划建设条例»


/- 《龙岩市中小学校幼儿园规划建设条例》
龙岩市人民代表大会常务委员会 · 索引公布日 2019-09-27，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dfb2a190f4f9c
-/

namespace LocalLaw.«福建省».«龙岩市».«龙岩市中小学校幼儿园规划建设条例».Extra16

/- 原文
第十六条　中小学校、幼儿园校门口规划应当满足学生治安安全、交通安全、接送便捷和应急疏散需要，门前及周围道路应当施划人行横道线，设置强制减速带和提示标志、标线以及防冲撞设施，并按有关规定合理设置家长接送区和临时停车区。
-/

/- 校门口规划的交通与接送部分。中小学校和幼儿园校门规划应满足学生交通安全和接送便捷需要，门前及周围道路应设置人行横道线、强制减速带和提示标志、标线，并按有关规定合理设置家长接送区和临时停车区。 -/
structure Article16TrafficPlan where
  meetsStudentTrafficSafetyNeeds : Bool
  meetsConvenientPickupNeeds : Bool
  crosswalksOnEntranceAndSurroundingRoads : Bool
  speedBumpsOnEntranceAndSurroundingRoads : Bool
  warningSignsOnEntranceAndSurroundingRoads : Bool
  warningMarkingsOnEntranceAndSurroundingRoads : Bool
  parentPickupZoneReasonableUnderApplicableRules : Bool
  temporaryParkingZoneReasonableUnderApplicableRules : Bool

def article16TrafficRequirements (plan : Article16TrafficPlan) : Bool :=
  plan.meetsStudentTrafficSafetyNeeds && plan.meetsConvenientPickupNeeds &&
  plan.crosswalksOnEntranceAndSurroundingRoads &&
  plan.speedBumpsOnEntranceAndSurroundingRoads &&
  plan.warningSignsOnEntranceAndSurroundingRoads &&
  plan.warningMarkingsOnEntranceAndSurroundingRoads &&
  plan.parentPickupZoneReasonableUnderApplicableRules &&
  plan.temporaryParkingZoneReasonableUnderApplicableRules

theorem article16_both_zones_required (plan : Article16TrafficPlan)
    (adequate : article16TrafficRequirements plan = true) :
    plan.parentPickupZoneReasonableUnderApplicableRules = true ∧
    plan.temporaryParkingZoneReasonableUnderApplicableRules = true := by
  simp only [article16TrafficRequirements, Bool.and_eq_true] at adequate
  exact ⟨adequate.1.2, adequate.2⟩

example : article16TrafficRequirements ⟨true, true, true, true, true, true, true, true⟩ =
    true := by decide
example : article16TrafficRequirements ⟨true, true, true, true, true, true, true, false⟩ =
    false := by decide

end LocalLaw.«福建省».«龙岩市».«龙岩市中小学校幼儿园规划建设条例».Extra16
