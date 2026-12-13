import Std

/- 《合肥市科技创新条例》
合肥市人民代表大会常务委员会 · 索引公布日 2021-10-11，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b4b048703ab
-/

namespace LocalLaw.«安徽省».«合肥市».«合肥市科技创新条例»

/- 原文
第四条　本市设立科技创新委员会，作为专门议事协调机构，统筹协调科技创新活动过程中的重大问题，负责组织编制战略规划、研究制定政策措施、协调推进重大事项、评估督查重点工作、开展政策绩效评价等。
-/

/- 科技创新委员会议事协调职责。专门议事协调机构统筹重大问题，并承担规划、政策、重大事项、督查和绩效评价职责 -/
inductive InnovationActivity where
  | majorIssueCoordination | strategicPlanning | policyDevelopment | majorMatterAdvancement
  | priorityAssessmentAndSupervision | policyPerformanceEvaluation | projectExecution

def listedCommitteeActivity : InnovationActivity → Bool
  | .majorIssueCoordination | .strategicPlanning | .policyDevelopment | .majorMatterAdvancement
  | .priorityAssessmentAndSupervision | .policyPerformanceEvaluation => true
  | .projectExecution => false

theorem policyEvaluationListed :
    listedCommitteeActivity .policyPerformanceEvaluation = true := rfl

example : listedCommitteeActivity .priorityAssessmentAndSupervision = true := rfl
example : listedCommitteeActivity .projectExecution = false := rfl

/- 原文
第九条　市人民政府应当建立国家实验室服务保障机制，实施国家实验室建设专项推进行动，支持国家实验室实施重大科技计划项目。
-/

/- 市政府服务保障职责。市政府建立服务保障机制、实施建设专项推进行动、支持实施重大科技计划项目 -/
def laboratoryAdministrativeSupport (mechanism specialAction projectSupport : Bool) : Bool :=
  mechanism && specialAction && projectSupport

theorem specialActionRequired (a b : Bool) :
    laboratoryAdministrativeSupport a false b = false := by
  simp [laboratoryAdministrativeSupport]

example : laboratoryAdministrativeSupport true true true = true := rfl
example : laboratoryAdministrativeSupport true false true = false := rfl

/- 原文
第四十八条　有关单位和负责人在科技创新过程中作出的决策未能实现预期目标，但符合法律法规、国家、省市有关规定以及相关决策程序要求的，不作负面评价，依法免除相关责任。
科技人员在科技创新活动中依法履职、勤勉尽责，但由于客观原因未达到预期目标的，不作负面评价，并允许其在今后仍可享受相关科技政策，依法免除相关责任。
-/

/- 未实现预期目标时的评价与责任。单位及负责人须符合法规、国家及地方规定和程序；科技人员须依法勤勉履职并因客观原因未达标 -/
def decisionProtection (missed law national provincial municipal procedure : Bool) : Bool :=
  missed && law && national && provincial && municipal && procedure

def researcherProtection (missed lawfulDuty diligent objectiveCause : Bool) : Bool :=
  missed && lawfulDuty && diligent && objectiveCause

theorem noncompliantProcedureExcludesDecisionProtection (a b c d e : Bool) :
    decisionProtection a b c d e false = false := by
  simp [decisionProtection]

theorem objectiveCauseRequired (a b c : Bool) :
    researcherProtection a b c false = false := by
  simp [researcherProtection]

example : decisionProtection true true true true true true = true := rfl
example : decisionProtection true true true true true false = false := rfl
example : researcherProtection true true true true = true := rfl
example : researcherProtection true true true false = false := rfl

end LocalLaw.«安徽省».«合肥市».«合肥市科技创新条例»
