import Std

/- 《广西壮族自治区社会保障卡居民服务一卡通条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2025-09-25，施行日 2025-12-01
https://flk.npc.gov.cn/detail?id=ff80818199855afd0199933e54721edf
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区社会保障卡居民服务一卡通条例»

/- 原文
第八条　县级以上人民政府及其有关部门应当按照一卡通应用目录开展相关应用和服务。国家和自治区规定应当使用社会保障卡的政务服务、公共服务事项，有关部门不再发放功能重复的卡、证或者二维码。
国家另有发放卡、证或者二维码要求的，有关部门应当推进与社会保障卡融合使用，支持社会保障卡加载相关服务功能。
-/

/- 政务服务和公共服务的功能重复载体。规定应使用社保卡的事项禁止重复发放，国家另有发放要求时应推进融合使用。 -/
def duplicateIssuanceBar (socialSecurityCardRequired nationalIssuanceRequired : Bool) : Bool :=
  socialSecurityCardRequired && !nationalIssuanceRequired

def integrationRequired (nationalIssuanceRequired : Bool) : Bool :=
  nationalIssuanceRequired

theorem nationalIssuanceRequirementTriggersIntegration (cardRequired : Bool) :
    integrationRequired true = true ∧ duplicateIssuanceBar cardRequired true = false := by
  cases cardRequired <;> decide

example : duplicateIssuanceBar true false = true := by decide
example : duplicateIssuanceBar false false = false := by decide
example : integrationRequired false = false := by decide

/- 原文
第十七条　县级以上人民政府人力资源社会保障行政部门及有关部门、合作金融机构通过一卡通线下应用场所、线上服务平台、热线电话等方式，为持卡人提供业务办理、用卡咨询、服务引导和投诉受理等服务。
一卡通应用场所根据需要配置社会保障卡读写、扫码终端等服务设施，简化应用流程，为持卡人提供便利服务。
一卡通应用场所应当为老年人、残疾人、抚恤优待对象等特殊群体提供更多便利服务，必要时提供代办服务、上门服务等。
-/

/- 一卡通应用场所对特殊群体提供必要的代办、上门等服务。特殊群体在一卡通应用场所办理有关事项，必要时应当获得代办、上门等服务。 -/
def additionalServiceRequired
    (cardApplicationVenue specialGroup necessary : Bool) : Bool :=
  cardApplicationVenue && specialGroup && necessary

theorem necessaryServiceAtCardVenue :
    additionalServiceRequired true true true = true := by decide

example : additionalServiceRequired true true false = false := by decide
example : additionalServiceRequired true false true = false := by decide
example : additionalServiceRequired false true true = false := by decide

/- 原文
第二十三条　国家机关、人民团体、事业单位有下列情形之一的，由上级机关或者主管部门依照职权责令改正，对直接负责的主管人员和其他直接责任人员依法予以处分；企业、社会组织有下列情形之一的，由县级以上人民政府人力资源社会保障行政部门责令改正：
（一）未按照一卡通应用目录开展相关应用和服务；
（二）违反本条例规定发放功能重复的卡、证或者二维码；
（三）未按照规定提供信息系统对接和业务数据支持。
-/

/- 违反一卡通目录、重复发放或对接支持规定的责令改正。三类违规任一成立即触发责令改正。国家机关、人民团体和事业单位由上级或主管部门责令改正，企业和社会组织由县级以上人社部门责令改正。 -/
inductive CorrectionAuthority where
  | superiorOrCompetentDepartment
  | countyOrHigherHumanResourcesDepartment
  deriving DecidableEq

def correctionAuthority
    (enterpriseOrSocialOrganization directoryBreach duplicateIssuanceBreach dataSupportBreach : Bool) :
    Option CorrectionAuthority :=
  if directoryBreach || duplicateIssuanceBreach || dataSupportBreach then
    if enterpriseOrSocialOrganization then some .countyOrHigherHumanResourcesDepartment
    else some .superiorOrCompetentDepartment
  else none

theorem enterpriseDuplicateIssuanceCorrection (directoryBreach dataSupportBreach : Bool) :
    correctionAuthority true directoryBreach true dataSupportBreach =
      some .countyOrHigherHumanResourcesDepartment := by
  cases directoryBreach <;> cases dataSupportBreach <;> decide

example : correctionAuthority false false false true =
    some .superiorOrCompetentDepartment := by decide
example : correctionAuthority true false false false = none := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区社会保障卡居民服务一卡通条例»
