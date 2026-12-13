import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《安徽省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761cfe918f4821
原文节选
第三条（节选）　人民防空是国防的组成部分，是全民性的防护工作和利国利民的公益事业。
公共服务及行政工作列举的职责
-/
-- 仅对应首句对工作性质的规定。第一项取「人民防空」这类主体或条件，第二项取「国防的组成部分」这类对应事项。
def listedPair_13a30ea78c84_3 (scope item : String) : Bool :=
  (["人民防空"] : List String).contains scope && (["国防的组成部分", "全民性的防护工作", "利国利民的公益事业"] : List String).contains item
theorem rule_13a30ea78c84_3 (s i : String) :
    listedPair_13a30ea78c84_3 s i = true ↔ s ∈ (["人民防空"] : List String) ∧ i ∈ (["国防的组成部分", "全民性的防护工作", "利国利民的公益事业"] : List String) := by
  simp only [listedPair_13a30ea78c84_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_13a30ea78c84_3 "人民防空" "国防的组成部分" = true := by decide
example : listedPair_13a30ea78c84_3 "人民防空" "利国利民的公益事业" = true := by decide
example : listedPair_13a30ea78c84_3 "人民防空" "未列事项" = false := by decide
example : listedPair_13a30ea78c84_3 "未列对象" "利国利民的公益事业" = false := by decide

/- 《安徽省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831be4c1525fca
原文节选
第三十九条（节选）　铁路运输企业和托运人应当按照操作规程包装、装卸、运输危险货物，防止危险货物泄漏、爆燃。
公共服务及行政工作列举的职责
-/
-- 核对危险货物相关活动须依照操作规程的主体和事项，不涉及实际作业。第一项取「铁路运输企业」这类主体或条件，第二项取「包装」这类对应事项。
def listedPair_312269b9ddcc_39 (scope item : String) : Bool :=
  (["铁路运输企业", "托运人"] : List String).contains scope && (["包装", "装卸", "运输"] : List String).contains item
theorem rule_312269b9ddcc_39 (s i : String) :
    listedPair_312269b9ddcc_39 s i = true ↔ s ∈ (["铁路运输企业", "托运人"] : List String) ∧ i ∈ (["包装", "装卸", "运输"] : List String) := by
  simp only [listedPair_312269b9ddcc_39, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_312269b9ddcc_39 "铁路运输企业" "包装" = true := by decide
example : listedPair_312269b9ddcc_39 "托运人" "运输" = true := by decide
example : listedPair_312269b9ddcc_39 "铁路运输企业" "未列事项" = false := by decide
example : listedPair_312269b9ddcc_39 "未列对象" "运输" = false := by decide

end LocalLaw.Supplement
