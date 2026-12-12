import Std

/- 《江苏省促进科技成果转化条例》
江苏省人民代表大会常务委员会 · 索引公布日 2025-11-27，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71fc8bca4533
-/

namespace LocalLaw.«江苏省».«本级».«江苏省促进科技成果转化条例»

/- 原文
第三十一条　利用财政性资金设立的研究开发机构、高等学校等单位对职务科技成果转化中，通过接受企业、社会组织委托等市场化方式取得的技术开发、技术咨询、技术服务等科研项目，经技术合同认定登记的，可以按照国家有关规定对做出重要贡献的人员给予奖励。
-/

/- 职务科技成果转化的市场化科研项目。财政设立单位在项目以市场化方式取得并经技术合同认定登记后，可以按国家规定奖励重要贡献人员。 -/
def marketResearchRewardEligible (publiclyEstablished marketAcquired contractRegistered significantContribution nationalRulesMet : Bool) : Bool :=
  publiclyEstablished && marketAcquired && contractRegistered && significantContribution && nationalRulesMet

theorem marketRewardRequiresRegistrationAndContribution
    (publiclyEstablished marketAcquired contractRegistered significantContribution nationalRulesMet : Bool)
    (eligible : marketResearchRewardEligible publiclyEstablished marketAcquired contractRegistered significantContribution nationalRulesMet = true) :
    contractRegistered = true ∧ significantContribution = true := by
  cases publiclyEstablished <;> cases marketAcquired <;> cases contractRegistered <;>
    cases significantContribution <;> cases nationalRulesMet <;>
    simp_all [marketResearchRewardEligible]

example : marketResearchRewardEligible true true true true true = true := rfl
example : marketResearchRewardEligible true true false true true = false := rfl

/- 原文
第五十一条　利用财政性资金设立的研究开发机构、高等学校的科技人员，在履行岗位职责、完成本职工作、不发生利益冲突的前提下，经所在单位同意，可以按照规定从事兼职工作获得合法收入。技术开发、技术咨询、技术服务等活动的奖酬金提取，按照科技成果转化有关规定执行。
利用财政性资金设立的研究开发机构、高等学校等单位应当建立制度规定或者与科技人员约定离岗、挂职、兼职从事科技成果转化活动的相关权利和义务。
-/

/- 财政性资金设立的研究开发机构、高等学校的科技人员兼职。履行岗位职责、完成本职工作、没有利益冲突并经本单位同意时，可以按规定兼职取得合法收入。 -/
def paidPartTimeEligible (coveredPersonnel dutiesFulfilled workCompleted conflict employerConsents rulesMet : Bool) : Bool :=
  coveredPersonnel && dutiesFulfilled && workCompleted && !conflict && employerConsents && rulesMet

theorem conflictPrecludesPartTimeEligibility
    (coveredPersonnel dutiesFulfilled workCompleted employerConsents rulesMet : Bool) :
    paidPartTimeEligible coveredPersonnel dutiesFulfilled workCompleted true employerConsents rulesMet = false := by
  simp [paidPartTimeEligible]

example : paidPartTimeEligible true true true false true true = true := rfl
example : paidPartTimeEligible true true true false false true = false := rfl

end LocalLaw.«江苏省».«本级».«江苏省促进科技成果转化条例»
