import Std

/- 《宜宾市城镇绿化条例》
宜宾市人民代表大会常务委员会 · 索引公布日 2023-12-06，施行日 2024-03-01
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca557bf22558e
-/

namespace LocalLaw.«四川省».«宜宾市».«宜宾市城镇绿化条例»

/- 原文
第二条　本条例适用于本市行政区域城镇开发边界内的城镇绿化规划、建设、保护和管理活动。
本条例所称的城镇绿化，是指在城镇开发边界内进行的植树、种草、栽花、育苗及养护管理等绿化活动。
古树名木的保护管理，按照相关法律法规的规定执行。
-/

/- 适用范围。本市行政区域的城镇开发边界内的城镇绿化活动适用本条例，古树名木保护管理执行相关规定。 -/
def generalGreeningRules (inCity withinBoundary greening heritageTreeProtection : Bool) : Bool :=
  inCity && withinBoundary && greening && !heritageTreeProtection

theorem heritageTreesUseSeparateRules (city boundary greening : Bool) :
    generalGreeningRules city boundary greening true = false := by
  cases city <;> cases boundary <;> cases greening <;> rfl

example : generalGreeningRules true true true false = true := rfl
example : generalGreeningRules true false true false = false := rfl

/- 原文
第三条　城镇绿化工作坚持科学规划、生态优先、建管并重、节约资源的原则，注重文化、生态、景观协调统一，体现地方风貌特色。
-/

/- 绿化工作原则。城镇绿化应兼顾四项原则、协调文化生态景观并体现地方特色。 -/
def greeningPrinciplesMet
    (scientific ecological maintenance conservation harmony localCharacter : Bool) : Bool :=
  scientific && ecological && maintenance && conservation && harmony && localCharacter

theorem ecologicalPriorityRequired (scientific maintenance conservation harmony localCharacter : Bool) :
    greeningPrinciplesMet scientific false maintenance conservation harmony localCharacter = false := by
  cases scientific <;> rfl

example : greeningPrinciplesMet true true true true true true = true := rfl
example : greeningPrinciplesMet true true true true true false = false := rfl

/- 原文
第十三条　城镇绿地建设责任按照下列规定确定：
（一）公园绿地、广场绿地、防护绿地、区域绿地、公共管理与公用设施用地附属绿地、道路与交通设施用地附属绿地，由其主管部门负责；
（二）单位附属绿地由该单位负责；
（三）旧城改造区、新开发区居住区的城镇绿地，由改造或者开发单位负责。
前款规定以外的城镇绿地建设责任不清或者有争议的，由所在地县级人民政府确定。
-/

/- 建设责任。按绿地类型分配建设责任，未列类型责任不清或争议时由所在地县级政府确定。 -/
inductive GreenConstructionKind
  | publicGreen | institution | redevelopmentHousing | other
  deriving DecidableEq

inductive GreenBuilder
  | competentDepartment | affiliatedInstitution | developer | countyDetermination
  deriving DecidableEq

def greenBuilder (kind : GreenConstructionKind) (unclear disputed : Bool) : Option GreenBuilder :=
  match kind with
  | .publicGreen => some .competentDepartment
  | .institution => some .affiliatedInstitution
  | .redevelopmentHousing => some .developer
  | .other => if unclear || disputed then some .countyDetermination else none

theorem institutionKeepsConstructionDuty (unclear disputed : Bool) :
    greenBuilder .institution unclear disputed = some .affiliatedInstitution := rfl

example : greenBuilder .other false true = some .countyDetermination := rfl
example : greenBuilder .other false false ≠ some .countyDetermination := by decide

/- 原文
第二十四条　城镇绿化管理养护责任按照下列规定确定：
（一）公园绿地、广场绿地、防护绿地、道路附属绿地由城镇绿化建设管理主管部门及相关责任单位负责；
（二）单位附属绿地由该单位负责；
（三）居住区附属绿地，实行自主管理的，由业主共同负责；实行委托管理的，由物业服务企业或者其他管理人负责；
（四）苗圃、草圃、花圃等区域绿地由其经营单位负责；
（五）建设工程范围内保留的城镇绿地，建设期间由建设单位负责；
（六）开发区的城镇绿地由开发单位或者开发区内的土地使用权单位负责；
（七）其他类型城镇绿地由其使用权人或者管理人负责。
前款规定以外的绿化管理养护责任不清或者有争议的，由所在地县级人民政府确定。
-/

/- 管理养护责任。依绿地类型和管理方式确定养护责任，未列情形责任不清或争议时由所在地县政府确定。 -/
inductive GreenMaintenanceKind
  | publicGreen | institution | selfManagedHousing | entrustedHousing | commercialRegional
  | retainedDuringConstruction | developmentZone | otherGreen | unlisted
  deriving DecidableEq

inductive GreenMaintainer
  | greeningDepartmentAndResponsibleUnits | affiliatedInstitution | ownersJointly
  | propertyServiceOrOtherManager | operator | constructionDeveloper
  | zoneDeveloperOrLandUser | useRightHolderOrManager | countyDetermination
  deriving DecidableEq

def greenMaintainer (kind : GreenMaintenanceKind) (unclear disputed : Bool) : Option GreenMaintainer :=
  match kind with
  | .publicGreen => some .greeningDepartmentAndResponsibleUnits
  | .institution => some .affiliatedInstitution
  | .selfManagedHousing => some .ownersJointly
  | .entrustedHousing => some .propertyServiceOrOtherManager
  | .commercialRegional => some .operator
  | .retainedDuringConstruction => some .constructionDeveloper
  | .developmentZone => some .zoneDeveloperOrLandUser
  | .otherGreen => some .useRightHolderOrManager
  | .unlisted => if unclear || disputed then some .countyDetermination else none

theorem selfManagedHousingMaintainedByOwners (unclear disputed : Bool) :
    greenMaintainer .selfManagedHousing unclear disputed = some .ownersJointly := rfl

example : greenMaintainer .entrustedHousing false false = some .propertyServiceOrOtherManager := rfl
example : greenMaintainer .unlisted false false ≠ some .countyDetermination := by decide

end LocalLaw.«四川省».«宜宾市».«宜宾市城镇绿化条例»
