import Std

/-!
《泰州市托育服务条例》 · 2024年10月29日通过，2024年11月28日江苏省人大常委会批准
https://tzrd.taizhou.gov.cn/dflf/dfxfgtl/art/2024/art_69c5b2908f2c4c7d890fb881eea8c0c8.html

第22条第三款　预收费须在托育服务合同中约定。按小时预收一次至多 60 小时，按周期预收一次跨度至多 3 个月。幼儿园开设的托班可以按学期收费。

只审查预收费约定和单次跨度。小时和月份分别用完整单位表示，按学期收费另设一类，不把月份换成天数。
假定业务属于本条例适用范围，不涉及其他特殊规定和定价标准。
-/

namespace LocalLaw.«江苏省».«泰州市».«托育收费»

/- 原文 · 第二十二条（全文）
第二十二条　托育机构收费应当区分不同托育机构的性质、服务类型，实行政府指导价和市场调节价。
公办托育机构的基本服务费实行政府指导价管理。社会力量举办的普惠托育机构的基本服务费，按照国家有关规定，由托育机构与政府以合同约定的方式合理确定具体收费标准，或者实行政府指导价管理。营利性民办托育机构收费实行市场调节价，由托育机构自主决定。
托育机构预先收取费用的，应当在托育服务合同中约定；按照小时收取费用的，不得一次性收取超过六十个小时的费用；按照周期收取费用的，不得一次性收取时间跨度超过三个月的费用。幼儿园开设托班提供托育服务的，可以按照学期收取费用。
市场监督管理部门应当加强对托育服务收费的监督和管理。
-/
inductive Basis where
  | hourly (hours : Nat)
  | periodic (months : Nat)
  | term

def withinLimit (kindergarten : Bool) : Basis → Prop
  | .hourly hours => hours ≤ 60
  | .periodic months => months ≤ 3
  | .term => kindergarten = true

def meets (agreed kindergarten : Bool) (basis : Basis) : Prop :=
  agreed = true ∧ withinLimit kindergarten basis

theorem payment_iff (agreed kindergarten : Bool) (h m : Nat) :
    (60 < h → ¬ meets agreed kindergarten (.hourly h)) ∧
    (3 < m → ¬ meets agreed kindergarten (.periodic m)) ∧
    (meets agreed kindergarten .term ↔ agreed = true ∧ kindergarten = true) := by
  simp [meets, withinLimit]
  omega

example : meets true false (.hourly 60) ∧ meets true false (.periodic 3) := by
  simp [meets, withinLimit]
example : ¬ meets true false .term ∧ ¬ meets false true .term ∧ meets true true .term := by
  simp [meets, withinLimit]

end LocalLaw.«江苏省».«泰州市».«托育收费»
