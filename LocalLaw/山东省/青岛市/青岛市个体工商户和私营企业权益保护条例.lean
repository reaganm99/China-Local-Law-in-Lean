import Std

/- 《青岛市个体工商户和私营企业权益保护条例》
青岛市人民代表大会常务委员会 · 索引公布日 2010-11-25
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284682eb05a0
-/

namespace LocalLaw.«山东省».«青岛市».«青岛市个体工商户和私营企业权益保护条例»

/- 原文
第二十条　个体工商户和私营企业有权拒绝非法的收费、罚款和各种摊派行为。
向个体工商户和私营企业发行有价证券、报刊和书籍等,应当遵循自愿原则,禁止以摊派等方式强迫其购买或订阅。
向个体工商户和私营企业收费的部门或单位,应当持有物价部门核发的收费许可证;收费时收费人员应当出示收费员证和出具财政部门统一印制的收费票据,并按照规定在缴费登记卡上登记。
-/

/- 第三款向个体工商户和私营企业收费的凭证与登记要求。收费部门或单位应持有物价部门核发的许可证。收费人员应出示收费员证、出具财政部门统一印制的票据，并按规定在缴费登记卡上登记。 -/
def chargingFormalitiesMet (hasPriceAuthorityPermit showsCollectorCredential
    issuesFinanceDepartmentReceipt recordsOnPaymentCardAsRequired : Bool) : Bool :=
  hasPriceAuthorityPermit && showsCollectorCredential &&
    issuesFinanceDepartmentReceipt && recordsOnPaymentCardAsRequired

theorem chargingFormalitiesRequireEachCondition (permit credential receipt entry : Bool)
    (h : chargingFormalitiesMet permit credential receipt entry = true) :
    permit = true ∧ credential = true ∧ receipt = true ∧ entry = true := by
  cases permit <;> cases credential <;> cases receipt <;> cases entry <;>
    simp_all [chargingFormalitiesMet]

example : chargingFormalitiesMet true true true true = true := by decide
example : chargingFormalitiesMet true true false true = false := by decide
example : chargingFormalitiesMet true true true false = false := by decide

/- 原文
第二十一条　除法律、法规规定的外,对个体工商户和私营企业进行的各类评比、升级、达标、鉴定、考试、考核等活动,应当以明示的方式告知其自愿参加。
-/

/- 评比、升级、达标、鉴定、考试、考核等活动的自愿参加告知。对个体工商户和私营企业进行所列活动，除法律、法规规定的情形外，应明示告知自愿参加。 -/
def expressVoluntarinessNoticeRequired (coveredParticipant coveredActivity
    exceptionProvidedByLawOrRegulation : Bool) : Bool :=
  coveredParticipant && coveredActivity && !exceptionProvidedByLawOrRegulation

theorem statutoryExceptionExcludesVoluntarinessNoticeRequirement
    (participant activity : Bool) :
    expressVoluntarinessNoticeRequired participant activity true = false := by
  simp [expressVoluntarinessNoticeRequired]

example : expressVoluntarinessNoticeRequired true true false = true := by decide
example : expressVoluntarinessNoticeRequired true true true = false := by decide
example : expressVoluntarinessNoticeRequired true false false = false := by decide

end LocalLaw.«山东省».«青岛市».«青岛市个体工商户和私营企业权益保护条例»


/- 《青岛市个体工商户和私营企业权益保护条例》
青岛市人民代表大会常务委员会 · 索引公布日 2010-11-25
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284682eb05a0
-/

namespace LocalLaw.«山东省».«青岛市».«青岛市个体工商户和私营企业权益保护条例».Extra18

/- 原文
第十八条　私营企业可以依照有关规定取得进出口经营权,可以与已经取得进出口经营权的企业联营或以委托代理等方式开展外贸业务。
-/

/- 私营企业外贸经营渠道。私营企业可依法取得进出口权，亦可同有进出口权企业联营或委托代理 -/
def privateEnterpriseForeignTradeRoutes (privateEnterprise lawfulOwnTradeAuthorization authorizedTradePartner jointOperation entrustedAgency : Bool) : Bool :=
  privateEnterprise && (lawfulOwnTradeAuthorization || (authorizedTradePartner && (jointOperation || entrustedAgency)))

theorem privateEnterpriseForeignTradeRoutesBoundary :
    privateEnterpriseForeignTradeRoutes true true true true true = true ∧ privateEnterpriseForeignTradeRoutes false true true true true = false := by decide

example : privateEnterpriseForeignTradeRoutes true true true true true = true := by decide
example : privateEnterpriseForeignTradeRoutes false true true true true = false := by decide

end LocalLaw.«山东省».«青岛市».«青岛市个体工商户和私营企业权益保护条例».Extra18
