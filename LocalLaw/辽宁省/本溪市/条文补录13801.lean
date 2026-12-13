import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《本溪市城市规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732b963124
原文节选
第四十六条（节选）　城市规划行政主管部门，有权对城市规划区内的各项建设用地和建设工程进行规划检查，查处违法行为。
适用语境与行使权利
-/
def check_2665932de1b0_46 : Rule :=
  ⟨"城市规划行政主管部门", "城市规划行政主管部门", "", "对城市规划区内的各项建设用地和建设工程进行规划检查，查处违法行为", .right⟩
theorem rule_2665932de1b0_46 (e : Evidence) :
    review check_2665932de1b0_46 e = outcome check_2665932de1b0_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_2665932de1b0_46.context = .yes ∧ e.party check_2665932de1b0_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2665932de1b0_46.action = .yes ∧ qualification check_2665932de1b0_46 e = .yes :=
  review_iff check_2665932de1b0_46 e
example : tests check_2665932de1b0_46 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《本溪市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e4d7f1b7011cd
原文节选
第九条（节选）　未经审查合格的施工图设计文件，不得使用。
适用语境与禁止行为
-/
def check_7c9f19a6f197_9 : Rule :=
  ⟨"未经审查合格的施工图设计文件", "未经审查合格的施工图设计文件", "", "使用", .ban⟩
theorem rule_7c9f19a6f197_9 (e : Evidence) :
    review check_7c9f19a6f197_9 e = outcome check_7c9f19a6f197_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_7c9f19a6f197_9.context = .yes ∧ e.party check_7c9f19a6f197_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7c9f19a6f197_9.action = .yes ∧ qualification check_7c9f19a6f197_9 e = .yes :=
  review_iff check_7c9f19a6f197_9 e
example : tests check_7c9f19a6f197_9 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
