import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《山西省红色文化遗址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca31d36c094c
原文节选
第三条（节选）　本条例所称红色文化遗址，是指下列反映中国共产党领导各族人民进行新民主主义革命，具有历史价值、教育意义、纪念意义的遗址、旧址和纪念设施等：
地方条文中可独立核对的职责、事项和对象
-/
-- 限所列革命时期且符合原文价值条件的载体。第一项取「红色文化遗址」这类主体或条件，第二项取「遗址」这类对应事项。
def listedPair_22c37e5f6dd7_3 (scope item : String) : Bool :=
  (["红色文化遗址"] : List String).contains scope && (["遗址", "旧址", "纪念设施"] : List String).contains item
theorem rule_22c37e5f6dd7_3 (s i : String) :
    listedPair_22c37e5f6dd7_3 s i = true ↔ s ∈ (["红色文化遗址"] : List String) ∧ i ∈ (["遗址", "旧址", "纪念设施"] : List String) := by
  simp only [listedPair_22c37e5f6dd7_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_22c37e5f6dd7_3 "红色文化遗址" "遗址" = true := by decide
example : listedPair_22c37e5f6dd7_3 "红色文化遗址" "纪念设施" = true := by decide
example : listedPair_22c37e5f6dd7_3 "红色文化遗址" "未列事项" = false := by decide
example : listedPair_22c37e5f6dd7_3 "未列对象" "纪念设施" = false := by decide

end LocalLaw.Supplement
