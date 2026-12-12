import Std

/-!
《安徽省人口与计划生育条例》 · 2021年11月19日修订，2022年1月1日起施行
https://wjw.xuancheng.gov.cn/OpennessContent/show/2924340.html

第32条第一款第三项　符合条例规定生育的夫妻，在子女六周岁以前，每年各有 10 天育儿假。

条文列举国家机关、社会团体、企业事业单位。假定单位属于该范围，生育条件已核实。
按一个孩子和单一时点的整月龄检查，不计算年度折算、多子女假期叠加。
-/

namespace LocalLaw.«安徽省».«婚育假期»

/- 原文 · 第三十二条（全文）
第三十二条　对符合本条例规定生育子女的夫妻，国家机关、社会团体、企业事业单位应当给予以下奖励：
（一）女方在享受国家规定产假基础上，延长产假六十天；
（二）男方享受三十天护理假；
（三）在子女六周岁以前，每年给予夫妻各十天育儿假。
职工在前款规定的产假、护理假、育儿假期间，享受其在职在岗的工资、奖金、福利待遇。
-/
def annual (months : Nat) : Option (Nat × Nat) :=
  if months < 6 * 12 then some (10, 10) else none

theorem after_three_iff (months : Nat) :
    (3 * 12 ≤ months ∧ annual months = some (10, 10)) ↔
      (36 ≤ months ∧ months ≤ 71) := by
  simp [annual]
  omega

example : annual 36 = some (10, 10) := by decide
example : annual 71 = some (10, 10) ∧ annual 72 = none := by decide

end LocalLaw.«安徽省».«婚育假期»
