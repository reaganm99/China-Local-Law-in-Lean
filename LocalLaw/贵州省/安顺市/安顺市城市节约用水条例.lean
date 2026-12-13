import Std

/- 《安顺市城市节约用水条例》
安顺市人民代表大会常务委员会 · 索引公布日 2022-10-27，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181842c261c018488671caa52ff
-/

namespace LocalLaw.«贵州省».«安顺市».«安顺市城市节约用水条例»

/- 原文
第三十三条　县级以上人民政府水行政主管部门或者其他有关主管部门及其工作人员在节约用水工作中玩忽职守、滥用职权、徇私舞弊,尚不构成犯罪的,对直接负责的主管人员和其他直接责任人员依法给予处分。
-/

/- 城市节约用水工作中的行政处分。县级以上政府水行政主管部门或其他有关主管部门及其工作人员在节约用水工作中有玩忽职守、滥用职权或徇私舞弊行为，且尚不构成犯罪的，依法处分直接负责的主管人员和其他直接责任人员。 -/
inductive ResponsibilityRole where
  | supervising
  | otherDirect
  | indirect

def directlyResponsible : ResponsibilityRole → Bool
  | .supervising | .otherDirect => true
  | .indirect => false

def waterConservationDiscipline
    (coveredDepartment conservationWork neglect abuse favoritism criminal : Bool)
    (role : ResponsibilityRole) : Bool :=
  coveredDepartment && conservationWork && (neglect || abuse || favoritism) &&
    !criminal && directlyResponsible role

theorem discipline_of_directly_responsible_persons
    (neglect abuse favoritism criminal : Bool) :
    waterConservationDiscipline true true neglect abuse favoritism criminal .supervising =
      ((neglect || abuse || favoritism) && !criminal) ∧
    waterConservationDiscipline true true neglect abuse favoritism criminal .otherDirect =
      ((neglect || abuse || favoritism) && !criminal) := by
  cases neglect <;> cases abuse <;> cases favoritism <;> cases criminal <;> decide

example : waterConservationDiscipline true true true false false false .supervising = true := rfl
example : waterConservationDiscipline true true false true false false .otherDirect = true := rfl
example : waterConservationDiscipline true true true false false true .supervising = false := rfl
example : waterConservationDiscipline true true false false true false .indirect = false := rfl

end LocalLaw.«贵州省».«安顺市».«安顺市城市节约用水条例»
