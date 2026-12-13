import Std

/- 《山西省行政执法条例》
山西省人民代表大会常务委员会 · 索引公布日 2019-07-31，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f8854c251b39
-/

namespace LocalLaw.«山西省».«本级».«山西省行政执法条例»

/- 原文
第十六条　行政执法机关应当通过政府网站及政务新媒体、办事大厅公示栏、服务窗口等向社会及时公示执法依据、执法权限、执法程序、执法结果、监督方式等有关行政执法信息，涉及国家秘密、商业秘密和个人隐私的除外。
-/

/- 执法信息及时公示与除外情形。应及时向社会公示有关行政执法信息，涉及国家秘密、商业秘密或个人隐私的除外 -/
def timelyDisclosureRequired (enforcementInformation stateSecret tradeSecret personalPrivacy : Bool) :
    Bool :=
  enforcementInformation && !(stateSecret || tradeSecret || personalPrivacy)

theorem disclosureExceptionApplies (information stateSecret tradeSecret privacy : Bool)
    (h : stateSecret = true ∨ tradeSecret = true ∨ privacy = true) :
    timelyDisclosureRequired information stateSecret tradeSecret privacy = false := by
  rcases h with h | h | h <;> simp [timelyDisclosureRequired, h]

example : timelyDisclosureRequired true false false false = true := by decide
example : timelyDisclosureRequired true false false true = false := by decide

/- 原文
第二十七条　行政执法机关作出重大执法决定前，应当进行法制审核，未经法制审核或者审核未通过的，不得作出决定。
行政执法机关应当根据前款规定，结合本行业、本部门实际，编制重大执法决定法制审核目录清单，并向社会公示。
-/

/- 重大执法决定前的法制审核。重大执法决定前应进行法制审核，未经审核或审核未通过均不得作出决定 -/
def clearsLegalReviewGate (major reviewedBeforeDecision passedReview : Bool) : Bool :=
  !major || (reviewedBeforeDecision && passedReview)

theorem majorDecisionRequiresPriorReview (reviewed passed : Bool)
    (h : clearsLegalReviewGate true reviewed passed = true) :
    reviewed = true ∧ passed = true := by
  simpa [clearsLegalReviewGate, Bool.and_eq_true] using h

example : clearsLegalReviewGate true true true = true := by decide
example : clearsLegalReviewGate true false true = false := by decide
example : clearsLegalReviewGate true true false = false := by decide

end LocalLaw.«山西省».«本级».«山西省行政执法条例»
