import Std

/- 《苏州市生态补偿条例》
苏州市人民代表大会常务委员会 · 索引公布日 2014-06-05
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c66013072c
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州市生态补偿条例»

/- 原文
第九条　承担生态环境保护责任的下列组织和个人作为补偿对象，可以获得生态补偿：
（一）镇人民政府，街道办事处和县级市（区）人民政府其他派出机构（以下简称"镇人民政府（街道办事处）"）；
（二）村（居）民委员会；
（三）集体经济组织成员；
（四）县级市（区）人民政府批准可以获得生态补偿的其他组织（以下简称"其他组织"）。
-/

/- 承担生态环境保护责任的生态补偿对象。按列举主体及其他组织所需的县级市（区）人民政府批准，结合承担生态环境保护责任这一前提判断资格。 -/
inductive Recipient where
  | townshipGovernment | streetOffice | otherLocalGovernmentAgency
  | residentsCommittee | collectiveMember | otherOrganization
  deriving DecidableEq

def eligibleRecipient (protectsEnvironment localGovernmentApproval : Bool)
    (recipient : Recipient) : Bool :=
  protectsEnvironment && (decide (recipient ≠ .otherOrganization) || localGovernmentApproval)

theorem otherOrganizationNeedsApproval :
    eligibleRecipient true false .otherOrganization = false := by decide

example : eligibleRecipient true false .collectiveMember = true := by decide
example : eligibleRecipient false true .otherOrganization = false := by decide

/- 原文
第十九条　市、县级市（区）人民政府应当定期对本条例的实施情况进行检查，并向同级人民代表大会常务委员会报告，接受监督。
-/

/- 生态补偿条例实施情况的定期检查、报告和监督。检查市、县级市（区）人民政府是否定期检查、向同级人大常委会报告并接受监督。 -/
def implementationOversight (regularInspection sameLevelStandingCommitteeReport
    acceptsSupervision : Bool) : Bool :=
  regularInspection && sameLevelStandingCommitteeReport && acceptsSupervision

theorem reportToStandingCommitteeRequired :
    implementationOversight true false true = false := by decide

example : implementationOversight true true true = true := by decide
example : implementationOversight false true true = false := by decide

end LocalLaw.«江苏省».«苏州市».«苏州市生态补偿条例»
