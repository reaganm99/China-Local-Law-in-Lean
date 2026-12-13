import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《张家界市城乡建筑风貌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed85a3cf79ed
原文节选
第二十五条（节选）　停止建设或者限期拆除决定下达后，当事人不停止建设或者逾期不拆除的，建设工程所在地县级以上地方人民政府可以责成有关部门依法采取查封施工现场、强制拆除等措施。
适用语境与选择办理
-/
def check_bad13381ab3a_25 : Rule :=
  ⟨"停止建设或者限期拆除决定下达后，当事人不停止建设或者逾期不拆除的", "建设工程所在地县级以上地方人民政府", "", "责成有关部门依法采取查封施工现场、强制拆除等措施", .choice⟩
theorem rule_bad13381ab3a_25 (e : Evidence) :
    review check_bad13381ab3a_25 e = outcome check_bad13381ab3a_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_bad13381ab3a_25.context = .yes ∧ e.party check_bad13381ab3a_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bad13381ab3a_25.action = .yes ∧ qualification check_bad13381ab3a_25 e = .yes :=
  review_iff check_bad13381ab3a_25 e
example : tests check_bad13381ab3a_25 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
