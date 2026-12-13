import Std

/- 《合肥市市区义务教育阶段学校规划建设的规定》
合肥市人民代表大会常务委员会 · 索引公布日 2018-06-08，施行日 2018-07-01
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfdb120d1332
-/

namespace LocalLaw.«安徽省».«合肥市».«合肥市市区义务教育阶段学校规划建设的规定»

/- 原文
第二条　本规定适用于市区义务教育阶段学校（以下简称学校）的规划建设。
-/

/- 适用范围。适用于市区义务教育阶段学校的规划建设 -/
def schoolScope (urban compulsory planning construction : Bool) : Bool :=
  urban && compulsory && (planning || construction)
theorem urbanCompulsoryConstructionCovered : schoolScope true true false true = true := rfl
example : schoolScope true true true false = true := by decide
example : schoolScope true false true true = false := by decide

end LocalLaw.«安徽省».«合肥市».«合肥市市区义务教育阶段学校规划建设的规定»
