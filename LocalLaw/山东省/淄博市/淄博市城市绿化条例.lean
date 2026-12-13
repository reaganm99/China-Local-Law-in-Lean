import Std

/- 《淄博市城市绿化条例》
淄博市人民代表大会常务委员会 · 索引公布日 2005-08-08
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f31d3f3304
-/

namespace LocalLaw.«山东省».«淄博市».«淄博市城市绿化条例»

/- 原文
第十八条　城市公园、绿化广场应当以植物造景为主，其绿化面积不得低于总面积的70％。
-/

/- 城市公园和绿化广场。以植物造景为主，且绿化面积达到总面积百分之七十。 -/
def parkLandscapingCompliant (plantLed : Bool) (greenArea totalArea : Nat) : Bool :=
  plantLed && decide (70 * totalArea ≤ 100 * greenArea)

theorem exactlySeventyPercentMeetsThreshold (greenArea totalArea : Nat)
    (exactRatio : 100 * greenArea = 70 * totalArea) :
    parkLandscapingCompliant true greenArea totalArea = true := by
  simp [parkLandscapingCompliant, exactRatio]

example : parkLandscapingCompliant true 70 100 = true := rfl
example : parkLandscapingCompliant true 69 100 = false := rfl
example : parkLandscapingCompliant false 80 100 = false := rfl

/- 原文
第二十三条　城市绿化管理责任分工：
（一）政府投资建设的公共绿地、防护绿地、风景林地、道路绿地和行道树，由城市园林绿化管理机构负责；
（二）单位和个人投资建设的绿地，由投资者负责；
（三）居住区、居住小区绿地，由其管理单位或者产权单位负责。
-/

/- 城市绿化管理责任分工。政府投资建设的五类绿化由城市园林绿化管理机构负责，单位或个人投资的绿地由投资者负责，居住区和居住小区绿地由管理单位或者产权单位负责。 -/
inductive GreenSpaceCategory where
  | governmentPublic | governmentProtective | governmentScenic
  | governmentRoadside | governmentStreetTree | privatelyFunded | residential

inductive GreenSpaceManager where
  | cityGreeningAuthority | investor | managingEntity | propertyOwner
  deriving DecidableEq

def responsibleForGreening (category : GreenSpaceCategory)
    (manager : GreenSpaceManager) : Bool :=
  match category with
  | .governmentPublic | .governmentProtective | .governmentScenic
  | .governmentRoadside | .governmentStreetTree => decide (manager = .cityGreeningAuthority)
  | .privatelyFunded => decide (manager = .investor)
  | .residential => decide (manager = .managingEntity ∨ manager = .propertyOwner)

theorem residentialResponsibilityIncludesBothRoles :
    responsibleForGreening .residential .managingEntity = true ∧
    responsibleForGreening .residential .propertyOwner = true := by decide

example : responsibleForGreening .governmentStreetTree .cityGreeningAuthority = true := rfl
example : responsibleForGreening .privatelyFunded .cityGreeningAuthority = false := rfl

end LocalLaw.«山东省».«淄博市».«淄博市城市绿化条例»
