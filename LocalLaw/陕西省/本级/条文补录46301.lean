import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《陕西省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7eae22720
原文节选
第五十条（节选）　〔防止措施〕突发事件的威胁和危害得到控制或者消除后，履行统一领导职责或者组织处置突发事件的人民政府应当停止执行应急处置措施，
管理制度、保护对象和法定职责的列举范围
-/
-- 仅译突发事件威胁和危害受控或消除后相应人民政府应停止的措施，其他后续职责另计。第一项取「履行统一领导职责」这类主体或条件，第二项取「停止执行应急处置措施」这类对应事项。
def listedPair_8aee92e0b832_50 (scope item : String) : Bool :=
  (["履行统一领导职责", "组织处置突发事件"] : List String).contains scope && (["停止执行应急处置措施"] : List String).contains item
theorem rule_8aee92e0b832_50 (s i : String) :
    listedPair_8aee92e0b832_50 s i = true ↔ s ∈ (["履行统一领导职责", "组织处置突发事件"] : List String) ∧ i ∈ (["停止执行应急处置措施"] : List String) := by
  simp only [listedPair_8aee92e0b832_50, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_8aee92e0b832_50 "履行统一领导职责" "停止执行应急处置措施" = true := by decide
example : listedPair_8aee92e0b832_50 "组织处置突发事件" "停止执行应急处置措施" = true := by decide
example : listedPair_8aee92e0b832_50 "履行统一领导职责" "未列事项" = false := by decide
example : listedPair_8aee92e0b832_50 "未列对象" "停止执行应急处置措施" = false := by decide

end LocalLaw.Supplement
