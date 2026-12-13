import Std

/- 《沈阳市多规合一条例》
沈阳市人民代表大会常务委员会 · 索引公布日 2018-11-06，施行日 2018-12-01
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882b325d1178d
-/

namespace LocalLaw.«辽宁省».«沈阳市».«沈阳市多规合一条例»

/- 原文
第二十六条　实行承诺制的审批事项，建设单位、代建单位、设计单位、施工单位以及相关中介机构（以下称建设项目参与者）应当作出符合审批要求的书面承诺。
建设项目参与者按照前款规定作出书面承诺后，审批部门可以直接作出审批决定。
-/

/- 承诺制审批中的直接决定。对实行承诺制的事项，项目参与者作出符合审批要求的书面承诺后，审批部门可以直接决定。 -/
def directDecisionPermitted (commitmentBased written meetsRequirements : Bool) : Bool :=
  commitmentBased && written && meetsRequirements

theorem directDecisionRequiresWrittenCommitment (commitmentBased meetsRequirements : Bool) :
    directDecisionPermitted commitmentBased false meetsRequirements = false := by
  simp [directDecisionPermitted]

example : directDecisionPermitted true true true = true := rfl
example : directDecisionPermitted true true false = false := rfl

/- 原文
第二十九条　建设项目生成与审批阶段，加盖有效电子签名的电子申请文书、电子审批文书与相应的纸质文书具有同等效力。法律、行政法规另有规定的，从其规定。
建设项目生成与审批阶段，相关建设项目参与者要求取得纸质审批决定文书的，审批部门应当出具。
5.  监督与责任
-/

/- 电子文书同等效力。在建设项目生成与审批阶段，对加盖有效电子签名的电子申请或审批文书适用同等效力规则，法律或行政法规另有规定时从其规定。 -/
def defaultEquivalenceApplies (projectStage coveredDocument validSignature statutoryOverride : Bool) : Bool :=
  projectStage && coveredDocument && validSignature && !statutoryOverride

theorem statutoryOverrideDisplacesDefaultEquivalence (projectStage coveredDocument validSignature : Bool) :
    defaultEquivalenceApplies projectStage coveredDocument validSignature true = false := by
  simp [defaultEquivalenceApplies]

example : defaultEquivalenceApplies true true true false = true := rfl
example : defaultEquivalenceApplies true true true true = false := rfl

end LocalLaw.«辽宁省».«沈阳市».«沈阳市多规合一条例»


/- 《沈阳市多规合一条例》
沈阳市人民代表大会常务委员会 · 索引公布日 2018-11-06，施行日 2018-12-01
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882b325d1178d
-/

namespace LocalLaw.«辽宁省».«沈阳市».«沈阳市多规合一条例».Extra9

/- 原文
第九条　战略规划是国民经济和社会发展规划、城市总体规划、土地利用总体规划、环境保护规划等涉及空间的规划编制的基础和依据。
-/

/- 空间规划的编制依据。战略规划为经济社会发展城市土地环保等涉及空间的规划编制依据 -/
def strategicPlanningBasisApplies (planningCompilation spatialPlanning strategicPlanAsBasis : Bool) : Bool :=
  planningCompilation && spatialPlanning && strategicPlanAsBasis

theorem strategicPlanningBasisAppliesBoundary :
    strategicPlanningBasisApplies true true true = true ∧ strategicPlanningBasisApplies true true false = false := by decide

example : strategicPlanningBasisApplies true true true = true := by decide
example : strategicPlanningBasisApplies true true false = false := by decide

/- 原文
第十四条　一张蓝图是涉及空间的规划协同以及建设项目生成过程中各部门之间协调的基本依据。
-/

/- 一张蓝图的协调适用领域。涉及空间的规划协同及生成建设项目时部门协调以一张蓝图为依据 -/
def unifiedBlueprintCoordinationApplies (unifiedBlueprint spatialPlanCoordination interagencyProjectCoordination : Bool) : Bool :=
  unifiedBlueprint && (spatialPlanCoordination || interagencyProjectCoordination)

theorem unifiedBlueprintCoordinationAppliesBoundary :
    unifiedBlueprintCoordinationApplies true true true = true ∧ unifiedBlueprintCoordinationApplies false true true = false := by decide

example : unifiedBlueprintCoordinationApplies true true true = true := by decide
example : unifiedBlueprintCoordinationApplies false true true = false := by decide

end LocalLaw.«辽宁省».«沈阳市».«沈阳市多规合一条例».Extra9
