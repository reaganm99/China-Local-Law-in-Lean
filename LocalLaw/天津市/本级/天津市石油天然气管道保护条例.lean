import Std

/- 《天津市石油天然气管道保护条例》
天津市人民代表大会常务委员会 · 索引公布日 2021-09-27，施行日 2021-11-01
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73c84ba00df5
-/

namespace LocalLaw.«天津市».«本级».«天津市石油天然气管道保护条例»

/- 原文
第二十三条　在穿越河流的管道线路中心线两侧各五百米地域范围内，禁止抛锚、拖锚、挖砂、挖泥、采石、水下爆破。但在保障管道安全的条件下，为防洪和航道通畅而进行的养护疏浚作业除外。
-/

/- 河道穿越管线保护的作业限制与例外。法定保护范围内禁止列明作业，保障管道安全而为防洪航道畅通开展养护疏浚除外 -/
def riverCrossingPipelineProtectionDuty (protectedRiverCrossingArea listedActivity pipelineSafetyEnsured maintenanceDredging floodControlAndNavigation : Bool) : Bool :=
  protectedRiverCrossingArea && listedActivity && !(pipelineSafetyEnsured && maintenanceDredging && floodControlAndNavigation)

theorem riverCrossingPipelineProtectionDutyBoundary :
    riverCrossingPipelineProtectionDuty true true true true false = true ∧ riverCrossingPipelineProtectionDuty true true true true true = false := by decide

example : riverCrossingPipelineProtectionDuty true true true true false = true := by decide
example : riverCrossingPipelineProtectionDuty true true true true true = false := by decide

/- 原文
第二十四条　在管道专用隧道中心线两侧各一千米地域范围内，除本条第二款规定的情形外，禁止采石、采矿、爆破。
在前款规定的地域范围内，因修建铁路、公路、水利工程等公共工程，确需实施采石、爆破作业的，应当经管道所在地的区发展改革部门批准，并采取必要的安全防护措施，方可实施。
-/

/- 管道专用隧道保护区的公共工程审批。保护范围内公共工程确需开展条列作业须经所在地的区发展改革部门批准并采取必要安全措施 -/
def pipelineTunnelPublicWorksApproval (tunnelProtectionArea qualifyingPublicProject listedWorkNeeded approvedByLocalDistrictDevelopmentDepartment statutorySafetyMeasures : Bool) : Bool :=
  tunnelProtectionArea && qualifyingPublicProject && listedWorkNeeded && approvedByLocalDistrictDevelopmentDepartment && statutorySafetyMeasures

theorem pipelineTunnelPublicWorksApprovalBoundary :
    pipelineTunnelPublicWorksApproval true true true true true = true ∧ pipelineTunnelPublicWorksApproval true true true true false = false := by decide

example : pipelineTunnelPublicWorksApproval true true true true true = true := by decide
example : pipelineTunnelPublicWorksApproval true true true true false = false := by decide

end LocalLaw.«天津市».«本级».«天津市石油天然气管道保护条例»
