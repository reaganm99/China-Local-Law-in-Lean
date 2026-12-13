import Std

/- 《德阳市华强沟水库饮用水水源保护条例》
德阳市人民代表大会常务委员会 · 索引公布日 2026-08-05，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0424d77620cac
-/

namespace LocalLaw.«四川省».«德阳市».«德阳市华强沟水库饮用水水源保护条例»

/- 原文
第二条　本条例适用于德阳市华强沟水库饮用水水源保护区、准保护区的保护、管理活动。
本市行政区域内向华强沟水库输水的人民渠（保护区、准保护区除外）的保护、管理活动依照本条例执行。
-/

/- 适用范围。保护或管理活动处于水库饮用水水源保护区、准保护区，或者处于本市行政区域内向水库输水的人民渠时，适用本条例。 -/
def rule2 (protectionOrManagement protectedZone quasiProtectedZone citySupplyCanal : Bool) : Bool :=
  protectionOrManagement && (protectedZone || quasiProtectedZone || citySupplyCanal)

theorem supplyCanalWithinCityIsCovered : rule2 true false false true = true ∧ rule2 true false false false = false := by decide

example : rule2 true false false true = true := by decide
example : rule2 true false false false = false := by decide

end LocalLaw.«四川省».«德阳市».«德阳市华强沟水库饮用水水源保护条例»
