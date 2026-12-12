import Std

/- 《浙江省燃气管理条例》
浙江省人民代表大会常务委员会 · 索引公布日 2020-09-24，施行日 2020-09-24
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d63673015c
-/

namespace LocalLaw.«浙江省».«本级».«浙江省燃气管理条例»

/- 原文
第九条　新建、改建、扩建燃气工程项目，应当符合燃气发展规划。
对燃气发展规划范围内的燃气设施建设工程，自然资源主管部门在依法核发选址意见书时，应当就燃气设施建设是否符合燃气发展规划征求燃气主管部门的意见；不需要核发选址意见书的，自然资源主管部门在依法核发建设用地规划许可证或者乡村建设规划许可证时，应当就燃气设施建设是否符合燃气发展规划征求燃气主管部门的意见。
-/

/- 规划范围内燃气设施建设工程的征求意见环节。依法核发选址意见书时征求燃气主管部门关于规划符合性的意见。无需核发选址意见书的，在依法核发建设用地规划许可证或乡村建设规划许可证时征求意见 -/
inductive GasPlanningDocument where
  | siteOpinion | constructionLandPermit | ruralConstructionPermit
  deriving DecidableEq

def gasPlanningConsultationRequired (withinPlan needsSiteOpinion : Bool)
    (document : GasPlanningDocument) : Bool :=
  withinPlan && (match document with
    | .siteOpinion => needsSiteOpinion
    | .constructionLandPermit | .ruralConstructionPermit => !needsSiteOpinion)

theorem consultAtEitherPermitWhenSiteOpinionUnneeded :
    gasPlanningConsultationRequired true false .constructionLandPermit = true ∧
    gasPlanningConsultationRequired true false .ruralConstructionPermit = true := by decide

example : gasPlanningConsultationRequired true true .siteOpinion = true := by decide
example : gasPlanningConsultationRequired true true .ruralConstructionPermit = false := by decide
example : gasPlanningConsultationRequired false false .constructionLandPermit = false := by decide

/- 原文
第十四条　管道燃气经营实行特许经营制度。
从事管道燃气特许经营的企业，应当事先向市、县燃气主管部门提出申请，取得市、县人民政府授予的特许经营权，与市、县人民政府或者其委托的燃气主管部门签订特许经营协议，并领取管道燃气经营许可证。
-/

/- 管道燃气特许经营的手续。经营企业应当事先向市、县燃气主管部门申请，取得市、县人民政府授予的特许经营权，与该政府或其委托的燃气主管部门签订协议，并领取经营许可证 -/
def pipelineFranchiseStepsMet (appliedInAdvance granted signedAgreement holdsLicense : Bool) : Bool :=
  appliedInAdvance && granted && signedAgreement && holdsLicense

theorem applicationAndGrantStillRequireAgreementAndLicense (signedAgreement holdsLicense : Bool) :
    pipelineFranchiseStepsMet true true signedAgreement holdsLicense =
      (signedAgreement && holdsLicense) := rfl

example : pipelineFranchiseStepsMet true true true true = true := by decide
example : pipelineFranchiseStepsMet true true true false = false := by decide
example : pipelineFranchiseStepsMet true true false true = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省燃气管理条例»
