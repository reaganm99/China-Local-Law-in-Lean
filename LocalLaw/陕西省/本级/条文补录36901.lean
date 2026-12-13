import Std

/- 核对各条明示的主体、行为和待遇条件，事实均针对同一当事人和同一笔事项。
   结果为假只表示本项条件或配对未成立，不排除其他规定。分类和事实由原文及具体材料确定。 -/
namespace LocalLaw.Supplement

/- 《陕西省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d86a0e1763
原文节选
第二十五条（节选）　职工、城镇个体劳动者缴纳基本养老保险费中断的，其个人账户继续保留，储存额继续计息。
基本养老保险缴费中断后权益
-/
-- 核对适用人群、断缴事实和两项权益是否同时落实，未涵盖其他继续计息事由。
def retainAndAccrue_2445d4f8a228_25 (employee urbanSelfEmployed interrupted accountKept interestContinued : Bool) : Bool :=
  (employee || urbanSelfEmployed) && interrupted && accountKept && interestContinued
theorem rule_2445d4f8a228_25 : retainAndAccrue_2445d4f8a228_25 false true true true true = true ∧ retainAndAccrue_2445d4f8a228_25 true false true true false = false := by decide
example : retainAndAccrue_2445d4f8a228_25 false true true true true = true := by decide
example : retainAndAccrue_2445d4f8a228_25 true false true true false = false := by decide
example : retainAndAccrue_2445d4f8a228_25 false true true false true = false := by decide
example : retainAndAccrue_2445d4f8a228_25 false false true true true = false := by decide
example : retainAndAccrue_2445d4f8a228_25 true false false true true = false := by decide

end LocalLaw.Supplement
