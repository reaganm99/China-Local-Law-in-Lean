import Std

/- 《广西壮族自治区航道管理条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2024-09-20，施行日 2024-12-01
https://flk.npc.gov.cn/detail?id=ff80818192289516019242727b7a3879
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区航道管理条例»

/- 原文
第十四条　船舶通过在原通航河流上增建、改建、扩建的通航建筑物，根据国家和自治区人民政府规定需要缴纳船舶过闸费的，应当按照规定缴纳。国家和自治区人民政府规定免收船舶过闸费的，从其规定。
船舶过闸费用于通航建筑物的运行、维护和管理，以及通航建筑物的改扩建。
-/

/- 第一款船舶过闸费及免收情形。船舶通过在原通航河流上增建、改建、扩建的通航建筑物，按规定需要缴费且无适用免收规定时应缴费。 -/
def LockFeeRequired (qualifyingPassage feePrescribed exempt : Bool) : Prop :=
  qualifyingPassage = true ∧ feePrescribed = true ∧ exempt = false

theorem exemption_controls_lock_fee :
    ¬ LockFeeRequired true true true := by
  unfold LockFeeRequired
  decide

example : LockFeeRequired true true false := by
  unfold LockFeeRequired
  decide

example : ¬ LockFeeRequired false true false := by
  unfold LockFeeRequired
  decide

/- 原文
第十九条　航道受法律保护，任何单位或者个人不得破坏或者侵占。
航道保护范围由县级以上人民政府交通运输主管部门会同水行政主管部门或者流域管理机构、自然资源主管部门根据航道发展规划技术等级和航道保护实际需要划定，报本级人民政府批准公布。航道保护范围涉及海域、重要渔业水域的，还应当分别会同海洋、农业农村主管部门划定。
-/

/- 第二款划定航道保护范围时附加的部门会同要求。保护范围涉及海域时应会同海洋主管部门划定，涉及重要渔业水域时应会同农业农村主管部门划定。 -/
def AdditionalWaterDepartments
    (sea fishery oceanDepartment agricultureDepartment : Bool) : Prop :=
  (sea = true → oceanDepartment = true) ∧
    (fishery = true → agricultureDepartment = true)

theorem both_waters_require_both_departments (oceanDepartment agricultureDepartment : Bool)
    (h : AdditionalWaterDepartments true true oceanDepartment agricultureDepartment) :
    oceanDepartment = true ∧ agricultureDepartment = true :=
  ⟨h.1 rfl, h.2 rfl⟩

example : AdditionalWaterDepartments true false true false := by
  unfold AdditionalWaterDepartments
  decide

example : ¬ AdditionalWaterDepartments true true true false := by
  unfold AdditionalWaterDepartments
  decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区航道管理条例»
