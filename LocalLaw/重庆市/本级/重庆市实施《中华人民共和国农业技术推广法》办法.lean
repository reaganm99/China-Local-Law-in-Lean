import Std

/- 《重庆市实施《中华人民共和国农业技术推广法》办法》
重庆市人民代表大会常务委员会 · 索引公布日 2016-09-29，施行日 2016-09-29
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdae5fb2bab
-/

namespace LocalLaw.«重庆市».«重庆市实施《中华人民共和国农业技术推广法》办法»

/- 原文
第十五条　国家农业技术推广机构中专业技术人员的比重应不低于百分之八十。其专业技术人员，应当具有中等以上有关专业学历，或者经县级以上农业技术推广行政部门培训考核，达到相应的专业技术水平。
乡、镇农业技术推广机构招聘人员，应选聘具有农民助理技师以上职称的人员。
村农业技术推广人员，应具有农民技术员以上的职称。
-/

/- 国家农业技术推广机构的人员结构和专业资格。专业技术人员比例至少百分之八十，个人须有中等以上有关专业学历，或经县级以上主管部门培训考核达到相应技术水平。 -/
def StaffQualifications (relevantDiploma countyTraining passedAssessment : Bool) : Prop :=
  relevantDiploma = true ∨ (countyTraining = true ∧ passedAssessment = true)

def StaffingRequirements (technical total : Nat) (allTechnicalStaffQualified : Bool) : Prop :=
  0 < total ∧ technical ≤ total ∧ 4 * total ≤ 5 * technical ∧
    allTechnicalStaffQualified = true

theorem staffing_meets_eighty_percent {technical total : Nat} {qualified : Bool}
    (h : StaffingRequirements technical total qualified) :
    4 * total ≤ 5 * technical := h.2.2.1

example : StaffingRequirements 8 10 true := by
  unfold StaffingRequirements
  decide

example : ¬ StaffingRequirements 7 10 true := by
  unfold StaffingRequirements
  decide

/- 原文
第十七条　国家农业技术推广机构应当建立试验、示范基地，具备必备的仪器设备、服务设施和培训场所等。企业、事业单位和社会团体、个人从事农业技术推广工作的，必须具备相应的设施、设备和资金。
-/

/- 企业、事业单位、社会团体及个人从事农业技术推广。须同时具备相应设施、设备和资金。 -/
def HasPromotionResources (facilities equipment funding : Bool) : Prop :=
  facilities = true ∧ equipment = true ∧ funding = true

theorem resources_include_equipment_and_funding {facilities equipment funding : Bool}
    (h : HasPromotionResources facilities equipment funding) :
    equipment = true ∧ funding = true := h.2

example : HasPromotionResources true true true := by
  unfold HasPromotionResources
  decide

example : ¬ HasPromotionResources true true false := by
  unfold HasPromotionResources
  decide

/- 原文
第二十条　市、区县（自治县）农业技术推广行政部门组织设立农业新技术审定委员会，负责本行政区域内的农业新技术和引进技术的审定。农业新技术审定的具体办法，由市农业技术推广行政部门制定。
审定通过的农业新技术，由市、区县（自治县）农业技术推广行政部门公布。未经审定通过和公布的农业技术，不得推广。
-/

/- 农业新技术推广的审定与公布。农业新技术须经审定通过并由有权主管部门公布才满足本条推广门槛。 -/
def MeetsPublicationRequirement (approved publishedByAuthority : Bool) : Prop :=
  approved = true ∧ publishedByAuthority = true

theorem unpublished_technology_fails_requirement {approved : Bool} :
    ¬ MeetsPublicationRequirement approved false :=
  fun h => Bool.noConfusion h.2

example : MeetsPublicationRequirement true true := by
  unfold MeetsPublicationRequirement
  decide

example : ¬ MeetsPublicationRequirement false true := by
  unfold MeetsPublicationRequirement
  decide

/- 原文
第二十一条　国家农业技术推广机构向农业劳动者推广农业技术，除本条第二款规定外，实行无偿服务。
农业技术推广机构、农业科研单位、有关院校以及科技人员，以技术转让、技术服务、技术承包、技术入股等形式提供农业技术的，可以实行有偿服务，其合法收入受法律保护。实行有偿服务的农业技术推广，当事人各方应当订立合同，约定各自的权利和义务。
-/

/- 国家农业技术推广机构向农业劳动者提供有偿技术推广。有偿服务须属于第二款列举等形式并订立合同约定各方权利义务。 -/
def MeetsPaidPromotionConditions (coveredService contractAllocatesRightsAndDuties : Bool) : Prop :=
  coveredService = true ∧ contractAllocatesRightsAndDuties = true

theorem paid_promotion_requires_contract {covered : Bool} :
    ¬ MeetsPaidPromotionConditions covered false :=
  fun h => Bool.noConfusion h.2

example : MeetsPaidPromotionConditions true true := by
  unfold MeetsPaidPromotionConditions
  decide

example : ¬ MeetsPaidPromotionConditions true false := by
  unfold MeetsPaidPromotionConditions
  decide

/- 原文
第三十四条　违反本办法第二十条规定，推广未经审定通过的农业新技术和引进技术的，由市、区县（自治县）农业技术推广行政部门责令立即停止，没收违法所得，可以并处违法所得二至五倍的罚款，造成损失的，依法承担赔偿责任。
-/

/- 推广未经审定通过的农业新技术和引进技术。责令立即停止并没收违法所得，可并处违法所得二至五倍罚款，造成损失的依法赔偿。 -/
def FineWithinRange (unlawfulProceeds fine : Nat) : Prop :=
  2 * unlawfulProceeds ≤ fine ∧ fine ≤ 5 * unlawfulProceeds

theorem optional_fine_has_minimum {proceeds fine : Nat}
    (h : FineWithinRange proceeds fine) : 2 * proceeds ≤ fine := h.1

example : FineWithinRange 100 500 := by
  unfold FineWithinRange
  decide

example : ¬ FineWithinRange 100 501 := by
  unfold FineWithinRange
  decide

end LocalLaw.«重庆市».«重庆市实施《中华人民共和国农业技术推广法》办法»


/- 《重庆市实施《中华人民共和国农业技术推广法》办法》
重庆市人民代表大会常务委员会 · 索引公布日 2016-09-29，施行日 2016-09-29
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdae5fb2bab
-/

namespace LocalLaw.«重庆市».«本级».«重庆市实施《中华人民共和国农业技术推广法》办法».Extra9

/- 原文
第九条　农业技术推广实行以国家农业技术推广机构为主，农业科研单位、有关院校及群众性科技组织、农民技术员相结合的推广体系。
-/

/- 农业技术推广体制。国家推广机构为主，并结合科研院校、群众科技组织和农民技术员。 -/
def agriculturalExtensionGovernance (nationalExtensionAgenciesLead researchAndEducationalBodiesParticipate communityScienceOrganizationsParticipate farmerTechniciansParticipate : Bool) : Bool :=
  nationalExtensionAgenciesLead && researchAndEducationalBodiesParticipate && communityScienceOrganizationsParticipate && farmerTechniciansParticipate

theorem agriculturalExtensionGovernanceIff (nationalExtensionAgenciesLead researchAndEducationalBodiesParticipate communityScienceOrganizationsParticipate farmerTechniciansParticipate : Bool) :
    agriculturalExtensionGovernance nationalExtensionAgenciesLead researchAndEducationalBodiesParticipate communityScienceOrganizationsParticipate farmerTechniciansParticipate = true ↔ nationalExtensionAgenciesLead = true ∧ researchAndEducationalBodiesParticipate = true ∧ communityScienceOrganizationsParticipate = true ∧ farmerTechniciansParticipate = true := by
  simp [agriculturalExtensionGovernance, Bool.and_eq_true, and_assoc]

example : agriculturalExtensionGovernance true true true true = true := by decide
example : agriculturalExtensionGovernance false true true true = false := by decide
example : agriculturalExtensionGovernance true false true true = false := by decide
example : agriculturalExtensionGovernance true true false true = false := by decide
example : agriculturalExtensionGovernance true true true false = false := by decide

/- 原文
第三十一条　乡、镇农业技术推广机构的试验基地、推广服务设施、生产资料及其他资产，由国家投资购置的属国家所有；由乡、镇农业技术推广机构购置的，属乡、镇农业技术推广机构所有。
-/

/- 乡镇推广资产权属。国家投资购置归国家，机构自行购置归乡镇机构。科目1表示国家、2表示乡镇单位。 -/
inductive ExtensionAssetPurchase where
  | stateFunded | townshipAgencyPurchased
  deriving DecidableEq
def extensionAssetOwner : ExtensionAssetPurchase → Nat
  | .stateFunded => 1
  | .townshipAgencyPurchased => 2
theorem extensionAssetOwnerClassification : extensionAssetOwner .stateFunded = 1 := by rfl
example : extensionAssetOwner .stateFunded = 1 := by decide
example : extensionAssetOwner .townshipAgencyPurchased ≠ 1 := by decide

end LocalLaw.«重庆市».«本级».«重庆市实施《中华人民共和国农业技术推广法》办法».Extra9
