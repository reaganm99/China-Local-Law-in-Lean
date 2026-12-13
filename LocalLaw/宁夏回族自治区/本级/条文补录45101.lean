import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区人民武装工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a2598798c
原文节选
第十三条（节选）　民兵组织、预备役部队每年整顿一次，内容主要包括宣传教育、出入转队、调配干部、清点装备、健全制度、集结点验、条令训练、工作总结等。
地方条文的公共服务对象和行政事项
-/
-- 仅译每年一次整顿所列管理性事项。第一项取「民兵组织」这类主体或条件，第二项取「宣传教育」这类对应事项。
def listedPair_256171ac2db3_13 (scope item : String) : Bool :=
  (["民兵组织", "预备役部队"] : List String).contains scope && (["宣传教育", "健全制度", "工作总结"] : List String).contains item
theorem rule_256171ac2db3_13 (s i : String) :
    listedPair_256171ac2db3_13 s i = true ↔ s ∈ (["民兵组织", "预备役部队"] : List String) ∧ i ∈ (["宣传教育", "健全制度", "工作总结"] : List String) := by
  simp only [listedPair_256171ac2db3_13, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_256171ac2db3_13 "民兵组织" "宣传教育" = true := by decide
example : listedPair_256171ac2db3_13 "预备役部队" "工作总结" = true := by decide
example : listedPair_256171ac2db3_13 "民兵组织" "未列事项" = false := by decide
example : listedPair_256171ac2db3_13 "未列对象" "工作总结" = false := by decide

/- 《宁夏回族自治区人民武装工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a2598798c
原文节选
第二十五条（节选）　民兵、预备役部队应当随时执行上级下达的战备执勤、抢险救灾和应付突发事件的任务。
地方条文的公共服务对象和行政事项
-/
-- 仅译上级下达的救灾和应急服务责任。第一项取「民兵」这类主体或条件，第二项取「抢险救灾」这类对应事项。
def listedPair_256171ac2db3_25 (scope item : String) : Bool :=
  (["民兵", "预备役部队"] : List String).contains scope && (["抢险救灾", "应付突发事件"] : List String).contains item
theorem rule_256171ac2db3_25 (s i : String) :
    listedPair_256171ac2db3_25 s i = true ↔ s ∈ (["民兵", "预备役部队"] : List String) ∧ i ∈ (["抢险救灾", "应付突发事件"] : List String) := by
  simp only [listedPair_256171ac2db3_25, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_256171ac2db3_25 "民兵" "抢险救灾" = true := by decide
example : listedPair_256171ac2db3_25 "预备役部队" "应付突发事件" = true := by decide
example : listedPair_256171ac2db3_25 "民兵" "未列事项" = false := by decide
example : listedPair_256171ac2db3_25 "未列对象" "应付突发事件" = false := by decide

end LocalLaw.Supplement
