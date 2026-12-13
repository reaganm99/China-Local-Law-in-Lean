import Std

/- 《吉林市爱国卫生工作条例》
吉林市人民代表大会常务委员会 · 索引公布日 2024-08-15，施行日 2024-08-15
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191742807a961f1
-/

namespace LocalLaw.«吉林省».«吉林市».«吉林市爱国卫生工作条例»

/- 原文
第二十四条　居民饲养宠物应当遵守法律、法规、规章相关规定进行检疫、免疫。宠物在道路和其他公共场所排泄的粪便，饲养人应当立即清除，不得影响环境卫生。
携带犬、猫等动物外出的，应当由成年人用束犬链（绳）等牵领或者装入笼内，主动避让行人。
-/

/- 宠物排泄物清除。宠物在道路或其他公共场所排泄粪便时，饲养人应立即清除。 -/
def keeperImmediateCleanupRequired (onRoad inOtherPublicPlace petDefecated : Bool) : Bool :=
  (onRoad || inOtherPublicPlace) && petDefecated

theorem keeperCleanupAtEitherPublicLocation (onRoad inOtherPublicPlace : Bool)
    (location : onRoad = true ∨ inOtherPublicPlace = true) :
    keeperImmediateCleanupRequired onRoad inOtherPublicPlace true = true := by
  rcases location with road | other
  · simp [keeperImmediateCleanupRequired, road]
  · simp [keeperImmediateCleanupRequired, other]

example : keeperImmediateCleanupRequired false true true = true := rfl
example : keeperImmediateCleanupRequired false false true = false := rfl

end LocalLaw.«吉林省».«吉林市».«吉林市爱国卫生工作条例»
