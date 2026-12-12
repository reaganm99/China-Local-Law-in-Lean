import Std

/- 《重庆市高等级公路管线工程建设管理条例》
重庆市人民代表大会常务委员会 · 索引公布日 2010-07-30
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878272635ff
-/

namespace LocalLaw.«重庆市».«重庆市高等级公路管线工程建设管理条例»

/- 原文
第五条　市和区县（自治县）人民政府制定国民经济和社会发展计划，应当根据城市规划，合理安排有关管线工程和高等级公路的同步建设。
因使用单位的原因不能与高等级公路同步建设的管线工程，可由高等级公路建设单位与有关使用单位签订委托建设协议后筹资预建，予以有偿出租或者转让。
在已经预建有管线通道的同一走向上，规划管理部门不得审批同步管线工程项目。
-/

/- 管线预建和同走向审批限制。因使用单位原因不能同步建设的，可以在签订委托建设协议后筹资预建；同一走向已有预建通道的，不得审批同步项目。 -/
def article5CanPrebuild (userCausedDelay agreementSigned : Bool) : Bool :=
  userCausedDelay && agreementSigned

def article5ApprovalBarred (synchronous existingPrebuiltChannel sameAlignment : Bool) : Bool :=
  synchronous && existingPrebuiltChannel && sameAlignment

theorem prebuiltSameAlignmentBarsSynchronousApproval :
    article5ApprovalBarred true true true = true := by decide

example : article5ApprovalBarred true true false = false := by decide
example : article5CanPrebuild true true = true := by decide
example : article5CanPrebuild true false = false := by decide

/- 原文
第八条　与高等级公路同步建设的管线工程，其土建工程项目，由管线建设单位委托高等级公路建设单位统一设计；也可由管线建设单位自行设计，但应当与高等级公路工程设计协调一致，有关的技术设计资料，由高速公路建设单位审核确认。
各种管线土建工程作为高等级公路工程的组成部分，应当纳入高等级公路工程统一组织招标、施工监理。
-/

/- 同步建设管线土建工程。管线土建工程可以委托统一设计或者在满足协调和审核要求时自行设计，两种方式均须纳入统一招标及施工监理。 -/
def article8MeetsRequirements
    (delegatedDesign coordinated reviewed unifiedTender unifiedSupervision : Bool) : Bool :=
  (delegatedDesign || (coordinated && reviewed)) && unifiedTender && unifiedSupervision

theorem selfDesignWithoutReviewFails (coordinated : Bool) :
    article8MeetsRequirements false coordinated false true true = false := by
  simp [article8MeetsRequirements]

example : article8MeetsRequirements false true true true true = true := by decide
example : article8MeetsRequirements true false false true false = false := by decide

/- 原文
第十条　对未报管线建设计划不能安排与高等级公路同步建设的管线工程，不得在高等级公路用地范围内建设。
-/

/- 未报建设计划的非同步管线。因未报管线建设计划而无法安排同步建设的工程，不得在高等级公路用地范围内建设。 -/
def article10ConstructionBarred
    (unscheduledDueToUnreportedPlan withinHighwayLand : Bool) : Bool :=
  unscheduledDueToUnreportedPlan && withinHighwayLand

theorem barDependsOnHighwayLand (withinHighwayLand : Bool) :
    article10ConstructionBarred true withinHighwayLand = withinHighwayLand := rfl

example : article10ConstructionBarred true true = true := by decide
example : article10ConstructionBarred true false = false := by decide
example : article10ConstructionBarred false true = false := by decide

/- 原文
第十二条　在已竣工的高等级公路两侧规划控制红线范围内建设地下管线工程的，按以下规定办理：
（一）涉及公路用地范围内的，向市公路主管部门申报，并报经市人民政府批准；
（二）不涉及公路用地范围内的，由市规划管理部门征得市公路主管部门同意后批准；
只需横跨高速公路用地范围的，经市公路主管部门同意后，由市规划管理部门批准。
-/

/- 竣工公路规划红线内地下管线审批。涉及公路用地的通常走市公路主管部门申报及市政府批准路径，不涉及用地或仅横跨高速公路用地的走市公路主管部门同意及市规划管理部门批准路径。 -/
def article12ApprovalComplete
    (highwayLand mereExpresswayCrossing highwayFiling governmentApproval
      highwayConsent planningApproval : Bool) : Bool :=
  if mereExpresswayCrossing || !highwayLand then highwayConsent && planningApproval
  else highwayFiling && governmentApproval

theorem mereCrossingUsesPlanningApproval (highwayFiling governmentApproval : Bool) :
    article12ApprovalComplete true true highwayFiling governmentApproval true true = true := rfl

example : article12ApprovalComplete true false true true false false = true := by decide
example : article12ApprovalComplete true false false false true true = false := by decide
example : article12ApprovalComplete false false false false true true = true := by decide

/- 原文
第十四条　对涉及已竣工高等级公路用地范围内的管线工程，管线建设单位必须于工程施工前向市公路主管部门办理以下手续：
（一）就开挖工程与复原工程所需的时间及其他有关事项与公路路政管理机构达成书面协议，并缴纳路产损失赔偿费；
（二）持路政管理机构出具的路产损失赔偿费证明。向市公路主管部门申请核发公路开挖许可证；
（三）在管线工程放线后，由市公路主管部门会同市规划管理部门共同验线后才能施工。
-/

/- 竣工高等级公路用地内管线开工手续。涉及已竣工高等级公路用地的工程须有书面协议，缴纳路产损失赔偿费，持缴费证明申请开挖许可证，并在放线后经两个市级部门共同验线后方可施工。 -/
def article14PreconstructionRequirements
    (writtenAgreement compensationPaid permitAppliedWithProof jointCheckAfterSettingOut : Bool) :
    Bool :=
  writtenAgreement && compensationPaid && permitAppliedWithProof && jointCheckAfterSettingOut

theorem jointLineCheckRequiredBeforeConstruction :
    article14PreconstructionRequirements true true true false = false := by decide

example : article14PreconstructionRequirements true true true true = true := by decide
example : article14PreconstructionRequirements true false true true = false := by decide

end LocalLaw.«重庆市».«重庆市高等级公路管线工程建设管理条例»
