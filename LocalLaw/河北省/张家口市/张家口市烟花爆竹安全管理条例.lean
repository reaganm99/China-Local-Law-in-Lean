import Std

/- 《张家口市烟花爆竹安全管理条例》
张家口市人民代表大会常务委员会 · 索引公布日 2020-07-31，施行日 2020-07-31
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b6ca0a40ba3
-/

namespace LocalLaw.«河北省».«张家口市».«张家口市烟花爆竹安全管理条例»

/- 原文
第五条　各级人民政府、街道办事处和居民委员会、村民委员会，以及机关、团体、企事业单位和其他组织，应当利用广播、电视、报刊、互联网等媒体开展烟花爆竹安全管理和移风易俗的公益宣传。
-/

/- 公益宣传。条列机关及组织应通过媒体开展涵盖安全管理和移风易俗的公益宣传。 -/
def PublicityDutySatisfied (coveredActor usesMedia safetyTopic customsTopic : Bool) : Prop :=
  coveredActor = true → usesMedia = true ∧ safetyTopic = true ∧ customsTopic = true

theorem publicityIncludesBothTopics {coveredActor usesMedia safetyTopic customsTopic : Bool}
    (covered : coveredActor = true)
    (satisfied : PublicityDutySatisfied coveredActor usesMedia safetyTopic customsTopic) :
    safetyTopic = true ∧ customsTopic = true :=
  (satisfied covered).2

example : PublicityDutySatisfied true true true true := by
  unfold PublicityDutySatisfied
  decide

example : ¬ PublicityDutySatisfied true true true false := by
  unfold PublicityDutySatisfied
  decide

/- 原文
第三十一条　察北管理区、塞北管理区依照本条例执行。
-/

/- 管理区适用范围。察北管理区和塞北管理区依照本条例执行。 -/
inductive ManagementDistrict where
  | chabei | saibei | other
  deriving DecidableEq

def CoveredByArticle31 (district : ManagementDistrict) : Prop :=
  district = .chabei ∨ district = .saibei

theorem eitherListedDistrictApplies {district : ManagementDistrict}
    (listed : district = .chabei ∨ district = .saibei) :
    CoveredByArticle31 district :=
  listed

example : CoveredByArticle31 .saibei := by
  unfold CoveredByArticle31
  decide

example : ¬ CoveredByArticle31 .other := by
  unfold CoveredByArticle31
  decide

end LocalLaw.«河北省».«张家口市».«张家口市烟花爆竹安全管理条例»
