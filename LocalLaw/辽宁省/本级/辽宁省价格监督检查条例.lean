import Std

/- 《辽宁省价格监督检查条例》
辽宁省人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612869056a27ab
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869056a27ab
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省价格监督检查条例»

/- 原文
第九条　财政、税务、工商、质监、审计、公安、监察等行政管理部门和银行，应当按照各自职责配合价格主管部门查处价格违法行为。
-/

/- 普通协作职责。财政、税务、工商、质监、审计、监察部门及银行在各自职责范围内配合价格主管部门查处价格违法行为。 -/
inductive PriceCooperator where
  | finance | taxation | commerce | quality | audit | supervision | bank | other
  deriving DecidableEq

def priceCooperationDue (actor : PriceCooperator) (withinRemit priceCase : Bool) : Bool :=
  (actor != .other) && withinRemit && priceCase

theorem cooperation_requires_remit (actor : PriceCooperator) (priceCase : Bool) :
    priceCooperationDue actor false priceCase = false := by
  simp [priceCooperationDue]

example : priceCooperationDue .bank true true = true := by decide
example : priceCooperationDue .audit false true = false := by decide

/- 原文
第二十一条　罚没款全部上缴同级财政。
-/

/- 罚没款财政归集。罚没款应足额上缴同级财政。 -/
def priceProceedsRemitted (due paid : Nat) (sameLevel : Bool) : Prop :=
  paid = due ∧ sameLevel = true

theorem full_payment_wrong_level (due : Nat) :
    ¬ priceProceedsRemitted due due false := by simp [priceProceedsRemitted]

example : priceProceedsRemitted 80 80 true := by unfold priceProceedsRemitted; decide
example : ¬ priceProceedsRemitted 80 79 true := by unfold priceProceedsRemitted; decide

end LocalLaw.«辽宁省».«本级».«辽宁省价格监督检查条例»
