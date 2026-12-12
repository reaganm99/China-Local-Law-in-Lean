import Std

/-!
《河北省人口与计划生育条例》 · 2021年11月23日修订
https://wsjk.sjz.gov.cn/columns/2a66b1ea-333e-4ca9-b085-e2e3f1533863/202111/30/68c09ee3-8f2f-4022-b4f8-a18e55d1e49e.html

第25条（延长产假）　符合法律法规规定生育的夫妻，第一、二个子女延长产假 60 天，第三个及以上延长 90 天。

只计算本条增加的天数。子女序号与生育资格由外部认定，序号 0 表示无效输入。
将“第三个以上”按包括第三个理解。是否符合再生育条件另行核对。
-/

namespace LocalLaw.«河北省».«婚育假期»

/- 原文 · 第二十五条（全文）
第二十五条　依法办理结婚登记的公民，除享受国家规定的婚假外，延长婚假十五天；符合法律法规规定生育子女的夫妻，除享受国家规定的产假外，生育第一、二个子女的延长产假六十天，生育第三个以上子女的延长产假九十天，并给予配偶护理假十五天；三周岁以下婴幼儿父母双方每年可以享受各十天育儿假。婚假、产假待遇按照相关规定执行。护理假和育儿假期间，享受与在岗人员同等的待遇。
-/
def extraDays (ordinal : Nat) : Option Nat :=
  if ordinal = 0 then none
  else if ordinal ≤ 2 then some 60
  else some 90

theorem ninety_iff (ordinal : Nat) :
    extraDays ordinal = some 90 ↔ 3 ≤ ordinal := by
  unfold extraDays
  split
  · simp <;> omega
  · split <;> simp <;> omega

example : extraDays 0 = none := by decide
example : extraDays 2 = some 60 ∧ extraDays 3 = some 90 := by decide
example : extraDays 4 = some 90 := by decide

end LocalLaw.«河北省».«婚育假期»
