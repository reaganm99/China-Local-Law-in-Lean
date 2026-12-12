import Std

/- 《广西壮族自治区高新技术产业开发区条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2025-11-27，施行日 2025-11-27
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b074713004530
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区高新技术产业开发区条例»

/- 原文
第八条　申请设立自治区高新区应当具备以下条件：
（一）高新区产业发展定位为高新技术产业和战略性新兴产业；
（二）具有高新区发展所必需的土地资源；
（三）具备支撑高新区发展的高等院校、科研院所、科技人才等创新资源；
（四）具有一定数量的高新技术企业；
（五）具有培养创新创业人才，培育创新型企业的科技企业孵化体系；
（六）国家和自治区关于设立高新区的其他条件。
-/

/- 自治区高新区设立申请条件。申请应同时满足产业定位、土地资源、创新资源、高新技术企业数量、科技企业孵化体系及国家和自治区其他条件。 -/
def meetsZoneEstablishmentConditions
    (industry land innovation enterpriseCount incubation otherConditions : Bool) : Bool :=
  industry && land && innovation && enterpriseCount && incubation && otherConditions

theorem missingIncubationFailsEstablishmentConditions :
    meetsZoneEstablishmentConditions true true true true false true = false := by decide

example : meetsZoneEstablishmentConditions true true true true true true = true := by decide
example : meetsZoneEstablishmentConditions true true true true true false = false := by decide

/- 原文
第二十五条　技术成果可以作为无形资产作资入股。以技术成果作价出资占企业注册资本的比例，可以由出资各方协商确定，但属于公司制企业的，依照《中华人民共和国公司法》的有关规定执行。
-/

/- 技术成果作价出资比例的适用规则。技术成果可作为无形资产入股。以技术成果作价出资时，公司制企业的出资比例适用公司法有关规定，其余可由出资各方协商确定。 -/
inductive ContributionRatioRule where
  | partyAgreement | companyLaw
  deriving DecidableEq

def contributionRatioRule (technologyContribution company : Bool) :
    Option ContributionRatioRule :=
  if technologyContribution then
    some (if company then .companyLaw else .partyAgreement)
  else none

theorem companyContributionFollowsCompanyLaw :
    contributionRatioRule true true = some .companyLaw := by decide

example : contributionRatioRule true false = some .partyAgreement := by decide
example : contributionRatioRule false true = none := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区高新技术产业开发区条例»
