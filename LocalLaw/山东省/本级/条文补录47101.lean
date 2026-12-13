import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《山东省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c43b98761450
原文节选
第二十八条（节选）　按照国家有关民用爆炸物品管理规定向公安、交通运输等部门申请办理相关手续。
条款中的公民权益与法定事项
-/
-- 仅核对本条所指运输事项的手续受理部门，申请事项和其他部门另核。第一项取「申请办理相关手续」这类主体或条件，第二项取「公安」这类对应事项。
def listedPair_15bfaf706842_28 (scope item : String) : Bool :=
  (["申请办理相关手续"] : List String).contains scope && (["公安", "交通运输"] : List String).contains item
theorem rule_15bfaf706842_28 (s i : String) :
    listedPair_15bfaf706842_28 s i = true ↔ s ∈ (["申请办理相关手续"] : List String) ∧ i ∈ (["公安", "交通运输"] : List String) := by
  simp only [listedPair_15bfaf706842_28, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_15bfaf706842_28 "申请办理相关手续" "公安" = true := by decide
example : listedPair_15bfaf706842_28 "申请办理相关手续" "交通运输" = true := by decide
example : listedPair_15bfaf706842_28 "申请办理相关手续" "未列事项" = false := by decide
example : listedPair_15bfaf706842_28 "未列对象" "交通运输" = false := by decide

/- 《山东省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016854c789480d9c
原文节选
第九条（节选）　军事设施的保护区域按照军事设施的性质、作用、安全保密的需要和使用效能的要求，划分为军事禁区、军事管理区、军事禁区外围安全控制范围、作战工程安全保护范围。
条款中的公民权益与法定事项
-/
-- 仅核对四个法定类别名称，不据此界定地点、边界或具体保护措施。第一项取「军事设施的保护区域」这类主体或条件，第二项取「军事禁区」这类对应事项。
def listedPair_09fa367ed826_9 (scope item : String) : Bool :=
  (["军事设施的保护区域"] : List String).contains scope && (["军事禁区", "军事管理区", "军事禁区外围安全控制范围", "作战工程安全保护范围"] : List String).contains item
theorem rule_09fa367ed826_9 (s i : String) :
    listedPair_09fa367ed826_9 s i = true ↔ s ∈ (["军事设施的保护区域"] : List String) ∧ i ∈ (["军事禁区", "军事管理区", "军事禁区外围安全控制范围", "作战工程安全保护范围"] : List String) := by
  simp only [listedPair_09fa367ed826_9, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_09fa367ed826_9 "军事设施的保护区域" "军事禁区" = true := by decide
example : listedPair_09fa367ed826_9 "军事设施的保护区域" "作战工程安全保护范围" = true := by decide
example : listedPair_09fa367ed826_9 "军事设施的保护区域" "未列事项" = false := by decide
example : listedPair_09fa367ed826_9 "未列对象" "作战工程安全保护范围" = false := by decide

end LocalLaw.Supplement
