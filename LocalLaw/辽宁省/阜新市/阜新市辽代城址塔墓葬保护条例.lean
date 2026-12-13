import Std

/- 《阜新市辽代城址塔墓葬保护条例》
阜新市人民代表大会常务委员会 · 索引公布日 2023-04-13，施行日 2023-05-01
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb5f83742439
-/

namespace LocalLaw.«辽宁省».«阜新市».«阜新市辽代城址塔墓葬保护条例»

/- 原文
第三条　本条例所称辽代城址、塔、墓葬，包括红帽子城址、塔营子古城、西南城子城址、小五喇叭城址、土城子城址、塔营子塔、东塔山塔、塔山塔、关山辽墓以及本市行政区域内其他已经公布和尚未核定公布为文物保护单位的辽代城、塔、墓葬的遗存。
-/

/- 未列名遗存的适用范围。本市行政区域内的其他辽代城、塔、墓葬遗存，不以核定公布为文物保护单位为条件。 -/
def otherRemainsCovered (inCity isLiaoSiteTowerOrTomb _published : Bool) : Bool :=
  inCity && isLiaoSiteTowerOrTomb

theorem unpublishedLocalRemainsCovered (inCity isLiaoSiteTowerOrTomb : Bool)
    (hCity : inCity = true) (hKind : isLiaoSiteTowerOrTomb = true) :
    otherRemainsCovered inCity isLiaoSiteTowerOrTomb false = true := by
  simp [otherRemainsCovered, hCity, hKind]

example : otherRemainsCovered true true false = true := by decide
example : otherRemainsCovered false true true = false := by decide

end LocalLaw.«辽宁省».«阜新市».«阜新市辽代城址塔墓葬保护条例»
