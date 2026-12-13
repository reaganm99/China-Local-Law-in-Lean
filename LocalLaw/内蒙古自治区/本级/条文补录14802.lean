import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《内蒙古自治区农村牧区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e73276265c
原文节选
第四十六条（节选）　采取弄虚作假手段骗取农村牧区扶贫开发优惠待遇的，由有关部门取消其获取的优惠待遇；获取经济利益的，依法予以追回。
两处明示条件及对应事项核对
-/
def check_c79355125bd7_46 : Rule :=
  ⟨"采取弄虚作假手段骗取农村牧区扶贫开发优惠待遇的", "由有关部门取消其获取的优惠待遇", "获取经济利益的", "依法予以追回", .independent⟩
theorem rule_c79355125bd7_46 (e : Evidence) :
    ((review check_c79355125bd7_46 e).1 = .refer check_c79355125bd7_46.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_c79355125bd7_46.first = .yes) ∧
    ((review check_c79355125bd7_46 e).2 = .refer check_c79355125bd7_46.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_c79355125bd7_46.second = .yes ∧ additional check_c79355125bd7_46 e = .yes) :=
  review_iff check_c79355125bd7_46 e
set_option maxRecDepth 4096 in
example : tests check_c79355125bd7_46 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement
