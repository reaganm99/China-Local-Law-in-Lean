import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《丹东市农村垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c90f054c08f8
原文节选
第三十三条（节选）　对违反本条例规定，损害社会公共利益的行为，法律规定的机关和有关组织可以向人民法院提起诉讼。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_78f27b9850b9_33 : Rule :=
  ⟨"对违反本条例规定，损害社会公共利益的行为", "法律规定的机关和有关组织", "", "向人民法院提起诉讼", .choice⟩
theorem rule_78f27b9850b9_33 (e : Evidence) :
    review check_78f27b9850b9_33 e = outcome check_78f27b9850b9_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_78f27b9850b9_33.context = .yes ∧ e.party check_78f27b9850b9_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_78f27b9850b9_33.action = .yes ∧ qualification check_78f27b9850b9_33 e = .yes :=
  review_iff check_78f27b9850b9_33 e
example : tests check_78f27b9850b9_33 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《丹东市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c536146d0814
原文节选
第四十五条（节选）　对违反本条例的不文明行为，有行政处罚权的行政主管部门可以在其法定权限内，委托符合《中华人民共和国行政处罚法》第十九条规定条件的组织实施行政处罚。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_2de90f02b8fc_45 : Rule :=
  ⟨"对违反本条例的不文明行为", "有行政处罚权的行政主管部门", "", "在其法定权限内，委托符合《中华人民共和国行政处罚法》第十九条规定条件的组织实施行政处罚", .choice⟩
theorem rule_2de90f02b8fc_45 (e : Evidence) :
    review check_2de90f02b8fc_45 e = outcome check_2de90f02b8fc_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_2de90f02b8fc_45.context = .yes ∧ e.party check_2de90f02b8fc_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2de90f02b8fc_45.action = .yes ∧ qualification check_2de90f02b8fc_45 e = .yes :=
  review_iff check_2de90f02b8fc_45 e
example : tests check_2de90f02b8fc_45 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《丹东市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c53cf27b03c6
原文节选
第十八条（节选）　在堤防上新建前款所指建筑物，应当服从水行政主管部门的安全管理。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_094012389146_18 : Rule :=
  ⟨"在堤防上新建前款所指建筑物，", "本分句依上下文确定的适用主体", "", "服从水行政主管部门的安全管理", .duty⟩
theorem rule_094012389146_18 (e : Evidence) :
    review check_094012389146_18 e = outcome check_094012389146_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_094012389146_18.context = .yes ∧ e.party check_094012389146_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_094012389146_18.action = .yes ∧ qualification check_094012389146_18 e = .yes :=
  review_iff check_094012389146_18 e
example : tests check_094012389146_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
