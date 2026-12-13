import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《吉林省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7207e8b0217
原文节选
第六十一条（节选）　本条例下列用语的含义是:（一）林业有害生物是指对森林生态系统、林业植物及其产品造成危害或者威胁的动物、植物和病原微生物。
管理制度、保护对象和法定职责的列举范围
-/
-- 仅译第一项中林业有害生物对所列对象造成危害或者威胁的两种关系，物种认定另计。第一项取「森林生态系统」这类主体或条件，第二项取「危害」这类对应事项。
def listedPair_49e360636412_61 (scope item : String) : Bool :=
  (["森林生态系统", "林业植物及其产品"] : List String).contains scope && (["危害", "威胁"] : List String).contains item
theorem rule_49e360636412_61 (s i : String) :
    listedPair_49e360636412_61 s i = true ↔ s ∈ (["森林生态系统", "林业植物及其产品"] : List String) ∧ i ∈ (["危害", "威胁"] : List String) := by
  simp only [listedPair_49e360636412_61, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_49e360636412_61 "森林生态系统" "危害" = true := by decide
example : listedPair_49e360636412_61 "林业植物及其产品" "威胁" = true := by decide
example : listedPair_49e360636412_61 "森林生态系统" "未列事项" = false := by decide
example : listedPair_49e360636412_61 "未列对象" "威胁" = false := by decide

end LocalLaw.Supplement
