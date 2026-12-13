import Std

/- 《吉林市旅游条例》
吉林市人民代表大会常务委员会 · 索引公布日 2007-01-31，施行日 2007-04-01
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a458a8fda40d5
-/

namespace LocalLaw.«吉林省».«吉林市».«吉林市旅游条例»

/- 原文
第四十九条　旅游经营者对旅游活动中可能危及旅游者人身和财产安全的情况，应当事先向旅游者做出真实说明和明确警示。
-/

/- 旅游经营者在可能危及旅游者人身或财产安全的活动中的事前告知。可能危及人身或财产安全时，经营者须事先真实说明并明确警示。 -/
def article49Notice (personalRisk propertyRisk truthfulEarly clearEarly : Bool) : Bool :=
  !(personalRisk || propertyRisk) || (truthfulEarly && clearEarly)

theorem article49_warning_met (personalRisk propertyRisk truthfulEarly clearEarly : Bool)
    (risk : personalRisk = true ∨ propertyRisk = true)
    (explanation : truthfulEarly = true) (warning : clearEarly = true) :
    article49Notice personalRisk propertyRisk truthfulEarly clearEarly = true := by
  rcases risk with h | h <;> simp [article49Notice, h, explanation, warning]

example : article49Notice false true true true = true := by decide
example : article49Notice true false true false = false := by decide

/- 原文
第五十一条　旅游景区、景点管理机构对具有一定危险性的区域或者项目应当设立明显的提示或者警示标志，并设置必要的安全保护设施。
-/

/- 旅游景区、景点管理机构对具有一定危险性的区域或项目的管理。具有一定危险性的区域或项目须有明显提示或警示标志，并有必要的安全保护设施。 -/
def article51Measures (dangerousArea dangerousActivity visibleNotice visibleWarning
    facilities : Bool) : Bool :=
  !(dangerousArea || dangerousActivity) || ((visibleNotice || visibleWarning) && facilities)

theorem article51_requires_facilities
    (dangerousArea dangerousActivity visibleNotice visibleWarning facilities : Bool)
    (risk : dangerousArea = true ∨ dangerousActivity = true)
    (missing : facilities = false) :
    article51Measures dangerousArea dangerousActivity visibleNotice visibleWarning facilities = false := by
  rcases risk with h | h <;> simp [article51Measures, h, missing]

example : article51Measures true false false true true = true := by decide
example : article51Measures false true true false false = false := by decide

end LocalLaw.«吉林省».«吉林市».«吉林市旅游条例»
