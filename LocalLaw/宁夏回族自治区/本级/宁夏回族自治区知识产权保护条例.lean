import Std

/- 《宁夏回族自治区知识产权保护条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2024-09-26，施行日 2024-11-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1f545d26c85
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区知识产权保护条例»

/- 原文
第二十三条　知识产权纠纷经负有知识产权管理职责的部门和依法设立的调解组织调解达成调解协议的，双方当事人可以自调解协议生效之日起三十日内共同向有管辖权的人民法院申请司法确认，人民法院应当依法予以审查，并作出是否确认的决定。
-/

/- 调解协议司法确认申请。符合法定调解来源的协议生效后，双方可在三十日内共同向有管辖权的法院申请。 -/
def mayApplyForConfirmation (qualifiedAgreement jointFiling competentCourt : Bool)
    (elapsedDays : Nat) : Bool :=
  qualifiedAgreement && jointFiling && competentCourt && decide (elapsedDays ≤ 30)

theorem jointConfirmationOnDayThirty :
    mayApplyForConfirmation true true true 30 = true := by decide

example : mayApplyForConfirmation true true true 31 = false := by decide
example : mayApplyForConfirmation true false true 10 = false := by decide

/- 原文
第五十七条　负有知识产权管理职责的部门在查处知识产权侵权案件时，当事人达成和解协议或者调解协议并实际履行，且不损害第三方合法权益的，可以依法从轻或者减轻行政处罚；违法行为轻微并及时改正，没有造成危害后果的，不予行政处罚。
-/

/- 知识产权侵权案件的处罚裁量。和解或调解协议实际履行且不损害第三方合法权益时，可依法从轻或减轻处罚。轻微违法及时改正且无危害后果时不予处罚。 -/
def agreementMitigation (settled mediated performed thirdPartyHarmed : Bool) : Bool :=
  (settled || mediated) && performed && !thirdPartyHarmed

def noAdministrativePenalty (minor timelyCorrection harmfulConsequences : Bool) : Bool :=
  minor && timelyCorrection && !harmfulConsequences

theorem thirdPartyHarmPrecludesAgreementMitigation (settled mediated performed : Bool) :
    agreementMitigation settled mediated performed true = false := by
  cases settled <;> cases mediated <;> cases performed <;> decide

example : agreementMitigation false true true false = true := by decide
example : agreementMitigation true false false false = false := by decide
example : noAdministrativePenalty true true false = true := by decide
example : noAdministrativePenalty true false false = false := by decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区知识产权保护条例»
