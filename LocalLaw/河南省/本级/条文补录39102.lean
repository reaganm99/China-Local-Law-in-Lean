import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《河南省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0e39c738a0
原文节选
第四十一条（节选）　在水权交易期限内，转让方转让的水量占用本行政区域用水总量控制指标，受让方受让的水量不占用本行政区域用水总量控制指标。
水权交易占用的地域指标
-/
-- 水权交易占用的地域指标。转让方真，受让方假，均比较本方所属区域的指标。
def waterBudget_4e4c26197269_41 (duringTrade transferor countsAgainstLocalLimit : Bool)  : Bool :=
  duringTrade && (transferor == countsAgainstLocalLimit)
theorem rule_4e4c26197269_41 : waterBudget_4e4c26197269_41 true true true = true ∧ waterBudget_4e4c26197269_41 true false true = false := by decide
example : waterBudget_4e4c26197269_41 true true true = true := by decide
example : waterBudget_4e4c26197269_41 true false false = true := by decide
example : waterBudget_4e4c26197269_41 true false true = false := by decide
example : waterBudget_4e4c26197269_41 true true false = false := by decide
example : waterBudget_4e4c26197269_41 false true true = false := by decide

end LocalLaw.Supplement
