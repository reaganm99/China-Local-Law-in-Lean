import Std

/- 《松原市农村道路交通安全治理条例》
松原市人民代表大会常务委员会 · 索引公布日 2021-08-09，施行日 2021-09-01
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea3abaa8a4145
-/

namespace LocalLaw.«吉林省».«松原市».«松原市农村道路交通安全治理条例»

/- 原文
第十七条　农业机械所有人、管理人应当确保农业机械车辆安全技术状况良好，安全警示标志、防护装置等安全设施齐全有效，按照相关规定向农业农村部门申请安全技术检验。
-/

/- 农业机械所有人和管理人的车辆管理。所有人和管理人须保持车辆安全技术状况良好，确保警示标志和防护装置等安全设施齐全有效，并按规定申请安全技术检验。 -/
def machineryManagementComplies
    (goodCondition completeEffectiveSafetyFacilities appliedForInspection : Bool) : Bool :=
  goodCondition && completeEffectiveSafetyFacilities && appliedForInspection

theorem inspection_application_remains_required (condition facilities : Bool) :
    machineryManagementComplies condition facilities false = false := by
  simp [machineryManagementComplies]

example : machineryManagementComplies true true true = true := by decide
example : machineryManagementComplies true false true = false := by decide

/- 原文
第二十条　市、县（市、区）人民政府交通运输部门应当联合公安交管部门定期组织对临水、急弯陡坡、乡村公路和城乡结合部等风险隐患路段和事故多发点段进行隐患巡查排查。指导乡镇人民政府做好本行政区域农村道路隐患巡查排查工作。
-/

/- 市、县（市、区）交通运输部门的农村道路巡查。交通运输部门须联合公安交管部门定期巡查风险隐患路段和事故多发点段，并指导乡镇政府做好辖区农村道路隐患巡查排查。 -/
def ruralRoadPatrolComplies (jointWithTrafficPolice periodic guidedTownship : Bool) : Bool :=
  jointWithTrafficPolice && periodic && guidedTownship

theorem road_patrol_requires_both_coordination_and_guidance (joint periodic guided : Bool) :
    ruralRoadPatrolComplies joint periodic guided = true →
      joint = true ∧ periodic = true ∧ guided = true := by
  cases joint <;> cases periodic <;> cases guided <;> decide

example : ruralRoadPatrolComplies true true true = true := by decide
example : ruralRoadPatrolComplies true true false = false := by decide

end LocalLaw.«吉林省».«松原市».«松原市农村道路交通安全治理条例»
