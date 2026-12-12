import Std

/- 《浙江省民营企业发展促进条例》
浙江省人民代表大会 · 索引公布日 2020-01-16，施行日 2020-02-01
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170e77b1e523720
-/

namespace LocalLaw.«浙江省».«本级».«浙江省民营企业发展促进条例»

/- 原文
第二条　本省行政区域内民营企业发展促进有关工作，适用本条例。
本条例所称民营企业，是指除国有独资企业、国有资本控股企业（以下统称国有企业）和外商投资企业以外依法设立的企业。
-/

/- 民营企业定义。依法设立且不属于国有独资、国有资本控股或外商投资企业 -/
def privateEnterprise (lawfullyEstablished stateSolelyOwned stateControlled foreignInvested : Bool) :
    Bool :=
  lawfullyEstablished && !stateSolelyOwned && !stateControlled && !foreignInvested

theorem stateControlledEnterpriseExcluded
    (lawfullyEstablished stateSolelyOwned foreignInvested : Bool) :
    privateEnterprise lawfullyEstablished stateSolelyOwned true foreignInvested = false := by
  simp [privateEnterprise]

example : privateEnterprise true false false false = true := by decide
example : privateEnterprise true false false true = false := by decide
example : privateEnterprise false false false false = false := by decide

/- 原文
第十二条　国家机关与民营企业在基础设施和公共服务领域开展合作的，应当在具体合作项目实施方案中，明确项目基本情况、民营企业回报机制、风险分担机制等事项，不得对民营企业设置不平等的条件。
-/

/- 国家机关与民营企业在基础设施和公共服务领域的合作项目实施方案。适用的合作项目应明确项目基本情况、民企回报机制和风险分担机制，并且不得设置不平等条件 -/
def cooperationViolatesPlanRule
    (covered basicDetails returnMechanism riskSharing unequalConditions : Bool) : Bool :=
  covered && (!basicDetails || !returnMechanism || !riskSharing || unequalConditions)

theorem coveredProjectRequiresRiskSharing (basicDetails returnMechanism unequalConditions : Bool) :
    cooperationViolatesPlanRule true basicDetails returnMechanism false unequalConditions = true := by
  simp [cooperationViolatesPlanRule]

example : cooperationViolatesPlanRule true true true true false = false := by decide
example : cooperationViolatesPlanRule true true true true true = true := by decide
example : cooperationViolatesPlanRule false false false false true = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省民营企业发展促进条例»
