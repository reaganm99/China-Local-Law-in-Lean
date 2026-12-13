import Std

/- 《包头市五当召保护管理条例》
包头市人民代表大会常务委员会 · 索引公布日 2024-06-06，施行日 2024-06-06
https://flk.npc.gov.cn/detail?id=ff808181907350630190917c8696762b
-/

namespace LocalLaw.«内蒙古自治区».«包头市».«包头市五当召保护管理条例»

/- 原文
第九条　市宗教事务部门会同相关部门和五当召所在区人民政府，组织编制五当召保护规划，经市人民政府批准后实施。
-/

/- 保护规划的编制与实施。市宗教事务部门会同相关部门和五当召所在区人民政府组织编制，规划经市人民政府批准后实施。 -/
def planProcedureComplete (departmentParticipation districtParticipation cityApproval : Bool) : Bool :=
  departmentParticipation && (districtParticipation && cityApproval)

theorem planProcedureRequiresParticipationAndApproval
    (departments district approval : Bool) :
    planProcedureComplete departments district approval = true ↔
      departments = true ∧ district = true ∧ approval = true := by
  simp [planProcedureComplete, Bool.and_eq_true]

example : planProcedureComplete true true true = true := rfl
example : planProcedureComplete true true false = false := rfl
example : planProcedureComplete true false true = false := rfl

/- 原文
第十二条　五当召保护范围内全部毁坏的古建筑物、附属建筑物需要在原址重建的，由五当召管理机构向市宗教事务部门、文物行政部门、住房和城乡建设部门、自然资源部门提出重建申请，依法经批准后实施。
-/

/- 原址重建的申请与批准。五当召管理机构就本条规定的原址重建向列明的四个部门提出申请，依法获批后实施。 -/
structure RebuildingProcedure where
  religiousAffairsApplication : Bool
  culturalRelicsApplication : Bool
  housingAndConstructionApplication : Bool
  naturalResourcesApplication : Bool
  lawfulApproval : Bool

def rebuildingProcedureComplete (steps : RebuildingProcedure) : Bool :=
  steps.religiousAffairsApplication &&
    (steps.culturalRelicsApplication &&
      (steps.housingAndConstructionApplication &&
        (steps.naturalResourcesApplication && steps.lawfulApproval)))

theorem originalSiteRebuildingProcedure (steps : RebuildingProcedure) :
    rebuildingProcedureComplete steps = true ↔
      steps.religiousAffairsApplication = true ∧
      steps.culturalRelicsApplication = true ∧
      steps.housingAndConstructionApplication = true ∧
      steps.naturalResourcesApplication = true ∧ steps.lawfulApproval = true := by
  simp [rebuildingProcedureComplete, Bool.and_eq_true]

example : rebuildingProcedureComplete ⟨true, true, true, true, true⟩ = true := rfl
example : rebuildingProcedureComplete ⟨true, true, true, false, true⟩ = false := rfl
example : rebuildingProcedureComplete ⟨true, true, true, true, false⟩ = false := rfl

end LocalLaw.«内蒙古自治区».«包头市».«包头市五当召保护管理条例»
