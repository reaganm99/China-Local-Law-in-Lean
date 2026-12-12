import Std

/- 《江苏省科学技术进步条例》
江苏省人民代表大会常务委员会 · 索引公布日 2023-01-12，施行日 2023-03-01
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653febf5f4fd2
-/

namespace LocalLaw.«江苏省».«本级».«江苏省科学技术进步条例»

/- 原文
第二十二条　利用财政性资金设立的科学技术研究开发机构、高等学校以市场委托方式取得的横向委托项目经费，实行有别于纵向科研项目经费的管理方式，可以自主确定使用范围和标准以及分配方式，且作为项目评估评审或者审计检查等依据。
-/

/- 横向委托项目经费的自主确定权限。对以财政性资金设立的科研开发机构和高校，市场委托取得的横向项目经费可自主确定使用范围、标准和分配方式。 -/
def MaySetFundingTerms
    (researchInstitution university publiclyEstablished marketCommission horizontalProject : Bool) : Bool :=
  (researchInstitution || university) && publiclyEstablished && marketCommission && horizontalProject

theorem marketCommissionAloneDoesNotQualify (researchInstitution university : Bool) :
    MaySetFundingTerms researchInstitution university false true true = false := by
  cases researchInstitution <;> cases university <;> rfl

example : MaySetFundingTerms false true true true true = true := by decide
example : MaySetFundingTerms true false true false true = false := by decide

/- 原文
第七十四条　县级以上地方人民政府在科技创新规划和重大政策制定、科学技术重大项目确定等决策过程中，应当听取科学技术人员的意见，发挥智库作用，扩大公众参与，开展风险评估，鼓励建立意见反馈机制。
-/

/- 县级以上地方政府科技决策中的公众参与等义务。科技创新规划、重大政策或者科学技术重大项目等决策应听取科技人员意见、发挥智库作用、扩大公众参与并开展风险评估。 -/
def MeetsDecisionDuties
    (countyOrHigherGovernment coveredDecision heardExperts usedThinkTanks
      expandedPublicParticipation assessedRisk : Bool) : Bool :=
  !(countyOrHigherGovernment && coveredDecision) ||
    (heardExperts && usedThinkTanks && expandedPublicParticipation && assessedRisk)

theorem missingRiskAssessmentLeavesDutyUnmet :
    MeetsDecisionDuties true true true true true false = false := by decide

example : MeetsDecisionDuties true true true true true true = true := by decide
example : MeetsDecisionDuties true true false true true true = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省科学技术进步条例»
