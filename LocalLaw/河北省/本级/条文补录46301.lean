import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《河北省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535edfb1349b
原文节选
第四十五条（节选）　各级各类实验室及其设立单位应当建立实验室固体废物分类、登记等管理制度，
管理制度、保护对象和法定职责的列举范围
-/
-- 各级各类实验室及其设立单位应建立的固体废物管理制度，列出分类、登记，具体处置另计。第一项取「各级各类实验室」这类主体或条件，第二项取「分类」这类对应事项。
def listedPair_9283ed4b6456_45 (scope item : String) : Bool :=
  (["各级各类实验室", "设立单位"] : List String).contains scope && (["分类", "登记"] : List String).contains item
theorem rule_9283ed4b6456_45 (s i : String) :
    listedPair_9283ed4b6456_45 s i = true ↔ s ∈ (["各级各类实验室", "设立单位"] : List String) ∧ i ∈ (["分类", "登记"] : List String) := by
  simp only [listedPair_9283ed4b6456_45, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_9283ed4b6456_45 "各级各类实验室" "分类" = true := by decide
example : listedPair_9283ed4b6456_45 "设立单位" "登记" = true := by decide
example : listedPair_9283ed4b6456_45 "各级各类实验室" "未列事项" = false := by decide
example : listedPair_9283ed4b6456_45 "未列对象" "登记" = false := by decide

end LocalLaw.Supplement
