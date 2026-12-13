import Std

/- 《淄博市萌山水库保护管理条例》
淄博市人民代表大会常务委员会 · 索引公布日 2026-07-28，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0236c838b763d
-/

namespace LocalLaw.«山东省».«淄博市».«淄博市萌山水库保护管理条例»

/- 原文
第二条　本条例适用于萌山水库（以下简称水库）库区、工程设施、水体和集水区域的保护和管理。
-/

/- 萌山水库保护管理对象。条例适用于库区、工程设施、水体及集水区域。 -/
inductive MengshanObject where
  | reservoirArea | facilities | waterBody | catchment | other

def mengshanProtection (object : MengshanObject) : Bool :=
  match object with
  | .reservoirArea | .facilities | .waterBody | .catchment => true
  | .other => false

theorem mengshanCatchmentCovered : mengshanProtection .catchment = true := by decide

example : mengshanProtection .facilities = true := by decide
example : mengshanProtection .other = false := by decide

end LocalLaw.«山东省».«淄博市».«淄博市萌山水库保护管理条例»
