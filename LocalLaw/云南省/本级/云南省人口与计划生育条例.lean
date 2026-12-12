import Std

/-
《云南省人口与计划生育条例》第18条第二款（2022年1月17日第三次修正）
https://www.ynrd.gov.cn/html/2022/changweihuigonggao_0118/16355.html
建模范围　符合条例规定生育或者合法收养且有不满 3 周岁子女的，夫妻每人每年累计育儿假 10 天。此类子女至少 2 人时再增 5 天。
按第 35 条以日历天数计。参数只数核定时不满 3 周岁且符合条件的子女，不按生育次序计算。
未达到年龄条件的人数门槛时记为 none，不推断其他条款的待遇或年中年龄变化后的折算方法。
-/

namespace LocalLaw.«云南省».«育儿假»

/- 原文 · 第十八条（全条）
第十八条　机关、企业事业单位、社会团体和其他组织的工作人员登记结婚的，在国家规定的婚假外增加婚假15天；符合法律、法规规定生育子女的，除按照国务院《女职工劳动保护特别规定》休假外，女方延长生育假60天，男方给予护理假30天。
符合本条例规定生育或者合法收养且子女不满3周岁的，夫妻双方所在单位分别给予每年累计10天的育儿假。有两个以上不满3周岁子女的，再增加5天育儿假。
-/
def annualDays (underThree : Nat) : Option Nat :=
  if underThree = 0 then none
  else some (10 + if underThree ≥ 2 then 5 else 0)

theorem fifteenIff (n : Nat) : annualDays n = some 15 ↔ 2 ≤ n := by
  unfold annualDays
  split
  · simp_all
  · split <;> simp_all

example : annualDays 0 = none := by decide
example : annualDays 1 = some 10 := by decide
example : annualDays 2 = annualDays 3 := by decide

end LocalLaw.«云南省».«育儿假»
