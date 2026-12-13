import Std

/- 《鞍山市节约用水条例》
鞍山市人民代表大会常务委员会 · 索引公布日 2006-10-16
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280752464923
-/

namespace LocalLaw.«辽宁省».«鞍山市».«鞍山市节约用水条例»

/- 原文
第二十六条　加强和推广使用中水回用和雨水收集设施的规划和配套建设，鼓励和提倡有条件的居民小区和其他建设项目配套建设中水回用设施。
-/

/- 节水设施规划及配套建设。中水回用、雨水收集设施均纳入加强和推广的规划与配套建设范围；有条件的居民小区及其他建设项目受到配套建设中水回用设施的鼓励 -/
inductive WaterFacility where
  | reclaimedWaterReuse | rainwaterCollection | other

inductive ConstructionSite where
  | residentialCommunity | otherConstructionProject | other

def planningAndSupportingConstructionPromoted : WaterFacility → Bool
  | .reclaimedWaterReuse | .rainwaterCollection => true
  | .other => false

def supportingConstructionEncouraged
    (site : ConstructionSite) (facility : WaterFacility)
    (hasSuitableConditions : Bool) : Bool :=
  match site, facility with
  | .residentialCommunity, .reclaimedWaterReuse
  | .otherConstructionProject, .reclaimedWaterReuse => hasSuitableConditions
  | _, _ => false

theorem eligibleOtherProjectAndRainwaterPlanning :
    supportingConstructionEncouraged .otherConstructionProject .reclaimedWaterReuse true =
      true ∧ planningAndSupportingConstructionPromoted .rainwaterCollection = true :=
  ⟨rfl, rfl⟩

example : supportingConstructionEncouraged .residentialCommunity .reclaimedWaterReuse true =
    true := rfl
example : supportingConstructionEncouraged .residentialCommunity .reclaimedWaterReuse false =
    false := rfl
example : supportingConstructionEncouraged .residentialCommunity .rainwaterCollection true =
    false := rfl

end LocalLaw.«辽宁省».«鞍山市».«鞍山市节约用水条例»
