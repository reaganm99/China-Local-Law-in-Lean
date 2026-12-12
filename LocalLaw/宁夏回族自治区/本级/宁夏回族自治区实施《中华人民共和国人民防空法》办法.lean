import Std

/- 《宁夏回族自治区实施《中华人民共和国人民防空法》办法》
宁夏回族自治区人民代表大会常务委员会 · 国家库快照版本 2c90e5ba6200715a01638ffca04151d8
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638ffca04151d8
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区实施《中华人民共和国人民防空法》办法»

/- 原文
第四条　县级以上人民政府负担的人民防空经费应当列入同级财政预算，其增长比例应当与人民防空需求和国民经济发展水平相适应。
负有人民防空建设任务的国家机关、社会团体、企业事业单位以及其他组织应当按照国家和自治区的规定负担人民防空费用。
-/

/- 同级财政预算。县级以上政府负担的经费应列入同级财政预算。 -/
def sameLevelBudgetRequired (countyOrAbove governmentBearsCost : Bool) : Bool :=
  countyOrAbove && governmentBearsCost

theorem budgetDutyRequiresBoth (countyOrAbove governmentBearsCost : Bool) :
    sameLevelBudgetRequired countyOrAbove governmentBearsCost = true ↔
      countyOrAbove = true ∧ governmentBearsCost = true := by
  simp [sameLevelBudgetRequired]

example : sameLevelBudgetRequired true true = true := by decide
example : sameLevelBudgetRequired false true = false := by decide

/- 原文
第四十二条　当事人对人民防空主管部门作出的行政处罚决定不服的，可以依法申请复议或者提起行政诉讼；逾期不申请复议，也不提起行政诉讼，又不履行的，由作出处罚决定的机关申请人民法院强制执行。

-/

/- 行政处罚的申请强制执行条件。期限届满且未申请行政复议、未提起行政诉讼且未履行时，原行政机关申请人民法院强制执行。 -/
def requiresEnforcementApplication
    (expired soughtReview filedSuit complied : Bool) : Bool :=
  expired && !soughtReview && !filedSuit && !complied

theorem lawsuitPrecludesApplication (expired soughtReview complied : Bool) :
    requiresEnforcementApplication expired soughtReview true complied = false := by
  simp [requiresEnforcementApplication]

example : requiresEnforcementApplication true false false false = true := by decide
example : requiresEnforcementApplication true true false false = false := by decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区实施《中华人民共和国人民防空法》办法»
