import Std

/- 《浙江省水利工程安全管理条例》
浙江省人民代表大会常务委员会 · 索引公布日 2020-11-27，施行日 2020-11-27
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176893f2de70a18
-/

namespace LocalLaw.«浙江省».«本级».«浙江省水利工程安全管理条例»

/- 原文
第三十七条　水利工程投入使用满二年或者根据实际需要，水行政主管部门或者其他水利工程主管部门可以会同工程所有权人或者工程管理单位，组织专家或者具有相应资质的单位对水利工程设计、施工、运行状况进行评价，编制项目后评价报告，对存在的问题提出改进意见。
-/

/- 水利工程项目后评价的启动条件。水利工程投入使用满二年或者有实际需要时，主管部门可以组织项目后评价。 -/
def postEvaluationPermitted (yearsInUse : Nat) (actualNeed : Bool) : Bool :=
  decide (2 ≤ yearsInUse) || actualNeed

theorem actualNeedAllowsEarlyEvaluation (yearsInUse : Nat) :
    postEvaluationPermitted yearsInUse true = true := by
  simp [postEvaluationPermitted]

example : postEvaluationPermitted 2 false = true := by decide
example : postEvaluationPermitted 1 false = false := by decide

/- 原文
第三十八条　有条件的地方，可以免收农业灌溉定额内用水水费，相关费用由当地财政补助给水利工程管理单位。
-/

/- 农业灌溉水费减免。在有条件的地方，农业灌溉定额内用水水费可免收，相关费用由当地财政补助给管理单位。 -/
def irrigationFeeWaiverPermitted
    (localConditions agriculturalIrrigation withinQuota : Bool) : Bool :=
  localConditions && agriculturalIrrigation && withinQuota

def irrigationSubsidyDue
    (localConditions agriculturalIrrigation withinQuota waiverApplied : Bool) : Bool :=
  irrigationFeeWaiverPermitted localConditions agriculturalIrrigation withinQuota &&
    waiverApplied

theorem appliedWaiverTriggersSubsidy :
    irrigationSubsidyDue true true true true = true := by
  decide

example : irrigationFeeWaiverPermitted true true true = true := by decide
example : irrigationFeeWaiverPermitted true true false = false := by decide
example : irrigationSubsidyDue true true true false = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省水利工程安全管理条例»
