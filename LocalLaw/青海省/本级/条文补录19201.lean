import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《青海省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280056e541a6
原文节选
第三十六条（节选）　职工董事、职工监事与董事会、监事会中的其他董事、监事享有同等的权利，
明文权利的行使记录
-/
def check_33061315807e_36 : Rule :=
  ⟨"职工董事、职工监事与董事会、监事会中的其他董事、监事", "本分句依上下文确定的适用主体", "", "同等", .right⟩
theorem rule_33061315807e_36 (e : Evidence) :
    review check_33061315807e_36 e = outcome check_33061315807e_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_33061315807e_36.context = .yes ∧ e.party check_33061315807e_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_33061315807e_36.action = .yes ∧ qualification check_33061315807e_36 e = .yes :=
  review_iff check_33061315807e_36 e
example : tests check_33061315807e_36 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《青海省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f100545d21ea
原文节选
第十五条（节选）　老年人与配偶有相互扶养的义务。
明文义务的履行记录
-/
def check_c62b7ada4f1a_15 : Rule :=
  ⟨"老年人与配偶", "本分句依上下文确定的适用主体", "", "相互扶养", .duty⟩
theorem rule_c62b7ada4f1a_15 (e : Evidence) :
    review check_c62b7ada4f1a_15 e = outcome check_c62b7ada4f1a_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_c62b7ada4f1a_15.context = .yes ∧ e.party check_c62b7ada4f1a_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c62b7ada4f1a_15.action = .yes ∧ qualification check_c62b7ada4f1a_15 e = .yes :=
  review_iff check_c62b7ada4f1a_15 e
example : tests check_c62b7ada4f1a_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
