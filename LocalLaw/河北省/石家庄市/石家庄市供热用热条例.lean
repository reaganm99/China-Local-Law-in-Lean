import Std

/-!
《石家庄市供热用热条例》 · 2022年8月24日修订，2022年9月28日河北省人大常委会批准
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184378986371fe7

第40条第一款　供热单位原因造成室温不达标或停热超过二十四小时的，供热单位应按规定或合同约定将相关热费退至用户指定账户。

以连续停热时长的整分钟数为输入。室温是否达标及原因是否归于供热单位由外部认定。
-/

namespace LocalLaw.«河北省».«石家庄市».«供热用热»

/- 原文 · 第四十条（全文）
第四十条　因供热单位原因导致热用户室内温度不达标或者停止供热超过二十四小时的，供热单位应当按照规定或者合同约定退还不达标天数的热费到热用户指定账户。
具体退费办法由市人民政府制定。
-/
def refundRequired (providerCaused belowStandard : Bool) (outageMinutes : Nat) : Prop :=
  providerCaused = true ∧ (belowStandard = true ∨ 1440 < outageMinutes)

theorem refund_at_24_iff (belowStandard : Bool) :
    refundRequired true belowStandard 1440 ↔ belowStandard = true := by
  simp [refundRequired]

example : ¬ refundRequired true false 1440 := by
  unfold refundRequired
  decide

example : refundRequired true false 1441 := by
  unfold refundRequired
  decide

example : ¬ refundRequired false true 1441 := by
  unfold refundRequired
  decide

end LocalLaw.«河北省».«石家庄市».«供热用热»
