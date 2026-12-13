import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd6e6b67b1c6c
原文节选
第二十四条（节选）　对受疫情威胁的地区，动物疫病预防控制机构应当监测疫情动态，并采取必要的限制、隔离、消毒等预防性措施，防止动物疫病的传入和扩散。
地方民生与行业管理的明确范围及对应职责
-/
-- 仅指受疫情威胁地区法定防范动物疫病的两项目标。第一项取「动物疫病预防控制机构」这类主体或条件，第二项取「传入」这类对应事项。
def listedPair_4a2c796ccf81_24 (scope item : String) : Bool :=
  (["动物疫病预防控制机构"] : List String).contains scope && (["传入", "扩散"] : List String).contains item
theorem rule_4a2c796ccf81_24 (s i : String) :
    listedPair_4a2c796ccf81_24 s i = true ↔ s ∈ (["动物疫病预防控制机构"] : List String) ∧ i ∈ (["传入", "扩散"] : List String) := by
  simp only [listedPair_4a2c796ccf81_24, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_4a2c796ccf81_24 "动物疫病预防控制机构" "传入" = true := by decide
example : listedPair_4a2c796ccf81_24 "动物疫病预防控制机构" "扩散" = true := by decide
example : listedPair_4a2c796ccf81_24 "动物疫病预防控制机构" "未列事项" = false := by decide
example : listedPair_4a2c796ccf81_24 "未列对象" "扩散" = false := by decide

end LocalLaw.Supplement
