import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《贵州省畜禽屠宰条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aefd19a516f
原文节选
第四十八条（节选）　本条例规定的货值金额按照同类检疫合格及肉品品质检验合格的畜禽、畜禽产品的市场价格计算。
所在地适用对象与文件或任务的关系
-/
-- 货值金额所用市场价格限同类且检疫和肉品品质检验均合格的对象。第一项取「畜禽」这类主体或条件，第二项取「市场价格」这类对应事项。
def listedPair_a05095de9da9_48 (scope item : String) : Bool :=
  (["畜禽", "畜禽产品"] : List String).contains scope && (["市场价格"] : List String).contains item
theorem rule_a05095de9da9_48 (s i : String) :
    listedPair_a05095de9da9_48 s i = true ↔ s ∈ (["畜禽", "畜禽产品"] : List String) ∧ i ∈ (["市场价格"] : List String) := by
  simp only [listedPair_a05095de9da9_48, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_a05095de9da9_48 "畜禽" "市场价格" = true := by decide
example : listedPair_a05095de9da9_48 "畜禽产品" "市场价格" = true := by decide
example : listedPair_a05095de9da9_48 "畜禽" "未列事项" = false := by decide
example : listedPair_a05095de9da9_48 "未列对象" "市场价格" = false := by decide

end LocalLaw.Supplement
