import Std

/- 《金昌市城市市容和环境卫生管理条例》
金昌市人民代表大会常务委员会 · 索引公布日 2022-04-12，施行日 2022-05-01
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804eca0b176d2c
-/

namespace LocalLaw.«甘肃省».«金昌市».«金昌市城市市容和环境卫生管理条例»

/- 原文
第二十四条　城市雕塑和街景小品等由所有权人或者管理单位负责管护，保持整洁、美观、安全、完好。
-/

/- 雕塑和街景小品。所有权人或者管理单位负责管护。 -/
def streetscapeCaretaker (owner managementUnit : Bool) : Bool :=
  owner || managementUnit

theorem streetscapeCaretakerBoundary (owner managementUnit : Bool) :
    streetscapeCaretaker owner managementUnit = (owner || managementUnit) := by
  rfl

example : streetscapeCaretaker false true = true := by decide
example : streetscapeCaretaker false false = false := by decide

/- 原文
第四十二条　公共厕所应当有明显、规范的标志，设置无障碍设施，免费对外开放，定期消毒，保持内外整洁。
-/

/- 公厕开放和可达性。公厕须有明显规范标志、无障碍设施及免费对外开放。 -/
def publicToiletAccess (properSigns accessible freePublicOpening : Bool) : Bool :=
  properSigns && accessible && freePublicOpening

theorem publicToiletAccessBoundary (properSigns accessible freePublicOpening : Bool) :
    publicToiletAccess properSigns accessible freePublicOpening = (properSigns && accessible && freePublicOpening) := by
  rfl

example : publicToiletAccess true true true = true := by decide
example : publicToiletAccess true true false = false := by decide

end LocalLaw.«甘肃省».«金昌市».«金昌市城市市容和环境卫生管理条例»
