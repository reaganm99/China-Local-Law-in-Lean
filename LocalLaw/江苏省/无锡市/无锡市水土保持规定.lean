import Std

/- 《无锡市水土保持规定》
无锡市人民代表大会常务委员会 · 索引公布日 2025-12-09，施行日 2026-03-01
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b722cbad449d1
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市水土保持规定»

/- 原文
第四条　编制有关基础设施建设、土地开发利用、产业园区建设等涉及国土空间开发利用方面的规划，在实施过程中可能造成水土流失的，规划组织编制机关应当在规划中提出水土流失预防和治理对策措施，并在规划报请审批前征求本级人民政府水行政主管部门的意见。
未提出水土流失预防和治理对策措施，或者提出的对策措施不符合要求，规划审批机关应当要求规划组织编制机关补充或者修改；未补充或者修改的，规划审批机关不予批准。
-/

/- 国土空间开发利用规划的补充修改。规划实施可能造成水土流失时，缺少对策或所列对策不合要求的须补充或者修改；未补充或者修改的不予批准。 -/
def refusePlanApproval (mayCauseLoss hasMeasures adequateMeasures remedied : Bool) : Bool :=
  mayCauseLoss && (!(hasMeasures && adequateMeasures)) && !remedied

theorem inadequateUnremediedPlanMustBeRefused (hasMeasures : Bool) :
    refusePlanApproval true hasMeasures false false = true := by
  cases hasMeasures <;> decide

example : refusePlanApproval true false false false = true := by decide
example : refusePlanApproval true false false true = false := by decide
example : refusePlanApproval false false false false = false := by decide

/- 原文
第八条　依法应当编制水土保持方案的生产建设项目投产使用前，生产建设单位应当按照规定的标准和要求组织验收水土保持设施，验收结果向社会公开并报审批水土保持方案的水行政主管部门备案。分期建设、分期投产使用的，其水土保持设施应当分期同步验收。
未经验收或者验收不合格的，生产建设项目不得投产使用。
水行政主管部门应当依法对水土保持设施验收情况开展核查。
-/

/- 投产使用前水土保持设施验收。依法应编制水土保持方案的项目，设施未经合格验收不得投产使用。分期项目按拟投产的相应期次判断。 -/
inductive FacilityAcceptance where
  | pending
  | failed
  | passed

def facilityAcceptanceBarsUse (requiresPlan : Bool) (status : FacilityAcceptance) : Bool :=
  requiresPlan && (match status with
    | .pending | .failed => true
    | .passed => false)

theorem incompleteOrFailedAcceptanceBarsUse (status : FacilityAcceptance)
    (h : status ≠ .passed) : facilityAcceptanceBarsUse true status = true := by
  cases status with
  | pending => decide
  | failed => decide
  | passed => exact False.elim (h rfl)

example : facilityAcceptanceBarsUse true .failed = true := by decide
example : facilityAcceptanceBarsUse true .passed = false := by decide
example : facilityAcceptanceBarsUse false .pending = false := by decide

end LocalLaw.«江苏省».«无锡市».«无锡市水土保持规定»
