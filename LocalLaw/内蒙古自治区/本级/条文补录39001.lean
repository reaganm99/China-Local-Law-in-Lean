import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《内蒙古自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fcf27734f
原文节选
第四十九条（节选）　基于非物质文化遗产所产生的著作权、商标权等知识产权，依法予以保护。
地方服务对象、资金分配和明列政策事项
-/
-- 核对以该遗产为基础产生的并受法律保护的权利类型。第一项取「非物质文化遗产」这类主体或条件，第二项取「著作权」这类对应事项。
def listedPair_6aff1fe5dfaf_49 (scope item : String) : Bool :=
  (["非物质文化遗产"] : List String).contains scope && (["著作权", "商标权"] : List String).contains item
theorem rule_6aff1fe5dfaf_49 (s i : String) :
    listedPair_6aff1fe5dfaf_49 s i = true ↔ s ∈ (["非物质文化遗产"] : List String) ∧ i ∈ (["著作权", "商标权"] : List String) := by
  simp only [listedPair_6aff1fe5dfaf_49, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_6aff1fe5dfaf_49 "非物质文化遗产" "著作权" = true := by decide
example : listedPair_6aff1fe5dfaf_49 "非物质文化遗产" "商标权" = true := by decide
example : listedPair_6aff1fe5dfaf_49 "非物质文化遗产" "未列事项" = false := by decide
example : listedPair_6aff1fe5dfaf_49 "未列对象" "商标权" = false := by decide

end LocalLaw.Supplement
