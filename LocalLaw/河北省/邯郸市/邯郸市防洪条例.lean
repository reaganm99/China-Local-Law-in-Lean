import Std

/- 《邯郸市防洪条例》
邯郸市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161281d066f5e3d
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d066f5e3d
-/

namespace LocalLaw.«河北省».«邯郸市».«邯郸市防洪条例»

/- 原文
第十六条　小型防洪工程设施采取承包、租赁、股份制及股份合作制等形式经营的，经营者必须确保工程完整，服从防汛的统一管理和调度，承担相应的防洪责任。
-/

/- 小型防洪工程设施经营者义务。小型设施按条文明列的经营形式经营时，经营者须确保工程完整、服从统一管理和调度，并承担相应防洪责任 -/
inductive FacilityOperatingForm where
  | contract | lease | shareholding | shareholdingCooperative | other

def isListedOperatingForm : FacilityOperatingForm → Prop
  | .other => False
  | _ => True

structure OperatorDuties where
  preservesIntegrity : Prop
  followsUnifiedManagementAndDispatch : Prop
  assumesFloodControlResponsibility : Prop

def meetsArticle16 (smallFacility : Prop) (form : FacilityOperatingForm)
    (duties : OperatorDuties) : Prop :=
  smallFacility → isListedOperatingForm form →
    duties.preservesIntegrity ∧ duties.followsUnifiedManagementAndDispatch ∧
    duties.assumesFloodControlResponsibility

theorem operatorDutiesOfListedOperation {smallFacility : Prop}
    {form : FacilityOperatingForm} {duties : OperatorDuties}
    (complies : meetsArticle16 smallFacility form duties)
    (small : smallFacility) (listed : isListedOperatingForm form) :
    duties.preservesIntegrity ∧ duties.followsUnifiedManagementAndDispatch ∧
    duties.assumesFloodControlResponsibility :=
  complies small listed

example : meetsArticle16 True .lease ⟨True, True, True⟩ :=
  fun _ _ => ⟨trivial, trivial, trivial⟩

example : ¬ meetsArticle16 True .shareholding ⟨True, True, False⟩ :=
  fun complies => (operatorDutiesOfListedOperation complies trivial trivial).2.2

/- 原文
第二十三条　在水库、河道、闸涵等水利工程管理范围内，经批准建设的工程项目，对在施工过程中可能损坏防洪工程、设置或者留置阻水障碍物的建设项目，开工前建设单位应当和水利工程管理单位签订与防洪安全相关的责任协议。
-/

/- 开工前防洪安全责任协议。经批准且位于水利工程管理范围内的工程，在施工可能损坏防洪工程或设置、留置阻水障碍物时，建设单位须于开工前与水利工程管理单位签订协议 -/
structure ConstructionProject where
  approved : Prop
  insideWaterworksManagementArea : Prop
  couldDamageFloodWorks : Prop
  couldPlaceObstruction : Prop
  couldLeaveObstruction : Prop
  agreementWithWaterworksManagerBeforeStart : Prop

def meetsArticle23 (project : ConstructionProject) : Prop :=
  project.approved → project.insideWaterworksManagementArea →
    (project.couldDamageFloodWorks ∨ project.couldPlaceObstruction ∨
      project.couldLeaveObstruction) →
    project.agreementWithWaterworksManagerBeforeStart

theorem agreementRequiredForPossibleRemainingObstruction
    {project : ConstructionProject} (complies : meetsArticle23 project)
    (approved : project.approved) (inside : project.insideWaterworksManagementArea)
    (couldLeave : project.couldLeaveObstruction) :
    project.agreementWithWaterworksManagerBeforeStart :=
  complies approved inside (Or.inr (Or.inr couldLeave))

example : meetsArticle23 ⟨True, True, False, True, False, True⟩ :=
  fun _ _ _ => trivial

example : ¬ meetsArticle23 ⟨True, True, False, False, True, False⟩ :=
  fun complies => agreementRequiredForPossibleRemainingObstruction
    complies trivial trivial trivial

end LocalLaw.«河北省».«邯郸市».«邯郸市防洪条例»


/- 《邯郸市防洪条例》
邯郸市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161281d066f5e3d
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d066f5e3d
-/

namespace LocalLaw.«河北省».«邯郸市».«邯郸市防洪条例».Extra27

/- 原文
第二十七条　防洪抢险救灾需要军队参加的，按照《军队参加抢险救灾条例》的有关规定执行。
-/

/- 法定程序转引。防洪救灾需军队参与时，按军队参加抢险救灾条例有关规定。 -/
def floodReliefReferral27 (floodRescue militaryParticipationIsNeeded statutoryReliefProcedure : Bool) : Bool := floodRescue && militaryParticipationIsNeeded && statutoryReliefProcedure
theorem floodReliefReferral27Positive : floodReliefReferral27 true true true = true := rfl
example : floodReliefReferral27 true true true = true := rfl
example : floodReliefReferral27 true false true = false := rfl

end LocalLaw.«河北省».«邯郸市».«邯郸市防洪条例».Extra27
