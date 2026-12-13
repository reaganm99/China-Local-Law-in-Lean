import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《东营市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648262ec8248c
原文节选
第三条（节选）　制定地方性法规应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，全面推进法治东营建设。
适用语境与履行义务
-/
def check_797c8ad1598d_3 : Rule :=
  ⟨"制定地方性法规", "制定地方性法规", "", "坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，全面推进法治东营建设", .duty⟩
theorem rule_797c8ad1598d_3 (e : Evidence) :
    review check_797c8ad1598d_3 e = outcome check_797c8ad1598d_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_797c8ad1598d_3.context = .yes ∧ e.party check_797c8ad1598d_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_797c8ad1598d_3.action = .yes ∧ qualification check_797c8ad1598d_3 e = .yes :=
  review_iff check_797c8ad1598d_3 e
example : tests check_797c8ad1598d_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《东营市黄河三角洲生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca04ace854cc
原文节选
第十一条（节选）　生态保护与修复规划应当以国土空间总体规划为依据，与经济社会发展水平和生态环境需求相适应，突出黄河三角洲地域特色，聚焦重点生态功能区、自然保护地、生态保护红线等重点区域，科学布局生态保护与修复空间，构建市域国土空间生态安全格局，避免生态空间退化和破碎化，实现生态系统良性循环。
适用语境与履行义务
-/
def check_5658314f30bb_11 : Rule :=
  ⟨"生态保护与修复规划", "生态保护与修复规划", "", "以国土空间总体规划为依据，与经济社会发展水平和生态环境需求相适应，突出黄河三角洲地域特色，聚焦重点生态功能区、自然保护地、生态保护红线等重点区域，科学布局生态保护与修复空间，构建市域国土空间生态安全格局，避免生态空间退化和破碎化，实现生态系统良性循环", .duty⟩
theorem rule_5658314f30bb_11 (e : Evidence) :
    review check_5658314f30bb_11 e = outcome check_5658314f30bb_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_5658314f30bb_11.context = .yes ∧ e.party check_5658314f30bb_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5658314f30bb_11.action = .yes ∧ qualification check_5658314f30bb_11 e = .yes :=
  review_iff check_5658314f30bb_11 e
example : tests check_5658314f30bb_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《东营市黄河三角洲生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca04ace854cc
原文节选
第三十六条（节选）　市、县（区）人民政府应当坚持生态林场的公益属性，建立健全管理机制，完善稳定管理政策。
适用语境与履行义务
-/
def check_5658314f30bb_36 : Rule :=
  ⟨"市、县（区）人民政府", "市、县（区）人民政府", "", "坚持生态林场的公益属性，建立健全管理机制，完善稳定管理政策", .duty⟩
theorem rule_5658314f30bb_36 (e : Evidence) :
    review check_5658314f30bb_36 e = outcome check_5658314f30bb_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_5658314f30bb_36.context = .yes ∧ e.party check_5658314f30bb_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5658314f30bb_36.action = .yes ∧ qualification check_5658314f30bb_36 e = .yes :=
  review_iff check_5658314f30bb_36 e
example : tests check_5658314f30bb_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《东营市黄河三角洲生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca04ace854cc
原文节选
第五十六条（节选）　对生态保护与修复工作不力、考核不达标、存在问题突出、群众反映集中的县（区）或者有关部门，市人民政府可以约谈其主要负责人，要求采取措施及时整改。
适用语境与选择办理
-/
def check_5658314f30bb_56 : Rule :=
  ⟨"对生态保护与修复工作不力、考核不达标、存在问题突出、群众反映集中的县（区）或者有关部门", "市人民政府", "", "约谈其主要负责人，要求采取措施及时整改", .choice⟩
theorem rule_5658314f30bb_56 (e : Evidence) :
    review check_5658314f30bb_56 e = outcome check_5658314f30bb_56.mode true ↔ e.sameEvent = true ∧
    e.applies check_5658314f30bb_56.context = .yes ∧ e.party check_5658314f30bb_56.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5658314f30bb_56.action = .yes ∧ qualification check_5658314f30bb_56 e = .yes :=
  review_iff check_5658314f30bb_56 e
example : tests check_5658314f30bb_56 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
