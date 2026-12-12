import Std

/-
《青海省人口与计划生育条例》第16条第三款（2021年11月24日第四次修正）
https://www.qhrd.gov.cn/qhsrd/qhsdfxfg_0/sjdfxfg_79/202111/t20211130_183999.html
建模范围　对依法生育子女的夫妻，用人单位受鼓励在子女不满 3 周岁期间每年给予双方各 15 日育儿假。
前提是依法生育，聚焦一名子女。年龄以已经度过的整周岁计，不涉及按月份折算。
这是鼓励性规定，未达到倡议不能据此认定违法。也不从本款推出 15 日是给假上限。
-/

namespace LocalLaw.«青海省».«育儿假»

/- 原文 · 第十六条（全条）
第十六条　依法办理结婚登记的夫妻可以享受婚假十五日；符合法律法规规定生育子女的夫妻，除享受国家规定的假期外，奖励女方生育假九十日；给予男方看护假十五日。公民接受计划生育手术享受国家规定的休假。
前款规定假期期间工资福利待遇不变。
鼓励用人单位对依法生育子女的夫妻，在子女不满三周岁期间，每年给予夫妻双方各十五日育儿假。
-/
def matchesTarget (age first second : Nat) : Prop :=
  age < 3 ∧ first = 15 ∧ second = 15

theorem targetAges (age : Nat) :
    matchesTarget age 15 15 ↔ age = 0 ∨ age = 1 ∨ age = 2 := by
  unfold matchesTarget
  omega

example : matchesTarget 2 15 15 := by unfold matchesTarget; omega
example : ¬ matchesTarget 3 15 15 := by unfold matchesTarget; omega

end LocalLaw.«青海省».«育儿假»
