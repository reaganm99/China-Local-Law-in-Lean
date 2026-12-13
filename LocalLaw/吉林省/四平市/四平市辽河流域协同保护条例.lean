import Std

/- 《四平市辽河流域协同保护条例》
四平市人民代表大会常务委员会 · 索引公布日 2023-12-14，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a18b1b4515c
-/

namespace LocalLaw.«吉林省».«四平市».«四平市辽河流域协同保护条例»

/- 原文
第十八条　本条例未规定的辽河流域保护制度、保护措施、保护责任、禁止情形和法律责任等，适用有关法律法规的规定。
-/

/- 辽河流域保护事项的补充适用。对属于辽河流域保护且本条例未规定的事项，适用有关法律法规。 -/
def usesSupplementaryLaw (isBasinProtection hasLocalProvision : Bool) : Bool :=
  isBasinProtection && !hasLocalProvision

theorem localProvisionPrecludesFallback (isBasinProtection : Bool) :
    usesSupplementaryLaw isBasinProtection true = false := by
  cases isBasinProtection <;> decide

example : usesSupplementaryLaw true false = true := by decide
example : usesSupplementaryLaw false false = false := by decide

end LocalLaw.«吉林省».«四平市».«四平市辽河流域协同保护条例»
