import Std

/- 《上海市民防条例》
上海市人民代表大会常务委员会 · 索引公布日 2018-12-20，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0a2b9d7551
-/

namespace LocalLaw.«上海市».«本级».«上海市民防条例»

/- 原文
第二条　本条例所称的民防，是指政府动员和组织群众采取防空袭、抗灾救灾措施，实施救援行动，防范与减轻灾害危害的活动。
-/

/- 民防定义中的抗灾救灾。政府动员组织群众采取抗灾救灾措施或实施救援属于本条所列的民防活动。 -/
def article2DisasterReliefScope (governmentOrganized disasterRelief rescue : Bool) : Bool :=
  governmentOrganized && (disasterRelief || rescue)

theorem article2GovernmentOrganizedDisasterRelief (rescue : Bool) :
    article2DisasterReliefScope true true rescue = true := rfl

example : article2DisasterReliefScope true false true = true := rfl
example : article2DisasterReliefScope false true true = false := rfl

/- 原文
第四条　本市民防工作由上海市人民政府领导，其中人民防空工作由上海市人民政府和上海警备区领导。
区民防工作由区人民政府领导，其中人民防空工作由区人民政府和同级军事机关领导。
-/

/- 一般民防工作领导职责。市、区的一般民防工作分别由本级人民政府领导。 -/
inductive CivilDefenceLevel where
  | city | district

inductive CivilDefenceCivilianAuthority where
  | shanghaiGovernment | districtGovernment
  deriving DecidableEq

def generalCivilDefenceLeader : CivilDefenceLevel → CivilDefenceCivilianAuthority
  | .city => .shanghaiGovernment
  | .district => .districtGovernment

theorem article4DifferentCivilDefenceLeaders :
    generalCivilDefenceLeader .city ≠ generalCivilDefenceLeader .district := by decide

example : generalCivilDefenceLeader .city = .shanghaiGovernment := rfl
example : generalCivilDefenceLeader .district ≠ .shanghaiGovernment := by decide

/- 原文
第二十六条　市或者区民防办应当会同本级计划、财政、审计以及其他有关部门平衡、监督、检查人民防空和抗灾救灾资金、物资的分配和使用情况。
-/

/- 抗灾救灾资金和物资监督。市或区民防办会同本级计划、财政、审计及其他有关部门平衡、监督、检查抗灾救灾资金和物资的分配和使用。 -/
def disasterReliefJointOversight (civilDefence planning finance audit otherRelevant : Bool) : Bool :=
  civilDefence && planning && finance && audit && otherRelevant

theorem article26DisasterReliefAuditParticipation (civilDefence planning finance otherRelevant : Bool) :
    disasterReliefJointOversight civilDefence planning finance false otherRelevant = false := by
  simp [disasterReliefJointOversight]

example : disasterReliefJointOversight true true true true true = true := rfl
example : disasterReliefJointOversight true true false true true = false := rfl

/- 原文
第三十三条　本条例所称的民防工程，仅指人民防空工程，包括为保障战时人员与物资掩蔽、人民防空指挥、医疗救护等而单独修建的地下防护建筑，以及结合地面建筑修建的战时可用于防空的地下室。
民防工程平时由投资者使用管理，收益归投资者所有。
-/

/- 平时使用管理和收益归属。民防工程平时由投资者使用管理，收益归投资者所有。 -/
inductive PeacetimeCivilDefenceInterest where
  | use | management | proceeds

inductive CivilDefenceInterestHolder where
  | investor | allocationOutsideModel
  deriving DecidableEq

def civilDefenceInterestHolder (peacetime : Bool)
    (_interest : PeacetimeCivilDefenceInterest) : CivilDefenceInterestHolder :=
  if peacetime then .investor else .allocationOutsideModel

theorem article33OrdinaryTimeProceeds :
    civilDefenceInterestHolder true .proceeds = .investor := rfl

example : civilDefenceInterestHolder true .management = .investor := rfl
example : civilDefenceInterestHolder false .use ≠ .investor := by decide

/- 原文
第三十五条　本市的地铁、隧道等地下交通干线以及地下的电站、水库、车库等地下公共基础设施的建设，应当兼顾防空需要。
前款规定的地下交通干线以及地下公共基础设施的规划审查和竣工验收，市或者区民防办应当参与。
-/

/- 规划审查和竣工验收参与。相关地下交通干线和地下公共基础设施的规划审查、竣工验收应当有市或区民防办参与。 -/
inductive UndergroundInfrastructureCategory where
  | transportTrunk | publicInfrastructure | other

inductive InfrastructureReviewStage where
  | planningReview | completionAcceptance | other

def civilDefenceOfficeParticipation (facility : UndergroundInfrastructureCategory)
    (stage : InfrastructureReviewStage) : Bool :=
  match facility, stage with
  | .transportTrunk, .planningReview | .transportTrunk, .completionAcceptance
  | .publicInfrastructure, .planningReview | .publicInfrastructure, .completionAcceptance => true
  | _, _ => false

theorem article35CompletionParticipation :
    civilDefenceOfficeParticipation .transportTrunk .completionAcceptance = true ∧
    civilDefenceOfficeParticipation .publicInfrastructure .completionAcceptance = true :=
  ⟨rfl, rfl⟩

example : civilDefenceOfficeParticipation .publicInfrastructure .planningReview = true := rfl
example : civilDefenceOfficeParticipation .transportTrunk .other = false := rfl

/- 原文
第三十七条　结合民用建筑修建防空地下室的，规划管理部门在审批规划方案时，应当征求市或者区民防办的意见。
-/

/- 审批规划方案时征求意见。涉及结合民用建筑修建防空地下室的规划方案，规划管理部门审批时应当征求市或区民防办意见。 -/
def requiresCivilDefenceConsultation (combinedBasement planningApproval : Bool) : Bool :=
  combinedBasement && planningApproval

theorem article37PlanningConsultationRequired :
    requiresCivilDefenceConsultation true true = true := rfl

example : requiresCivilDefenceConsultation true false = false := rfl
example : requiresCivilDefenceConsultation false true = false := rfl

end LocalLaw.«上海市».«本级».«上海市民防条例»


/- 《上海市民防条例》
上海市人民代表大会常务委员会 · 索引公布日 2018-12-20，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0a2b9d7551
-/

namespace LocalLaw.«上海市».«本级».«上海市民防条例».Extra17

/- 原文
第十七条　民防通信、防空警报设施必须保持良好使用状态。
通信、广播、电视系统战时必须优先传递、发放防空警报信号。
-/

/- 第十七条两类设施的状态要求。只核对已查明用途和状态的单个设施，是否属于两类法定对象之一且未保持良好使用状态。类别、状态由外部给定，不涉及设施的技术条件。 -/
def conditionMissing (communications warning good : Bool) : Bool :=
  (communications || warning) && !good

theorem goodConditionExcludesBreach (communications warning : Bool) :
    conditionMissing communications warning true = false := by
  simp [conditionMissing]

theorem conditionMissingIff (communications warning good : Bool) :
    conditionMissing communications warning good = true ↔
      (communications = true ∨ warning = true) ∧ good = false := by
  simp [conditionMissing]

example : conditionMissing true false false = true := by decide
example : conditionMissing false true false = true := by decide
example : conditionMissing true true true = false := by decide
example : conditionMissing false false false = false := by decide

end LocalLaw.«上海市».«本级».«上海市民防条例».Extra17
