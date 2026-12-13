import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《湖州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a026acd11619f
原文节选
第二十六条（节选）　交通运输、公安、市场监督管理等部门应当采用网上办理、数据互通、联审联办、窗口办理等方式，提高办事效率，为客运出租汽车经营者、驾驶员提供便利服务。
明示主体的整句履行义务
-/
def check_7a0e1e066337_26 : Rule :=
  ⟨"交通运输、公安、市场监督管理等部门", "交通运输、公安、市场监督管理等部门", "", "采用网上办理、数据互通、联审联办、窗口办理等方式，提高办事效率，为客运出租汽车经营者、驾驶员提供便利服务", .duty⟩
theorem rule_7a0e1e066337_26 (e : Evidence) :
    review check_7a0e1e066337_26 e = outcome check_7a0e1e066337_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_7a0e1e066337_26.context = .yes ∧ e.party check_7a0e1e066337_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7a0e1e066337_26.action = .yes ∧ qualification check_7a0e1e066337_26 e = .yes :=
  review_iff check_7a0e1e066337_26 e
example : tests check_7a0e1e066337_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018419a1b4d93650
原文节选
第五条（节选）　卫生健康部门应当统筹推进老龄事业发展。
明示主体的整句履行义务
-/
def check_0f1d40b64078_5 : Rule :=
  ⟨"卫生健康部门", "卫生健康部门", "", "统筹推进老龄事业发展", .duty⟩
theorem rule_0f1d40b64078_5 (e : Evidence) :
    review check_0f1d40b64078_5 e = outcome check_0f1d40b64078_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_0f1d40b64078_5.context = .yes ∧ e.party check_0f1d40b64078_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0f1d40b64078_5.action = .yes ∧ qualification check_0f1d40b64078_5 e = .yes :=
  review_iff check_0f1d40b64078_5 e
example : tests check_0f1d40b64078_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
