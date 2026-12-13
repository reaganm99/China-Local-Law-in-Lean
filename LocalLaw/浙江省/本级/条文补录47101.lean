import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《浙江省蚕种管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a1f8b4002e0
原文节选
第三十四条（节选）　本条例所称原原母种是指供生产原原种和品种循环继代的蚕种，
条款中的公民权益与法定事项
-/
-- 只译原原母种在定义中的用途，不推断其他蚕种身份或给出繁育操作。第一项取「原原母种」这类主体或条件，第二项取「供生产原原种」这类对应事项。
def listedPair_ea62e8493e30_34 (scope item : String) : Bool :=
  (["原原母种"] : List String).contains scope && (["供生产原原种", "品种循环继代"] : List String).contains item
theorem rule_ea62e8493e30_34 (s i : String) :
    listedPair_ea62e8493e30_34 s i = true ↔ s ∈ (["原原母种"] : List String) ∧ i ∈ (["供生产原原种", "品种循环继代"] : List String) := by
  simp only [listedPair_ea62e8493e30_34, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_ea62e8493e30_34 "原原母种" "供生产原原种" = true := by decide
example : listedPair_ea62e8493e30_34 "原原母种" "品种循环继代" = true := by decide
example : listedPair_ea62e8493e30_34 "原原母种" "未列事项" = false := by decide
example : listedPair_ea62e8493e30_34 "未列对象" "品种循环继代" = false := by decide

end LocalLaw.Supplement
