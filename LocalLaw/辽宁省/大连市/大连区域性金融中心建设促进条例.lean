import Std

/- 《大连区域性金融中心建设促进条例》
大连市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161281dc6255f11
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dc6255f11
-/

namespace LocalLaw.«辽宁省».«大连市».«大连区域性金融中心建设促进条例»

/- 原文
第十一条　规划、国土房屋主管部门及相关区（市）县人民政府应当根据城市总体规划，结合大连区域性金融中心建设规划，在组织编制控制性详细规划、年度建设用地供应计划时，保障金融功能区建设用地。
-/

/- 规划和土地供应编制。指定部门和相关政府编制两类规划时，应结合两项规划保障金融功能区建设用地 -/
inductive PlanningOffice where
  | planning | landAndHousing | relatedDistrictGovernment | other
  deriving DecidableEq

inductive PlanningDocument where
  | regulatoryDetailedPlan | annualLandSupplyPlan | other
  deriving DecidableEq

def financialLandPlanningApplies (office : PlanningOffice) (document : PlanningDocument) : Prop :=
  office ≠ .other ∧ document ≠ .other

def financialLandPlanningCompliant
    (overallPlanConsidered centerPlanIntegrated landReserved : Bool) : Prop :=
  overallPlanConsidered = true ∧ centerPlanIntegrated = true ∧ landReserved = true

theorem landPlanningRequiresBothPlans (overallPlanConsidered landReserved : Bool) :
    ¬ financialLandPlanningCompliant overallPlanConsidered false landReserved := by
  intro compliance
  cases compliance.2.1

example : financialLandPlanningApplies .landAndHousing .annualLandSupplyPlan ∧
    financialLandPlanningCompliant true true true := by
  unfold financialLandPlanningApplies financialLandPlanningCompliant
  decide

example : ¬ financialLandPlanningApplies .planning .other := by
  unfold financialLandPlanningApplies
  decide

/- 原文
第十三条　本市依托大连商品交易所，重点发展期货市场，建设亚洲重要的期货交易中心。
市人民政府对引进期货交易主体、新品种研发与创新、引进与培养期货人才、开展期货国际交流与合作、建设期货后援基地、发展期货教育培训和研究机构等给予奖励。
-/

/- 第二款列举的两类奖励事项。引进期货交易主体与发展期货教育培训和研究机构分别属于列举的奖励事项 -/
def selectedFuturesRewardGround
    (introducesTradingEntity developsEducationTrainingAndResearchInstitutions : Bool) : Prop :=
  introducesTradingEntity = true ∨ developsEducationTrainingAndResearchInstitutions = true

theorem futuresInstitutionDevelopmentIndependentlyListed :
    selectedFuturesRewardGround false true := Or.inr rfl

example : selectedFuturesRewardGround true false := Or.inl rfl

example : ¬ selectedFuturesRewardGround false false := by
  unfold selectedFuturesRewardGround
  decide

end LocalLaw.«辽宁省».«大连市».«大连区域性金融中心建设促进条例»
