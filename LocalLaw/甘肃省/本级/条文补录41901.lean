import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《甘肃省鼠疫预防和控制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d877970c9
原文节选
第七条（节选）　疾病预防控制及鼠疫防控机构承担鼠疫预防和控制的日常工作，
地方条文中可独立核对的职责、事项和对象
-/
-- 仅核对两类机构的行政分工。第一项取「疾病预防控制」这类主体或条件，第二项取「鼠疫预防和控制的日常工作」这类对应事项。
def listedPair_56fc0a052800_7 (scope item : String) : Bool :=
  (["疾病预防控制", "鼠疫防控机构"] : List String).contains scope && (["鼠疫预防和控制的日常工作"] : List String).contains item
theorem rule_56fc0a052800_7 (s i : String) :
    listedPair_56fc0a052800_7 s i = true ↔ s ∈ (["疾病预防控制", "鼠疫防控机构"] : List String) ∧ i ∈ (["鼠疫预防和控制的日常工作"] : List String) := by
  simp only [listedPair_56fc0a052800_7, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_56fc0a052800_7 "疾病预防控制" "鼠疫预防和控制的日常工作" = true := by decide
example : listedPair_56fc0a052800_7 "鼠疫防控机构" "鼠疫预防和控制的日常工作" = true := by decide
example : listedPair_56fc0a052800_7 "疾病预防控制" "未列事项" = false := by decide
example : listedPair_56fc0a052800_7 "未列对象" "鼠疫预防和控制的日常工作" = false := by decide

end LocalLaw.Supplement
