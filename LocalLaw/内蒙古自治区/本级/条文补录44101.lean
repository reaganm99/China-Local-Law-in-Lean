import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《内蒙古自治区森林草原防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5dabd24f7
原文节选
第二十七条（节选）　铁路、公路、电力、石油、燃气、化工管道的管理单位、工矿企业在野外施工作业，应当在易引发火灾的地段和地带，设置防火隔离带和防火警示宣传标志，并做好防扑火工作。
地方行政责任与适用对象的列举
-/
-- 限各项管理单位在野外施工时对易引发火灾地段所负的设置义务。第一项取「铁路」这类主体或条件，第二项取「防火隔离带」这类对应事项。
def listedPair_462d6246078b_27 (scope item : String) : Bool :=
  (["铁路", "公路", "电力", "石油", "燃气", "化工管道"] : List String).contains scope && (["防火隔离带", "防火警示宣传标志"] : List String).contains item
theorem rule_462d6246078b_27 (s i : String) :
    listedPair_462d6246078b_27 s i = true ↔ s ∈ (["铁路", "公路", "电力", "石油", "燃气", "化工管道"] : List String) ∧ i ∈ (["防火隔离带", "防火警示宣传标志"] : List String) := by
  simp only [listedPair_462d6246078b_27, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_462d6246078b_27 "铁路" "防火隔离带" = true := by decide
example : listedPair_462d6246078b_27 "化工管道" "防火警示宣传标志" = true := by decide
example : listedPair_462d6246078b_27 "铁路" "未列事项" = false := by decide
example : listedPair_462d6246078b_27 "未列对象" "防火警示宣传标志" = false := by decide

end LocalLaw.Supplement
