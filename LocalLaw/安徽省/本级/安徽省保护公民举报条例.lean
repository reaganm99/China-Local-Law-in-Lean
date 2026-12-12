import Std

/- 《安徽省保护公民举报条例》
安徽省人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127ce03450e06
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce03450e06
-/

namespace LocalLaw.«安徽省».«本级».«安徽省保护公民举报条例»

/- 原文
第九条　未经举报人同意，不得在新闻报道或其他场合公开举报人的姓名、身份及有关情况。
-/

/- 公开举报人的姓名、身份及有关情况。公开举报人的姓名、身份及有关情况须经举报人同意，适用于新闻报道及其他场合。 -/
inductive DisclosureVenue where
  | newsReport
  | other
  deriving DecidableEq

def violatesReporterDisclosureConsent (_venue : DisclosureVenue)
    (disclosesReporterInformation reporterConsents : Bool) : Bool :=
  disclosesReporterInformation && !reporterConsents

theorem disclosureVenueDoesNotChangeConsentRequirement (consents : Bool) :
    violatesReporterDisclosureConsent .newsReport true consents =
      violatesReporterDisclosureConsent .other true consents := rfl

example : violatesReporterDisclosureConsent .newsReport true false = true := rfl
example : violatesReporterDisclosureConsent .other true true = false := rfl

/- 原文
第十一条　被举报人所在单位对监察机关或主管部门作出的纠正决定，应当在收到决定之日起一个月内，将执行情况书面报监察机关或主管部门。
-/

/- 纠正决定执行情况的报告。被举报人所在单位收到监察机关或主管部门的纠正决定后，须于一个月内将执行情况书面报监察机关或主管部门。 -/
def meetsCorrectionReportDuty (coveredCorrectionDecision writtenReport
    sentToSpecifiedAuthority withinOneMonthOfReceipt : Bool) : Bool :=
  !coveredCorrectionDecision ||
    (writtenReport && sentToSpecifiedAuthority && withinOneMonthOfReceipt)

theorem coveredDecisionRequiresTimelyWrittenReport (written recipient timely : Bool) :
    meetsCorrectionReportDuty true written recipient timely = true ↔
      written = true ∧ recipient = true ∧ timely = true := by
  cases written <;> cases recipient <;> cases timely <;> decide

example : meetsCorrectionReportDuty true true true true = true := rfl
example : meetsCorrectionReportDuty true true true false = false := rfl
example : meetsCorrectionReportDuty true false true true = false := rfl

/- 原文
第十四条　对举报有功者给予精神奖励或物质奖励。有重大贡献者，给予重奖。
对举报人的奖励，未经本人同意，不得以公开方式进行。
-/

/- 举报奖励及公开方式。有功举报者应获精神或物质奖励，有重大贡献者应获重奖。未经本人同意不得公开进行奖励。 -/
def meetsReporterRewardRequirements (meritorious majorContribution
    spiritualReward materialReward majorReward publiclyAwarded reporterConsents : Bool) : Bool :=
  (!(meritorious || majorContribution) || (spiritualReward || materialReward)) &&
    (!majorContribution || majorReward) &&
    (!publiclyAwarded || reporterConsents)

theorem publicMajorContributionRewardRequiresConsent (consents : Bool) :
    meetsReporterRewardRequirements true true false true true true consents = consents := by
  cases consents <;> rfl

example : meetsReporterRewardRequirements true true false true true false false = true := rfl
example : meetsReporterRewardRequirements true true false true false false true = false := rfl
example : meetsReporterRewardRequirements true false true false false true false = false := rfl

end LocalLaw.«安徽省».«本级».«安徽省保护公民举报条例»
