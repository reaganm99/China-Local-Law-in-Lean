import Std

/- 《山西省风景名胜区条例》
山西省人民代表大会常务委员会 · 索引公布日 2006-11-30
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa41363b07
-/

namespace LocalLaw.«山西省».«本级».«山西省风景名胜区条例»

/- 原文
第十七条　国家级风景名胜区规划的编制，应当选择具有风景名胜区规划编制甲级资质的单位承担;省级风景名胜区规划的编制，应当选择具有风景名胜区规划编制乙级以上资质的单位承担。
风景名胜区规划的编制单位，应当依法通过招标等公平竞争的方式确定。
-/

/- 规划编制单位资质与确定方式。国家级要求甲级，省级要求乙级以上，并须依法公平竞争 -/
inductive PlanningGrade where
  | gradeA | gradeB | belowGradeB

def planningUnitRequirements (national fairSelection : Bool) (grade : PlanningGrade) : Bool :=
  fairSelection && (match grade with
    | .gradeA => true
    | .gradeB => !national
    | .belowGradeB => false)

theorem grade_b_qualifies_for_provincial_plan :
    planningUnitRequirements false true .gradeB = true := by decide

example : planningUnitRequirements true true .gradeA = true := by decide
example : planningUnitRequirements true true .gradeB = false := by decide
example : planningUnitRequirements false false .gradeA = false := by decide

/- 原文
第五十条　本条例第四十五条、第四十六条规定的违法行为，有关部门依照法律、法规的规定已经处罚的，风景名胜区管理机构不再处罚。
-/

/- 管理机构不再处罚的范围。第四十五条或第四十六条所列行为已由有关部门依法处罚时，管理机构不再处罚 -/
def barsRepeatPenalty (violationArticle : Nat) (priorLawfulPenalty : Bool) : Bool :=
  (violationArticle == 45 || violationArticle == 46) && priorLawfulPenalty

theorem covered_prior_penalty_bars_repeat (violationArticle : Nat)
    (h : violationArticle = 45 ∨ violationArticle = 46) :
    barsRepeatPenalty violationArticle true = true := by
  rcases h with h | h
  · subst violationArticle
    decide
  · subst violationArticle
    decide

example : barsRepeatPenalty 46 true = true := by decide
example : barsRepeatPenalty 45 false = false := by decide
example : barsRepeatPenalty 48 true = false := by decide

end LocalLaw.«山西省».«本级».«山西省风景名胜区条例»
