import Std

/-!
《宿迁市机动车停车场管理条例》 · 2020年8月28日通过，2020年9月25日江苏省人大常委会批准
https://www.jsrd.gov.cn/qwfb/d_sjfg/202009/t20200930_1191554.shtml

第34条第三款　设置道路临时停车泊位，残疾人专用泊位不得少于总数的 2%。

总数包含残疾人专用泊位。只判断道路临时停车泊位的数量比例，不涉及位置、尺寸或其他设置条件。
-/

namespace LocalLaw.«江苏省».«宿迁市».«道路停车»

/- 原文 · 第三十四条（全文）
第三十四条　市、县公安机关交通管理部门根据道路临时停车泊位施划方案，依照路内停车设置标准，经公示后统一设置或者撤除道路临时停车泊位。公示期不少于七日，情况紧急需要即时撤除的除外。
市、县公安机关交通管理部门应当自设置或者撤除道路临时停车泊位之日起七日内，将设置或者撤除情况书面告知同级城市管理主管部门、住房和城乡建设主管部门。
设置道路临时停车泊位，应当设置残疾人专用停车泊位，其数量不得少于停车泊位总数的百分之二。
其他任何单位和个人不得擅自设置、毁损、停用、撤除道路临时停车泊位和标志标线，或者在道路临时停车泊位内设置影响机动车停放的障碍物。
-/
def meets (total reserved : Nat) : Prop :=
  reserved ≤ total ∧ 2 * total ≤ 100 * reserved

theorem upper_bound (total k : Nat) (h : meets total k) : total ≤ 50 * k := by
  unfold meets at h
  omega

theorem next_space (k : Nat) :
    meets (50 * k) k ∧ ¬ meets (50 * k + 1) k ∧ meets (50 * k + 1) (k + 1) ∧
    (∀ n, meets (50 * k) n → k ≤ n) ∧ (∀ n, meets (50 * k + 1) n → k + 1 ≤ n) := by
  unfold meets
  refine ⟨by omega, by omega, by omega, ?_, ?_⟩ <;> intro n h <;> omega

example : meets 50 1 ∧ ¬ meets 51 1 ∧ meets 51 2 := by unfold meets; decide

end LocalLaw.«江苏省».«宿迁市».«道路停车»
