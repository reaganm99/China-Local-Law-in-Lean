import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《云南省园艺植物新品种注册保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f8baa4b144dc9
原文节选
第十二条（节选）　经本省注册机关注册登记的园艺植物新品种的保护期限，自注册登记之日起，藤本植物、果树、观赏树木为5年，其他园艺植物为3年。
园艺植物新品种保护年限
-/
-- 园艺植物新品种保护年限。限本省登记且从登记日起计算，三类以外的其他园艺植物按三年。
def varietyTerm_d5fb545428a6_12 (registered vine fruitTree ornamentalTree : Bool) (years : Nat) : Bool :=
  registered && years == (if vine || fruitTree || ornamentalTree then 5 else 3)
theorem rule_d5fb545428a6_12 : varietyTerm_d5fb545428a6_12 true true false false 5 = true ∧ varietyTerm_d5fb545428a6_12 true false false true 3 = false := by decide
example : varietyTerm_d5fb545428a6_12 true true false false 5 = true := by decide
example : varietyTerm_d5fb545428a6_12 true false true false 5 = true := by decide
example : varietyTerm_d5fb545428a6_12 true false false false 3 = true := by decide
example : varietyTerm_d5fb545428a6_12 true false false true 3 = false := by decide
example : varietyTerm_d5fb545428a6_12 true false false false 5 = false := by decide
example : varietyTerm_d5fb545428a6_12 false true false false 5 = false := by decide

end LocalLaw.Supplement
