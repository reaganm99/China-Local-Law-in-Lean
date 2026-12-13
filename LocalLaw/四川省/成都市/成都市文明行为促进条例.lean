import Std

/- 《成都市文明行为促进条例》
成都市人民代表大会常务委员会 · 索引公布日 2022-10-25，施行日 2022-12-01
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ceb0a4639eb
-/

namespace LocalLaw.«四川省».«成都市».«成都市文明行为促进条例»

/- 原文
第六条　发展改革、经信、教育、科技、公安、民政、司法行政、财政、人力资源和社会保障、规划和自然资源、农业农村、公园城市、生态环境、住建、城市管理、交通运输、水务、文广旅、卫生健康、应急管理、体育、市场监管、商务、医保等部门按照本条例规定和各自职责，负责做好文明行为促进相关工作。
-/

/- 相关部门依规依职责开展文明行为促进工作。枚举本条明列的部门。以开放的其他部门类型保留“等部门”，并分别检查条例依据和部门职责。 -/
inductive ListedDepartment where
  | developmentAndReform | economyAndInformation | education | scienceAndTechnology
  | publicSecurity | civilAffairs | judicialAdministration | finance | humanResourcesAndSocialSecurity
  | planningAndNaturalResources | agricultureAndRuralAffairs | parkCity | ecologyAndEnvironment
  | housingAndUrbanRuralDevelopment | urbanManagement | transportation | waterServices
  | cultureRadioTelevisionAndTourism | health | emergencyManagement | sports | marketRegulation
  | commerce | medicalInsurance

inductive PromotionDepartment where
  | listed (department : ListedDepartment)
  | other (coveredByArticle : Bool)

def promotionDuty (department : PromotionDepartment) (underRegulation withinResponsibilities : Bool) : Bool :=
  let covered := match department with
    | .listed _ => true
    | .other applicable => applicable
  covered && underRegulation && withinResponsibilities

theorem listedDepartmentDuty_iff (department : ListedDepartment) (regulation responsibilities : Bool) :
    promotionDuty (.listed department) regulation responsibilities = true ↔
      regulation = true ∧ responsibilities = true := by
  simp [promotionDuty, Bool.and_eq_true]

example : promotionDuty (.listed .education) true true = true := rfl
example : promotionDuty (.listed .finance) true false = false := rfl
example : promotionDuty (.other false) true true = false := rfl

end LocalLaw.«四川省».«成都市».«成都市文明行为促进条例»
