import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《中国（湖北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528515564f2a
原文节选
第十九条（节选）　自贸试验区海关特殊监管区域与境外之间的管理为一线管理，海关特殊监管区域与境内区外之间的管理为二线管理，按照“一线放开”“二线安全高效管住”的原则，建立与国际贸易发展需求相适应的监管模式。
海关特殊监管区域的管理分类
-/
-- 海关特殊监管区域的管理分类。另一端限定境外或境内区外，真为境外和一线，假为境内区外和二线。
def tradeZones_42a3bf1a96dd_19 (specialZone overseas firstLine : Bool)  : Bool :=
  specialZone && (overseas == firstLine)
theorem rule_42a3bf1a96dd_19 : tradeZones_42a3bf1a96dd_19 true true true = true ∧ tradeZones_42a3bf1a96dd_19 true false true = false := by decide
example : tradeZones_42a3bf1a96dd_19 true true true = true := by decide
example : tradeZones_42a3bf1a96dd_19 true false false = true := by decide
example : tradeZones_42a3bf1a96dd_19 true false true = false := by decide
example : tradeZones_42a3bf1a96dd_19 true true false = false := by decide
example : tradeZones_42a3bf1a96dd_19 false true true = false := by decide

end LocalLaw.Supplement
