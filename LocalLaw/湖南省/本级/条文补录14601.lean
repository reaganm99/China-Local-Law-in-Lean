import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《湖南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b17278082f91
原文节选
第二十三条（节选）　其他任何组织和个人不得设置、撤除停车泊位，或者在停车泊位设置障碍。
适用语境与禁止行为
-/
def check_bd2f37a387fe_23 : Rule :=
  ⟨"其他任何组织和个人", "其他任何组织和个人", "", "设置、撤除停车泊位，或者在停车泊位设置障碍", .ban⟩
theorem rule_bd2f37a387fe_23 (e : Evidence) :
    review check_bd2f37a387fe_23 e = outcome check_bd2f37a387fe_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_bd2f37a387fe_23.context = .yes ∧ e.party check_bd2f37a387fe_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bd2f37a387fe_23.action = .yes ∧ qualification check_bd2f37a387fe_23 e = .yes :=
  review_iff check_bd2f37a387fe_23 e
example : tests check_bd2f37a387fe_23 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《湖南省林业条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478de8c5076a
原文节选
第二十三条（节选）　县级以上人民政府林业主管部门可以委托基层林业工作站依据《森林法》、《森林法实施条例》和本条例的规定实施行政处罚。
适用语境与选择办理
-/
def check_fd04f3864540_23 : Rule :=
  ⟨"县级以上人民政府林业主管部门", "县级以上人民政府林业主管部门", "", "委托基层林业工作站依据《森林法》、《森林法实施条例》和本条例的规定实施行政处罚", .choice⟩
theorem rule_fd04f3864540_23 (e : Evidence) :
    review check_fd04f3864540_23 e = outcome check_fd04f3864540_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_fd04f3864540_23.context = .yes ∧ e.party check_fd04f3864540_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fd04f3864540_23.action = .yes ∧ qualification check_fd04f3864540_23 e = .yes :=
  review_iff check_fd04f3864540_23 e
example : tests check_fd04f3864540_23 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
