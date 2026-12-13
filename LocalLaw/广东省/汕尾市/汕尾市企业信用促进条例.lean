import Std

/- 《汕尾市企业信用促进条例》
汕尾市人民代表大会常务委员会 · 索引公布日 2021-10-09，施行日 2021-12-01
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1b6454427a6
-/

namespace LocalLaw.«广东省».«汕尾市».«汕尾市企业信用促进条例»

/- 原文
第十六条　企业市场信用信息可以通过依法公开、企业主动公开的方式进行披露，也可以通过市场信用服务机构依法提供或者约定的其他方式进行披露，但涉及国家秘密、商业秘密、个人隐私的企业信用信息除外。
-/

/- 企业市场信用信息披露途径及例外。披露须有列举途径，且信息不得涉及国家秘密、商业秘密或个人隐私。 -/
inductive DisclosureRoute where
  | lawfulPublication | voluntaryEnterprisePublication | lawfulCreditService
  | agreedOtherRoute | other

def mayDisclose (route : DisclosureRoute)
    (stateSecret tradeSecret personalPrivacy : Bool) : Bool :=
  !(stateSecret || tradeSecret || personalPrivacy) &&
    match route with
    | .lawfulPublication | .voluntaryEnterprisePublication
    | .lawfulCreditService | .agreedOtherRoute => true
    | .other => false

theorem tradeSecretBlocksVoluntaryDisclosure (stateSecret personalPrivacy : Bool) :
    mayDisclose .voluntaryEnterprisePublication stateSecret true personalPrivacy = false := by
  simp [mayDisclose]

example : mayDisclose .lawfulCreditService false false false = true := by decide
example : mayDisclose .agreedOtherRoute false false true = false := by decide

/- 原文
第二十二条　企业可以依法查询自己的信用评价，发现信用评价不当的，有权提出异议并请求更正或者删除。
市发展改革主管部门应当在收到企业异议申请后及时核查，经核查属实的，应当立即更正或者删除。
-/

/- 企业信用评价异议及核查处理。收到企业异议申请后应及时核查，核查属实后应立即更正或者删除。 -/
inductive HandlingDuty where
  | none | promptReview | immediateCorrectionOrDeletion
  deriving DecidableEq

def objectionHandlingDuty (applicationReceived verified : Bool) : HandlingDuty :=
  if applicationReceived then
    if verified then .immediateCorrectionOrDeletion else .promptReview
  else .none

theorem verifiedObjectionTriggersImmediateRemedy :
    objectionHandlingDuty true true = .immediateCorrectionOrDeletion := by decide

example : objectionHandlingDuty true false = .promptReview := by decide
example : objectionHandlingDuty false false = .none := by decide

/- 原文
第二十七条　鼓励行业协会加强行业信用管理建设，与市场信用服务机构进行合作，开展业内信用等级分类和信用评价，依据组织章程对守信企业采取提升会员级别等激励措施，对失信企业采取业内警告、业内通报批评、公开谴责、不予接纳等惩戒措施。
-/

/- 依据组织章程的行业信用措施。对守信企业列举提升会员级别的激励措施，对失信企业列举警告、通报批评、公开谴责和不予接纳的惩戒措施。 -/
inductive IndustryMeasure where
  | membershipUpgrade | industryWarning | industryCriticism | publicCondemnation | refusalOfAdmission

def listedCharterMeasure (charterBasis trustworthy : Bool) (measure : IndustryMeasure) : Bool :=
  charterBasis &&
    match measure with
    | .membershipUpgrade => trustworthy
    | .industryWarning | .industryCriticism | .publicCondemnation | .refusalOfAdmission =>
      !trustworthy

theorem warningListedForUntrustworthyEnterprise :
    listedCharterMeasure true false .industryWarning = true := by decide

example : listedCharterMeasure true true .membershipUpgrade = true := by decide
example : listedCharterMeasure false false .industryWarning = false := by decide

end LocalLaw.«广东省».«汕尾市».«汕尾市企业信用促进条例»
