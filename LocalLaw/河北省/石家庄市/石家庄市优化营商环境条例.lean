import Std

/- 《石家庄市优化营商环境条例》
石家庄市人民代表大会常务委员会 · 索引公布日 2023-04-04，施行日 2023-05-01
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b733ee955112
-/

namespace LocalLaw.«河北省».«石家庄市».«石家庄市优化营商环境条例»

/- 原文
第十二条　市场主体公示的年度报告涉及政府有关部门已有的信息，相关部门之间应当共享，不得要求市场主体重复提交。
推进市场主体年度报告涉及税务、市场监管、社保、审批、海关等事项的“多报合一”。
-/

/- 年度报告已有信息。年度报告涉及政府部门已有信息时，要求部门共享并禁止要求市场主体重复提交 -/
def annualReportInformationRules (includedInAnnualReport alreadyHeld : Bool) :
    Bool × Bool :=
  let covered := includedInAnnualReport && alreadyHeld
  (covered, covered) -- （部门间共享义务，禁止要求重复提交）

theorem existingAnnualReportInformationTriggersBothRules :
    annualReportInformationRules true true = (true, true) := by decide

example : annualReportInformationRules true false = (false, false) := by decide
example : annualReportInformationRules false true = (false, false) := by decide

/- 原文
第六十二条　健全民声倾听和回应机制，畅通12345政务服务便民热线、部门电话、政府网站、政务新媒体等渠道，及时受理有关营商环境的咨询、建议和投诉举报。对受理的诉求，政府相关职能部门及公用企事业单位应当限期办理并予以答复。有关部门应当为投诉人、举报人保密。
-/

/- 营商环境诉求办理与保密。受理营商环境诉求后应限期办理并答复；有关部门另须为投诉人和举报人保密 -/
inductive BusinessRequest where
  | inquiry | suggestion | complaint | report
  deriving DecidableEq

def businessRequestDuties (request : BusinessRequest) (accepted : Bool) :
    Bool × Bool × Bool :=
  -- （限期办理，答复，为投诉人或举报人保密）
  (accepted, accepted, request == .complaint || request == .report)

theorem acceptedComplaintTriggersHandlingReplyAndConfidentiality :
    businessRequestDuties .complaint true = (true, true, true) := by decide

example : businessRequestDuties .inquiry true = (true, true, false) := by decide
example : businessRequestDuties .report false = (false, false, true) := by decide

end LocalLaw.«河北省».«石家庄市».«石家庄市优化营商环境条例»
