import Std

/-
《保山市乡村清洁条例》 · 2021年11月29日公布，2022年1月1日施行
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dc15fcb435a5a
-/

namespace LocalLaw.«云南省».«保山市».«保山市乡村清洁条例»

/- 原文 · 第十八条
第十八条　任何单位和个人不得侵占、破坏乡村清洁设施，不得阻止、妨碍乡村清洁设施的建设或者运行。
-/

structure Conduct where
  occupiesFacility : Bool
  damagesFacility : Bool
  stopsConstruction : Bool
  obstructsConstruction : Bool
  stopsOperation : Bool
  obstructsOperation : Bool

/-- 输入对象是本条例适用范围内的乡村清洁设施。 -/
def prohibited (conduct : Conduct) : Bool :=
  conduct.occupiesFacility || conduct.damagesFacility ||
  conduct.stopsConstruction || conduct.obstructsConstruction ||
  conduct.stopsOperation || conduct.obstructsOperation

theorem obstructingConstructionAloneIsProhibited (conduct : Conduct)
    (h : conduct.obstructsConstruction = true) : prohibited conduct = true := by
  simp [prohibited, h]

example : prohibited ⟨false, false, false, true, false, false⟩ = true := by decide
example : prohibited ⟨false, false, false, false, false, true⟩ = true := by decide
example : prohibited ⟨false, false, false, false, false, false⟩ = false := by decide

end LocalLaw.«云南省».«保山市».«保山市乡村清洁条例»
