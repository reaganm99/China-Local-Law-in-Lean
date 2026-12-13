import Std

/- 《内蒙古自治区城市房地产开发经营管理条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2022-11-23，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420b402a3231
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区城市房地产开发经营管理条例»

/- 原文
第五条　房地产开发企业按照企业条件分为两个资质等级，实行分级审批。一级资质由自治区人民政府住房和城乡建设主管部门初审，报国务院住房和城乡建设主管部门审批。二级资质由自治区住房和城乡建设主管部门或者其确定的盟行政公署、设区的市人民政府住房和城乡建设主管部门或者房地产开发资质审批部门审批。
-/

/- 房地产开发企业资质分级审批。一级由自治区住建主管部门初审并报国务院住建主管部门审批，二级由自治区住建主管部门或其确定的列举部门审批 -/
inductive DevelopmentQualificationGrade where
  | first | second

inductive QualificationAuthority where
  | stateCouncilHousing | regionalHousing | leagueAdministration | cityHousing | qualificationOffice
  deriving DecidableEq

def qualificationRoute (grade : DevelopmentQualificationGrade) (regionalReview : Bool)
    (authority : QualificationAuthority) (regionDesignated : Bool) : Prop :=
  match grade with
  | .first => regionalReview = true ∧ authority = .stateCouncilHousing
  | .second => authority = .regionalHousing ∨
      (regionDesignated = true ∧
        (authority = .leagueAdministration ∨ authority = .cityHousing ∨ authority = .qualificationOffice))

theorem firstGradeRequiresRegionalReview {regionalReview authority regionDesignated}
    (h : qualificationRoute .first regionalReview authority regionDesignated) :
    regionalReview = true ∧ authority = .stateCouncilHousing := h

example : qualificationRoute .second false .cityHousing true := by unfold qualificationRoute; decide
example : ¬ qualificationRoute .first false .stateCouncilHousing true := by unfold qualificationRoute; decide

/- 原文
第十二条　房地产开发用地应当以出让方式取得。但是，法律和国务院规定可以采用划拨方式的除外。
土地使用权出让或者划拨前，旗县级以上人民政府自然资源主管部门和住房和城乡建设主管部门应当对下列事项提出书面意见，作为土地使用权出让或者划拨的依据之一：
（一）房地产开发项目的性质、规模和开发期限；
（二）规划条件；
（三）基础设施和公共设施的建设要求；
（四）基础设施建成后的产权界定和移交；
（五）项目征收补偿、安置要求。
-/

/- 开发用地的取得方式。原则上以出让取得，法律和国务院规定可以划拨时适用例外 -/
inductive DevelopmentLandAcquisition where
  | grant | allocation
  deriving DecidableEq

def acquisitionModeAllowed (mode : DevelopmentLandAcquisition) (allocationAuthorized : Bool) : Prop :=
  mode = .grant ∨ (mode = .allocation ∧ allocationAuthorized = true)

theorem grantRequiredWithoutAllocationBasis {mode}
    (h : acquisitionModeAllowed mode false) : mode = .grant := by
  rcases h with grant | ⟨_, authorized⟩
  · exact grant
  · contradiction

example : acquisitionModeAllowed .allocation true := by unfold acquisitionModeAllowed; decide
example : ¬ acquisitionModeAllowed .allocation false := by unfold acquisitionModeAllowed; decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区城市房地产开发经营管理条例»
