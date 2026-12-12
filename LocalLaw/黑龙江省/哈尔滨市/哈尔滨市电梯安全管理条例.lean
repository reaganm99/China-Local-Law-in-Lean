import Std

/-!
《哈尔滨市电梯安全管理条例》 · 2020年6月30日修正，2020年10月22日黑龙江省人大常委会批准
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b71dde759ab

第28条　电梯使用管理单位应自电梯报废之日起三十日内向原登记部门办理使用登记证书注销手续。

以已经报废的电梯为对象。输入为从报废日起经过的天数及办理注销的部门是否为原登记部门。
-/

namespace LocalLaw.«黑龙江省».«哈尔滨市».«电梯安全»

/- 原文 · 第二十八条（全文）
第二十八条  电梯存在无法消除的严重事故隐患，无改造、修理价值，或者达到安全技术规范规定的其他报废条件的，电梯使用管理单位应当按照相关规定予以报废，采取必要措施消除报废电梯及重要零部件的使用功能，并自报废之日起三十日内向原登记部门办理使用登记证书注销手续。
-/
def cancellationMeetsRule (daysSinceScrapping : Nat) (atOriginalAuthority : Bool) : Prop :=
  daysSinceScrapping ≤ 30 ∧ atOriginalAuthority = true

theorem cancellation_at_deadline (atOriginalAuthority : Bool) :
    cancellationMeetsRule 30 atOriginalAuthority ↔ atOriginalAuthority = true := by
  simp [cancellationMeetsRule]

example : cancellationMeetsRule 30 true := by
  unfold cancellationMeetsRule
  decide

example : ¬ cancellationMeetsRule 31 true := by
  unfold cancellationMeetsRule
  decide

example : ¬ cancellationMeetsRule 29 false := by
  unfold cancellationMeetsRule
  decide

end LocalLaw.«黑龙江省».«哈尔滨市».«电梯安全»
