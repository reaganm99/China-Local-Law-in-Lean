import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《陕西省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbb53e1a88
原文节选
第十三条（节选）　血站是不以营利为目的的公益性组织，其职责是：（一）血液的采集、分离、储存、包装、运输；
公共政策、机构分工与行政管理事项
-/
-- 仅译法律规定的组织性质。第一项取「血站」这类主体或条件，第二项取「不以营利为目的」这类对应事项。
def listedPair_ab29e1352fde_13 (scope item : String) : Bool :=
  (["血站"] : List String).contains scope && (["不以营利为目的", "公益性组织"] : List String).contains item
theorem rule_ab29e1352fde_13 (s i : String) :
    listedPair_ab29e1352fde_13 s i = true ↔ s ∈ (["血站"] : List String) ∧ i ∈ (["不以营利为目的", "公益性组织"] : List String) := by
  simp only [listedPair_ab29e1352fde_13, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_ab29e1352fde_13 "血站" "不以营利为目的" = true := by decide
example : listedPair_ab29e1352fde_13 "血站" "公益性组织" = true := by decide
example : listedPair_ab29e1352fde_13 "血站" "未列事项" = false := by decide
example : listedPair_ab29e1352fde_13 "未列对象" "公益性组织" = false := by decide

end LocalLaw.Supplement
