import Std

/- 《吕梁市中小学校幼儿园规划建设条例》
吕梁市人民代表大会常务委员会 · 索引公布日 2023-09-26，施行日 2023-11-01
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bea6a615f5d0c
-/

namespace LocalLaw.«山西省».«吕梁市».«吕梁市中小学校幼儿园规划建设条例»

/- 原文
第十八条　列入年度建设计划的中小学校、幼儿园，按照下列方式确定建设主体：
（一）以划拨方式供地的公办中小学校、幼儿园，由政府投资建设或者社会主体捐建。
（二）以划拨方式供地的非营利性民办中小学校、幼儿园，由建设用地使用权人建设；
（三）以出让方式供地的中小学校、幼儿园，由建设用地使用权人建设。
-/

/- 年度建设计划中的划拨供地。划拨供地的公办学校由政府投资建设或社会主体捐建 -/
def governmentConstructionAllowed (annual allocated publicSchool : Bool) : Bool :=
  annual && allocated && publicSchool

theorem allocatedPublicGovernmentAllowed :
    governmentConstructionAllowed true true true = true := by decide

example : governmentConstructionAllowed false true true = false := by decide
example : governmentConstructionAllowed true false true = false := by decide

end LocalLaw.«山西省».«吕梁市».«吕梁市中小学校幼儿园规划建设条例»
