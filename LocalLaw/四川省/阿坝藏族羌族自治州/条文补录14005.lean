import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《阿坝藏族羌族自治州红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc7ee3b455f0
原文节选
第二十九条（节选）　非国有不可移动红色资源具备向社会开放条件的，应当在适当位置对红色资源作介绍说明；用作经营性、商业性场所的，应当具备独立或者相对独立的展示空间。
两处明示条件及对应事项核对
-/
def check_2f393b72f51d_29 : Rule :=
  ⟨"非国有不可移动红色资源具备向社会开放条件的", "应当在适当位置对红色资源作介绍说明", "用作经营性、商业性场所的", "应当具备独立或者相对独立的展示空间", .independent⟩
theorem rule_2f393b72f51d_29 (e : Evidence) :
    ((review check_2f393b72f51d_29 e).1 = .refer check_2f393b72f51d_29.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_2f393b72f51d_29.first = .yes) ∧
    ((review check_2f393b72f51d_29 e).2 = .refer check_2f393b72f51d_29.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_2f393b72f51d_29.second = .yes ∧ additional check_2f393b72f51d_29 e = .yes) :=
  review_iff check_2f393b72f51d_29 e
set_option maxRecDepth 4096 in
example : tests check_2f393b72f51d_29 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement
