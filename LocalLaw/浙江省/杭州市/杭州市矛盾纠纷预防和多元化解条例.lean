import Std

/- 《杭州市矛盾纠纷预防和多元化解条例》
杭州市人民代表大会常务委员会 · 索引公布日 2024-10-09，施行日 2024-12-01
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a7079e03835
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市矛盾纠纷预防和多元化解条例»

/- 原文
第三十二条　本市推动人民法院依法对适宜调解的矛盾纠纷，在立案前引导当事人通过人民调解、律师调解、商事调解等先行调解；当事人不同意调解或者经调解未达成协议的，人民法院对符合立案条件的应当及时立案。
-/

/- 第三十二条法院及时立案要求。对符合立案条件的纠纷，当事人不同意调解或者经调解未达成协议时，触发及时立案要求。 -/
def timelyFilingRequired
    (filingConditionsMet mediationRefused mediatedWithoutAgreement : Bool) : Bool :=
  filingConditionsMet && (mediationRefused || mediatedWithoutAgreement)

theorem eitherMediationOutcomeTriggersFiling :
    timelyFilingRequired true true false = true ∧
      timelyFilingRequired true false true = true := by
  decide

example : timelyFilingRequired true false true = true := by decide
example : timelyFilingRequired false true false = false := by decide
example : timelyFilingRequired true false false = false := by decide

/- 原文
第三十七条　和解协议、调解协议不得违反法律、法规规定，不得违背公序良俗，不得损害国家利益、社会公共利益和他人合法权益。依法达成的和解协议、调解协议，当事人应当自觉履行。调解组织应当引导、督促当事人履行约定的义务。
-/

/- 第三十七条第一句。和解协议和调解协议须同时满足法律法规、公序良俗和三类受保护利益的消极要求。 -/
def satisfiesAgreementRestrictions
    (violatesLaw violatesPublicOrder harmsStateInterests harmsPublicInterests
      harmsThirdPartyRights : Bool) : Bool :=
  !violatesLaw && !violatesPublicOrder && !harmsStateInterests &&
    !harmsPublicInterests && !harmsThirdPartyRights

theorem harmToThirdPartyRightsFailsAgreementCheck :
    satisfiesAgreementRestrictions false false false false true = false := by
  decide

example : satisfiesAgreementRestrictions false false false false false = true := by decide
example : satisfiesAgreementRestrictions false false false true false = false := by decide

end LocalLaw.«浙江省».«杭州市».«杭州市矛盾纠纷预防和多元化解条例»
