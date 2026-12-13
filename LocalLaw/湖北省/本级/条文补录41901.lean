import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《湖北省人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487ad84c25aaf
原文节选
第十一条（节选）　人体器官捐献协调员负责人体器官捐献的知识普及、宣传咨询、信息报送，
地方条文中可独立核对的职责、事项和对象
-/
-- 协调员的行政事务。第一项取「人体器官捐献协调员」这类主体或条件，第二项取「知识普及」这类对应事项。
def listedPair_f66958f37e39_11 (scope item : String) : Bool :=
  (["人体器官捐献协调员"] : List String).contains scope && (["知识普及", "宣传咨询", "信息报送"] : List String).contains item
theorem rule_f66958f37e39_11 (s i : String) :
    listedPair_f66958f37e39_11 s i = true ↔ s ∈ (["人体器官捐献协调员"] : List String) ∧ i ∈ (["知识普及", "宣传咨询", "信息报送"] : List String) := by
  simp only [listedPair_f66958f37e39_11, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_f66958f37e39_11 "人体器官捐献协调员" "知识普及" = true := by decide
example : listedPair_f66958f37e39_11 "人体器官捐献协调员" "信息报送" = true := by decide
example : listedPair_f66958f37e39_11 "人体器官捐献协调员" "未列事项" = false := by decide
example : listedPair_f66958f37e39_11 "未列对象" "信息报送" = false := by decide

/- 《湖北省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286234342146
原文节选
第六条（节选）　普及教育的内容主要包括国防历史和现状、公民的国防权利和义务、
地方条文中可独立核对的职责、事项和对象
-/
-- 普及教育明列事项。第一项取「普及教育」这类主体或条件，第二项取「国防历史和现状」这类对应事项。
def listedPair_767fbe7d3fb1_6 (scope item : String) : Bool :=
  (["普及教育"] : List String).contains scope && (["国防历史和现状", "公民的国防权利和义务"] : List String).contains item
theorem rule_767fbe7d3fb1_6 (s i : String) :
    listedPair_767fbe7d3fb1_6 s i = true ↔ s ∈ (["普及教育"] : List String) ∧ i ∈ (["国防历史和现状", "公民的国防权利和义务"] : List String) := by
  simp only [listedPair_767fbe7d3fb1_6, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_767fbe7d3fb1_6 "普及教育" "国防历史和现状" = true := by decide
example : listedPair_767fbe7d3fb1_6 "普及教育" "公民的国防权利和义务" = true := by decide
example : listedPair_767fbe7d3fb1_6 "普及教育" "未列事项" = false := by decide
example : listedPair_767fbe7d3fb1_6 "未列对象" "公民的国防权利和义务" = false := by decide

end LocalLaw.Supplement
