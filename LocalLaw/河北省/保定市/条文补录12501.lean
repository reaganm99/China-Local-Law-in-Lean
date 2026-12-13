import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《保定市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e14018068e14a486d92
原文节选
第五十条（节选）　古树名木和古树后备资源生长在园林绿化管理单位管辖范围内的，由园林绿化管理单位管护；生长在各单位管辖范围内以及个人庭院中的，由所在单位或者个人管护。
两处明示条件及对应事项核对
-/
def check_c0c1300d0bb2_50 : Rule :=
  ⟨"古树名木和古树后备资源生长在园林绿化管理单位管辖范围内的", "由园林绿化管理单位管护", "生长在各单位管辖范围内以及个人庭院中的", "由所在单位或者个人管护", .independent⟩
theorem rule_c0c1300d0bb2_50 (e : Evidence) :
    ((review check_c0c1300d0bb2_50 e).1 = .refer check_c0c1300d0bb2_50.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_c0c1300d0bb2_50.first = .yes) ∧
    ((review check_c0c1300d0bb2_50 e).2 = .refer check_c0c1300d0bb2_50.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_c0c1300d0bb2_50.second = .yes ∧ additional check_c0c1300d0bb2_50 e = .yes) :=
  review_iff check_c0c1300d0bb2_50 e
set_option maxRecDepth 4096 in
example : tests check_c0c1300d0bb2_50 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement
