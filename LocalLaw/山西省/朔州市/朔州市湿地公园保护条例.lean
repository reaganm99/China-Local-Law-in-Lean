import Std

/- 《朔州市湿地公园保护条例》
朔州市人民代表大会常务委员会 · 索引公布日 2022-02-08，施行日 2022-05-01
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd8c3049a57b4
-/

namespace LocalLaw.«山西省».«朔州市».«朔州市湿地公园保护条例»

/- 原文
第二十三条　根据自然条件和管理需要，湿地公园应当划定保育区、恢复重建区、合理利用区，并实行分区管理。
保育区除开展保护、监测、科学研究等必需的保护管理活动外，不得进行任何与湿地生态系统保护和管理无关的其他活动。
恢复重建区应当开展培育和恢复湿地的相关活动。
合理利用区应当开展以生态展示、科普教育为主的宣传教育活动，可以开展不损害湿地生态系统功能的生态体验以及管理服务等活动。
-/

/- 分区活动限制和许可。保育区可开展必需的保护管理活动，并禁止无关活动。合理利用区可以开展不损害湿地生态系统功能的生态体验 -/
inductive WetlandParkZone where
  | conservation | restoration | reasonableUse

inductive Article23ActivityTreatment where
  | permitted | prohibited | unspecified

def article23ActivityTreatment (zone : WetlandParkZone)
    (necessaryProtectionManagement relatedToProtectionManagement ecologicalExperience
      harmsEcosystemFunction : Bool) : Article23ActivityTreatment :=
  match zone with
  | .conservation =>
    if necessaryProtectionManagement && relatedToProtectionManagement then .permitted
    else if !relatedToProtectionManagement then .prohibited else .unspecified
  | .restoration => .unspecified
  | .reasonableUse =>
    if ecologicalExperience && !harmsEcosystemFunction then .permitted else .unspecified

theorem unrelatedActivityProhibitedInConservationZone (ecologicalExperience : Bool) :
    article23ActivityTreatment .conservation false false ecologicalExperience false = .prohibited :=
  rfl

example : article23ActivityTreatment .conservation true true false false = .permitted := rfl
example : article23ActivityTreatment .reasonableUse false false true false = .permitted := rfl
example : article23ActivityTreatment .reasonableUse false false true true = .unspecified := rfl

/- 原文
第二十七条　湿地公园划定的植被恢复区和栽培区内，应当采取相应的措施加强对湿地植被和生物生存环境的保护。禁止在植被恢复区和栽培区内从事放牧、擅自种植和破坏湿地植被的活动。
-/

/- 特定植被区域中的活动禁止。植被恢复区和栽培区均禁止放牧、擅自种植及破坏湿地植被 -/
def vegetationActivityProhibited (restorationZone cultivationZone grazing planting
    plantingAuthorized damagesWetlandVegetation : Bool) : Bool :=
  (restorationZone || cultivationZone) &&
    (grazing || (planting && !plantingAuthorized) || damagesWetlandVegetation)

theorem unauthorizedPlantingBannedInCultivationZone :
    vegetationActivityProhibited false true false true false false = true := rfl

example : vegetationActivityProhibited true false true false false false = true := rfl
example : vegetationActivityProhibited true false false true true false = false := rfl
example : vegetationActivityProhibited false false true false false false = false := rfl

end LocalLaw.«山西省».«朔州市».«朔州市湿地公园保护条例»


/- 《朔州市湿地公园保护条例》
朔州市人民代表大会常务委员会 · 索引公布日 2022-02-08，施行日 2022-05-01
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd8c3049a57b4
-/

namespace LocalLaw.«山西省».«朔州市».«朔州市湿地公园保护条例».Extra14

/- 原文
第十四条　湿地公园保护的主要内容：
（一）水体保护。保护湿地公园及其周边区域的水体与水网形态，改善水质；
（二）生物多样性保护。保护国家和地方重点保护动物的繁殖地、停歇地、栖息地，保护植物物种及其生长环境；
（三）土地资源保护。保护现有土地资源，提高土地资源的利用率；
（四）各级文物保护单位、民俗民间文化、民族文化村以及古文化遗存保护。保护文物古迹、古树名木和反映地域特色的湿地水文化、农耕文化、鸟文化等；
（五）其他需要保护的内容。
-/

/- 湿地公园主要保护内容。保护水体、生物多样性、土地资源、所列文化遗产和其他需要保护的内容 -/
inductive WetlandProtectionSubject where
  | waterways | biodiversity | landResources | culturalHeritage
  | other (needsProtection : Bool)
def coveredForWetlandProtection : WetlandProtectionSubject → Bool
  | .other needsProtection => needsProtection
  | _ => true
theorem wetlandProtectionSubjects (needed : Bool) :
    coveredForWetlandProtection .waterways = true ∧
    coveredForWetlandProtection .biodiversity = true ∧
    coveredForWetlandProtection .landResources = true ∧
    coveredForWetlandProtection .culturalHeritage = true ∧
    (coveredForWetlandProtection (.other needed) = true ↔ needed = true) := by
  cases needed <;> decide
example : coveredForWetlandProtection .culturalHeritage = true := by decide
example : coveredForWetlandProtection (.other false) = false := by decide

/- 原文
第二十一条　湿地公园应当通过资源利用的方式可以发展独具特色的湿地生态旅游，带动相关产业的发展，形成产业结构合理、附加值高的湿地资源可持续利用产业链。
-/

/- 湿地资源利用与产业发展目标。通过资源利用可发展特色湿地生态旅游并促进相关产业，目标为可持续利用、结构合理和较高附加值 -/
inductive WetlandDevelopmentGoal where
  | developDistinctEcotourism | supportRelatedIndustries
  | sustainableResourceUse | balancedIndustryStructure | highAddedValue
  deriving DecidableEq
def wetlandTourismGoals (throughResourceUse : Bool) : List WetlandDevelopmentGoal :=
  if throughResourceUse then
    [.developDistinctEcotourism, .supportRelatedIndustries, .sustainableResourceUse,
      .balancedIndustryStructure, .highAddedValue]
  else []
theorem wetlandTourismDevelopment :
    WetlandDevelopmentGoal.developDistinctEcotourism ∈ wetlandTourismGoals true ∧
    WetlandDevelopmentGoal.supportRelatedIndustries ∈ wetlandTourismGoals true ∧
    WetlandDevelopmentGoal.sustainableResourceUse ∈ wetlandTourismGoals true ∧
    WetlandDevelopmentGoal.balancedIndustryStructure ∈ wetlandTourismGoals true ∧
    WetlandDevelopmentGoal.highAddedValue ∈ wetlandTourismGoals true := by decide
example : WetlandDevelopmentGoal.highAddedValue ∈ wetlandTourismGoals true := by decide
example : WetlandDevelopmentGoal.highAddedValue ∉ wetlandTourismGoals false := by decide

end LocalLaw.«山西省».«朔州市».«朔州市湿地公园保护条例».Extra14
