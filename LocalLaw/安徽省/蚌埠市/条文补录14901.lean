import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《蚌埠市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e6ffca5a80b39
原文节选
第十七条（节选）　城市管理行政执法部门、公安机关交通管理部门应当按照管理职责，根据交通需要，合理设置非机动车停放点。
明示主体的整句履行义务
-/
def check_ee42c72bc1f9_17 : Rule :=
  ⟨"城市管理行政执法部门、公安机关交通管理部门", "城市管理行政执法部门、公安机关交通管理部门", "", "按照管理职责，根据交通需要，合理设置非机动车停放点", .duty⟩
theorem rule_ee42c72bc1f9_17 (e : Evidence) :
    review check_ee42c72bc1f9_17 e = outcome check_ee42c72bc1f9_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_ee42c72bc1f9_17.context = .yes ∧ e.party check_ee42c72bc1f9_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ee42c72bc1f9_17.action = .yes ∧ qualification check_ee42c72bc1f9_17 e = .yes :=
  review_iff check_ee42c72bc1f9_17 e
example : tests check_ee42c72bc1f9_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《蚌埠市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0e9df981713
原文节选
第三十四条（节选）　市、县（区）城乡规划等部门和绿化保护管理单位应当加强日常巡查，发现违反规划、损害绿化和绿化设施的行为，及时移送或者报告城市管理行政执法部门或者公安机关处理。
明示主体的整句履行义务
-/
def check_28538618fb8a_34 : Rule :=
  ⟨"市、县（区）城乡规划等部门和绿化保护管理单位", "市、县（区）城乡规划等部门和绿化保护管理单位", "", "加强日常巡查，发现违反规划、损害绿化和绿化设施的行为，及时移送或者报告城市管理行政执法部门或者公安机关处理", .duty⟩
theorem rule_28538618fb8a_34 (e : Evidence) :
    review check_28538618fb8a_34 e = outcome check_28538618fb8a_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_28538618fb8a_34.context = .yes ∧ e.party check_28538618fb8a_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_28538618fb8a_34.action = .yes ∧ qualification check_28538618fb8a_34 e = .yes :=
  review_iff check_28538618fb8a_34 e
example : tests check_28538618fb8a_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
