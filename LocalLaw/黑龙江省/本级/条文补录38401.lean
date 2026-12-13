import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省企业事业单位职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfd6b21eba
原文节选
第八条（节选）　职工代表人数由单位在下列幅度内确定：职工人数100人以上不足1000人的单位，职工代表人数30人以上200人以下；职工人数1000人以上不足5000人的单位，职工代表人数200人以上300人以下；职工人数5000人以上不足10000人的单位，职工代表人数300人以上400人以下；职工人数10000人以上的单位，职工代表人数400人以上500人以下。
单位职工人数与代表名额的四段区间
-/
-- 单位职工人数与代表名额的四段区间。少于一百人的单位不在本条列明范围。
def representatives_6093593b1cdf_8 (staff delegates : Nat) : Bool :=
  decide ((100 ≤ staff ∧ staff < 1000 ∧ 30 ≤ delegates ∧ delegates ≤ 200) ∨ (1000 ≤ staff ∧ staff < 5000 ∧ 200 ≤ delegates ∧ delegates ≤ 300) ∨ (5000 ≤ staff ∧ staff < 10000 ∧ 300 ≤ delegates ∧ delegates ≤ 400) ∨ (10000 ≤ staff ∧ 400 ≤ delegates ∧ delegates ≤ 500))
theorem rule_6093593b1cdf_8 : representatives_6093593b1cdf_8 100 30 = true ∧ representatives_6093593b1cdf_8 99 30 = false := by decide
example : representatives_6093593b1cdf_8 100 30 = true := by decide
example : representatives_6093593b1cdf_8 999 200 = true := by decide
example : representatives_6093593b1cdf_8 1000 200 = true := by decide
example : representatives_6093593b1cdf_8 4999 300 = true := by decide
example : representatives_6093593b1cdf_8 5000 300 = true := by decide
example : representatives_6093593b1cdf_8 9999 400 = true := by decide
example : representatives_6093593b1cdf_8 10000 500 = true := by decide
example : representatives_6093593b1cdf_8 99 30 = false := by decide
example : representatives_6093593b1cdf_8 1000 199 = false := by decide
example : representatives_6093593b1cdf_8 5000 299 = false := by decide
example : representatives_6093593b1cdf_8 10000 399 = false := by decide
example : representatives_6093593b1cdf_8 10000 501 = false := by decide

end LocalLaw.Supplement
