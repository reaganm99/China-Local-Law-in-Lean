import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《梅州市客家围龙屋保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1d76e5f282a
原文节选
第七条（节选）　客家围龙屋所有权人、使用权人和管理人应当加强客家围龙屋的日常维护、修缮和保养。
适用语境与履行义务
-/
def check_45641bf89798_7 : Rule :=
  ⟨"客家围龙屋所有权人、使用权人和管理人", "客家围龙屋所有权人、使用权人和管理人", "", "加强客家围龙屋的日常维护、修缮和保养", .duty⟩
theorem rule_45641bf89798_7 (e : Evidence) :
    review check_45641bf89798_7 e = outcome check_45641bf89798_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_45641bf89798_7.context = .yes ∧ e.party check_45641bf89798_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_45641bf89798_7.action = .yes ∧ qualification check_45641bf89798_7 e = .yes :=
  review_iff check_45641bf89798_7 e
example : tests check_45641bf89798_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《梅州市客家围龙屋保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1d76e5f282a
原文节选
第三十二条（节选）　客家围龙屋的所有权人可以以客家围龙屋或者资金入股，与其他社会资本共同参与客家围龙屋的保护利用，并依法享有收益权。
适用语境与选择办理
-/
def check_45641bf89798_32 : Rule :=
  ⟨"客家围龙屋的所有权人", "客家围龙屋的所有权人", "", "以客家围龙屋或者资金入股，与其他社会资本共同参与客家围龙屋的保护利用，并依法享有收益权", .choice⟩
theorem rule_45641bf89798_32 (e : Evidence) :
    review check_45641bf89798_32 e = outcome check_45641bf89798_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_45641bf89798_32.context = .yes ∧ e.party check_45641bf89798_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_45641bf89798_32.action = .yes ∧ qualification check_45641bf89798_32 e = .yes :=
  review_iff check_45641bf89798_32 e
example : tests check_45641bf89798_32 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
