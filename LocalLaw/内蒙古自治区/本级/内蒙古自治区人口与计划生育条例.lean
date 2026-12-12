import Std

/-!
《内蒙古自治区人口与计划生育条例》 · 2022年1月7日第六次修正
https://wjw.nmg.gov.cn/ztlm/dqzt/fzjs/flfg/dfflfg/202606/t20260602_2911192.html

第30条第一款（增加产假）　符合条例规定生育的夫妻，女方生育第一、二个子女增加 60 日产假，第三个增加 90 日。

只计算本款明列的增量。生育资格和序号均由外部确认。
none 表示本项文字没有给出相应档次，不能用它判断其他待遇。
-/

namespace LocalLaw.«内蒙古自治区».«婚育假期»

/- 原文 · 第三十条（全文）
第三十条　依法办理结婚登记的夫妻增加婚假十五日；符合本条例规定生育子女的夫妻，女方除享受国家规定的产假外，生育第一、二个子女的增加产假六十日，生育第三个子女的增加产假九十日，并给予男方护理假二十五日；符合本条例规定生育子女的夫妻，在子女三周岁以前，每年给予双方各十日育儿假。
休假期间的工资、奖金、福利等待遇不变。
-/
def extraDays (ordinal : Nat) : Option Nat :=
  if ordinal = 1 ∨ ordinal = 2 then some 60
  else if ordinal = 3 then some 90
  else none

theorem ninety_iff (ordinal : Nat) :
    extraDays ordinal = some 90 ↔ ordinal = 3 := by
  unfold extraDays
  split
  · simp <;> omega
  · split <;> simp <;> omega

example : extraDays 2 = some 60 ∧ extraDays 3 = some 90 := by decide
example : extraDays 4 = none := by decide

end LocalLaw.«内蒙古自治区».«婚育假期»
