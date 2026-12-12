import Std

/- 《苏州市古树名木保护管理条例》
苏州市人民代表大会常务委员会 · 索引公布日 2001-12-31
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc08030c54
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州市古树名木保护管理条例»

/- 原文
第九条　古树名木主管部门负责古树名木的专业养护、管理，对一级古树名木每季组织检查一次；二级古树名木每半年组织检查一次。列入世界文化遗产名录的单位或者场所以及苏州园林、名居古宅内的二级古树名木，按照一级古树名木的要求进行检查、管理。
古树名木主管部门应当选定有资质的专业队伍，从事古树名木的专业养护和治理、复壮工作。
-/

/- 古树名木组织检查周期。一级按季检查，世界文化遗产名录内的单位或场所及指定园林、古宅内二级树木从同一周期。 -/
def CheckIntervalMonths (gradeOne heritage garden historicHome : Bool) : Nat :=
  if gradeOne || heritage || garden || historicHome then 3 else 6

theorem semiannual_iff_grade_two_outside_listed_sites
    (gradeOne heritage garden historicHome : Bool) :
    CheckIntervalMonths gradeOne heritage garden historicHome = 6 ↔
      gradeOne = false ∧ heritage = false ∧ garden = false ∧ historicHome = false := by
  cases gradeOne <;> cases heritage <;> cases garden <;> cases historicHome <;> decide

example : CheckIntervalMonths false false false false = 6 := by decide
example : CheckIntervalMonths false false true false ≠ 6 := by decide

/- 原文
第十一条　古树名木死亡，古树名木的日常管护责任单位、责任人应当报古树名木主管部门确认，查明原因，明确责任，经注销登记后方可处理。
-/

/- 死亡古树名木的处理前置程序。日常管护责任方报主管部门确认，并在查明原因、明确责任、注销登记后方可处理。 -/
def DisposalPreconditions (reported confirmed causeKnown responsibilityClear deregistered : Bool) :
    Bool :=
  reported && confirmed && causeKnown && responsibilityClear && deregistered

theorem disposal_preconditions_iff
    (reported confirmed causeKnown responsibilityClear deregistered : Bool) :
    DisposalPreconditions reported confirmed causeKnown responsibilityClear deregistered = true ↔
      reported = true ∧ confirmed = true ∧ causeKnown = true ∧
        responsibilityClear = true ∧ deregistered = true := by
  simp [DisposalPreconditions, Bool.and_eq_true, and_assoc]

example : DisposalPreconditions true true true true true = true := by decide
example : DisposalPreconditions true true true true false = false := by decide

end LocalLaw.«江苏省».«苏州市».«苏州市古树名木保护管理条例»
