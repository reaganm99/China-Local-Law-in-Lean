import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《朔州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d11d77042
原文节选
第二十二条（节选）　未经过主席团或者常务主席会议决定，会议日程不得变更。
适用语境与禁止行为
-/
def check_6dfd6f3d15ff_22 : Rule :=
  ⟨"未经过主席团或者常务主席会议决定", "会议日程", "", "变更", .ban⟩
theorem rule_6dfd6f3d15ff_22 (e : Evidence) :
    review check_6dfd6f3d15ff_22 e = outcome check_6dfd6f3d15ff_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_6dfd6f3d15ff_22.context = .yes ∧ e.party check_6dfd6f3d15ff_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6dfd6f3d15ff_22.action = .yes ∧ qualification check_6dfd6f3d15ff_22 e = .yes :=
  review_iff check_6dfd6f3d15ff_22 e
example : tests check_6dfd6f3d15ff_22 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《朔州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83910f6671aa
原文节选
第五十九条（节选）　业主委员会应当事后及时将有关情况报告业主大会。
适用语境与履行义务
-/
def check_038f39fadb8d_59 : Rule :=
  ⟨"业主委员会", "业主委员会", "", "事后及时将有关情况报告业主大会", .duty⟩
theorem rule_038f39fadb8d_59 (e : Evidence) :
    review check_038f39fadb8d_59 e = outcome check_038f39fadb8d_59.mode true ↔ e.sameEvent = true ∧
    e.applies check_038f39fadb8d_59.context = .yes ∧ e.party check_038f39fadb8d_59.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_038f39fadb8d_59.action = .yes ∧ qualification check_038f39fadb8d_59 e = .yes :=
  review_iff check_038f39fadb8d_59 e
example : tests check_038f39fadb8d_59 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
