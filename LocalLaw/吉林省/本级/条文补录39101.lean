import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《吉林省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6b5023d0b4b
原文节选
第十二条（节选）　不设区的市、市辖区、县、自治县、乡、民族乡、镇人民代表大会代表的名额，按照各级行政区域的不同代表名额基数和按照人口数增加的代表数相加的方法确定。
代表名额相加
-/
-- 代表名额相加。仅限引文列明行政层级，基数和人口增额独立核定。
def delegateTotal_b609e7393bec_12 (listedLevel : Bool) (baseCount populationIncrement total : Nat) : Bool :=
  listedLevel && total == baseCount + populationIncrement
theorem rule_b609e7393bec_12 : delegateTotal_b609e7393bec_12 true 35 8 43 = true ∧ delegateTotal_b609e7393bec_12 true 35 8 35 = false := by decide
example : delegateTotal_b609e7393bec_12 true 35 8 43 = true := by decide
example : delegateTotal_b609e7393bec_12 true 35 8 35 = false := by decide
example : delegateTotal_b609e7393bec_12 false 35 8 43 = false := by decide

end LocalLaw.Supplement
