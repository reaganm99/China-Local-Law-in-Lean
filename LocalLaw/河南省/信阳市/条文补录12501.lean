import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《信阳市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944e55149e05c1
原文节选
第四十五条（节选）　违反本条例第四十条规定，市、县、区人民政府有关部门，街道办事处、乡镇人民政府将职责范围内的事项转交给居（村）民委员会承担的，由市、县、区人民政府予以纠正；情节严重的，对负有责任的领导人员和直接责任人员依法给予处分。
程度条件与前段情形分开核对
-/
def check_dc728825f41d_45 : Rule :=
  ⟨"违反本条例第四十条规定，市、县、区人民政府有关部门，街道办事处、乡镇人民政府将职责范围内的事项转交给居（村）民委员会承担的", "由市、县、区人民政府予以纠正", "情节严重的", "对负有责任的领导人员和直接责任人员依法给予处分", .degree⟩
theorem rule_dc728825f41d_45 (e : Evidence) :
    ((review check_dc728825f41d_45 e).1 = .refer check_dc728825f41d_45.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_dc728825f41d_45.first = .yes) ∧
    ((review check_dc728825f41d_45 e).2 = .refer check_dc728825f41d_45.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_dc728825f41d_45.second = .yes ∧ additional check_dc728825f41d_45 e = .yes) :=
  review_iff check_dc728825f41d_45 e
set_option maxRecDepth 4096 in
example : tests check_dc728825f41d_45 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

end LocalLaw.Supplement
