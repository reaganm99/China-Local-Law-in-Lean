import Std

/- 《厦门市市政工程设施管理条例》
厦门市人民代表大会常务委员会 · 索引公布日 2019-10-02，施行日 2019-10-02
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc8cb6c59bc
-/

namespace LocalLaw.«福建省».«厦门市».«厦门市市政工程设施管理条例»

/- 原文
第二十六条　需临时占用城市道路作公共停车场(点)、集贸市场的，必须经市市政行政主管部门、市公安交通管理部门审核同意后，报市人民政府批准。
经批准占用城市道路作公共停车场（点）、集贸市场的，由占用单位向市市政行政主管部门交纳城市道路占用费。
-/

/- 临时占用城市道路作公共停车场或集贸市场的审批。市政行政主管部门与公安交通管理部门均审核同意后，报市政府批准。 -/
def temporaryRoadOccupationApproved (municipalReview trafficReview cityApproval : Bool) : Bool :=
  municipalReview && trafficReview && cityApproval

theorem roadOccupationNeedsBothReviews (municipalReview trafficReview cityApproval : Bool)
    (approved : temporaryRoadOccupationApproved municipalReview trafficReview cityApproval = true) :
    municipalReview = true ∧ trafficReview = true := by
  cases municipalReview <;> cases trafficReview <;> cases cityApproval <;> simp_all [temporaryRoadOccupationApproved]

example : temporaryRoadOccupationApproved true true true = true := by decide
example : temporaryRoadOccupationApproved true false true = false := by decide

/- 原文
第二十八条　城市道路内的地下管线突发事故，管线管理单位可以先行破路抢修，并同时通知市政行政主管部门和公安交通管理部门。在破路后二十四小时内按照规定补办城市道路挖掘审批手续。
-/

/- 城市道路内地下管线突发事故的破路抢修程序。管线管理单位须同时通知两个主管部门，并在破路后24小时内补办挖掘审批手续。 -/
def emergencyRoadRepairProcedure (municipalNotified trafficNotified : Bool)
    (filingElapsedHours : Nat) : Prop :=
  municipalNotified = true ∧ trafficNotified = true ∧ filingElapsedHours ≤ 24

theorem emergencyRoadRepairLateFiling (municipalNotified trafficNotified : Bool)
    (filingElapsedHours : Nat) (late : 24 < filingElapsedHours) :
    ¬ emergencyRoadRepairProcedure municipalNotified trafficNotified filingElapsedHours := by
  intro compliance
  exact Nat.not_lt_of_ge compliance.2.2 late

example : emergencyRoadRepairProcedure true true 24 := by unfold emergencyRoadRepairProcedure; decide
example : ¬ emergencyRoadRepairProcedure true true 25 := by unfold emergencyRoadRepairProcedure; decide
example : ¬ emergencyRoadRepairProcedure true false 12 := by unfold emergencyRoadRepairProcedure; decide

end LocalLaw.«福建省».«厦门市».«厦门市市政工程设施管理条例»


/- 《厦门市市政工程设施管理条例》
厦门市人民代表大会常务委员会 · 索引公布日 2019-10-02，施行日 2019-10-02
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc8cb6c59bc
-/

namespace LocalLaw.«福建省».«厦门市».«厦门市市政工程设施管理条例».Extra16

/- 原文
第十六条　市政行政主管部门对其管理的市政工程设施，按照市政工程设施的等级、数量及养护、维修的定额，逐年核定养护、维修经费，由财政部门按有关规定核拨，并由市政行政主管部门统一安排养护、维修资金。
-/

/- 市政行政主管部门管理的市政工程设施。市政行政主管部门据设施等级、数量及养护维修定额逐年核定经费，财政部门依规核拨，市政行政主管部门统一安排资金 -/
structure FundingProcess where
  assessedAnnuallyByMunicipalAuthority : Bool
  considersFacilityGrade : Bool
  considersFacilityQuantity : Bool
  considersMaintenanceQuota : Bool
  considersRepairQuota : Bool
  allocatedByFinanceDepartmentUnderRules : Bool
  centrallyArrangedByMunicipalAuthority : Bool

def fundingRequirementsMet (managedByMunicipalAuthority : Bool) (process : FundingProcess) : Bool :=
  !managedByMunicipalAuthority ||
    (process.assessedAnnuallyByMunicipalAuthority && process.considersFacilityGrade &&
      process.considersFacilityQuantity && process.considersMaintenanceQuota &&
      process.considersRepairQuota && process.allocatedByFinanceDepartmentUnderRules &&
      process.centrallyArrangedByMunicipalAuthority)

theorem missing_repair_quota_leaves_basis_incomplete :
    fundingRequirementsMet true ⟨true, true, true, true, false, true, true⟩ = false := by decide

example : fundingRequirementsMet true ⟨true, true, true, true, true, true, true⟩ = true := by decide
example : fundingRequirementsMet true ⟨true, true, true, true, true, false, true⟩ = false := by decide

end LocalLaw.«福建省».«厦门市».«厦门市市政工程设施管理条例».Extra16
