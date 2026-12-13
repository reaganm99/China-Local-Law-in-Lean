import Std

/- 《西安市不可移动文物保护条例》
西安市人民代表大会常务委员会 · 索引公布日 2021-01-18，施行日 2021-01-18
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863a953300f65
-/

namespace LocalLaw.«陕西省».«西安市».«西安市不可移动文物保护条例»

/- 原文
第四条　不可移动文物根据其历史、艺术、科学价值，分别确定为文物保护单位和一般不可移动文物。
-/

/- 不可移动文物分类。按历史、艺术、科学价值分别确定为文物保护单位和一般不可移动文物。 -/
inductive Art4Classification where
  | protectedUnit
  | generalRelic
  deriving DecidableEq

def art4Classify (historical artistic scientific : Nat)
    (qualifies : Nat → Nat → Nat → Bool) : Art4Classification :=
  if qualifies historical artistic scientific then .protectedUnit else .generalRelic

theorem art4_positive_designation_is_protected_unit (h a s : Nat)
    (qualifies : Nat → Nat → Nat → Bool) (recognized : qualifies h a s = true) :
    art4Classify h a s qualifies = .protectedUnit := by
  simp [art4Classify, recognized]

example : art4Classify 1 2 3 (fun h a s => h + a + s == 6) = .protectedUnit := rfl
example : art4Classify 1 2 3 (fun h a s => h + a + s == 7) = .generalRelic := rfl

/- 原文
第十五条　在文物保护单位依法设立的文物保护机构，负责该文物保护单位的日常保护管理工作。
-/

/- 文物保护单位依法设立的文物保护机构。负责其所在文物保护单位的日常保护管理。 -/
def art15Responsible (legallyEstablished : Bool) (hostUnit managedUnit : Nat) : Bool :=
  legallyEstablished && decide (hostUnit = managedUnit)

theorem art15_other_units_outside_assigned_duty (established : Bool) (host managed : Nat)
    (different : host ≠ managed) : art15Responsible established host managed = false := by
  simp [art15Responsible, different]

example : art15Responsible true 1 1 = true := rfl
example : art15Responsible true 1 2 = false := rfl

end LocalLaw.«陕西省».«西安市».«西安市不可移动文物保护条例»
