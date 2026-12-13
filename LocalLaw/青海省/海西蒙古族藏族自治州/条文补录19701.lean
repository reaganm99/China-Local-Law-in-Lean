import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《海西蒙古族藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282936256c08
原文节选
第四十条（节选）　县级人民政府根据城镇管理工作需要，有权划定临时设摊经营的区域，由城镇管理主管部门参照相关规定进行监管。
分句前提与独立行权核查
-/
def check_0a398d4df8c8_40 : Rule :=
  ⟨"县级人民政府根据城镇管理工作需要，", "本分句依上下文确定的适用主体", "", "划定临时设摊经营的区域", .right⟩
theorem rule_0a398d4df8c8_40 (e : Evidence) :
    review check_0a398d4df8c8_40 e = outcome check_0a398d4df8c8_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_0a398d4df8c8_40.context = .yes ∧ e.party check_0a398d4df8c8_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0a398d4df8c8_40.action = .yes ∧ qualification check_0a398d4df8c8_40 e = .yes :=
  review_iff check_0a398d4df8c8_40 e
example : tests check_0a398d4df8c8_40 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
