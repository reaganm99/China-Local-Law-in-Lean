import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《西藏自治区实施《中华人民共和国畜牧法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f168ae3ad12a6
原文节选
第三条（节选）　促进畜牧业高质量发展，应当坚持市场主导、政策引导、因地制宜、科学规划、绿色发展、
地方条文中可独立核对的职责、事项和对象
-/
-- 应坚持的部分发展原则。第一项取「畜牧业高质量发展」这类主体或条件，第二项取「市场主导」这类对应事项。
def listedPair_ba9b2324490a_3 (scope item : String) : Bool :=
  (["畜牧业高质量发展"] : List String).contains scope && (["市场主导", "政策引导", "因地制宜", "科学规划", "绿色发展"] : List String).contains item
theorem rule_ba9b2324490a_3 (s i : String) :
    listedPair_ba9b2324490a_3 s i = true ↔ s ∈ (["畜牧业高质量发展"] : List String) ∧ i ∈ (["市场主导", "政策引导", "因地制宜", "科学规划", "绿色发展"] : List String) := by
  simp only [listedPair_ba9b2324490a_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_ba9b2324490a_3 "畜牧业高质量发展" "市场主导" = true := by decide
example : listedPair_ba9b2324490a_3 "畜牧业高质量发展" "绿色发展" = true := by decide
example : listedPair_ba9b2324490a_3 "畜牧业高质量发展" "未列事项" = false := by decide
example : listedPair_ba9b2324490a_3 "未列对象" "绿色发展" = false := by decide

end LocalLaw.Supplement
