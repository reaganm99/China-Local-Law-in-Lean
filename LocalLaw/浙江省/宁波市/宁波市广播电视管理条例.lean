import Std

/- 《宁波市广播电视管理条例》
宁波市人民代表大会常务委员会 · 索引公布日 2018-04-28，施行日 2018-06-01
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163fbf75a157083
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市广播电视管理条例»

/- 原文
第三条　广播电视管理应当坚持为人民服务、为社会主义服务的方向，坚持正确的舆论导向，丰富人民群众精神文化生活，弘扬社会主义核心价值观。
-/

/- 广播电视管理的文化服务要求。将丰富群众精神文化生活与弘扬社会主义核心价值观作为同时适用的管理要求。 -/
def culturalServiceGoals (enrichPublicCulturalLife promoteCoreValues : Bool) : Bool :=
  enrichPublicCulturalLife && promoteCoreValues

theorem culturalServiceGoals_require_both (life values : Bool) :
    culturalServiceGoals life values = true ↔ life = true ∧ values = true := by
  cases life <;> cases values <;> decide

example : culturalServiceGoals true true = true := by decide
example : culturalServiceGoals true false = false := by decide
example : culturalServiceGoals false true = false := by decide

/- 原文
第二十八条　广播电视网络运营单位提供收费服务或者免费使用服务的，应当在合同期满前十五日内向用户作出明确提示，由用户确认是否延续服务。未经用户确认延续提供服务的，广播电视网络运营单位对延续提供的服务不得收取费用。
-/

/- 广播电视网络服务合同到期与续费。收费或免费使用服务都须在合同期满前十五日内明确提示，延续服务未经用户确认的不得收取费用。 -/
def timelyExpirationNotice (clear : Bool) (daysBeforeExpiration : Nat) : Prop :=
  clear = true ∧ 1 ≤ daysBeforeExpiration ∧ daysBeforeExpiration ≤ 15

def continuationChargeBar (continued userConfirmed : Bool) : Bool :=
  continued && !userConfirmed

theorem unconfirmedContinuation_bars_charge (confirmed : Bool) :
    continuationChargeBar true confirmed = true ↔ confirmed = false := by
  cases confirmed <;> decide

example : timelyExpirationNotice true 15 := by unfold timelyExpirationNotice; decide
example : ¬ timelyExpirationNotice true 16 := by unfold timelyExpirationNotice; decide
example : ¬ timelyExpirationNotice false 10 := by unfold timelyExpirationNotice; decide
example : continuationChargeBar true false = true := by decide
example : continuationChargeBar true true = false := by decide

end LocalLaw.«浙江省».«宁波市».«宁波市广播电视管理条例»
