import Std

/- 《保定市快递业促进条例》
保定市人民代表大会常务委员会 · 索引公布日 2022-08-01，施行日 2022-10-01
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315daaee1298a
-/

namespace LocalLaw.«河北省».«保定市».«保定市快递业促进条例»

/- 原文
第二十五条　经营快递业务的企业应当自觉遵守快递服务标准，在营业场所公示或者以其他方式向社会公布其服务种类、服务地域、服务时限、营业时间、资费标准、快件查询、损失赔偿、投诉处理等服务承诺事项。服务承诺事项发生变更的，应当及时发布服务提示公告。 
-/

/- 服务承诺公开及变更公告。营业场所公示和其他向社会公布方式均可满足公开义务，服务承诺变更时须及时发布提示公告 -/
def expressCommitmentDisclosure (atPremises otherwisePublic changed timelyNotice : Bool) : Bool :=
  (atPremises || otherwisePublic) && (!changed || timelyNotice)

theorem onSiteDisclosureCannotReplaceChangeNotice (atPremises otherwisePublic : Bool) :
    expressCommitmentDisclosure atPremises otherwisePublic true false = false := by
  simp [expressCommitmentDisclosure]

example : expressCommitmentDisclosure false true true true = true := by decide
example : expressCommitmentDisclosure false false false false = false := by decide

/- 原文
第三十四条　快件延误、丢失、损毁或者内件短少的，对保价的快件，应当按照经营快递业务的企业与寄件人约定的保价规则确定赔偿责任；对未保价的快件，依照民事法律的有关规定确定赔偿责任。
鼓励保险公司开发快件损失赔偿责任险种，鼓励经营快递业务的企业投保。
-/

/- 第一款赔偿责任依据。快件延误、丢失、损毁或者内件短少时，保价快件适用约定保价规则，未保价快件依民事法律有关规定确定赔偿责任 -/
inductive ParcelClaimEvent where
  | delay | loss | damage | contentsShort
  deriving DecidableEq

inductive ParcelLiabilityBasis where
  | agreedDeclaredValueRules | civilLaw
  deriving DecidableEq

def parcelLiabilityBasis (event : Option ParcelClaimEvent) (insured : Bool) :
    Option ParcelLiabilityBasis :=
  event.map fun _ => if insured then .agreedDeclaredValueRules else .civilLaw

theorem insuredAndUninsuredBasesDiffer (event : ParcelClaimEvent) :
    parcelLiabilityBasis (some event) true ≠ parcelLiabilityBasis (some event) false := by
  simp [parcelLiabilityBasis]

example : parcelLiabilityBasis (some .delay) true = some .agreedDeclaredValueRules := by decide
example : parcelLiabilityBasis (some .contentsShort) false = some .civilLaw := by decide
example : parcelLiabilityBasis none true = none := by decide

end LocalLaw.«河北省».«保定市».«保定市快递业促进条例»


/- 《保定市快递业促进条例》
保定市人民代表大会常务委员会 · 索引公布日 2022-08-01，施行日 2022-10-01
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315daaee1298a
-/

namespace LocalLaw.«河北省».«保定市».«保定市快递业促进条例».Extra37

/- 原文
第三十七条　经营快递业务的企业应当遵守国家关于禁止寄递或者限制寄递物品的规定，建立并严格执行实名收寄、收寄验视、安全检查等安全制度。 
-/

/- 管理义务。快递经营企业须遵守国家禁限寄规定并执行实名收寄、验视和安全检查制度。 -/
def courierCompliance37 (courierEnterprise prohibitedOrRestrictedItemsRules realNameSystem acceptanceInspectionSystem securitySystem : Bool) : Bool := courierEnterprise && prohibitedOrRestrictedItemsRules && realNameSystem && acceptanceInspectionSystem && securitySystem
theorem courierCompliance37Positive : courierCompliance37 true true true true true = true := rfl
example : courierCompliance37 true true true true true = true := rfl
example : courierCompliance37 true true false true true = false := rfl

/- 原文
第四十五条　国家安全机关、公安机关为维护国家安全和侦查犯罪活动，需要依法开展执法活动的，经营快递业务的企业应当提供技术支持和协助。
-/

/- 适用主体和条件。国家安全或公安机关为法定目的依法执法需要时，快递企业负协助义务。 -/
def courierLawfulAssistance45 (courierEnterprise stateSecurityAgency policeAgency nationalSecurity crimeInvestigation lawfulEnforcementNeeded : Bool) : Bool := courierEnterprise && (stateSecurityAgency || policeAgency) && (nationalSecurity || crimeInvestigation) && lawfulEnforcementNeeded
theorem courierLawfulAssistance45Positive : courierLawfulAssistance45 true false true false true true = true := rfl
example : courierLawfulAssistance45 true false true false true true = true := rfl
example : courierLawfulAssistance45 true false true false true false = false := rfl

end LocalLaw.«河北省».«保定市».«保定市快递业促进条例».Extra37
