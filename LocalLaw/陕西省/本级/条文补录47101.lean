import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《陕西省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3923799f
原文节选
第二十四条（节选）　动员和组织民兵、预备役人员带头参加社会主义物质文明和精神文明建设，开展以劳养武和扶贫帮困，
条款中的公民权益与法定事项
-/
-- 只译本条动员和组织两类人员参加文明建设及扶贫帮困的要求。第一项取「民兵」这类主体或条件，第二项取「物质文明」这类对应事项。
def listedPair_44d0d7093bf8_24 (scope item : String) : Bool :=
  (["民兵", "预备役人员"] : List String).contains scope && (["物质文明", "精神文明", "扶贫帮困"] : List String).contains item
theorem rule_44d0d7093bf8_24 (s i : String) :
    listedPair_44d0d7093bf8_24 s i = true ↔ s ∈ (["民兵", "预备役人员"] : List String) ∧ i ∈ (["物质文明", "精神文明", "扶贫帮困"] : List String) := by
  simp only [listedPair_44d0d7093bf8_24, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_44d0d7093bf8_24 "民兵" "物质文明" = true := by decide
example : listedPair_44d0d7093bf8_24 "预备役人员" "扶贫帮困" = true := by decide
example : listedPair_44d0d7093bf8_24 "民兵" "未列事项" = false := by decide
example : listedPair_44d0d7093bf8_24 "未列对象" "扶贫帮困" = false := by decide

end LocalLaw.Supplement
