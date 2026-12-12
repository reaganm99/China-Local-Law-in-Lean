import Std

/-!
《山东省人口与计划生育条例》 · 2025年1月18日第五次修正
https://www.xihaian.gov.cn/zwgk/bmgk/wsjk/gkml/gsgg/202502/t20250212_8940714.shtml

第26条第二款（育儿假）　符合法律和条例规定生育的夫妻，三周岁以下婴幼儿父母每人每年累计育儿假至少为 10 日。

假定孩子已满足年龄条件，父母均属适用对象。输入是给父母分别安排的当年可休天数。
按两人的下限分别检查，20 人日是定理假设的合计，条文没有规定总上限。
-/

namespace LocalLaw.«山东省».«婚育假期»

/- 原文 · 第二十六条（全文）
第二十六条　依法办理结婚登记的公民，享受婚假十五日；参加婚前医学检查的，再增加婚假三日。
符合法律和本条例规定生育子女的夫妻，除国家规定的产假外，女职工增加六十日产假，配偶享受不少于十五日陪产假，三周岁以下婴幼儿父母各享受每年累计不少于十日育儿假。
婚假、陪产假、育儿假和增加的产假期间，工资照发，福利待遇不变。
-/
def meets (first second : Nat) : Prop :=
  10 ≤ first ∧ 10 ≤ second

theorem twenty_iff (a b : Nat) (total : a + b = 20) :
    meets a b ↔ a = 10 ∧ b = 10 := by
  unfold meets
  omega

example : ¬ meets 9 11 ∧ meets 10 10 ∧ meets 10 11 := by unfold meets; decide

end LocalLaw.«山东省».«婚育假期»
