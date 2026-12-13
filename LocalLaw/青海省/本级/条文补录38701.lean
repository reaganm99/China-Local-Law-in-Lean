import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《青海省人民代表大会常务委员会任免国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171ab19b6661018
原文节选
第十条（节选）　任免省高级人民法院副院长、审判委员会委员、庭长、副庭长、审判员。
机构职责、服务范围及款项承担
-/
-- 核对省法院所列任免职务，不含其他法院。第一项取「省高级人民法院」这类主体或条件，第二项取「副院长」这类对应事项。
def listedPair_68dd06430c95_10 (scope item : String) : Bool :=
  (["省高级人民法院"] : List String).contains scope && (["副院长", "审判委员会委员", "庭长", "副庭长", "审判员"] : List String).contains item
theorem rule_68dd06430c95_10 (s i : String) :
    listedPair_68dd06430c95_10 s i = true ↔ s ∈ (["省高级人民法院"] : List String) ∧ i ∈ (["副院长", "审判委员会委员", "庭长", "副庭长", "审判员"] : List String) := by
  simp only [listedPair_68dd06430c95_10, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_68dd06430c95_10 "省高级人民法院" "副院长" = true := by decide
example : listedPair_68dd06430c95_10 "省高级人民法院" "审判员" = true := by decide
example : listedPair_68dd06430c95_10 "省高级人民法院" "未列事项" = false := by decide
example : listedPair_68dd06430c95_10 "未列对象" "审判员" = false := by decide

end LocalLaw.Supplement
