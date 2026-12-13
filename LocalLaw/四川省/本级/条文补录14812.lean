import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《四川省《中华人民共和国工会法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2183aabf161b
原文节选
第五十五条（节选）　阻挠和限制职工依法参加和组织工会或者阻挠上级工会帮助、指导职工组建工会的，由人力资源社会保障部门责令其改正；拒不改正的，由人力资源社会保障部门提请县级以上人民政府处理。
后续条件和初始情形分开核对
-/
def check_77dc3832dd4d_55 : Rule :=
  ⟨"阻挠和限制职工依法参加和组织工会或者阻挠上级工会帮助、指导职工组建工会的", "由人力资源社会保障部门责令其改正", "拒不改正的", "由人力资源社会保障部门提请县级以上人民政府处理", .later⟩
theorem rule_77dc3832dd4d_55 (e : Evidence) :
    ((review check_77dc3832dd4d_55 e).1 = .refer check_77dc3832dd4d_55.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_77dc3832dd4d_55.first = .yes) ∧
    ((review check_77dc3832dd4d_55 e).2 = .refer check_77dc3832dd4d_55.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_77dc3832dd4d_55.second = .yes ∧ additional check_77dc3832dd4d_55 e = .yes) :=
  review_iff check_77dc3832dd4d_55 e
set_option maxRecDepth 4096 in
example : tests check_77dc3832dd4d_55 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《四川省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873395b3130
原文节选
第四十条（节选）　擅自拆除、挤占、出租或者改为他用政府投资建设的科普场馆、设施的，由有关主管部门责令限期改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
程度条件与前段情形分开核对
-/
def check_25cf2ed37aa3_40 : Rule :=
  ⟨"擅自拆除、挤占、出租或者改为他用政府投资建设的科普场馆、设施的", "由有关主管部门责令限期改正", "情节严重的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .degree⟩
theorem rule_25cf2ed37aa3_40 (e : Evidence) :
    ((review check_25cf2ed37aa3_40 e).1 = .refer check_25cf2ed37aa3_40.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_25cf2ed37aa3_40.first = .yes) ∧
    ((review check_25cf2ed37aa3_40 e).2 = .refer check_25cf2ed37aa3_40.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_25cf2ed37aa3_40.second = .yes ∧ additional check_25cf2ed37aa3_40 e = .yes) :=
  review_iff check_25cf2ed37aa3_40 e
set_option maxRecDepth 4096 in
example : tests check_25cf2ed37aa3_40 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

end LocalLaw.Supplement
