import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《滁州市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01844fa8c5956fbe
原文节选
第二十八条（节选）　市、县（市、区）人民政府有关部门及其工作人员，在乡村旅游产业发展和行业监督管理工作中滥用职权、玩忽职守、徇私舞弊的，由有权机关责令改正；情节严重的，对直接负责人和其他直接责任人员依法给予处分。
程度条件与前段情形分开核对
-/
def check_6aea984817b4_28 : Rule :=
  ⟨"市、县（市、区）人民政府有关部门及其工作人员，在乡村旅游产业发展和行业监督管理工作中滥用职权、玩忽职守、徇私舞弊的", "由有权机关责令改正", "情节严重的", "对直接负责人和其他直接责任人员依法给予处分", .degree⟩
theorem rule_6aea984817b4_28 (e : Evidence) :
    ((review check_6aea984817b4_28 e).1 = .refer check_6aea984817b4_28.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_6aea984817b4_28.first = .yes) ∧
    ((review check_6aea984817b4_28 e).2 = .refer check_6aea984817b4_28.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_6aea984817b4_28.second = .yes ∧ additional check_6aea984817b4_28 e = .yes) :=
  review_iff check_6aea984817b4_28 e
set_option maxRecDepth 4096 in
example : tests check_6aea984817b4_28 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

end LocalLaw.Supplement
