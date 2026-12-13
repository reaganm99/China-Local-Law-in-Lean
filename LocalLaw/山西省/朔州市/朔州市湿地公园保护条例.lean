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
