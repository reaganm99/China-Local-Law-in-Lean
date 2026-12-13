import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《陕西省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d86a0e1763
原文节选
第二十四条（节选）　职工及城镇个体劳动者在同一统筹范围内流动的，只转移基本养老保险关系和个人账户档案，不转移基金。
同一统筹范围内流动的转移事项
-/
-- 同一统筹范围内流动的转移事项。限职工和城镇个体劳动者，关系与档案转移而基金不转移。
def samePool_2445d4f8a228_24 (covered sameRegion insurance file fund : Bool)  : Bool :=
  covered && sameRegion && insurance && file && !fund
theorem rule_2445d4f8a228_24 : samePool_2445d4f8a228_24 true true true true false = true ∧ samePool_2445d4f8a228_24 true true true true true = false := by decide
example : samePool_2445d4f8a228_24 true true true true false = true := by decide
example : samePool_2445d4f8a228_24 true true true true true = false := by decide
example : samePool_2445d4f8a228_24 true true true false false = false := by decide
example : samePool_2445d4f8a228_24 true false true true false = false := by decide

end LocalLaw.Supplement
