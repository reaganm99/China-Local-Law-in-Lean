import Std

/-
《锦州市电动自行车管理条例》 · 2024年第二次修正，2024年10月29日公布，2025年2月1日施行
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193523d104d7306
-/

namespace LocalLaw.«辽宁省».«锦州市».«电动自行车管理»

/- 原文 · 第十八条（全条）
第十八条　违反本条例第十二条第二项规定，在道路上行驶的电动自行车的驾驶人、乘车人不规范佩戴安全头盔的，由公安机关交通管理部门责令改正，给予教育；拒不改正的，处二十元罚款。
违反第十二条第九项规定，在道路上驾驶电动自行车以手持方式使用电话的，由公安机关交通管理部门处三十元罚款。
-/

/- 对象为电动自行车驾驶人或乘车人。这里只判断第一款的处理分支。 -/
inductive HelmetOutcome where
  | noHelmetMeasure
  | correctionAndEducation
  | fine (yuan : Nat)
  deriving DecidableEq

def helmetOutcome (onRoad properlyWorn refusedCorrection : Bool) : HelmetOutcome :=
  if onRoad && !properlyWorn then
    if refusedCorrection then .fine 20 else .correctionAndEducation
  else
    .noHelmetMeasure

theorem fine_twenty_iff (onRoad properlyWorn refusedCorrection : Bool) :
    helmetOutcome onRoad properlyWorn refusedCorrection = .fine 20 ↔
      onRoad = true ∧ properlyWorn = false ∧ refusedCorrection = true := by
  cases onRoad <;> cases properlyWorn <;> cases refusedCorrection <;> decide

example : helmetOutcome true false false = .correctionAndEducation := by decide
example : helmetOutcome true false true = .fine 20 := by decide
example : helmetOutcome true true false = .noHelmetMeasure := by decide
example : helmetOutcome false false true = .noHelmetMeasure := by decide

end LocalLaw.«辽宁省».«锦州市».«电动自行车管理»
