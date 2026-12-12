import Std

/- 《江苏省就业促进条例》
江苏省人民代表大会 · 索引公布日 2022-01-23，施行日 2022-05-01
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f005b55a117e9
-/

namespace LocalLaw.«江苏省».«本级».«江苏省就业促进条例»

/- 原文
第十六条　县级以上地方人民政府建立公共投资和重大项目带动就业的评估机制，在规划编制、投资审批、资金安排、项目管理时，把增加就业岗位和优化人力资源配置作为评价项目的重要指标。在审批政府投资项目和重大基础设施项目、申请和安排财政资金时，同等条件下优先安排就业带动能力强和就业质量高的项目。
-/

/- 同等条件下项目安排的就业优先。在条文列明的项目审批和财政资金安排情形下，同等条件下优先安排就业带动能力强且就业质量高的项目。 -/
def qualifiesForEmploymentPriority (covered comparable strongJobs qualityJobs : Bool) : Bool :=
  covered && comparable && strongJobs && qualityJobs

theorem employmentQualityRequired :
    qualifiesForEmploymentPriority true true true false = false := by decide

example : qualifiesForEmploymentPriority true true true true = true := by decide
example : qualifiesForEmploymentPriority true false true true = false := by decide

/- 原文
第四十八条　国家机关、事业单位和国有企业招用人员，不得将毕业院校、国（境）外学习经历、学习方式（全日制和非全日制）等作为限制性条件，国家另有规定的除外。
经过国家学历学位认证的留学回国高校毕业生，同等享受本省给予高校毕业生的就业创业政策。
-/

/- 特定主体招聘条件及留学回国毕业生政策。国家机关、事业单位和国有企业招聘不得将列举的学习经历等设为限制性条件，国家另有规定的除外。留学回国高校毕业生经国家学历学位认证，同等享受省高校毕业生就业创业政策。 -/
def hiringRestrictionProhibited (coveredEmployer listedRestriction nationalException : Bool) : Bool :=
  coveredEmployer && listedRestriction && !nationalException

def equalGraduatePolicyApplies (returningGraduate credentialCertified : Bool) : Bool :=
  returningGraduate && credentialCertified

theorem listedRestrictionProhibited :
    hiringRestrictionProhibited true true false = true := by decide

example : hiringRestrictionProhibited true true true = false := by decide
example : equalGraduatePolicyApplies true true = true := by decide
example : equalGraduatePolicyApplies true false = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省就业促进条例»
