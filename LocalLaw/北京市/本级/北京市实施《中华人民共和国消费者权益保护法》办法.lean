import Std

/-
《北京市实施《中华人民共和国消费者权益保护法》办法》 · 1995年6月8日通过，1997年9月5日修正，1998年1月1日起施行
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855e0e6153e
-/

namespace LocalLaw.«北京市».«消费者权益保护办法»

/- 原文
第七条　实行保修的商品，在保修期内没有保修点或者保修点已经撤销的，商品的销售者应当按照消费者的要求负责修理、更换或者退货。
-/

inductive WarrantyPoint where
  | absent
  | withdrawn
  | operating

/- 已提出修理、更换或者退货要求。返回是否触发本条所定的销售者义务。 -/
def sellerHandlesWarrantyClaim (covered withinPeriod : Bool) (point : WarrantyPoint) : Bool :=
  covered && withinPeriod &&
    match point with
    | .absent | .withdrawn => true
    | .operating => false

theorem sellerDutyWithoutWarrantyPoint (point : WarrantyPoint) :
    sellerHandlesWarrantyClaim true true point = true ↔
      point = .absent ∨ point = .withdrawn := by
  cases point <;> simp [sellerHandlesWarrantyClaim]

example : sellerHandlesWarrantyClaim true true .withdrawn = true := by decide
example : sellerHandlesWarrantyClaim true false .withdrawn = false := by decide
example : sellerHandlesWarrantyClaim true true .operating = false := by decide

/- 原文
第十条　因商品存在质量问题，消费者要求退货的，遇价格下降时，按原价格退还货款；价格上涨时，按新价格退还货款。法律、法规另有规定或者当事人双方另有约定的除外。
-/

/- 已确认商品存在质量问题且消费者要求退货。价格使用同一最小货币单位。
   none 表示本条默认计算规则因法律、法规规定或双方约定而让位。 -/
def defaultRefund (original current : Nat) (otherLaw otherAgreement : Bool) : Option Nat :=
  if otherLaw || otherAgreement then none
  else some (if original < current then current else original)

theorem defaultRefundWhenPriceChanges (original current : Nat) :
    (current < original → defaultRefund original current false false = some original) ∧
    (original < current → defaultRefund original current false false = some current) := by
  constructor
  · intro h
    simp [defaultRefund, Nat.not_lt_of_ge (Nat.le_of_lt h)]
  · intro h
    simp [defaultRefund, h]

example : defaultRefund 100 120 false false = some 120 := by decide
example : defaultRefund 100 80 false false = some 100 := by decide
example : defaultRefund 100 120 true false = none := by decide
example : defaultRefund 100 120 false true = none := by decide

/- 原文
第十二条　从事服务业的经营者，应当明示服务项目，标明服务价格，保证服务质量。

从事服务业的经营者在提供服务的过程中给消费者造成损失的，应当赔偿消费者受到的直接损失。
-/

inductive ServiceLoss where
  | direct
  | indirect

/- 对象为从事服务业的经营者。causedDuringService 表示提供服务时给消费者造成该损失。 -/
def mustCompensateServiceLoss (causedDuringService : Bool) (loss : ServiceLoss) : Bool :=
  causedDuringService &&
    match loss with
    | .direct => true
    | .indirect => false

theorem directLossIsCompensable (causedDuringService : Bool) (loss : ServiceLoss) :
    mustCompensateServiceLoss causedDuringService loss = true ↔
      causedDuringService = true ∧ loss = .direct := by
  cases causedDuringService <;> cases loss <;> simp [mustCompensateServiceLoss]

example : mustCompensateServiceLoss true .direct = true := by decide
example : mustCompensateServiceLoss true .indirect = false := by decide
example : mustCompensateServiceLoss false .direct = false := by decide

end LocalLaw.«北京市».«消费者权益保护办法»
