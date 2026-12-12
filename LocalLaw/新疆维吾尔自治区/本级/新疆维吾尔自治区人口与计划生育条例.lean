import Std

/-
《新疆维吾尔自治区人口与计划生育条例》第20条第二款（2022年5月27日修订）
https://wjw.xinjiang.gov.cn/hfpc/zcwj/202206/08522918e7484cdc9813a66a90635d3b.shtml
建模范围　符合规定生育的夫妻在子女零至三周岁期间，父母每人每年育儿假不少于 10 天，州、市（地）可结合实际具体规定。
假定生育和年龄条件已经核定，比较同一年度双方所得额度。只检查自治区的最低天数。
即使本项检验通过，也需要另查当地细则。本例不解释三周岁的截止日。
-/

namespace LocalLaw.«新疆维吾尔自治区».«育儿假»

/- 原文 · 第二十条（全条）
第二十条　公民依法办理结婚登记后，除国家规定的婚假外，增加婚假二十天。符合规定生育的夫妻，除国家规定的产假外，给予女方增加产假六十天，男方护理假二十天。
符合规定生育的夫妻，在子女零至三周岁期间，每年各享受不少于十天的父母育儿假，州、市（地）人民政府（行政公署）可以根据本地区实际具体规定。
婚假、产假、护理假、育儿假期间，薪酬待遇不受影响。
公民实行计划生育手术，按国家规定休假，薪酬待遇不受影响。
-/
def meetsMinimum (a b : Nat) : Prop := 10 ≤ a ∧ 10 ≤ b

theorem lowerBound (a b : Nat) (h : meetsMinimum a b) :
    20 ≤ a + b ∧ (a + b = 20 ↔ a = 10 ∧ b = 10) := by
  unfold meetsMinimum at h
  omega

example : meetsMinimum 10 12 := by unfold meetsMinimum; omega
example : ¬ meetsMinimum 9 11 := by unfold meetsMinimum; omega

end LocalLaw.«新疆维吾尔自治区».«育儿假»
