import Std

/- 《南昌市人民防空设施管理规定》
南昌市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161281a854b5b82
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a854b5b82
-/

namespace LocalLaw.«江西省».«南昌市».«南昌市人民防空设施管理规定»

/- 原文
第五条　市人民防空主管部门负责全市人民防空设施监督管理工作；县、区人民防空主管部门按照职责分工负责本辖区人民防空设施监督管理工作。
有关行政管理部门在各自的职责范围内负责有关的人民防空设施监督管理工作。 
-/

/- 一般行政监督职责。市级主管部门负责全市监督管理，县区主管部门依分工负责本辖区监督管理，有关行政管理部门依各自职责负责。 -/
inductive OversightAuthority where
  | municipal | district | other

def hasOversightResponsibility (authority : OversightAuthority)
    (inLocalArea assignedDuty withinDepartmentDuties : Bool) : Bool :=
  match authority with
  | .municipal => true
  | .district => inLocalArea && assignedDuty
  | .other => withinDepartmentDuties

theorem districtRequiresBothConditions (inLocalArea assignedDuty withinDepartmentDuties : Bool) :
    hasOversightResponsibility .district inLocalArea assignedDuty withinDepartmentDuties = true ↔
      inLocalArea = true ∧ assignedDuty = true := by
  cases inLocalArea <;> cases assignedDuty <;> simp [hasOversightResponsibility]

example : hasOversightResponsibility .district true true false = true := by decide
example : hasOversightResponsibility .district false true true = false := by decide

/- 原文
第十九条　人民防空主管部门工作人员玩忽职守、滥用职权、徇私舞弊构成犯罪的，依法追究刑事责任；不构成犯罪的，依法给予行政处分。

-/

/- 工作人员责任。适用本条的职务违法行为构成犯罪时依法追究刑事责任，否则依法给予行政处分。 -/
inductive StaffConsequence where
  | criminalLiability | administrativeDiscipline
  deriving DecidableEq

def staffConsequence (listedMisconduct constitutesCrime : Bool) : Option StaffConsequence :=
  if listedMisconduct then
    some (if constitutesCrime then .criminalLiability else .administrativeDiscipline)
  else none

theorem noncriminalListedMisconductReceivesDiscipline
    (listedMisconduct constitutesCrime : Bool) :
    staffConsequence listedMisconduct constitutesCrime = some .administrativeDiscipline ↔
      listedMisconduct = true ∧ constitutesCrime = false := by
  cases listedMisconduct <;> cases constitutesCrime <;> decide

example : staffConsequence true false = some .administrativeDiscipline := by decide
example : staffConsequence true true = some .criminalLiability := by decide

end LocalLaw.«江西省».«南昌市».«南昌市人民防空设施管理规定»
