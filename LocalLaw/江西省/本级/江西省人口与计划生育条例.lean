import Std

/-!
《江西省人口与计划生育条例》 · 2021年9月29日第四次修正
https://www.quannan.gov.cn/qnxxxgk/wsjkxx/202501/ae41a9684125499799de1b202db63d5f.shtml

第31条（产假和护理假）　符合法律、行政法规和本条例规定结婚、生育的夫妻，增加产假 90 日，男方享有护理假 30 日。

假定结婚和生育资格已确认。仅分项比较本条增加的产假和给予男方的护理假。
120 人日是用于检验的假设合计值，本条没有规定共享假期，也不决定两人的休假日期是否重合。
修正沿革参见 https://jxx.nc.gov.cn/jxxrmzf/lvyjf/202111/e43649d25728462d8a295ce5d5ab8678.shtml
-/

namespace LocalLaw.«江西省».«婚育假期»

/- 原文 · 第三十一条（节选，增加产假及护理假）
第三十一条　……增加产假九十日，并给予男方护理假三十日;……
-/
def meets (extraMaternity nursing : Nat) : Prop :=
  90 ≤ extraMaternity ∧ 30 ≤ nursing

theorem allocation_iff (m n : Nat) (h : m + n = 120) :
    meets m n ↔ m = 90 ∧ n = 30 := by
  unfold meets
  omega

example : meets 90 30 ∧ ¬ meets 91 29 := by unfold meets; decide

end LocalLaw.«江西省».«婚育假期»
