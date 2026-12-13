import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《陕西省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3923799f
原文节选
第三十条（节选）　民兵、预备役部队战备执勤、抢险救灾和维护社会治安，由县（市、区）人民武装部、预备役部队根据上级赋予的任务，制订计划并组织实施。
地方条文的公共服务对象和行政事项
-/
-- 仅译相关机构根据上级赋予的抢险救灾任务承担的组织责任。第一项取「抢险救灾」这类主体或条件，第二项取「制订计划」这类对应事项。
def listedPair_44d0d7093bf8_30 (scope item : String) : Bool :=
  (["抢险救灾"] : List String).contains scope && (["制订计划", "组织实施"] : List String).contains item
theorem rule_44d0d7093bf8_30 (s i : String) :
    listedPair_44d0d7093bf8_30 s i = true ↔ s ∈ (["抢险救灾"] : List String) ∧ i ∈ (["制订计划", "组织实施"] : List String) := by
  simp only [listedPair_44d0d7093bf8_30, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_44d0d7093bf8_30 "抢险救灾" "制订计划" = true := by decide
example : listedPair_44d0d7093bf8_30 "抢险救灾" "组织实施" = true := by decide
example : listedPair_44d0d7093bf8_30 "抢险救灾" "未列事项" = false := by decide
example : listedPair_44d0d7093bf8_30 "未列对象" "组织实施" = false := by decide

end LocalLaw.Supplement
