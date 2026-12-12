import Std

/- 《上海市发展方式绿色转型促进条例》
上海市人民代表大会常务委员会 · 索引公布日 2023-12-28，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d732a18a61211
-/

namespace LocalLaw.«上海市».«上海市发展方式绿色转型促进条例»

/- 原文
第四十三条　国家和本市明令禁止或者限制的一次性用品，任何单位和个人不得违反规定进行生产、销售。
单位和个人应当按照国家和本市有关要求，停止或者减少使用一次性用品，优先使用可循环、易回收、可再生利用的替代产品。
-/

/- 第一款关于一次性用品生产、销售的限制。生产或销售国家或者本市明令禁止或限制的一次性用品时，不得违反相关规定。 -/
def restrictedDisposablesViolation
    (nationallyRestricted locallyRestricted production sale againstRules : Bool) : Bool :=
  (nationallyRestricted || locallyRestricted) && (production || sale) && againstRules

theorem restricted_disposables_sale_is_prohibited
    (nationallyRestricted production : Bool) :
    restrictedDisposablesViolation nationallyRestricted true production true true = true := by
  cases nationallyRestricted <;> cases production <;> rfl

example : restrictedDisposablesViolation true false true false true = true := rfl
example : restrictedDisposablesViolation false true false true false = false := rfl

end LocalLaw.«上海市».«上海市发展方式绿色转型促进条例»
