import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《湖北省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c15201816122854802d6
原文节选
第二十五条（节选）　应当严格遵守有关国家标准和实验室技术规范、操作规程，
条款中的公民权益与法定事项
-/
-- 仅核对本条指定活动应遵守的三类规范，活动归属和合规认定由外部给定，不涉及任何实验步骤。第一项取「严格遵守」这类主体或条件，第二项取「国家标准」这类对应事项。
def listedPair_2128ffcf33db_25 (scope item : String) : Bool :=
  (["严格遵守"] : List String).contains scope && (["国家标准", "实验室技术规范", "操作规程"] : List String).contains item
theorem rule_2128ffcf33db_25 (s i : String) :
    listedPair_2128ffcf33db_25 s i = true ↔ s ∈ (["严格遵守"] : List String) ∧ i ∈ (["国家标准", "实验室技术规范", "操作规程"] : List String) := by
  simp only [listedPair_2128ffcf33db_25, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_2128ffcf33db_25 "严格遵守" "国家标准" = true := by decide
example : listedPair_2128ffcf33db_25 "严格遵守" "操作规程" = true := by decide
example : listedPair_2128ffcf33db_25 "严格遵守" "未列事项" = false := by decide
example : listedPair_2128ffcf33db_25 "未列对象" "操作规程" = false := by decide

end LocalLaw.Supplement
