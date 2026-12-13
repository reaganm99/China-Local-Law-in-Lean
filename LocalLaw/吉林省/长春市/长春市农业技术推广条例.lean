import Std

/- 《长春市农业技术推广条例》
长春市人民代表大会常务委员会 · 索引公布日 1995-02-10
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814b7a25557
-/

namespace LocalLaw.«吉林省».«长春市».«长春市农业技术推广条例»

/- 原文
第三十四条　当事人对行政处罚不服的，可在接到处罚通知书之日起十五日内向作出处罚决定的上一级机关申请复议；对复议决定不服的，可在接到复议决定书之日起十五日内向人民法院起诉。当事人也可直接向人民法院起诉。逾期不申请复议，不起诉，又不履行处罚决定的，由作出处罚决定的机关，申请人民法院强制执行。
-/

/- 首句行政复议路径。对行政处罚不服可在接到通知书之日起十五日内向作出处罚决定的上一级机关申请复议 -/
def administrativeReviewRoute
    (contestsPenalty toNextHigherAuthority : Bool) (dayNumber : Nat) : Prop :=
  contestsPenalty = true ∧ toNextHigherAuthority = true ∧ 1 ≤ dayNumber ∧ dayNumber ≤ 15

theorem review_on_fifteenth_day (contestsPenalty toNextHigherAuthority : Bool)
    (hContest : contestsPenalty = true) (hAuthority : toNextHigherAuthority = true) :
    administrativeReviewRoute contestsPenalty toNextHigherAuthority 15 :=
  ⟨hContest, hAuthority, by decide, by decide⟩

example : administrativeReviewRoute true true 15 := by
  unfold administrativeReviewRoute
  decide

example : ¬ administrativeReviewRoute true true 16 := by
  unfold administrativeReviewRoute
  decide

end LocalLaw.«吉林省».«长春市».«长春市农业技术推广条例»


/- 《长春市农业技术推广条例》
长春市人民代表大会常务委员会 · 索引公布日 1995-02-10
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814b7a25557
-/

namespace LocalLaw.«吉林省».«长春市».«长春市农业技术推广条例».Extra8

/- 原文
第八条　农业技术推广，实行市、县、乡三级农业技术推广机构与农业科研单位、有关院校、村农业技术服务组织、农民技术人员及群众性科技组织相结合的体系。
-/

/- 农技推广体系。市县乡机构与农业科研、院校、村服务组织、农民技术人员和群众科技组织组成体系。 -/
def agriculturalExtensionNetwork (municipalCountyTownshipServices researchBodies relevantSchools villageServiceOrganizations farmerTechnicians communityScienceOrganizations : Bool) : Bool :=
  municipalCountyTownshipServices && researchBodies && relevantSchools && villageServiceOrganizations && farmerTechnicians && communityScienceOrganizations

theorem agriculturalExtensionNetworkIff (municipalCountyTownshipServices researchBodies relevantSchools villageServiceOrganizations farmerTechnicians communityScienceOrganizations : Bool) :
    agriculturalExtensionNetwork municipalCountyTownshipServices researchBodies relevantSchools villageServiceOrganizations farmerTechnicians communityScienceOrganizations = true ↔ municipalCountyTownshipServices = true ∧ researchBodies = true ∧ relevantSchools = true ∧ villageServiceOrganizations = true ∧ farmerTechnicians = true ∧ communityScienceOrganizations = true := by
  simp [agriculturalExtensionNetwork, Bool.and_eq_true, and_assoc]

example : agriculturalExtensionNetwork true true true true true true = true := by decide
example : agriculturalExtensionNetwork false true true true true true = false := by decide
example : agriculturalExtensionNetwork true false true true true true = false := by decide
example : agriculturalExtensionNetwork true true false true true true = false := by decide
example : agriculturalExtensionNetwork true true true false true true = false := by decide
example : agriculturalExtensionNetwork true true true true false true = false := by decide
example : agriculturalExtensionNetwork true true true true true false = false := by decide

/- 原文
第三十五条　本条例所指农业技术推广机构包括：各级农业技术推广、植物保护和检疫、土壤肥料、种子管理、林业、水利、水产、农业机械、畜牧兽医、家畜繁育、草原饲料、气象、农村经营管理、农村能源环保等机构。
-/

/- 农技推广机构范围。机构范围涵盖条文明列各类机构，其他相符机构使用开放列举类别。 -/
inductive ExtensionInstitution where
  | extension | plantProtectionAndQuarantine | soilAndFertilizer | seedManagement | forestry | water
  | fisheries | agriculturalMachinery | veterinary | livestockBreeding | grassAndFeed | meteorology
  | ruralManagement | ruralEnergyAndEnvironment | similarInstitution | outsideScope
  deriving DecidableEq
def agriculturalExtensionInstitution (institution : ExtensionInstitution) : Bool :=
  institution != .outsideScope
theorem agriculturalExtensionEnumeratedInstitutions :
    agriculturalExtensionInstitution .seedManagement = true ∧
    agriculturalExtensionInstitution .water = true ∧
    agriculturalExtensionInstitution .meteorology = true := by decide
example : agriculturalExtensionInstitution .fisheries = true := by decide
example : agriculturalExtensionInstitution .outsideScope = false := by decide

end LocalLaw.«吉林省».«长春市».«长春市农业技术推广条例».Extra8
