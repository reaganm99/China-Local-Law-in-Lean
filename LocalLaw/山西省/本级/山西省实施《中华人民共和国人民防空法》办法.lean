import Std

/- 《山西省实施《中华人民共和国人民防空法》办法》
山西省人民代表大会常务委员会 · 索引公布日 1998-11-30，施行日 1999-01-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281507ff55b4
-/

namespace LocalLaw.«山西省».«本级».«山西省实施《中华人民共和国人民防空法》办法»

/- 原文
第九条　人民防空经费由县级以上人民政府和社会共同负担。
县级以上人民政府负担的人民防空经费，根据国家有关规定，由人民防空行政主管部门编制年度计划，按规定程序批准后，列入同级财政年度预算予以保障。
社会负担的人民防空经费，其具体筹措和使用管理办法，由省人民政府另行制定。
-/

/- 政府负担经费的财政预算。县级以上人民政府负担的经费，由主管部门编制年度计划，经规定程序批准后列入同级财政年度预算。 -/
def meetsAnnualBudgetEntryConditions
    (governmentShare planPreparedByCompetentDepartment approvedByProcedure sameLevel : Bool) : Bool :=
  governmentShare && planPreparedByCompetentDepartment && approvedByProcedure && sameLevel

theorem annualBudgetEntry_requires_procedural_approval (share prepared sameLevel : Bool) :
    meetsAnnualBudgetEntryConditions share prepared false sameLevel = false := by
  cases share <;> cases prepared <;> rfl

example : meetsAnnualBudgetEntryConditions true true true true = true := rfl
example : meetsAnnualBudgetEntryConditions true true true false = false := rfl

/- 原文
第三十四条　县级以上人民防空行政主管部门应根据国家人民防空行政主管部门制定的群众防空组织训练大纲，制定本行政区域的训练计划，并组织实施。
群众防空组织脱产训练期间的工资、奖金和福利，按在岗人员同等对待。
-/

/- 脱产训练期间的工资、奖金和福利。群众防空组织人员脱产训练期间，其工资、奖金和福利按在岗人员同等对待。 -/
def meetsTrainingCompensationRule
    (memberInFullTimeTraining equalPay equalBonus equalBenefits : Bool) : Bool :=
  !(memberInFullTimeTraining) || (equalPay && equalBonus && equalBenefits)

theorem fullTimeTrainingPay_requires_equal_benefits (pay bonus : Bool) :
    meetsTrainingCompensationRule true pay bonus false = false := by
  cases pay <;> cases bonus <;> rfl

example : meetsTrainingCompensationRule true true true true = true := rfl
example : meetsTrainingCompensationRule true true true false = false := rfl

end LocalLaw.«山西省».«本级».«山西省实施《中华人民共和国人民防空法》办法»
