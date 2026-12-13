import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《周口市港口和航道条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed929cb64047c
原文节选
第二十条（节选）　建设桥梁确需在水中设置墩柱的，通航孔不得小于航道规划通航净空尺度，同时设置桥涵标和墩柱防撞保护设施，并与桥梁建设同时设计、同时施工、同时验收，所需经费纳入工程预算；已经建成使用的桥梁，没有设置桥涵标和墩柱防撞保护设施的，由桥梁权属单位设置。
两处明示条件及对应事项核对
-/
def check_d8893af754f2_20 : Rule :=
  ⟨"建设桥梁确需在水中设置墩柱的", "通航孔不得小于航道规划通航净空尺度，同时设置桥涵标和墩柱防撞保护设施，并与桥梁建设同时设计、同时施工、同时验收，所需经费纳入工程预算", "已经建成使用的桥梁，没有设置桥涵标和墩柱防撞保护设施的", "由桥梁权属单位设置", .independent⟩
theorem rule_d8893af754f2_20 (e : Evidence) :
    ((review check_d8893af754f2_20 e).1 = .refer check_d8893af754f2_20.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_d8893af754f2_20.first = .yes) ∧
    ((review check_d8893af754f2_20 e).2 = .refer check_d8893af754f2_20.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_d8893af754f2_20.second = .yes ∧ additional check_d8893af754f2_20 e = .yes) :=
  review_iff check_d8893af754f2_20 e
set_option maxRecDepth 4096 in
example : tests check_d8893af754f2_20 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement
