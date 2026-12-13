import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《河南省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fd57680354
原文节选
第五十七条（节选）　本条例中全省上年度职工月平均工资按照全省城镇非私营单位在岗职工年平均工资除以十二为基数计算。
上年职工月均工资基数
-/
-- 上年职工月均工资基数。限定全省城镇非私营单位在岗职工，按同一计价单位精确核对。
def monthlyBasis_8c347c7af640_57 (rightPopulation : Bool) (annual monthly : Nat) : Bool :=
  rightPopulation && decide (annual = 12 * monthly)
theorem rule_8c347c7af640_57 : monthlyBasis_8c347c7af640_57 true 12000 1000 = true ∧ monthlyBasis_8c347c7af640_57 true 12001 1000 = false := by decide
example : monthlyBasis_8c347c7af640_57 true 12000 1000 = true := by decide
example : monthlyBasis_8c347c7af640_57 true 12001 1000 = false := by decide
example : monthlyBasis_8c347c7af640_57 false 12000 1000 = false := by decide

end LocalLaw.Supplement
