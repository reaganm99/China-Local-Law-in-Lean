import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《珲春边境经济合作区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabae6c56140
原文节选
第五条（节选）　合作区为国内外投资者提供良好的投资环境和工作、生活条件。
区域协作及地方政策中明确对应的对象与事项
-/
-- 限合作区为投资者提供的环境和条件，工作指工作条件。第一项取「国内外投资者」这类主体或条件，第二项取「投资环境」这类对应事项。
def listedPair_5f28983519d0_5 (scope item : String) : Bool :=
  (["国内外投资者"] : List String).contains scope && (["投资环境", "工作", "生活条件"] : List String).contains item
theorem rule_5f28983519d0_5 (s i : String) :
    listedPair_5f28983519d0_5 s i = true ↔ s ∈ (["国内外投资者"] : List String) ∧ i ∈ (["投资环境", "工作", "生活条件"] : List String) := by
  simp only [listedPair_5f28983519d0_5, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_5f28983519d0_5 "国内外投资者" "投资环境" = true := by decide
example : listedPair_5f28983519d0_5 "国内外投资者" "生活条件" = true := by decide
example : listedPair_5f28983519d0_5 "国内外投资者" "未列事项" = false := by decide
example : listedPair_5f28983519d0_5 "未列对象" "生活条件" = false := by decide

end LocalLaw.Supplement
