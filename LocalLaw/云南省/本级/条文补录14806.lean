import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《云南省农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d90e7a17f2
原文节选
第四十二条（节选）　确需在县道和乡道上行驶的，应当经县（市、区）人民政府交通运输主管部门同意；确需在村道上行驶的，应当经乡（镇）人民政府同意。
两处明示条件及对应事项核对
-/
def check_d68e3d3cfcfe_42 : Rule :=
  ⟨"确需在县道和乡道上行驶的", "应当经县（市、区）人民政府交通运输主管部门同意", "确需在村道上行驶的", "应当经乡（镇）人民政府同意", .independent⟩
theorem rule_d68e3d3cfcfe_42 (e : Evidence) :
    ((review check_d68e3d3cfcfe_42 e).1 = .refer check_d68e3d3cfcfe_42.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_d68e3d3cfcfe_42.first = .yes) ∧
    ((review check_d68e3d3cfcfe_42 e).2 = .refer check_d68e3d3cfcfe_42.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_d68e3d3cfcfe_42.second = .yes ∧ additional check_d68e3d3cfcfe_42 e = .yes) :=
  review_iff check_d68e3d3cfcfe_42 e
set_option maxRecDepth 4096 in
example : tests check_d68e3d3cfcfe_42 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《云南省发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e78ef626bf
原文节选
第二十九条（节选）　公民、法人和其他组织认为下级发展规划与上级发展规划存在矛盾的，可以向批准机关提出修改建议，批准机关应当及时处理并回复；认为同级发展规划之间存在矛盾的，可以向本级人民政府提出修改建议，本级人民政府交发展改革部门及时处理并回复。
两处明示条件及对应事项核对
-/
def check_d41f376829e3_29 : Rule :=
  ⟨"公民、法人和其他组织认为下级发展规划与上级发展规划存在矛盾的", "可以向批准机关提出修改建议，批准机关应当及时处理并回复", "认为同级发展规划之间存在矛盾的", "可以向本级人民政府提出修改建议，本级人民政府交发展改革部门及时处理并回复", .independent⟩
theorem rule_d41f376829e3_29 (e : Evidence) :
    ((review check_d41f376829e3_29 e).1 = .refer check_d41f376829e3_29.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_d41f376829e3_29.first = .yes) ∧
    ((review check_d41f376829e3_29 e).2 = .refer check_d41f376829e3_29.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_d41f376829e3_29.second = .yes ∧ additional check_d41f376829e3_29 e = .yes) :=
  review_iff check_d41f376829e3_29 e
set_option maxRecDepth 4096 in
example : tests check_d41f376829e3_29 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement
