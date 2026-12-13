import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《许昌市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab0e30175bd9
原文节选
第三十五条（节选）　热生产企业、热经营企业应当建立与保障集中供热安全相适应的应急抢修队伍，配备应急抢修设备、物资、车辆以及通讯设备等，按照企业制定的供热事故应急预案定期开展应急演练，并在集中供热期内实行二十四小时应急备勤。
明示主体的整句履行义务
-/
def check_c1de39ad20a4_35 : Rule :=
  ⟨"热生产企业、热经营企业", "热生产企业、热经营企业", "", "建立与保障集中供热安全相适应的应急抢修队伍，配备应急抢修设备、物资、车辆以及通讯设备等，按照企业制定的供热事故应急预案定期开展应急演练，并在集中供热期内实行二十四小时应急备勤", .duty⟩
theorem rule_c1de39ad20a4_35 (e : Evidence) :
    review check_c1de39ad20a4_35 e = outcome check_c1de39ad20a4_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_c1de39ad20a4_35.context = .yes ∧ e.party check_c1de39ad20a4_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c1de39ad20a4_35.action = .yes ∧ qualification check_c1de39ad20a4_35 e = .yes :=
  review_iff check_c1de39ad20a4_35 e
example : tests check_c1de39ad20a4_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
