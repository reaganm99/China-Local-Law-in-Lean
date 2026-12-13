import Std

/- 《克拉玛依市城乡规划条例》
克拉玛依市人民代表大会常务委员会 · 索引公布日 2020-05-28，施行日 2020-05-28
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fe2a75f41e83
-/

namespace LocalLaw.«新疆维吾尔自治区».«克拉玛依市».«克拉玛依市城乡规划条例»

/- 原文
第五条　设立市城乡规划管理委员会,负责审议、协调城乡规划制定、修改和实施中的重大事项，为规划决策提供参考依据。
-/

/- 规划委员会审议协调事项。规划委员会审议协调规划制定、修改和实施中的重大事项 -/
inductive PlanningStage where
  | formulation | amendment | implementation
  deriving DecidableEq
def planningCommitteeReviewsMajorMatterAt : PlanningStage → Bool
  | .formulation | .amendment | .implementation => true
theorem committeeReviewsMajorImplementationMatter : planningCommitteeReviewsMajorMatterAt .implementation = true := rfl
example : planningCommitteeReviewsMajorMatterAt .formulation = true := by decide
example : planningCommitteeReviewsMajorMatterAt .amendment ≠ false := by decide

/- 原文
第二十二条　以出让方式提供国有土地使用权的建设项目，在国有土地使用权出让前，市自然资源主管部门应当依据控制性详细规划提出规划条件，作为国有土地使用权出让合同的组成部分。规划条件未纳入出让合同的，该合同无效。市自然资源主管部门和土地使用权的受让方均不得擅自变更规划条件。
规划条件应当明确出让地块的位置、范围、面积、使用性质、容积率、建筑密度、建筑高度、公共服务设施和市政基础设施等规划要求及附图。 
-/

/- 出让前提出规划条件。以出让方式提供国有土地使用权的项目，市自然资源主管部门应在出让前依据控规提出规划条件 -/
def preGrantPlanningConditionsRequired (constructionProject stateLandUseRightByGrant : Bool) : Bool :=
  constructionProject && stateLandUseRightByGrant
theorem stateLandGrantProjectRequiresPlanningConditions (constructionProject stateLandUseRightByGrant : Bool) (h1 : constructionProject = true) (h2 : stateLandUseRightByGrant = true) :
    preGrantPlanningConditionsRequired constructionProject stateLandUseRightByGrant := by
  simp [preGrantPlanningConditionsRequired, *]
example : preGrantPlanningConditionsRequired true true = true := by decide
example : preGrantPlanningConditionsRequired true false = false := by decide

/- 原文
第三十五条　下列情形为无法采取改正措施消除对规划实施的影响的情形：
（一）占用城市道路、广场、绿地、河湖水域、地下工程或者压占永久性测量标志的；
（二）违反控制性详细规划强制性内容的；
（三）占用文物保护、电力设施保护范围内进行建设的；
（四）其他无法采取改正措施消除对规划实施的影响的。
下列情形为不能拆除的情形：
（一）拆除违法建设工程将给公共利益造成损失的;
（二）拆除违法建设工程可能影响相邻建筑安全的;
（三）拆除违法建设工程损害无过错利害关系人合法权益的;
（四）其他不能拆除的情形。
-/

/- 第一款所列无法改正情形。占用城市道路等及违反控规强制性内容等无法以改正消除影响 -/
inductive PlanningCorrectionCategory where
  | listedLandOccupation | mandatoryPlanViolation | listedProtectedAreaConstruction | otherImpactNotRemovable | impactRemovable
  deriving DecidableEq
def cannotRemovePlanningImpactByCorrection : PlanningCorrectionCategory → Bool
  | .listedLandOccupation | .mandatoryPlanViolation | .listedProtectedAreaConstruction
  | .otherImpactNotRemovable => true
  | .impactRemovable => false
theorem mandatoryPlanViolationCountsAsNotCorrectable : cannotRemovePlanningImpactByCorrection .mandatoryPlanViolation = true := rfl
example : cannotRemovePlanningImpactByCorrection .listedLandOccupation = true := by decide
example : cannotRemovePlanningImpactByCorrection .impactRemovable ≠ true := by decide

end LocalLaw.«新疆维吾尔自治区».«克拉玛依市».«克拉玛依市城乡规划条例»
