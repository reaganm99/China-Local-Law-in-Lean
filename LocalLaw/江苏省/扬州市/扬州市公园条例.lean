import Std

/- 《扬州市公园条例》
扬州市人民代表大会常务委员会 · 索引公布日 2026-08-12，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084e53b27285d
-/

namespace LocalLaw.«江苏省».«扬州市».«扬州市公园条例»

/- 原文
第三十五条　综合公园和有条件的社区公园应当配套建设健身步道、健身区、儿童户外活动场所，设置老年人休憩区、母婴室。
-/

/- 综合公园和有条件社区公园的配套设施。综合公园和有条件的社区公园均需配齐健身步道、健身区、儿童户外活动场所、老年人休憩区和母婴室。 -/
def article35Complies (generalPark communityPark hasConditions fitnessTrail fitnessArea
    outdoorChildrenArea seniorRestArea nursingRoom : Bool) : Bool :=
  !(generalPark || (communityPark && hasConditions)) ||
    (fitnessTrail && fitnessArea && outdoorChildrenArea && seniorRestArea && nursingRoom)

theorem article35CommunityParkNursingRoom (nursingRoom : Bool) :
    article35Complies false true true true true true true nursingRoom = nursingRoom := by rfl

example : article35Complies true false false true true true true true = true := by decide
example : article35Complies false true true true true true true false = false := by decide
example : article35Complies false true false false false false false false = true := by decide

/- 原文
第三十九条　公园管护单位可以禁止携带犬类等动物进入公园，残疾人需要携带导盲犬、扶助犬的除外。
禁止携带犬类等动物进入的公园，应当在公园入口处等显著位置设置禁止标志。未禁止的，动物携带者应当遵守公园管理规定，自行管理好动物，备好处置袋并及时清除动物的排泄物。
-/

/- 公园动物禁入及辅助犬例外。公园管护单位可以实施动物禁入，残疾人需要携带导盲犬、扶助犬的除外。 -/
inductive Article39Animal where
  | guideDog
  | assistanceDog
  | other

def article39CanEnter (animalBan disabledPerson needsAnimal : Bool)
    (animal : Article39Animal) : Bool :=
  !animalBan || (disabledPerson && needsAnimal &&
    match animal with
    | .guideDog | .assistanceDog => true
    | .other => false)

theorem article39AssistanceDogException :
    article39CanEnter true true true .guideDog = true ∧
    article39CanEnter true true true .assistanceDog = true := by decide

example : article39CanEnter true true true .assistanceDog = true := by decide
example : article39CanEnter true true true .other = false := by decide
example : article39CanEnter true true false .guideDog = false := by decide

end LocalLaw.«江苏省».«扬州市».«扬州市公园条例»
