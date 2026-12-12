import Std

/-
《丽水市电梯安全管理规定》 · 2025年11月28日市人大常委会通过，12月23日省人大常委会批准，2026年5月1日起施行
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdaba5b804c14
-/

namespace LocalLaw.«丽水市».«电梯»

/- 原文 · 第二条
第二条　本市行政区域内电梯的选型配置、安装、改造、修理、使用、维护保养、检验、检测、应急处置及其监督管理等活动，适用本规定。
本规定所称电梯，包括乘客电梯、载货电梯、自动扶梯、自动人行道等，具体范围按照国务院批准的特种设备目录确定。
非公共场所安装且仅供单一家庭使用的电梯可以参照本规定自行管理；改作公共使用的，适用本规定。
-/

/- 第二条第三款。已确认属于本市、本规定所指电梯。前两项布尔值描述原状，
converted 表示已经改作公共使用。仅判断本款列举的自行管理选择，不判断其他豁免。
原文对照 https://www.ehs.cn/law/134055.html -/
inductive Treatment where
  | selfManagedOption
  | ordinary
  deriving DecidableEq

def treatment (nonPublic oneFamily converted : Bool) : Treatment :=
  if converted then .ordinary
  else if nonPublic && oneFamily then .selfManagedOption
  else .ordinary

theorem conversionEndsOption (nonPublic oneFamily : Bool) :
    (treatment nonPublic oneFamily false = .selfManagedOption ∧
      treatment nonPublic oneFamily true = .ordinary) ↔
    nonPublic = true ∧ oneFamily = true := by
  cases nonPublic <;> cases oneFamily <;> decide

example : treatment true true true = .ordinary := rfl
example : treatment true true false = .selfManagedOption := rfl

end LocalLaw.«丽水市».«电梯»
