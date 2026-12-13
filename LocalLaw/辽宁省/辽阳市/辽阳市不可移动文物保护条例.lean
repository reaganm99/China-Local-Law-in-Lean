import Std

/- 《辽阳市不可移动文物保护条例》
辽阳市人民代表大会常务委员会 · 索引公布日 2019-05-15，施行日 2019-05-15
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dd92fcdd67e8d
-/

namespace LocalLaw.«辽宁省».«辽阳市».«辽阳市不可移动文物保护条例»

/- 原文
第二十八条　不可移动文物的利用应当确保文物安全，与人民群众的生产生活相协调，防止不当利用、过度开发。
-/

/- 不可移动文物利用要求。利用不可移动文物应兼顾文物安全和生产生活协调，并防止不当利用和过度开发。 -/
def acceptableRelicUse (safe compatible improper overdeveloped : Bool) : Bool :=
  safe && compatible && !improper && !overdeveloped

theorem properUseRequiresBothSafeguards (improper overdeveloped : Bool) :
    acceptableRelicUse true true improper overdeveloped = true ↔
      improper = false ∧ overdeveloped = false := by
  simp [acceptableRelicUse]

example : acceptableRelicUse true true false false = true := by decide
example : acceptableRelicUse true true false true = false := by decide

end LocalLaw.«辽宁省».«辽阳市».«辽阳市不可移动文物保护条例»
