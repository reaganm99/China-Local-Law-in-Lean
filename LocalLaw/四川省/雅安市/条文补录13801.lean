import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《雅安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194070974ed266b
原文节选
第十四条（节选）　编制立法规划草案和年度立法计划草案，应当践行全过程人民民主，认真研究人大代表有关立法议案和建议，广泛征集各方意见，根据经济社会发展和民主法治建设以及实施重大改革决策的需要，综合考虑法律法规的实施情况和社会重大关切等因素，增强地方立法的针对性和实效性。
适用语境与履行义务
-/
def check_6a796ffe9ec2_14 : Rule :=
  ⟨"编制立法规划草案和年度立法计划草案", "编制立法规划草案和年度立法计划草案", "", "践行全过程人民民主，认真研究人大代表有关立法议案和建议，广泛征集各方意见，根据经济社会发展和民主法治建设以及实施重大改革决策的需要，综合考虑法律法规的实施情况和社会重大关切等因素，增强地方立法的针对性和实效性", .duty⟩
theorem rule_6a796ffe9ec2_14 (e : Evidence) :
    review check_6a796ffe9ec2_14 e = outcome check_6a796ffe9ec2_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_6a796ffe9ec2_14.context = .yes ∧ e.party check_6a796ffe9ec2_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6a796ffe9ec2_14.action = .yes ∧ qualification check_6a796ffe9ec2_14 e = .yes :=
  review_iff check_6a796ffe9ec2_14 e
example : tests check_6a796ffe9ec2_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《雅安市城区公共停车场管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca56c3102049a
原文节选
第十三条（节选）　住房和城乡建设部门应当在收到书面报告十五个工作日内，会同相关部门（单位）和机构现场查勘，并指导住宅小区业主或者土地使用权人设置或者撤除临时停车场（泊位）。
适用语境与履行义务
-/
def check_27469e382ad1_13 : Rule :=
  ⟨"住房和城乡建设部门", "住房和城乡建设部门", "", "在收到书面报告十五个工作日内，会同相关部门（单位）和机构现场查勘，并指导住宅小区业主或者土地使用权人设置或者撤除临时停车场（泊位）", .duty⟩
theorem rule_27469e382ad1_13 (e : Evidence) :
    review check_27469e382ad1_13 e = outcome check_27469e382ad1_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_27469e382ad1_13.context = .yes ∧ e.party check_27469e382ad1_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_27469e382ad1_13.action = .yes ∧ qualification check_27469e382ad1_13 e = .yes :=
  review_iff check_27469e382ad1_13 e
example : tests check_27469e382ad1_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
