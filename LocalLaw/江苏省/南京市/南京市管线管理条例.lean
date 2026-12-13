import Std

/- 《南京市管线管理条例》
南京市人民代表大会常务委员会 · 索引公布日 2018-08-13，施行日 2018-09-01
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167cea4cdc33a83
-/

namespace LocalLaw.«江苏省».«南京市».«南京市管线管理条例»

/- 原文
第二十九条　新建城乡基础设施应当同步敷设管线。城乡建设行政主管部门应当统筹做好管线敷设工作，及时通知相关管线产权、管理单位，按照规划和管线敷设要求预留管线支管和接口。
不能同步敷设的，由管线行业主管部门报经城乡建设行政主管部门同意后，可以暂缓敷设，但应当按照规划要求预留管位。
-/

/- 新建城乡基础设施不能同步敷设管线时。暂缓敷设须经管线行业主管部门报城乡建设行政主管部门同意，并按规划预留管位。 -/
def deferredLayingPasses (reportedAndApproved positionReservedAsPlanned : Bool) : Bool :=
  reportedAndApproved && positionReservedAsPlanned

theorem deferredLaying_requires_reserved_position
    (reportedAndApproved positionReservedAsPlanned : Bool)
    (passed : deferredLayingPasses reportedAndApproved positionReservedAsPlanned = true) :
    positionReservedAsPlanned = true := by
  cases reportedAndApproved <;> cases positionReservedAsPlanned <;>
    simp [deferredLayingPasses] at passed ⊢

example : deferredLayingPasses true true = true := rfl
example : deferredLayingPasses true false = false := rfl

/- 原文
第四十四条　管廊本体及其附属设施的维护和运营管理由管廊管理单位负责，纳入管廊的管线维护以及日常管理由管线产权、管理单位负责；双方另有约定的除外。
管廊实行有偿使用制度，管线产权、管理单位应当支付管廊入廊费和日常维护管理费。具体办法由市人民政府制定。
-/

/- 双方未另作约定时的管廊设施及入廊管线管理分工。管廊管理单位负责管廊本体及附属设施，管线产权、管理单位负责入廊管线。 -/
inductive MaintenanceParty where
  | corridorManager
  | pipelineOwnerOrManager
  deriving DecidableEq

def defaultResponsibilitiesPass (corridorFacilities enclosedPipeline : MaintenanceParty) : Bool :=
  decide (corridorFacilities = .corridorManager) &&
    decide (enclosedPipeline = .pipelineOwnerOrManager)

theorem defaultResponsibilities_require_both_assignments
    (corridorFacilities enclosedPipeline : MaintenanceParty) :
    defaultResponsibilitiesPass corridorFacilities enclosedPipeline = true ↔
      corridorFacilities = .corridorManager ∧ enclosedPipeline = .pipelineOwnerOrManager := by
  cases corridorFacilities <;> cases enclosedPipeline <;> decide

example : defaultResponsibilitiesPass .corridorManager .pipelineOwnerOrManager = true := rfl
example : defaultResponsibilitiesPass .corridorManager .corridorManager = false := rfl

end LocalLaw.«江苏省».«南京市».«南京市管线管理条例»


/- 《南京市管线管理条例》
南京市人民代表大会常务委员会 · 索引公布日 2018-08-13，施行日 2018-09-01
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167cea4cdc33a83
-/

namespace LocalLaw.«江苏省».«南京市».«南京市管线管理条例».Extra11

/- 原文
第十一条　地下管线自道路红线向道路中心线方向，路东、路北敷设的管线为电力、再生水、供水（输水）、排水（雨水、污水）；路西、路南敷设的管线为通信、公共安全、热力、供水（配水）、燃气、排水（雨水、污水）。
-/

/- 全文。从道路红线向中心线依次敷设。东、北侧为电力、再生水、输水、排水；西、南侧为通信、公共安全、热力、配水、燃气、排水。 -/
inductive PipeGroup11 where
  | eastNorth | westSouth

inductive UndergroundPipe11 where
  | electricity | reclaimedWater | waterTransmission | drainage
  | communications | publicSafety | heating | waterDistribution | gas
  deriving DecidableEq

def pipesBySide11 : PipeGroup11 → List UndergroundPipe11
  | .eastNorth => [.electricity, .reclaimedWater, .waterTransmission, .drainage]
  | .westSouth => [.communications, .publicSafety, .heating, .waterDistribution, .gas, .drainage]

theorem waterTransmissionEastNorth11 : UndergroundPipe11.waterTransmission ∈ pipesBySide11 .eastNorth := by decide
example : UndergroundPipe11.drainage ∈ pipesBySide11 .westSouth := by decide
example : UndergroundPipe11.drainage ∈ pipesBySide11 .eastNorth := by decide
example : UndergroundPipe11.waterDistribution ∉ pipesBySide11 .eastNorth := by decide

end LocalLaw.«江苏省».«南京市».«南京市管线管理条例».Extra11
