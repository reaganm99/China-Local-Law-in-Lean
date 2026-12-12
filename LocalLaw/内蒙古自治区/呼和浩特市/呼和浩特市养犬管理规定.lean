import Std

/-!
《呼和浩特市养犬管理规定》 · 2020年7月23日内蒙古自治区人大常委会批准修正
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b819364e415a2

第16条　重点养犬管理区内每户最多一只犬，且不得饲养烈性犬和有攻击性的大型犬，具体品种由市公安机关确定并公布。

以重点养犬管理区内的住户为对象。是否饲养了禁止品种由外部依据市公安机关公布的名录认定。
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«养犬管理»

/- 原文 · 第十六条（全文）
第十六条　重点养犬管理区内，每户限养一只犬，不得饲养烈性犬和有攻击性的大型犬，具体品种由市公安机关确定并公布。
-/
def meetsKeepingRule (dogs : Nat) (keepsProhibitedBreed : Bool) : Prop :=
  dogs ≤ 1 ∧ keepsProhibitedBreed = false

theorem one_dog_iff (keepsProhibitedBreed : Bool) :
    meetsKeepingRule 1 keepsProhibitedBreed ↔ keepsProhibitedBreed = false := by
  simp [meetsKeepingRule]

example : meetsKeepingRule 1 false := by
  unfold meetsKeepingRule
  decide

example : ¬ meetsKeepingRule 2 false := by
  unfold meetsKeepingRule
  decide

example : ¬ meetsKeepingRule 1 true := by
  unfold meetsKeepingRule
  decide

end LocalLaw.«内蒙古自治区».«呼和浩特市».«养犬管理»
