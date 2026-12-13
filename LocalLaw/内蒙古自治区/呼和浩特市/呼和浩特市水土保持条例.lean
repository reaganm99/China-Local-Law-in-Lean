import Std

/- 《呼和浩特市水土保持条例》
呼和浩特市人民代表大会常务委员会 · 索引公布日 2024-04-12，施行日 2024-04-12
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f52643f151889
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市水土保持条例»

/- 原文
第二十一条　市、旗县区人民政府根据水土保持规划确定的治理目标和任务，有计划地在水土流失重点预防区和重点治理区开展水土保持重点工程建设，组织有关部门和单位对水土流失进行综合治理，在人力、财力、物力上给予重点扶持。
黄土丘陵沟壑区以小流域为单元，开展坡耕地整治，采取合理配置水土保持林草和沟道工程措施；
土石山区实施封育保护、退耕还林还草、水源保护、裸岩裸地治理工程，严格控制开山采石，采取山、水、田、林、路综合治理措施；
平原区采取营造水土保持林、平整土地、构筑农田林网及建设河堤、渠坡生物和工程护坡等措施；
沙化区采取布设植物沙障、营造防风固沙林等措施。
-/

/- 水土保持重点工程建设。市、旗县区人民政府依照水土保持规划确定的治理目标和任务，有计划地在重点预防区和重点治理区开展重点工程建设。 -/
inductive ConservationArea where
  | priorityPrevention | priorityTreatment | other

def plannedPriorityWorks (area : ConservationArea) (followsPlan scheduled : Bool) : Bool :=
  followsPlan && scheduled && (match area with
    | .priorityPrevention | .priorityTreatment => true
    | .other => false)

theorem priorityWorksArea (area : ConservationArea) :
    plannedPriorityWorks area true true = true ↔
      area = .priorityPrevention ∨ area = .priorityTreatment := by
  cases area <;> simp [plannedPriorityWorks]

example : plannedPriorityWorks .priorityPrevention true true = true := rfl
example : plannedPriorityWorks .priorityTreatment true true = true := rfl
example : plannedPriorityWorks .other true true = false := rfl
example : plannedPriorityWorks .priorityTreatment false true = false := rfl

/- 原文
第二十八条　违反本条例规定的行为，《中华人民共和国水土保持法》《中华人民共和国黄河保护法》等有关法律、法规已经作出具体处罚规定的，从其规定。
-/

/- 已有具体处罚规定时的适用规则。对违反本条例的行为，有关法律、法规已经作出具体处罚规定的，从其规定。 -/
def followsExistingPenalty (ordinanceViolation specificApplicablePenalty : Bool) : Bool :=
  ordinanceViolation && specificApplicablePenalty

theorem existingPenaltyRequiresBothConditions (ordinanceViolation specificApplicablePenalty : Bool)
    (applicable : followsExistingPenalty ordinanceViolation specificApplicablePenalty = true) :
    ordinanceViolation = true ∧ specificApplicablePenalty = true := by
  simpa [followsExistingPenalty] using applicable

example : followsExistingPenalty true true = true := rfl
example : followsExistingPenalty true false = false := rfl
example : followsExistingPenalty false true = false := rfl

end LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市水土保持条例»


/- 《呼和浩特市水土保持条例》
呼和浩特市人民代表大会常务委员会 · 索引公布日 2024-04-12，施行日 2024-04-12
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f52643f151889
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市水土保持条例».Extra3

/- 原文
第三条　水土保持工作坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，坚持政府组织、公众参与、分区防治、分类指导、分级负责、多措并举、强化责任、加强监管的原则。
-/

/- 水土保持原则。工作遵循条文规定的领导、主线与八方面治理原则。 -/
def soilConservationGovernance (partyLeadership nationalCommunityAwareness governmentOrganization publicParticipation zonalPrevention classifiedGuidance tieredResponsibility multipleMeasures strengthenedAccountability strongerOversight : Bool) : Bool :=
  partyLeadership && nationalCommunityAwareness && governmentOrganization && publicParticipation && zonalPrevention && classifiedGuidance && tieredResponsibility && multipleMeasures && strengthenedAccountability && strongerOversight

theorem soilConservationGovernanceIff (partyLeadership nationalCommunityAwareness governmentOrganization publicParticipation zonalPrevention classifiedGuidance tieredResponsibility multipleMeasures strengthenedAccountability strongerOversight : Bool) :
    soilConservationGovernance partyLeadership nationalCommunityAwareness governmentOrganization publicParticipation zonalPrevention classifiedGuidance tieredResponsibility multipleMeasures strengthenedAccountability strongerOversight = true ↔ partyLeadership = true ∧ nationalCommunityAwareness = true ∧ governmentOrganization = true ∧ publicParticipation = true ∧ zonalPrevention = true ∧ classifiedGuidance = true ∧ tieredResponsibility = true ∧ multipleMeasures = true ∧ strengthenedAccountability = true ∧ strongerOversight = true := by
  simp [soilConservationGovernance, Bool.and_eq_true, and_assoc]

example : soilConservationGovernance true true true true true true true true true true = true := by decide
example : soilConservationGovernance false true true true true true true true true true = false := by decide
example : soilConservationGovernance true false true true true true true true true true = false := by decide
example : soilConservationGovernance true true false true true true true true true true = false := by decide
example : soilConservationGovernance true true true false true true true true true true = false := by decide
example : soilConservationGovernance true true true true false true true true true true = false := by decide
example : soilConservationGovernance true true true true true false true true true true = false := by decide
example : soilConservationGovernance true true true true true true false true true true = false := by decide
example : soilConservationGovernance true true true true true true true false true true = false := by decide
example : soilConservationGovernance true true true true true true true true false true = false := by decide
example : soilConservationGovernance true true true true true true true true true false = false := by decide

/- 原文
第十五条　依法应当编制水土保持方案的建设单位应当按照批准的水土保持方案有关内容进行施工，实施水土保持方案的资金应当专项用于预防和治理水土流失。
-/

/- 施工方案与专款用途。依法应编制方案的建设单位按批准方案施工，方案资金专项用于预防和治理水土流失。 -/
def soilPlanCompliance (planRequired buildsToApprovedPlan fundsOnlyForErosionControl : Bool) : Bool :=
  !planRequired || (buildsToApprovedPlan && fundsOnlyForErosionControl)
theorem soilPlanAndEarmarkedFunds (buildsToApprovedPlan fundsOnlyForErosionControl : Bool) :
    soilPlanCompliance true buildsToApprovedPlan fundsOnlyForErosionControl = true ↔
    buildsToApprovedPlan = true ∧ fundsOnlyForErosionControl = true := by
  simp [soilPlanCompliance, Bool.and_eq_true]
example : soilPlanCompliance true true true = true := by decide
example : soilPlanCompliance true true false = false := by decide

end LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市水土保持条例».Extra3
