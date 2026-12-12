import Std

/-
《甘肃省人口与计划生育条例》第18条第四款（2021年11月26日第五次修正）
https://www.gsrdw.gov.cn/html/2021/lfdt_1129/20400.html
建模范围　国家提倡一对夫妻生育一个子女期间的独生子女家庭，父母年满 60 周岁且患病或生活不能自理时，子女所在单位每年给予不少于 15 日的陪护假。
已核定属于条款列明的独生子女家庭。就一位相关父母的年龄和状况建模，不推断多名家庭成员间的合并计算方式。
只判断本款提出的最低天数是否未被满足，不推断其他假期或实际休假安排。
-/

namespace LocalLaw.«甘肃省».«陪护假»

/- 原文 · 第十八条（全条）
第十八条　依法办理结婚登记的夫妻可以享受婚假三十日。
符合本条例规定生育子女的，女方享受产假一百八十日；男方享受护理假三十日。
符合本条例规定生育且子女不满三周岁的，夫妻双方所在单位应当分别给予每年十五日的育儿假。
在国家提倡一对夫妻生育一个子女期间的独生子女家庭，独生子女父母年满六十周岁，患病或者生活不能自理的，其子女所在单位给予每年不少于十五日的陪护假。
职工在婚假、产假、护理假、育儿假、陪护假期间，其薪酬、福利待遇不变。
-/
def required (age : Nat) (ill dependent : Prop) : Prop :=
  60 ≤ age ∧ (ill ∨ dependent)

def shortfall (age offered : Nat) (ill dependent : Prop) : Prop :=
  required age ill dependent ∧ ¬ (15 ≤ offered)

theorem shortfallIff (age offered : Nat) (ill dependent : Prop) :
    shortfall age offered ill dependent ↔
      60 ≤ age ∧ (ill ∨ dependent) ∧ offered ≤ 14 := by
  have days : ¬ (15 ≤ offered) ↔ offered ≤ 14 := by omega
  simp only [shortfall, required, days, and_assoc]

example : shortfall 60 14 False True := by unfold shortfall required; simp
example : ¬ shortfall 59 14 True True := by unfold shortfall required; simp
example : ¬ shortfall 60 15 True False := by unfold shortfall required; simp

end LocalLaw.«甘肃省».«陪护假»
