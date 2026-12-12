import Std

/-
《衡阳市养犬管理若干规定》 · 2026-06-25公布，自2026-11-01施行
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f1159b8d31b60&fileId=&type=&title=%E8%A1%A1%E9%98%B3%E5%B8%82%E5%85%BB%E7%8A%AC%E7%AE%A1%E7%90%86%E8%8B%A5%E5%B9%B2%E8%A7%84%E5%AE%9A
-/

namespace LocalLaw.«湖南省».«衡阳市».«衡阳市养犬管理若干规定»

/- 原文 · 节选
第五条　重点管理区实行养犬登记制度。重点管理区内居民养犬，每户限养一只。本规定施行前已经依法办理登记，超过限养数量的犬只，可以继续饲养。
-/

-- 在重点管理区内，仅判断拟继续饲养犬只的数量限制。
-- isExcess 表示该犬只属于超额犬只，priorRegistration 表示施行前依法登记。
def mayKeepUnderLimit (isExcess priorRegistration : Bool) : Prop :=
  isExcess = false ∨ priorRegistration = true

theorem excessDogRequiresPriorRegistration (priorRegistration : Bool) :
    mayKeepUnderLimit true priorRegistration ↔ priorRegistration = true := by
  simp [mayKeepUnderLimit]

example : mayKeepUnderLimit false false := Or.inl rfl
example : mayKeepUnderLimit true true := Or.inr rfl
example : ¬ mayKeepUnderLimit true false := by
  simp [mayKeepUnderLimit]

end LocalLaw.«湖南省».«衡阳市».«衡阳市养犬管理若干规定»
