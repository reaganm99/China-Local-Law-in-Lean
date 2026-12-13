import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《广州市消防规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce71293792f3e
原文节选
第二十四条（节选）　消防救援机构在实施火灾扑救行动时，对占用、堵塞消防车道、消防车扑救作业场地以及堵塞消防设施的车辆和其他障碍物，可以依法予以清理。
同一事项的主体范围与选择办理
-/
def check_6ed59a425910_24 : Rule :=
  ⟨"消防救援机构在实施火灾扑救行动时，对占用、堵塞消防车道、消防车扑救作业场地以及堵塞消防设施的车辆和其他障碍物", "依原条核实的行为主体或事项", "依法", "予以清理", .choice⟩
theorem rule_6ed59a425910_24 (e : Evidence) :
    review check_6ed59a425910_24 e = outcome check_6ed59a425910_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ed59a425910_24.context = .yes ∧ e.party check_6ed59a425910_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ed59a425910_24.action = .yes ∧ qualification check_6ed59a425910_24 e = .yes :=
  review_iff check_6ed59a425910_24 e
example : tests check_6ed59a425910_24 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《广州市物业小区电动汽车充电设施建设管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d0971010781
原文节选
第七条（节选）　（二）拥有车位产权或者一年以上有效期限车位使用权并经车位产权人同意，同一车位仅可以报装一个充电设施。
同一事项的主体范围与选择办理
-/
def check_1fe36ad3fe2d_7 : Rule :=
  ⟨"（二）拥有车位产权或者一年以上有效期限车位使用权并经车位产权人同意", "同一车位仅", "", "报装一个充电设施", .choice⟩
theorem rule_1fe36ad3fe2d_7 (e : Evidence) :
    review check_1fe36ad3fe2d_7 e = outcome check_1fe36ad3fe2d_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_1fe36ad3fe2d_7.context = .yes ∧ e.party check_1fe36ad3fe2d_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1fe36ad3fe2d_7.action = .yes ∧ qualification check_1fe36ad3fe2d_7 e = .yes :=
  review_iff check_1fe36ad3fe2d_7 e
example : tests check_1fe36ad3fe2d_7 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
