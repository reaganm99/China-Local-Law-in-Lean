import Std

/- 《安阳市城市更新条例》
安阳市人民代表大会常务委员会 · 索引公布日 2025-10-24，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a6b6259626488
-/

namespace LocalLaw.«河南省».«安阳市».«安阳市城市更新条例»

/- 原文
第三条　城市更新坚持党的领导，践行以人民为中心、绿色低碳发展理念，统筹发展与安全，注重历史文化保护和传承，坚持政府引导、规划引领、市场运作、多元参与、共建共享原则，以保留利用提升为主，注重集约高效、特色发展。
-/

/- 更新组织原则。政府引导和规划引领是城市更新应当贯彻的两项组织原则。 -/
def followsSteeringPrinciples (governmentGuidance planningLead : Bool) : Bool :=
  governmentGuidance && planningLead

theorem followsSteeringPrinciplesBoundary (planningLead : Bool) : followsSteeringPrinciples true planningLead = planningLead := by
  simp [followsSteeringPrinciples]

example : followsSteeringPrinciples true true = true := by decide
example : followsSteeringPrinciples false true = false := by decide

/- 原文
第十九条　实施老旧小区更新的，应当整治提升小区环境，消除小区安全隐患，改善老旧小区居住品质。
鼓励老旧小区及其周边地区实施连片改造、整体运营，按照居住街坊、五分钟居住区生活圈等规划要求，整合公共空间、公共资源，完善小区、社区公共服务设施建设。
支持拆除小区围墙、围栏、煤棚等建（构）筑物，利用小区内空地、荒地以及拆除违法建设腾空土地等增加公共活动空间，配建绿地、停车场（库）、充电桩、安防、体育健身、养老、托育等设施，实现配套服务设施、公共空间共建共治共享。
-/

/- 老旧小区连片更新。鼓励老旧小区及其周边地区开展连片改造、整体运营。 -/
def encouragedBlockRenewal (oldNeighborhoodWithSurroundings contiguousRenewal integratedOperation : Bool) : Bool :=
  oldNeighborhoodWithSurroundings && contiguousRenewal && integratedOperation

theorem encouragedBlockRenewalBoundary (integratedOperation : Bool) : encouragedBlockRenewal true true integratedOperation = integratedOperation := by
  simp [encouragedBlockRenewal]

example : encouragedBlockRenewal true true true = true := by decide
example : encouragedBlockRenewal true true false = false := by decide

/- 原文
第二十二条　实施老旧街区更新的，按照十五分钟社区生活圈等规划要求，优化业态结构，拓展新场景、挖掘新消费潜力，建设精品街道、创意园区等活力街区经济圈。
-/

/- 老旧街区更新规划要求。实施老旧街区更新时应按相应社区生活圈等规划要求开展。 -/
def oldBlockPlanningDuty (oldBlock renewal : Bool) : Bool :=
  oldBlock && renewal

theorem oldBlockPlanningDutyBoundary (renewal : Bool) : oldBlockPlanningDuty true renewal = renewal := by
  simp [oldBlockPlanningDuty]

example : oldBlockPlanningDuty true true = true := by decide
example : oldBlockPlanningDuty false true = false := by decide

/- 原文
第三十二条　经业主依法表决同意并按照批准的更新项目实施方案，利用小区内空地、荒地、拆除违法建设腾空土地等增设公共设施用房的，可以不计入容积率、不增收土地价款。
为了保障民生和公共利益，满足安全、环保、无障碍标准等要求，对于增设必要的楼梯、电梯、公共走廊、无障碍设施、风道、外墙保温等附属设施以及景观休息设施等，其新增建筑量可以不计入规划容积率、不增收土地价款。
为了保障居民基本生活需求、补齐城市短板而实施的市政基础设施、公共服务设施、公共安全设施项目，以及老旧住宅成套化改造等项目，在对周边不产生负面影响的前提下，其新增建筑规模可以不受规划容积率指标的制约。
-/

/- 公共设施用房的容积率和土地价款。利用小区可用土地增设公共设施用房，经业主依法表决同意且符合批准方案的，可以不计容积率、不增土地价款。 -/
def publicRoomExemptionAvailable (lawfulVote approvedPlan eligibleLand publicRoom : Bool) : Bool :=
  lawfulVote && approvedPlan && eligibleLand && publicRoom

theorem publicRoomExemptionAvailableBoundary (lawfulVote : Bool) : publicRoomExemptionAvailable lawfulVote true true true = lawfulVote := by
  simp [publicRoomExemptionAvailable]

example : publicRoomExemptionAvailable true true true true = true := by decide
example : publicRoomExemptionAvailable false true true true = false := by decide

/- 原文
第三十八条　对违反城市更新规定的行为，任何单位和个人有权向城市更新主管部门以及其他有关部门投诉、举报，有关部门应当按照规定及时处理。
-/

/- 投诉举报处理。有关部门对违反城市更新规定的行为收到投诉、举报后，应依规定及时处理。 -/
def mustProcessRenewalReport (renewalViolation complaint report : Bool) : Bool :=
  renewalViolation && (complaint || report)

theorem mustProcessRenewalReportBoundary (report : Bool) : mustProcessRenewalReport true false report = report := by
  simp [mustProcessRenewalReport]

example : mustProcessRenewalReport true false true = true := by decide
example : mustProcessRenewalReport true false false = false := by decide

end LocalLaw.«河南省».«安阳市».«安阳市城市更新条例»
