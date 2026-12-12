import Std

/- 《苏州市市民体育健身条例》
苏州市人民代表大会常务委员会 · 索引公布日 2016-05-31，施行日 2002-03-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128873fb93eb0
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州市市民体育健身条例»

/- 原文
第十条　街道、镇和村公共体育健身设施的建设、维护和更新经费，除了由各级人民政府财政支出外，可以从体育彩票公益金中安排一定经费予以保证。
新建或者改建、扩建住宅区，按照规划建设公共体育健身设施的经费由建设单位负责，其维护和管理由物业管理企业负责。
鼓励企业、事业单位、其他组织和个人向公共体育健身事业捐赠资金或者设施。受赠单位或者使用人应当负责设施的维护和管理。
-/

/- 住宅区公共体育健身设施。按照规划建设公共体育健身设施的新建、改建或扩建住宅区，建设单位负担经费，物业管理企业负责维护和管理。 -/
inductive HousingProject where
  | newBuild | renovation | expansion | existing
  deriving DecidableEq

inductive FacilityResponsibleParty where
  | developer | propertyManager
  deriving DecidableEq

def residentialFacilityResponsibilities (project : HousingProject) (planned : Bool) :
    Option (FacilityResponsibleParty × FacilityResponsibleParty) :=
  if planned && decide (project ≠ .existing) then
    some (.developer, .propertyManager)
  else none

theorem expanded_planned_facility_responsibility :
    residentialFacilityResponsibilities .expansion true = some (.developer, .propertyManager) := rfl

example : residentialFacilityResponsibilities .newBuild true = some (.developer, .propertyManager) := rfl
example : residentialFacilityResponsibilities .renovation false = none := rfl
example : residentialFacilityResponsibilities .existing true = none := rfl

/- 原文
第十七条　提倡单位的体育场馆向市民开放。
在不影响教学的情况下，学校的体育场馆应当向市民开放。
-/

/- 学校体育场馆向市民开放。体育场馆属于学校且向市民开放不影响教学时，适用本条的开放义务。 -/
def mandatoryVenueOpening (schoolVenue affectsTeaching : Bool) : Bool :=
  schoolVenue && !affectsTeaching

theorem mandatory_opening_preserves_teaching (schoolVenue affectsTeaching : Bool)
    (required : mandatoryVenueOpening schoolVenue affectsTeaching = true) :
    affectsTeaching = false := by
  cases affectsTeaching <;> simp_all [mandatoryVenueOpening]

example : mandatoryVenueOpening true false = true := rfl
example : mandatoryVenueOpening true true = false := rfl
example : mandatoryVenueOpening false false = false := rfl

end LocalLaw.«江苏省».«苏州市».«苏州市市民体育健身条例»
