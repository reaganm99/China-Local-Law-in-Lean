import Std

/- 《阜新市草原保护条例》
阜新市人民代表大会常务委员会 · 索引公布日 2020-05-24，施行日 2020-10-01
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172984c1457141f
-/

namespace LocalLaw.«辽宁省».«阜新市».«阜新市草原保护条例»

/- 原文
第十九条　本条例自2020年10月1日施行。
-/

/- 条例规定的施行日，以有效公历日期按年月日顺序比较。。2020年10月1日起达到本条所定的施行起点。 -/
def commencementReached (year month day : Nat) : Bool :=
  decide (2020 < year) ||
    (year == 2020 && (decide (10 < month) || (month == 10 && decide (1 ≤ day))))

theorem commencementBoundary :
    commencementReached 2020 9 30 = false ∧
    commencementReached 2020 10 1 = true := by
  decide

example : commencementReached 2020 9 30 = false := by decide
example : commencementReached 2020 10 1 = true := by decide

end LocalLaw.«辽宁省».«阜新市».«阜新市草原保护条例»
