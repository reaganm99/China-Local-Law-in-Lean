import Std

/-!
《连云港市住宅小区装饰装修管理条例》 · 2023年12月29日通过，2024年1月12日江苏省人大常委会批准
https://www.jsrd.gov.cn/qwfb/d_sjfg/202401/t20240130_1191769.shtml

第16条第一款　住宅小区产生噪声的装修在 12 时至 14 时、19 时至次日 8 时及法定休息日、节假日、中考日、高考日禁止进行。法律、法规另有规定的除外。

假定属于住宅小区内产生噪声的装饰装修，且无法律、法规另有规定。
fullDay 表示属于所列任一全天受限日期。按日内整分钟建模，起点计入、终点不计入是建模约定。
其他时间仍受第二款减噪义务约束，不能推导出可任意施工。
-/

namespace LocalLaw.«江苏省».«连云港市».«装修时段»

/- 原文 · 第十六条（全文）
第十六条　禁止在十二时至十四时、十九时至次日八时以及法定休息日、节假日、中考日、高考日在住宅小区内进行产生噪声的装饰装修活动。法律、法规另有规定的除外。
在其他时间进行装饰装修活动的，应当采取有效措施，避免或者减轻对周围居民造成噪声污染。
-/
def restricted (fullDay : Bool) (minute : Nat) : Prop :=
  fullDay = true ∨ (12 * 60 ≤ minute ∧ minute < 14 * 60) ∨
    19 * 60 ≤ minute ∨ minute < 8 * 60

theorem outside_iff (fullDay : Bool) (minute : Nat) :
    ¬ restricted fullDay minute ↔
      fullDay = false ∧ ((480 ≤ minute ∧ minute < 720) ∨ (840 ≤ minute ∧ minute < 1140)) := by
  cases fullDay <;> simp [restricted] <;> omega

example : restricted false 479 ∧ ¬ restricted false 480 := by unfold restricted; decide
example : restricted false 720 ∧ ¬ restricted false 840 := by unfold restricted; decide
example : restricted false 1140 ∧ restricted true 840 := by unfold restricted; decide

end LocalLaw.«江苏省».«连云港市».«装修时段»
