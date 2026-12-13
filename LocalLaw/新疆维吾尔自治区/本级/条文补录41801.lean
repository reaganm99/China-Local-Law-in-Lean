import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区实施《中华人民共和国献血法》若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6cfece8c2d25
原文节选
第七条（节选）　下列公民需要临床用血的，须到所在地献血管理机构办理用血证明，并交纳临床用血费和两倍于临床用血费的用血互助金：（一）有工作单位，其所在单位未完成年度献血任务，本人及其配偶和直系亲属均未献血的；（二）无工作单位，本人及其配偶和直系亲属均未献血的。５５周岁以上的公民需要临床用血的，凭本人《居民身份证》用血，交纳临床用血费，免交用血互助金。
临床用血互助金的金额
-/
-- 临床用血互助金的金额。限第一项或第二项身份情形，同时排除原文五十五周岁以上凭身份证免交者，费用同单位，办理证明另计。
def mutualFee_eca7fd3c7a87_7 (needsClinicalUse coveredUnderFirstOrSecond exempt : Bool) (clinicalFee contribution : Nat) : Bool :=
  needsClinicalUse && coveredUnderFirstOrSecond && !exempt && contribution == 2 * clinicalFee
theorem rule_eca7fd3c7a87_7 : mutualFee_eca7fd3c7a87_7 true true false 100 200 = true ∧ mutualFee_eca7fd3c7a87_7 true true true 100 200 = false := by decide
example : mutualFee_eca7fd3c7a87_7 true true false 100 200 = true := by decide
example : mutualFee_eca7fd3c7a87_7 true true false 80 160 = true := by decide
example : mutualFee_eca7fd3c7a87_7 true true true 100 200 = false := by decide
example : mutualFee_eca7fd3c7a87_7 true false false 100 200 = false := by decide
example : mutualFee_eca7fd3c7a87_7 true true false 100 100 = false := by decide

end LocalLaw.Supplement
