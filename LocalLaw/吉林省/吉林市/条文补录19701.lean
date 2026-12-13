import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《吉林市城镇国有土地有偿使用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e4e3710234
原文节选
第六条（节选）　通过出让或者租赁等方式依法取得的土地使用权在合同约定的使用年限内可以转让、出租、抵押或者用于其他经济活动，其合法权益受国家法律保护。
分句前提与独立选择许可核查
-/
def check_a7efacf4f037_6 : Rule :=
  ⟨"通过出让或者租赁等方式依法取得的土地使用权在合同约定的使用年限内", "本分句依上下文确定的适用主体", "", "转让、出租、抵押或者用于其他经济活动", .choice⟩
theorem rule_a7efacf4f037_6 (e : Evidence) :
    review check_a7efacf4f037_6 e = outcome check_a7efacf4f037_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_a7efacf4f037_6.context = .yes ∧ e.party check_a7efacf4f037_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a7efacf4f037_6.action = .yes ∧ qualification check_a7efacf4f037_6 e = .yes :=
  review_iff check_a7efacf4f037_6 e
example : tests check_a7efacf4f037_6 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《吉林市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191742807a961f1
原文节选
第十九条（节选）　任何单位和个人应当遵守公共场所严禁吸烟或者控制吸烟的有关法律法规和规定，减少烟草烟雾对人体健康的危害。
分句前提与独立义务核查
-/
def check_331f7a43daa4_19 : Rule :=
  ⟨"本条适用范围与共同条件", "任何单位和个人", "", "遵守公共场所严禁吸烟或者控制吸烟的有关法律法规和规定", .duty⟩
theorem rule_331f7a43daa4_19 (e : Evidence) :
    review check_331f7a43daa4_19 e = outcome check_331f7a43daa4_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_331f7a43daa4_19.context = .yes ∧ e.party check_331f7a43daa4_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_331f7a43daa4_19.action = .yes ∧ qualification check_331f7a43daa4_19 e = .yes :=
  review_iff check_331f7a43daa4_19 e
example : tests check_331f7a43daa4_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
