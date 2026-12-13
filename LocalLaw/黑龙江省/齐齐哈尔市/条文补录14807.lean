import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《齐齐哈尔市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736f28c73502c9
原文节选
第七条（节选）　申请办理残疾人证，应当向户籍所在地县（市）区残疾人联合会提出办证申请。
适用语境与履行义务
-/
def check_c2108b97db0c_7 : Rule :=
  ⟨"申请办理残疾人证", "申请办理残疾人证", "", "向户籍所在地县（市）区残疾人联合会提出办证申请", .duty⟩
theorem rule_c2108b97db0c_7 (e : Evidence) :
    review check_c2108b97db0c_7 e = outcome check_c2108b97db0c_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_c2108b97db0c_7.context = .yes ∧ e.party check_c2108b97db0c_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c2108b97db0c_7.action = .yes ∧ qualification check_c2108b97db0c_7 e = .yes :=
  review_iff check_c2108b97db0c_7 e
example : tests check_c2108b97db0c_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《齐齐哈尔市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736f28c73502c9
原文节选
第三十七条（节选）　市、县（市）区人民政府在分配保障性住房时，应当优先安排低保和低收入残疾人家庭。
适用语境与履行义务
-/
def check_c2108b97db0c_37 : Rule :=
  ⟨"市、县（市）区人民政府在分配保障性住房时", "市、县（市）区人民政府在分配保障性住房时", "", "优先安排低保和低收入残疾人家庭", .duty⟩
theorem rule_c2108b97db0c_37 (e : Evidence) :
    review check_c2108b97db0c_37 e = outcome check_c2108b97db0c_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_c2108b97db0c_37.context = .yes ∧ e.party check_c2108b97db0c_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c2108b97db0c_37.action = .yes ∧ qualification check_c2108b97db0c_37 e = .yes :=
  review_iff check_c2108b97db0c_37 e
example : tests check_c2108b97db0c_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
