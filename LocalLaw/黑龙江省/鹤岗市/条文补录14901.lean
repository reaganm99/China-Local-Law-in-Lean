import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《鹤岗市嘟噜河湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bf09e8e8b7dae
原文节选
第十条（节选）　湿地主管部门应当采取措施保护和营造鸟类繁殖、栖息环境。
明示主体的整句履行义务
-/
def check_8b0888674abe_10 : Rule :=
  ⟨"湿地主管部门", "湿地主管部门", "", "采取措施保护和营造鸟类繁殖、栖息环境", .duty⟩
theorem rule_8b0888674abe_10 (e : Evidence) :
    review check_8b0888674abe_10 e = outcome check_8b0888674abe_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_8b0888674abe_10.context = .yes ∧ e.party check_8b0888674abe_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8b0888674abe_10.action = .yes ∧ qualification check_8b0888674abe_10 e = .yes :=
  review_iff check_8b0888674abe_10 e
example : tests check_8b0888674abe_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《鹤岗市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dff3c8530579
原文节选
第二十六条（节选）　消防救援机构可以依法将本条例中的行政处罚权依法委托符合法定条件的组织实施。
明示主体的整句选择办理
-/
def check_c95a34ffa890_26 : Rule :=
  ⟨"消防救援机构", "消防救援机构", "", "依法将本条例中的行政处罚权依法委托符合法定条件的组织实施", .choice⟩
theorem rule_c95a34ffa890_26 (e : Evidence) :
    review check_c95a34ffa890_26 e = outcome check_c95a34ffa890_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_c95a34ffa890_26.context = .yes ∧ e.party check_c95a34ffa890_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c95a34ffa890_26.action = .yes ∧ qualification check_c95a34ffa890_26 e = .yes :=
  review_iff check_c95a34ffa890_26 e
example : tests check_c95a34ffa890_26 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
