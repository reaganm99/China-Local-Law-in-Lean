import Std

/- 《昭通市文明行为促进条例》
昭通市人民代表大会常务委员会 · 索引公布日 2023-03-28，施行日 2023-05-01
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878e0df93a4691
-/

namespace LocalLaw.«云南省».«昭通市».«昭通市文明行为促进条例»

/- 原文
第二十一条　传承红色基因，倡导下列文明行为：
（一）传承革命老区红色文化，讲好"扎西会议"故事；
（二）尊崇铭记英雄烈士，讲好罗炳辉、李国柱等革命先辈故事；
（三）参加红色教育、红色研学，传唱红色歌曲；
（四）爱护红色文物和革命遗址；
（五）向相关部门捐献红色文史资料和革命文物。
-/

/- 传承红色文化的文明行为倡导。将五项倡导作为可查询的行为类别，并保留倡导性质。 -/
inductive CulturalConduct where
  | tellLocalRevolutionaryHistory
  | commemorateHeroesAndMartyrs
  | joinRevolutionaryEducationAndCulture
  | protectRevolutionaryHeritage
  | donateRevolutionaryMaterialsToRelevantDepartments
  | other

def encouragedCulturalConduct : CulturalConduct → Bool
  | .other => false
  | _ => true

theorem protectingRevolutionaryHeritageIsEncouraged :
    encouragedCulturalConduct .protectRevolutionaryHeritage = true := by decide

example : encouragedCulturalConduct .donateRevolutionaryMaterialsToRelevantDepartments = true := by decide
example : encouragedCulturalConduct .other = false := by decide

/- 原文
第二十七条　市、县（市、区）人民政府及其有关部门应当逐步完善下列设施的规划、建设和管理：
（一）公交站牌及其服务设施、交通标志标线、电子监控系统、信号灯、人行横道等交通设施；
（二）市政道路、桥梁、园林绿化、停车泊位、城市照明等市政设施；
（三）垃圾分类投放、垃圾存放清运等公共环卫设施和环卫工人临时休息场所；
（四）行政区划、自然地理、居住小区、街道、楼宇、门牌等地名标识设施；
（五）各类公益广告宣传设施和文明标识、标牌；
（六）图书馆、博物馆（纪念馆）、文化馆、科技馆、体育馆、城市规划馆、青少年活动中心等公共文化体育设施；
（七）志愿服务设施；
（八）农贸市场、农产品交易场所和零星农产品交易点；
（九）农村垃圾和污水处理设施，农村公共服务设施。
-/

/- 主管机关逐步完善九类设施的规划、建设和管理。市、县级人民政府及其有关部门应逐步完善列举设施类别的规划、建设和管理。 -/
inductive PublicAuthority where
  | municipalGovernment
  | countyLevelGovernment
  | relevantMunicipalDepartment
  | relevantCountyLevelDepartment
  | other

inductive FacilityCategory where
  | transport
  | municipalInfrastructure
  | publicSanitationAndWorkerRest
  | geographicNames
  | publicInterestAdvertisingAndCivilitySigns
  | cultureAndSports
  | volunteerService
  | agriculturalMarkets
  | ruralSanitationAndPublicService
  | other

inductive FacilityWork where
  | planning
  | construction
  | management

def gradualFacilityDuty (authority : PublicAuthority) (facility : FacilityCategory) (_work : FacilityWork) : Bool :=
  match authority, facility with
  | .other, _ | _, .other => false
  | _, _ => true

theorem countyDepartmentImprovesCulturalFacilityManagement :
    gradualFacilityDuty .relevantCountyLevelDepartment .cultureAndSports .management = true := by decide

example : gradualFacilityDuty .municipalGovernment .agriculturalMarkets .planning = true := by decide
example : gradualFacilityDuty .other .transport .construction = false := by decide

end LocalLaw.«云南省».«昭通市».«昭通市文明行为促进条例»
