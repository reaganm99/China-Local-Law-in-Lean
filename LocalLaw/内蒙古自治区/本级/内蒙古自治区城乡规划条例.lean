import Std

/- 《内蒙古自治区城乡规划条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2019-05-31，施行日 2019-05-31
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed9d99dc02c6
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区城乡规划条例»

/- 原文
第四十八条　建设单位或者个人应当在临时建设、临时用地批准期满前，自行拆除建筑物、构筑物，清理场地。
-/

/- 临时建设或用地审批期满前恢复场地。批准期满前应自行拆除建筑物、构筑物并清场。 -/
def temporarySiteRestored (beforeExpiry buildingsRemoved structuresRemoved cleared : Bool) : Bool :=
  beforeExpiry && buildingsRemoved && structuresRemoved && cleared

theorem remainingStructurePrecludesCompletion (beforeExpiry buildingsRemoved cleared : Bool) :
    temporarySiteRestored beforeExpiry buildingsRemoved false cleared = false := by
  simp [temporarySiteRestored]

example : temporarySiteRestored true true true true = true := by decide
example : temporarySiteRestored false true true true = false := by decide
example : temporarySiteRestored true true true false = false := by decide

/- 原文
第六十条　镇人民政府、旗县级以上人民政府应当编制城乡规划而未组织编制，或者未按照法定程序编制、审批、修改城乡规划的，由上级人民政府责令改正，通报批评；对有关人民政府负责人和其他直接责任人员依法给予处分。
-/

/- 政府编制、审批、修改城乡规划的责任。指定政府应编未编，或编制、审批、修改城乡规划未履行法定程序时，触发责令改正、通报批评和责任处分。 -/
def planningResponseRequired (coveredGovernment requiredToPrepare prepared badPreparation
    badApproval badAmendment : Bool) : Bool :=
  coveredGovernment &&
    ((requiredToPrepare && !prepared) || badPreparation || badApproval || badAmendment)

theorem omissionTriggersPlanningResponse (badPreparation badApproval badAmendment : Bool) :
    planningResponseRequired true true false badPreparation badApproval badAmendment = true := rfl

example : planningResponseRequired true false false false true false = true := by decide
example : planningResponseRequired true true true false false false = false := by decide
example : planningResponseRequired false true false true true true = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区城乡规划条例»
