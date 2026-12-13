import Std

/- 《运城市国家湿地公园保护条例》
运城市人民代表大会常务委员会 · 索引公布日 2023-08-04，施行日 2023-09-01
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83ba682172a1
-/

namespace LocalLaw.«山西省».«运城市».«运城市国家湿地公园保护条例»

/- 原文
第七条　市、国家湿地公园所在地的县（市、区）人民政府支持开展国家湿地公园保护科学技术研究开发和应用推广，鼓励校地联合开展研究，加强专业技术人才培养，提高科学技术水平。
-/

/- 国家湿地公园保护科研支持。市政府和公园所在地的县级政府支持保护科技的研发及应用推广 -/
inductive ResearchSupportActor where
  | cityGovernment | countyGovernment (hostsPark : Bool) | other

inductive ResearchSupportActivity where
  | researchAndDevelopment | applicationAndPromotion | other

def researchSupportApplies (actor : ResearchSupportActor)
    (activity : ResearchSupportActivity) (parkProtectionTopic : Bool) : Bool :=
  let competent := match actor with
    | .cityGovernment => true
    | .countyGovernment hostsPark => hostsPark
    | .other => false
  let covered := match activity with
    | .researchAndDevelopment | .applicationAndPromotion => true
    | .other => false
  competent && covered && parkProtectionTopic

theorem countyPromotionRequiresProtectionTopic (parkProtectionTopic : Bool) :
    researchSupportApplies (.countyGovernment true) .applicationAndPromotion
        parkProtectionTopic = parkProtectionTopic := by
  cases parkProtectionTopic <;> rfl

example : researchSupportApplies .cityGovernment .researchAndDevelopment true = true := rfl
example :
    researchSupportApplies (.countyGovernment false) .researchAndDevelopment true = false :=
  rfl

/- 原文
第十二条　市、国家湿地公园所在地的县（市、区）人民政府林业草原主管部门和国家湿地公园管理机构应当加强国家湿地公园及其外围保护地带的植被恢复、病虫害防治和防火工作，保护植被的生长和繁殖环境。
-/

/- 植被恢复的职责范围。市林业草原主管部门、公园所在地县级林业草原主管部门和公园管理机构应加强公园及外围保护地带的植被恢复 -/
inductive RestorationActor where
  | cityForestryAuthority | countyForestryAuthority (hostsPark : Bool) | parkManager | other

inductive RestorationArea where
  | park | surroundingProtectionZone | other

def restorationDutyApplies (actor : RestorationActor) (area : RestorationArea) : Bool :=
  let responsible := match actor with
    | .cityForestryAuthority | .parkManager => true
    | .countyForestryAuthority hostsPark => hostsPark
    | .other => false
  let covered := match area with
    | .park | .surroundingProtectionZone => true
    | .other => false
  responsible && covered

theorem parkManagerRestorationCoverage :
    restorationDutyApplies .parkManager .park = true ∧
      restorationDutyApplies .parkManager .surroundingProtectionZone = true := by decide

example : restorationDutyApplies .cityForestryAuthority .park = true := rfl
example :
    restorationDutyApplies (.countyForestryAuthority false) .surroundingProtectionZone =
      false := rfl

end LocalLaw.«山西省».«运城市».«运城市国家湿地公园保护条例»
