import Std

/- 《湘西土家族苗族自治州物业管理若干规定》
湘西土家族苗族自治州人民代表大会常务委员会 · 索引公布日 2026-01-29，施行日 2026-03-01
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c4181157f358c
-/

namespace LocalLaw.«湖南省».«湘西土家族苗族自治州».«湘西土家族苗族自治州物业管理若干规定»

/- 原文
第四条　有下列情形之一的，街道办事处、乡镇人民政府应当组建物业管理委员会：
（一）暂不具备召开业主大会条件的；
（二）具备成立业主大会条件，但是确有困难未成立的；
（三）业主大会未能选举产生业主委员会的；
（四）业主委员会不能正常履职的。
物业管理委员会作为临时机构，由居（村）民委员会、业主代表组成，负责组织业主共同决定物业管理事项，推动召开业主大会、选举产生业主委员会，物业管理委员会自业主委员会产生之日起解散。
-/

/- 临时物业管理委员会。四种情形任一触发组建义务 -/
def mustFormPropertyCommittee (cannotConvene eligibleButBlocked electionFailed cannotPerform : Bool) : Bool :=
  cannotConvene || eligibleButBlocked || electionFailed || cannotPerform

theorem formation_when_meeting_unavailable (blocked failed impaired : Bool) :
    mustFormPropertyCommittee true blocked failed impaired = true := by
  rfl

example : mustFormPropertyCommittee false false true false = true := by decide
example : mustFormPropertyCommittee false false false false = false := by decide

/- 原文
第十三条　业主应当履行按照约定支付物业服务费义务，业主违反约定逾期未支付物业服务费的，物业服务企业可以催告其在合理期限内支付；合理期限届满仍不支付的，物业服务企业可以提起诉讼或者申请仲裁。
-/

/- 物业服务费争议。催告给予合理期限，期限届满仍未支付可诉讼或仲裁 -/
def mayLitigateOrArbitrate (overdueUnderAgreement reasonablePeriodExpired stillUnpaid : Bool) : Bool :=
  overdueUnderAgreement && reasonablePeriodExpired && stillUnpaid

theorem remedies_require_expired_payment_period (overdue unpaid : Bool) :
    mayLitigateOrArbitrate overdue false unpaid = false := by
  cases overdue <;> rfl

example : mayLitigateOrArbitrate true true true = true := by decide
example : mayLitigateOrArbitrate true true false = false := by decide

end LocalLaw.«湖南省».«湘西土家族苗族自治州».«湘西土家族苗族自治州物业管理若干规定»
