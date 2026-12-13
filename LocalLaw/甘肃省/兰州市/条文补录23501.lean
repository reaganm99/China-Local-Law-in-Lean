import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《兰州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4e5dd2d356d
原文节选
第七十五条（节选）　有关部门或者单位对竣工且未经规划竣工验收的或者正在进行建设的违法建设项目，办理相关手续或者提供相关服务，城乡规划主管部门、城市管理综合执法主管部门应当建议有权机关依据职权责令改正，通报批评，依法追究其法律责任。
同一事项的主体范围与履行义务
-/
def check_63e4f5ba690c_75 : Rule :=
  ⟨"有关部门或者单位对竣工且未经规划竣工验收的或者正在进行建设的违法建设项目，办理相关手续或者提供相关服务", "城乡规划主管部门、城市管理综合执法主管部门", "", "建议有权机关依据职权责令改正，通报批评，依法追究其法律责任", .duty⟩
theorem rule_63e4f5ba690c_75 (e : Evidence) :
    review check_63e4f5ba690c_75 e = outcome check_63e4f5ba690c_75.mode true ↔ e.sameEvent = true ∧
    e.applies check_63e4f5ba690c_75.context = .yes ∧ e.party check_63e4f5ba690c_75.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_63e4f5ba690c_75.action = .yes ∧ qualification check_63e4f5ba690c_75 e = .yes :=
  review_iff check_63e4f5ba690c_75 e
example : tests check_63e4f5ba690c_75 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
