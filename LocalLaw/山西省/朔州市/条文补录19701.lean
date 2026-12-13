import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《朔州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179acff5c182001
原文节选
第二十条（节选）　禁止饲养的烈性犬只和大型犬只，由市级公安机关、农业农村部门联合认定，并且向社会公布。
分句前提与独立禁止事项核查
-/
def check_764cad82d8c7_20 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "饲养的烈性犬只和大型犬只", .ban⟩
theorem rule_764cad82d8c7_20 (e : Evidence) :
    review check_764cad82d8c7_20 e = outcome check_764cad82d8c7_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_764cad82d8c7_20.context = .yes ∧ e.party check_764cad82d8c7_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_764cad82d8c7_20.action = .yes ∧ qualification check_764cad82d8c7_20 e = .yes :=
  review_iff check_764cad82d8c7_20 e
example : tests check_764cad82d8c7_20 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
