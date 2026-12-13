import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《南宁市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929e1b8cba57f6
原文节选
第十五条（节选）　市场开办者应当落实安全生产责任制，
首项明确行为的履行义务
-/
def check_2a2244430007_15 : Rule :=
  ⟨"市场开办者", "本分句依上下文确定的适用主体", "", "落实安全生产责任制", .duty⟩
theorem rule_2a2244430007_15 (e : Evidence) :
    review check_2a2244430007_15 e = outcome check_2a2244430007_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_2a2244430007_15.context = .yes ∧ e.party check_2a2244430007_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2a2244430007_15.action = .yes ∧ qualification check_2a2244430007_15 e = .yes :=
  review_iff check_2a2244430007_15 e
example : tests check_2a2244430007_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南宁市宾阳炮龙文化保护规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a25582c8674d0
原文节选
第二十条（节选）　宾阳炮龙节期间，宾阳县人民政府应当制定大气污染防控方案和应急预案，
首项明确行为的履行义务
-/
def check_b451cc6968c0_20 : Rule :=
  ⟨"宾阳炮龙节期间", "宾阳县人民政府", "", "制定大气污染防控方案和应急预案", .duty⟩
theorem rule_b451cc6968c0_20 (e : Evidence) :
    review check_b451cc6968c0_20 e = outcome check_b451cc6968c0_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_b451cc6968c0_20.context = .yes ∧ e.party check_b451cc6968c0_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b451cc6968c0_20.action = .yes ∧ qualification check_b451cc6968c0_20 e = .yes :=
  review_iff check_b451cc6968c0_20 e
example : tests check_b451cc6968c0_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南宁市居民生活用水二次供水管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cb1a9c443ef
原文节选
第十二条（节选）　建设单位、业主或者其委托的二次供水设施管理单位（以下统称二次供水设施管理单位）应当建立健全二次供水水质管理和运行维护管理制度，
首项明确行为的履行义务
-/
def check_add27807f3fc_12 : Rule :=
  ⟨"建设单位、业主或者其委托的二次供水设施管理单位（以下统称二次供水设施管理单位）", "本分句依上下文确定的适用主体", "", "建立健全二次供水水质管理和运行维护管理制度", .duty⟩
theorem rule_add27807f3fc_12 (e : Evidence) :
    review check_add27807f3fc_12 e = outcome check_add27807f3fc_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_add27807f3fc_12.context = .yes ∧ e.party check_add27807f3fc_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_add27807f3fc_12.action = .yes ∧ qualification check_add27807f3fc_12 e = .yes :=
  review_iff check_add27807f3fc_12 e
example : tests check_add27807f3fc_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南宁市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018b07dd185c1697
原文节选
第四十一条（节选）　从事病媒生物预防控制的社会服务机构和个人应当依法提供符合质量安全要求、收费合理的病媒生物预防控制服务，
首项明确行为的履行义务
-/
def check_5c3f6b84805c_41 : Rule :=
  ⟨"本条适用范围与共同条件", "从事病媒生物预防控制的社会服务机构和个人", "依法", "提供符合质量安全要求、收费合理的病媒生物预防控制服务", .duty⟩
theorem rule_5c3f6b84805c_41 (e : Evidence) :
    review check_5c3f6b84805c_41 e = outcome check_5c3f6b84805c_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_5c3f6b84805c_41.context = .yes ∧ e.party check_5c3f6b84805c_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5c3f6b84805c_41.action = .yes ∧ qualification check_5c3f6b84805c_41 e = .yes :=
  review_iff check_5c3f6b84805c_41 e
example : tests check_5c3f6b84805c_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《南宁市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baeebb22b131e
原文节选
第十条（节选）　建设医院、学校、机关、科研单位和住宅等噪声敏感建筑物时，建设单位应当考虑周围噪声源对建设项目本身的影响，
首项明确行为的履行义务
-/
def check_19822b9404c3_10 : Rule :=
  ⟨"建设医院、学校、机关、科研单位和住宅等噪声敏感建筑物时", "建设单位", "", "考虑周围噪声源对建设项目本身的影响", .duty⟩
theorem rule_19822b9404c3_10 (e : Evidence) :
    review check_19822b9404c3_10 e = outcome check_19822b9404c3_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_19822b9404c3_10.context = .yes ∧ e.party check_19822b9404c3_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_19822b9404c3_10.action = .yes ∧ qualification check_19822b9404c3_10 e = .yes :=
  review_iff check_19822b9404c3_10 e
example : tests check_19822b9404c3_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
