import Std

/- 《内蒙古自治区预算审查监督条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2019-01-02，施行日 2019-03-01
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168eefc8f0e11f8
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区预算审查监督条例»

/- 原文
第七条　旗县级以上人民代表大会财政经济委员会、未设立人民代表大会财政经济委员会的人民代表大会常务委员会对本级及部门预算草案初步方案、本级预算调整方案、本级及部门决算草案初步审查中依法提出的需要调整及处理事项，政府财政及相关预算部门应当予以调整及处理，并及时报告调整及处理结果。
-/

/- 初步审查事项的调整处理和报告。旗县级以上依法初审提出需调整处理事项后，政府财政及相关预算部门须调整处理并及时报告结果。 -/
def reviewResponse (countyOrAbove lawfulRequest adjustedHandled timelyReport : Bool) : Bool :=
  !(countyOrAbove && lawfulRequest) || (adjustedHandled && timelyReport)

theorem reportRequiredAfterReview (adjustedHandled : Bool) :
    reviewResponse true true adjustedHandled false = false := by
  cases adjustedHandled <;> decide

example : reviewResponse true true true true = true := by decide
example : reviewResponse true true true false = false := by decide
example : reviewResponse true false false false = true := by decide

/- 原文
第三十六条　各级人民政府未经法定程序作出的预算调整决定，本级人民代表大会、本级人民代表大会常务委员会或者上级人民政府应当责令其改变或者撤销。
-/

/- 违法程序预算调整决定的纠正。未经法定程序的政府预算调整决定由本级人民代表大会、本级人大常委会或者上级人民政府责令改变或者撤销。 -/
def budgetCorrection (statutoryProcedure sameCongress sameStandingCommittee superiorGovernment : Bool) : Bool :=
  statutoryProcedure || sameCongress || sameStandingCommittee || superiorGovernment

theorem correctionOrderRequired : budgetCorrection false false false false = false := by decide

example : budgetCorrection false false true false = true := by decide
example : budgetCorrection false false false true = true := by decide
example : budgetCorrection false false false false = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区预算审查监督条例»
