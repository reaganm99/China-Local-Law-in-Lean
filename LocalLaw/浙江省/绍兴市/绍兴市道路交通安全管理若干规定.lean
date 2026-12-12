import Std

/-
《绍兴市道路交通安全管理若干规定》第13条第二款（2020年7月30日市人大常委会通过，2020年9月24日省人大常委会批准）
https://sxrd.sx.gov.cn/art/2020/10/9/art_1488387_58869199.html
建模范围　驾驶家庭乘用车搭乘儿童时，四周岁以下或身高低于 1 米，任一条件成立就应使用儿童安全座椅。
假定为家庭乘用车搭乘儿童。ageCondition 表示已按适用口径认定属于“四周岁以下”，
避免自行解释生日边界。身高按整数毫米准确输入。只判断本款是否触发，不据此给出出行建议。
-/

namespace LocalLaw.«绍兴市».«儿童安全座椅»

/- 原文 · 第十三条（全条）
第十三条　驾驶机动车不得有下列行为：
（一）在车身放置、粘贴凸出车身外廓，影响道路交通安全的物品；
（二）有吸烟、饮食、以手持方式使用电子设备等妨碍安全行驶的行为；
（三）在有方向指示信号灯并设置待行区的交叉路口，未按照提示信号依次进入待行区；
（四）非准许的车辆在公交专用时段内驶入公交专用车道。
驾驶家庭乘用车搭乘四周岁以下或者身高低于1米的儿童，应当使用儿童安全座椅。
违反本条第一款第一项规定的，由公安机关交通管理部门处警告或者二十元以上二百元以下罚款。
违反本条第一款第二项规定的，由公安机关交通管理部门处五十元罚款。
违反本条第一款第三项规定的，由公安机关交通管理部门处一百五十元罚款。
违反本条第一款第四项规定的，由公安机关交通管理部门处一百元罚款。
-/
def seatRequired (ageCondition : Prop) (heightMm : Nat) : Prop :=
  ageCondition ∨ heightMm < 1000

theorem heightBoundary (ageCondition : Prop) (heightMm : Nat) :
    (seatRequired ageCondition 1000 ↔ ageCondition) ∧
    (heightMm < 1000 → seatRequired ageCondition heightMm) := by
  constructor
  · simp [seatRequired]
  · exact Or.inr

example : seatRequired False 999 := Or.inr (by decide)
example : seatRequired True 1000 := Or.inl trivial
example : ¬ seatRequired False 1000 := by simp [seatRequired]

end LocalLaw.«绍兴市».«儿童安全座椅»
