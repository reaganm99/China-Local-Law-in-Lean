import Std

/- 《广元市城市园林绿化条例》
广元市人民代表大会常务委员会 · 索引公布日 2024-10-08，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b320e5de1974
-/

namespace LocalLaw.«四川省».«广元市».«广元市城市园林绿化条例»

/- 原文
第三条　本条例所称城市园林绿地包括公园绿地、防护绿地、广场用地、附属绿地和区域绿地，其含义分别为：
（一）公园绿地，是指城市中向公众开放的，以游憩为主要功能，有一定的游憩设施和服务设施，同时兼有健全生态、美化景观、科普教育、应急避险等综合作用的绿化用地；
（二）防护绿地，是指具有生态、卫生、隔离、安全防护功能的绿化用地，包括城市卫生隔离带、道路防护绿地、城市高压走廊绿带、防风林、城市组团隔离带等；
（三）广场用地，是指以游憩、纪念、集会和避险等功能为主的城市公共活动场地中的规划绿地；
（四）附属绿地，是指附属于各类城市建设用地的绿化用地，广场用地除外，包括道路附属绿地、单位附属绿地、居住区附属绿地等；
（五）区域绿地，是指城镇开发边界内、城市建设用地之外，对于保障城乡生态和景观格局完整、居民休闲游憩、设施安全与防护隔离等具有重要作用的各类绿地，包括风景游憩绿地、生态保育绿地、区域设施防护绿地、生产绿地等。
-/

/- 城市园林绿地分类中的附属绿地。附属绿地须附属于城市建设用地，并排除广场用地 -/
def attachedGreenSpace (greenUse attachedToUrbanConstruction squareLand : Bool) : Bool :=
  greenUse && attachedToUrbanConstruction && !squareLand

theorem squareLandExcludedFromAttachedGreens (greenUse attached : Bool) :
    attachedGreenSpace greenUse attached true = false := by
  cases greenUse <;> cases attached <;> rfl

example : attachedGreenSpace true true false = true := rfl
example : attachedGreenSpace true false false = false := rfl

/- 原文
第二十三条　实行城市园林绿地养护管理责任人制度，城市园林绿地养护管理责任人按照下列规定确定：
（一）公园绿地、防护绿地、道路附属绿地和广场用地，由管理单位负责；
（二）单位附属绿地，由该单位负责；
（三）居住区附属绿地，实行自主管理的，由业主共同负责；实行委托管理的，由受托人负责；
（四）区域绿地中的风景游憩绿地、生态保育绿地、区域设施防护绿地由管理单位或者主管部门负责，生产绿地由其经营单位负责。
城市园林绿地养护管理责任人应当按照相关标准和技术规范养护管理城市园林绿地，做好植物检疫和有害生物防治，及时补种、更换、修复受损的绿化植物及附属设施。
-/

/- 养护管理责任人。根据绿地类别及居住区管理方式确定责任人；部分区域绿地由管理单位或主管部门负责 -/
inductive GreenSpaceForMaintenance where
  | park | protective | roadAttached | square | institutionAttached
  | residentialSelfManaged | residentialEntrusted
  | scenicRecreation | ecologicalConservation | regionalFacilityProtection | production

inductive MaintenanceResponsibility where
  | managementUnit | attachedInstitution | ownersJointly | entrustedManager
  | managementUnitOrCompetentDepartment | operatingUnit
  deriving DecidableEq

def greenMaintenanceResponsibility : GreenSpaceForMaintenance → MaintenanceResponsibility
  | .park | .protective | .roadAttached | .square => .managementUnit
  | .institutionAttached => .attachedInstitution
  | .residentialSelfManaged => .ownersJointly
  | .residentialEntrusted => .entrustedManager
  | .scenicRecreation | .ecologicalConservation | .regionalFacilityProtection =>
      .managementUnitOrCompetentDepartment
  | .production => .operatingUnit

theorem residentialManagementDeterminesResponsibleParty :
    greenMaintenanceResponsibility .residentialSelfManaged = .ownersJointly ∧
    greenMaintenanceResponsibility .residentialEntrusted = .entrustedManager := ⟨rfl, rfl⟩

example : greenMaintenanceResponsibility .production = .operatingUnit := rfl
example : greenMaintenanceResponsibility .park ≠ .ownersJointly := by decide

end LocalLaw.«四川省».«广元市».«广元市城市园林绿化条例»
