import Std

/- 《丽水市物业管理条例》
丽水市人民代表大会常务委员会 · 索引公布日 2026-01-07，施行日 2026-01-07
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdabead5a4c85
-/

namespace LocalLaw.«浙江省».«丽水市».«丽水市物业管理条例»

/- 原文
第二十条　业主大会可以设立业主委员会候补委员，候补委员人数不得超过业主委员会委员人数的百分之五十，其选举产生规则、任职资格和职务终止规则与委员相同。
业主委员会委员出缺时，由候补委员按照得票多少依次递补并予以公示，同时向县（市、区）物业主管部门备案。
当按照前款规定递补后，业主委员会委员人数低于原有人数的百分之五十的，应当报告街道办事处、乡（镇）人民政府按照本条例规定的换届改选程序重新选举业主委员会。
-/

/- 候补委员递补与重新选举。候补委员不得超过委员人数的一半；依法递补后不足原人数一半时应报告并依换届程序重新选举 -/
def alternateCountAllowed (alternates members : Nat) : Prop :=
  2 * alternates ≤ members

def reelectionRequired (successionCompleted : Prop) (remaining original : Nat) : Prop :=
  successionCompleted ∧ 2 * remaining < original

theorem noReelectionAtHalf (completed : Prop) (remaining original : Nat)
    (h : 2 * remaining = original) : ¬ reelectionRequired completed remaining original := by
  intro trigger
  exact (Nat.lt_irrefl original) (h ▸ trigger.2)

example : alternateCountAllowed 2 5 := by unfold alternateCountAllowed; decide
example : ¬ alternateCountAllowed 3 5 := by unfold alternateCountAllowed; decide
example : reelectionRequired True 2 5 := by unfold reelectionRequired; decide
example : ¬ reelectionRequired True 3 6 := by unfold reelectionRequired; decide

/- 原文
第四十一条　前期物业服务合同签订之日至业主签署商品房交接单当月的物业服务费由建设单位承担；业主签署商品房交接单次月起，发生的物业服务费由业主承担；业主无正当理由拒不收房的，自商品房统一交付之日次月起，发生的物业服务费由业主承担。当事人另有约定的，从其约定。
业主应当按照物业服务合同约定按时交纳物业服务费。物业服务人已经按照约定和有关规定提供服务的，业主不得以未接受或者无需接受相关物业服务为由拒绝支付物业费。
-/

/- 物业服务费承担起算。当事人有其他约定时从其约定；否则业主签署交接单或无正当理由拒收时，分别从签署或统一交付的次月起承担 -/
inductive FeePayer where
  | developer
  | owner
  deriving DecidableEq

inductive HandoverTrigger where
  | signed (month : Nat)
  | refusedWithoutCause (uniformDeliveryMonth : Nat)

def feePayerForMonth (month : Nat) (trigger : HandoverTrigger)
    (agreement : Option FeePayer) : FeePayer :=
  match agreement with
  | some payer => payer
  | none =>
    let triggerMonth := match trigger with
      | .signed signedMonth => signedMonth
      | .refusedWithoutCause deliveryMonth => deliveryMonth
    if triggerMonth < month then .owner else .developer

theorem feeAgreementControls (month : Nat) (trigger : HandoverTrigger) (payer : FeePayer) :
    feePayerForMonth month trigger (some payer) = payer := rfl

example : feePayerForMonth 8 (.signed 8) none = .developer := rfl
example : feePayerForMonth 9 (.signed 8) none = .owner := rfl
example : feePayerForMonth 9 (.refusedWithoutCause 8) none = .owner := rfl
example : feePayerForMonth 9 (.refusedWithoutCause 8) (some .developer) = .developer := rfl

end LocalLaw.«浙江省».«丽水市».«丽水市物业管理条例»
