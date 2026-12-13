import Std

/- 《济宁市城市绿化条例》
济宁市人民代表大会常务委员会 · 索引公布日 2023-07-31，施行日 2023-07-31
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc8cdc17272c
-/

namespace LocalLaw.«山东省».«济宁市».«济宁市城市绿化条例»

/- 原文
第三十九条　除依法不得公开的内容外，城市绿化、行政审批服务等部门应当将城市绿地系统规划、城市绿线、行政许可的条件和程序、监督检查情况、收费标准和依据等信息，向社会公开。
-/

/- 城市绿化信息公开。城市绿化、行政审批服务等部门须公开条文列举的信息，依法不得公开的内容除外 -/
inductive ListedGreeningInformation where
  | greenSpaceSystemPlan
  | urbanGreenLine
  | licensingRequirementsAndProcedures
  | supervisionAndInspections
  | feeStandardsAndBasis

def greeningDisclosureRequired (legallyBarred : ListedGreeningInformation → Bool)
    (information : ListedGreeningInformation) : Bool :=
  !legallyBarred information

theorem statutoryExclusionOverridesDisclosureDuty (legallyBarred : ListedGreeningInformation → Bool)
    (information : ListedGreeningInformation) (barred : legallyBarred information = true) :
    greeningDisclosureRequired legallyBarred information = false := by
  simp [greeningDisclosureRequired, barred]

example : greeningDisclosureRequired (fun _ => false) .urbanGreenLine = true := by decide
example : greeningDisclosureRequired (fun _ => true) .licensingRequirementsAndProcedures = false := by decide

/- 原文
第四十八条　本条例规定的行政处罚，除法律、其他法规另有规定外，由城市绿化行政主管部门或者市、县（市、区）人民政府确定的其他执法部门实施。
-/

/- 城市绿化行政处罚的实施机关。法律或其他法规另有规定时适用其规定，否则由城市绿化行政主管部门或市、县级人民政府指定的其他执法部门实施 -/
inductive GreeningPenaltyAuthority where
  | greeningAdministration
  | otherEnforcementDepartment (designatedByLocalGovernment : Bool)

def greeningDefaultPenaltyAuthority (otherLawOrRegulationApplies : Bool)
    (authority : GreeningPenaltyAuthority) : Bool :=
  !otherLawOrRegulationApplies &&
    match authority with
    | .greeningAdministration => true
    | .otherEnforcementDepartment designated => designated

theorem undesignatedDepartmentExcludedFromDefaultAuthority (otherLawOrRegulationApplies : Bool) :
    greeningDefaultPenaltyAuthority otherLawOrRegulationApplies (.otherEnforcementDepartment false) =
      false := by
  cases otherLawOrRegulationApplies <;> decide

example : greeningDefaultPenaltyAuthority false (.otherEnforcementDepartment true) = true := by decide
example : greeningDefaultPenaltyAuthority true .greeningAdministration = false := by decide

end LocalLaw.«山东省».«济宁市».«济宁市城市绿化条例»
