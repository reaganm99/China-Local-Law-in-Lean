import Std

/- 《连云港市消防条例》
连云港市人民代表大会常务委员会 · 索引公布日 2024-12-09，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b869f206874
-/

namespace LocalLaw.«江苏省».«连云港市».«连云港市消防条例»

/- 原文
第三条　市、县（区）人民政府负责本行政区域内的消防工作，应当将消防工作纳入国民经济和社会发展规划，由地方财政承担的消防经费纳入本级财政预算，保障消防工作与经济社会发展相适应。
乡（镇）人民政府、街道办事处除履行法律、法规、规章明确的消防职责外，还应当明确机构和人员负责消防工作，组织开展消防安全专项检查和专项治理，指导村、社区微型消防站建设。
-/

/- 第一款消防规划与预算。市和县区政府将消防工作纳入发展规划，将地方财政承担的经费纳入本级预算 -/
inductive FireAdministration where
  | city | countyOrDistrict | township | subdistrict
  deriving DecidableEq

def firePlanningAndBudget (level : FireAdministration)
    (localFiscalExpense : Bool) : Bool × Bool :=
  match level with
  | .city | .countyOrDistrict => (true, localFiscalExpense)
  | .township | .subdistrict => (false, false)

theorem countyPlanningAndBudgetDuties (localFiscalExpense : Bool) :
    firePlanningAndBudget .countyOrDistrict localFiscalExpense = (true, localFiscalExpense) :=
  rfl

example : firePlanningAndBudget .city true = (true, true) := by decide
example : firePlanningAndBudget .countyOrDistrict false = (true, false) := by decide
example : firePlanningAndBudget .township true = (false, false) := by decide

/- 原文
第九条　市、县（区）、乡（镇）人民政府和街道办事处应当运用大数据、物联网、云计算、人工智能等先进技术，将数字消防纳入数字城市统一建设，提升火灾防控、火灾扑救和应急救援水平。
鼓励社会力量共享与消防安全管理相关的监管和服务信息，依托大数据应用平台为消防救援提供技术支持。
-/

/- 两款数字消防建设的主体及规范类型。政府及街道办负有统一建设职责，社会力量的信息共享属于鼓励事项 -/
inductive DigitalFireActor where
  | administration (level : FireAdministration)
  | socialParticipants

inductive DigitalFireProvision where
  | unifiedConstructionDuty | informationSharingEncouraged
  deriving DecidableEq

def digitalFireProvision (actor : DigitalFireActor) : DigitalFireProvision :=
  match actor with
  | .administration _ => .unifiedConstructionDuty
  | .socialParticipants => .informationSharingEncouraged

theorem digitalFireAdministrationDuties (level : FireAdministration) :
    digitalFireProvision (.administration level) = .unifiedConstructionDuty ∧
    digitalFireProvision .socialParticipants = .informationSharingEncouraged :=
  ⟨rfl, rfl⟩

example : digitalFireProvision (.administration .subdistrict) = .unifiedConstructionDuty := by decide
example : digitalFireProvision .socialParticipants ≠ .unifiedConstructionDuty := by decide

end LocalLaw.«江苏省».«连云港市».«连云港市消防条例»


/- 《连云港市消防条例》
连云港市人民代表大会常务委员会 · 索引公布日 2024-12-09，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b869f206874
-/

namespace LocalLaw.«江苏省».«连云港市».«连云港市消防条例».Extra11

/- 原文
第十一条　连云港石化产业基地等化工园区应当统筹考虑规划面积、产业结构和布局、产能规模、重大危险源和事故风险等因素，按照国家和省相关标准，科学规划建设化工消防救援站，确保人员、车辆、装备、器材满足化工园区危险化学品事故救援处置需要。
-/

/- 化工园区消防站规划的行政考量。园区规划建设化工消防救援站，应统筹考虑条文列明因素，并遵循国家和省相关标准。 -/
structure StationPlanningReview where
  siteArea : Bool
  industryStructureAndLayout : Bool
  capacity : Bool
  majorHazardsAndAccidentRisk : Bool
  nationalStandards : Bool
  provincialStandards : Bool

def planningReviewComplete (review : StationPlanningReview) : Bool :=
  review.siteArea && review.industryStructureAndLayout && review.capacity &&
    review.majorHazardsAndAccidentRisk && review.nationalStandards && review.provincialStandards

theorem bothPlanningStandardsAreRequired {review : StationPlanningReview}
    (h : planningReviewComplete review = true) :
    review.nationalStandards = true ∧ review.provincialStandards = true := by
  simp [planningReviewComplete] at h
  exact ⟨h.1.2, h.2⟩
example : planningReviewComplete ⟨true,true,true,true,true,true⟩ = true := by decide
example : planningReviewComplete ⟨true,true,true,true,true,false⟩ = false := by decide

end LocalLaw.«江苏省».«连云港市».«连云港市消防条例».Extra11
