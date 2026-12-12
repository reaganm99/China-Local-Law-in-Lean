import Std

/- 《宁波市居家养老服务条例》
宁波市人民代表大会 · 索引公布日 2018-04-28，施行日 2018-10-01
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fc42c47b70ec
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市居家养老服务条例»

/- 原文
第十六条　居家养老服务用房的设置，应当满足通风、采光、消防安全等条件，方便老年人出入。
-/

/- 所列设置条件。设置居家养老服务用房须兼具通风、采光、消防安全和便于老年人出入 -/
def premisesListedConditions (ventilation light fireSafety accessible : Bool) : Prop :=
  ventilation = true ∧ light = true ∧ fireSafety = true ∧ accessible = true

theorem premises_require_access {v l f a : Bool}
    (h : premisesListedConditions v l f a) : a = true :=
  h.2.2.2

example : premisesListedConditions true true true true := by
  unfold premisesListedConditions
  decide

example : ¬ premisesListedConditions true false true true := by
  unfold premisesListedConditions
  decide

/- 原文
第二十九条　居家养老服务机构使用水、电、燃气、有线电视、固定电话、宽带网络等，有关单位应当按照不高于居民用户标准收取费用。
前款规定的价格优惠政策适用于民政部门认定的居家养老服务机构，不适用于居家养老服务机构将房屋出租、出借给从事其他经营活动的单位或者个人。
-/

/- 收费优惠的适用和上限。经民政部门认定的机构适用居民收费上限，出租或出借给他人从事其他经营活动时排除优惠 -/
def coveredServiceCharge (recognized rentedForOtherBusiness lentForOtherBusiness : Bool)
    (charge residentialRate : Nat) : Prop :=
  recognized = true ∧ rentedForOtherBusiness = false ∧
    lentForOtherBusiness = false ∧ charge ≤ residentialRate

theorem eligible_charge_at_most_residential {r rent lend : Bool} {charge rate : Nat}
    (h : coveredServiceCharge r rent lend charge rate) : charge ≤ rate :=
  h.2.2.2

example : coveredServiceCharge true false false 20 20 := by
  unfold coveredServiceCharge
  decide

example : ¬ coveredServiceCharge true true false 19 20 := by
  unfold coveredServiceCharge
  decide

example : ¬ coveredServiceCharge true false false 21 20 := by
  unfold coveredServiceCharge
  decide

end LocalLaw.«浙江省».«宁波市».«宁波市居家养老服务条例»
