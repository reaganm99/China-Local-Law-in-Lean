import Std

/- 《德州市文物保护条例》
德州市人民代表大会常务委员会 · 索引公布日 2018-12-03，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01686003a03612ff
-/

namespace LocalLaw.«山东省».«德州市».«德州市文物保护条例»

/- 原文
第四十一条　本条例自2019年1月1日起施行
-/

/- 施行日。用公历年月日的顺序表示档案原文所载的施行日期。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def culturalRelicsStartReached (year month day : Nat) : Bool :=
  decide (year > 2019 ∨ (year = 2019 ∧ (month > 1 ∨ (month = 1 ∧ day ≥ 1))))

theorem culturalRelicsStartBoundary :
    culturalRelicsStartReached 2019 1 1 = true ∧
    culturalRelicsStartReached 2018 12 31 = false := by decide

example : culturalRelicsStartReached 2019 1 1 = true := by decide
example : culturalRelicsStartReached 2018 12 31 = false := by decide

end LocalLaw.«山东省».«德州市».«德州市文物保护条例»
