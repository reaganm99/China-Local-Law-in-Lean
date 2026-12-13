import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《南昌市城市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876cc4b34b9
原文节选
第九条（节选）　从事车辆租赁服务的企业，必须符合本条例第七条第（一）、（二）、（四）项的规定。
同一事项的主体范围与履行义务
-/
def check_0f9b0e745a36_9 : Rule :=
  ⟨"从事车辆租赁服务的企业", "依原条核实的行为主体或事项", "", "符合本条例第七条第（一）、（二）、（四）项的规定", .duty⟩
theorem rule_0f9b0e745a36_9 (e : Evidence) :
    review check_0f9b0e745a36_9 e = outcome check_0f9b0e745a36_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_0f9b0e745a36_9.context = .yes ∧ e.party check_0f9b0e745a36_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0f9b0e745a36_9.action = .yes ∧ qualification check_0f9b0e745a36_9 e = .yes :=
  review_iff check_0f9b0e745a36_9 e
example : tests check_0f9b0e745a36_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市城市绿化管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d07612b66
原文节选
第二十八条（节选）　禁止将规划确定的公共绿地、防护绿地、生产绿地和风景林地用于与城市绿化及其附属设施无关的项目。
同一事项的主体范围与禁止行为
-/
def check_a6ecceefda9d_28 : Rule :=
  ⟨"条文适用范围", "依原条核实的行为主体或事项", "", "将规划确定的公共绿地、防护绿地、生产绿地和风景林地用于与城市绿化及其附属设施无关的项目", .ban⟩
theorem rule_a6ecceefda9d_28 (e : Evidence) :
    review check_a6ecceefda9d_28 e = outcome check_a6ecceefda9d_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_a6ecceefda9d_28.context = .yes ∧ e.party check_a6ecceefda9d_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a6ecceefda9d_28.action = .yes ∧ qualification check_a6ecceefda9d_28 e = .yes :=
  review_iff check_a6ecceefda9d_28 e
example : tests check_a6ecceefda9d_28 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《南昌市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b11205c25
原文节选
第十二条（节选）　现有公共消防设施不足或者不适应实际需要的，市、县（区）人民政府应当组织补建、增建或者进行技术改造，并达到消防技术标准的要求。
同一事项的主体范围与履行义务
-/
def check_41fd782ea5b0_12 : Rule :=
  ⟨"现有公共消防设施不足或者不适应实际需要的", "市、县（区）人民政府", "", "组织补建、增建或者进行技术改造，并达到消防技术标准的要求", .duty⟩
theorem rule_41fd782ea5b0_12 (e : Evidence) :
    review check_41fd782ea5b0_12 e = outcome check_41fd782ea5b0_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_41fd782ea5b0_12.context = .yes ∧ e.party check_41fd782ea5b0_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_41fd782ea5b0_12.action = .yes ∧ qualification check_41fd782ea5b0_12 e = .yes :=
  review_iff check_41fd782ea5b0_12 e
example : tests check_41fd782ea5b0_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b11205c25
原文节选
第十五条（节选）　（五）施工现场的办公场所、员工宿舍与作业区应当分开设置，并保持安全距离；
同一事项的主体范围与履行义务
-/
def check_41fd782ea5b0_15 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "（五）施工现场的办公场所、员工宿舍与作业区", "", "分开设置，并保持安全距离", .duty⟩
theorem rule_41fd782ea5b0_15 (e : Evidence) :
    review check_41fd782ea5b0_15 e = outcome check_41fd782ea5b0_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_41fd782ea5b0_15.context = .yes ∧ e.party check_41fd782ea5b0_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_41fd782ea5b0_15.action = .yes ∧ qualification check_41fd782ea5b0_15 e = .yes :=
  review_iff check_41fd782ea5b0_15 e
example : tests check_41fd782ea5b0_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
