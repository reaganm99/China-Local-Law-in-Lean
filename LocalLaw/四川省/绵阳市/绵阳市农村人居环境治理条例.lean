import Std

/- 《绵阳市农村人居环境治理条例》
绵阳市人民代表大会常务委员会 · 索引公布日 2026-08-04，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04268aaea535b
-/

namespace LocalLaw.«四川省».«绵阳市».«绵阳市农村人居环境治理条例»

/- 原文
第三条　农村人居环境治理应当坚持因地制宜，突出分类施策；坚持规划先行，突出统筹推进；坚持立足农村，突出乡土特色；坚持问需于民，突出农民主体；坚持持续推进，突出健全机制。
-/

/- 治理原则。农村人居环境治理同时坚持分类施策、规划统筹、乡土特色、农民主体和长效机制 -/
def ruralGovernancePrinciples (localMeasures planning ruralCharacter farmerRole
    ongoingMechanism : Bool) : Bool :=
  localMeasures && planning && ruralCharacter && farmerRole && ongoingMechanism

theorem ruralGovernanceNeedsFarmerParticipation :
    ruralGovernancePrinciples true true true false true = false := by decide

example : ruralGovernancePrinciples true true true true true = true := by decide
example : ruralGovernancePrinciples false true true true true = false := by decide

/- 原文
第三十一条　本条例所称农业废弃物，是指在畜禽养殖、农作物种植中所产生的废弃物总称，包括农资包装废弃物、病死畜禽、畜禽粪污、农作物秸秆等。
本条例所称农资包装废弃物，是指农药包装废弃物、肥料包装废弃物、废旧农用薄膜废弃物等。
-/

/- 农资包装废弃物。列明的废弃物涵盖农药包装、肥料包装和废旧农用薄膜 -/
inductive RuralWasteItem where
  | pesticidePackaging | fertilizerPackaging | usedFarmFilm | cropStraw

def explicitlyListedFarmPackaging : RuralWasteItem → Bool
  | .pesticidePackaging | .fertilizerPackaging | .usedFarmFilm => true
  | .cropStraw => false

theorem usedFarmFilmListed : explicitlyListedFarmPackaging .usedFarmFilm = true := by decide

example : explicitlyListedFarmPackaging .fertilizerPackaging = true := by decide
example : explicitlyListedFarmPackaging .cropStraw = false := by decide

/- 原文
第四十条　乡（镇）人民政府、街道办事处应当对存在安全隐患和残破、倒塌的房屋依法进行排查，督促、引导所有权人及时进行整治，消除房屋安全隐患，保持环境美观。
-/

/- 房屋排查整治。乡镇政府、街道办排查有安全隐患或者残破、倒塌的房屋，并督促引导所有权人整治 -/
def needsRuralHousingReview (hasHazard damaged collapsed : Bool) : Bool :=
  hasHazard || damaged || collapsed

theorem collapseTriggersHousingReview (a b : Bool) :
    needsRuralHousingReview a b true = true := by
  cases a <;> cases b <;> decide

example : needsRuralHousingReview true false false = true := by decide
example : needsRuralHousingReview false false false = false := by decide

end LocalLaw.«四川省».«绵阳市».«绵阳市农村人居环境治理条例»
