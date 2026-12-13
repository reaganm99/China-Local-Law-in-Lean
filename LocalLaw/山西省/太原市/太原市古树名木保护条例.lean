import Std

/- 《太原市古树名木保护条例》
太原市人民代表大会常务委员会 · 施行日 2014-05-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c796d5da2
-/

namespace LocalLaw.«山西省».«太原市».«太原市古树名木保护条例»

/- 原文
第三条　本条例所称古树，是指树龄在一百年以上的树木；名木，是指树种稀有或者具有重要历史、文化、科学研究价值和特殊纪念意义的树木。
古树名木属于珍贵树木。
-/

/- 古树树龄认定。树龄达到一百年的树木属于古树 -/
def isAncient (age : Nat) : Bool := decide (100 ≤ age)

theorem ancientAtThreshold (age : Nat) (h : 100 ≤ age) :
    isAncient age = true := by simp [isAncient, h]

example : isAncient 100 = true := by decide
example : isAncient 99 = false := by decide

/- 原文
第八条　古树名木实行分级保护。树龄在一千年以上的，实行特级保护；三百年以上不足一千年的，实行一级保护；一百年以上不足三百年的，实行二级保护。名木实行一级保护。
-/

/- 按树龄确定保护等级。一千年以上为特级，三百年以上不足一千年为一级，一百年以上不足三百年为二级 -/
inductive ProtectionGrade where
  | special | first | second
  deriving DecidableEq

def gradeByAge (age : Nat) : Option ProtectionGrade :=
  if 1000 ≤ age then some .special
  else if 300 ≤ age then some .first
  else if 100 ≤ age then some .second else none

theorem firstGradeFromAge (age : Nat) (lower : 300 ≤ age) (upper : age < 1000) :
    gradeByAge age = some .first := by
  simp [gradeByAge, Nat.not_le.mpr upper, lower]

example : gradeByAge 300 = some .first := by decide
example : gradeByAge 1000 ≠ some .first := by decide
example : gradeByAge 299 = some .second := by decide

end LocalLaw.«山西省».«太原市».«太原市古树名木保护条例»
