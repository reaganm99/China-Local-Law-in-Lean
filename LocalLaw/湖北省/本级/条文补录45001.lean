import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《湖北省种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019058f87a5c136d
原文节选
第十四条（节选）　支持科研院所、高等院校重点开展育种的基础性、前沿性和应用技术研究以及生物育种技术研究，支持常规作物、主要造林树种育种和无性繁殖材料选育等公益性研究。
地方民生与行业管理的明确范围及对应职责
-/
-- 仅列重点支持参与育种研究的单位及研究类别。第一项取「科研院所」这类主体或条件，第二项取「基础性」这类对应事项。
def listedPair_359a14a5b043_14 (scope item : String) : Bool :=
  (["科研院所", "高等院校"] : List String).contains scope && (["基础性", "前沿性", "应用技术研究"] : List String).contains item
theorem rule_359a14a5b043_14 (s i : String) :
    listedPair_359a14a5b043_14 s i = true ↔ s ∈ (["科研院所", "高等院校"] : List String) ∧ i ∈ (["基础性", "前沿性", "应用技术研究"] : List String) := by
  simp only [listedPair_359a14a5b043_14, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_359a14a5b043_14 "科研院所" "基础性" = true := by decide
example : listedPair_359a14a5b043_14 "高等院校" "应用技术研究" = true := by decide
example : listedPair_359a14a5b043_14 "科研院所" "未列事项" = false := by decide
example : listedPair_359a14a5b043_14 "未列对象" "应用技术研究" = false := by decide

end LocalLaw.Supplement
