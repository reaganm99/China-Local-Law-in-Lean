import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《岳阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b71973602792
原文节选
第四条（节选）　物业服务企业或者其他管理人应当配合相关部门、单位开展文明养犬、依法养犬宣传等工作，对违法养犬行为进行劝阻、制止。
适用语境与履行义务
-/
def check_76c4aca612f7_4 : Rule :=
  ⟨"物业服务企业或者其他管理人", "物业服务企业或者其他管理人", "", "配合相关部门、单位开展文明养犬、依法养犬宣传等工作，对违法养犬行为进行劝阻、制止", .duty⟩
theorem rule_76c4aca612f7_4 (e : Evidence) :
    review check_76c4aca612f7_4 e = outcome check_76c4aca612f7_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_76c4aca612f7_4.context = .yes ∧ e.party check_76c4aca612f7_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_76c4aca612f7_4.action = .yes ∧ qualification check_76c4aca612f7_4 e = .yes :=
  review_iff check_76c4aca612f7_4 e
example : tests check_76c4aca612f7_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《岳阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b71973602792
原文节选
第十条（节选）　当犬只对人身安全产生危害时，任何人均可以采取必要的措施予以制止。
适用语境与选择办理
-/
def check_76c4aca612f7_10 : Rule :=
  ⟨"当犬只对人身安全产生危害时", "任何人均", "", "采取必要的措施予以制止", .choice⟩
theorem rule_76c4aca612f7_10 (e : Evidence) :
    review check_76c4aca612f7_10 e = outcome check_76c4aca612f7_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_76c4aca612f7_10.context = .yes ∧ e.party check_76c4aca612f7_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_76c4aca612f7_10.action = .yes ∧ qualification check_76c4aca612f7_10 e = .yes :=
  review_iff check_76c4aca612f7_10 e
example : tests check_76c4aca612f7_10 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
