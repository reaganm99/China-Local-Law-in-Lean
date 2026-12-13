import Std

/- 《吉林市城区养犬管理条例》
吉林市人民代表大会常务委员会 · 索引公布日 2023-06-28，施行日 2023-08-01
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bf8ee95d2497
-/

namespace LocalLaw.«吉林省».«吉林市».«吉林市城区养犬管理条例»

/- 原文
第四条　本市城市建成区内允许饲养小型犬，限制饲养中型犬，禁止饲养烈性犬、大型犬。
饲养导盲犬、扶助犬、工作犬除外。
-/

/- 城市建成区养犬分类及例外。城市建成区内一般禁止饲养烈性犬、大型犬，但导盲犬、扶助犬、工作犬除外 -/
def UrbanDogKeepingProhibited (builtUpArea fierce large guide assistance working : Bool) : Prop :=
  builtUpArea = true ∧ (fierce = true ∨ large = true) ∧
    guide = false ∧ assistance = false ∧ working = false

theorem serviceDogExemptFromArticleFourBan
    (builtUpArea fierce large guide assistance working : Bool)
    (exempt : guide = true ∨ assistance = true ∨ working = true) :
    ¬ UrbanDogKeepingProhibited builtUpArea fierce large guide assistance working := by
  intro prohibited
  rcases prohibited with ⟨_, _, notGuide, notAssistance, notWorking⟩
  rcases exempt with guideDog | assistanceDog | workingDog
  · simp [guideDog] at notGuide
  · simp [assistanceDog] at notAssistance
  · simp [workingDog] at notWorking

example : UrbanDogKeepingProhibited true false true false false false := by
  simp [UrbanDogKeepingProhibited]
example : ¬ UrbanDogKeepingProhibited true false true true false false := by
  simp [UrbanDogKeepingProhibited]

end LocalLaw.«吉林省».«吉林市».«吉林市城区养犬管理条例»
