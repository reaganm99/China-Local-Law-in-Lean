import Std

/- 《内蒙古自治区科学技术协会条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2022-11-23，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181842c261c01854205e9a14d0e
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区科学技术协会条例»

/- 原文
第九条　专职从事学会、科协基层组织工作的人员享受其所在单位同级工作人员的待遇。
兼职从事学会、科协基层组织工作的人员，在其所在单位享有本单位人员同等的职务晋升、职称评定、工资福利、社会保险等待遇。其从事学会、科协基层组织工作的实绩应当视为本职工作业绩。
-/

/- 学会和科协基层组织兼职人员待遇。兼职人员的职务晋升、职称评定、工资福利、社会保险按所在单位同等待遇核对，并核对实绩是否计入本职工作业绩。 -/
def partTimeTreatmentCheck (promotion titleReview payBenefits insurance workCredit : Bool) :
    Bool :=
  promotion && titleReview && payBenefits && insurance && workCredit

theorem equalBenefitsWithoutWorkCreditFails :
    partTimeTreatmentCheck true true true true false = false := rfl

example : partTimeTreatmentCheck true true true true true = true := rfl
example : partTimeTreatmentCheck true true true false true = false := rfl

/- 原文
第二十条　科协的行政、事业和科学技术普及经费单独列入同级人民政府财政预算。各级人民政府对科普的投入应当逐年增加。
-/

/- 同级预算单列和科普投入。行政、事业和科普经费分别核对是否在同级财政预算中单列，科普投入按相邻年度核对是否严格增加。 -/
def scienceOutreachBudgetCheck (administration undertaking outreach : Bool)
    (previous current : Nat) : Bool :=
  administration && undertaking && outreach && decide (previous < current)

theorem flatScienceOutreachFundingFails (amount : Nat) :
    scienceOutreachBudgetCheck true true true amount amount = false := by
  simp [scienceOutreachBudgetCheck]

example : scienceOutreachBudgetCheck true true true 10 11 = true := by decide
example : scienceOutreachBudgetCheck true false true 10 11 = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区科学技术协会条例»
