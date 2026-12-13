import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《湘西土家族苗族自治州气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96927fe9201692cfced2a04ef
原文节选
第九条（节选）　【应急预案及演练】州、县（市）人民政府及有关部门应当根据气象灾害防御规划，结合本地气象灾害的特点，组织制定气象灾害应急预案，并报上一级人民政府及其有关部门备案，并向社会公布。
明示主体的整句履行义务
-/
def check_3245bf218c37_9 : Rule :=
  ⟨"【应急预案及演练】州、县（市）人民政府及有关部门", "【应急预案及演练】州、县（市）人民政府及有关部门", "", "根据气象灾害防御规划，结合本地气象灾害的特点，组织制定气象灾害应急预案，并报上一级人民政府及其有关部门备案，并向社会公布", .duty⟩
theorem rule_3245bf218c37_9 (e : Evidence) :
    review check_3245bf218c37_9 e = outcome check_3245bf218c37_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_3245bf218c37_9.context = .yes ∧ e.party check_3245bf218c37_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3245bf218c37_9.action = .yes ∧ qualification check_3245bf218c37_9 e = .yes :=
  review_iff check_3245bf218c37_9 e
example : tests check_3245bf218c37_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湘西土家族苗族自治州气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96927fe9201692cfced2a04ef
原文节选
第二十二条（节选）　【乡村应急响应】气象灾害发生地的乡、镇人民政府、街道办事处、居民委员会、村民委员会和其他组织应当按照所在地人民政府的决定、命令，进行宣传动员，组织群众开展应急避险、自救和互救，协助维护社会秩序。
明示主体的整句履行义务
-/
def check_3245bf218c37_22 : Rule :=
  ⟨"【乡村应急响应】气象灾害发生地的乡、镇人民政府、街道办事处、居民委员会、村民委员会和其他组织", "【乡村应急响应】气象灾害发生地的乡、镇人民政府、街道办事处、居民委员会、村民委员会和其他组织", "", "按照所在地人民政府的决定、命令，进行宣传动员，组织群众开展应急避险、自救和互救，协助维护社会秩序", .duty⟩
theorem rule_3245bf218c37_22 (e : Evidence) :
    review check_3245bf218c37_22 e = outcome check_3245bf218c37_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_3245bf218c37_22.context = .yes ∧ e.party check_3245bf218c37_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3245bf218c37_22.action = .yes ∧ qualification check_3245bf218c37_22 e = .yes :=
  review_iff check_3245bf218c37_22 e
example : tests check_3245bf218c37_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湘西土家族苗族自治州浦市历史文化名镇保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685b12284f0ff8
原文节选
第二十二条（节选）　浦市历史文化名镇管理机构应当组建巡查队伍，加强对保护范围内消防安全、文物保护、建设活动等日常巡查，做好台账管理，配合相关部门做好整改，消除隐患。
明示主体的整句履行义务
-/
def check_e88c8f675ce4_22 : Rule :=
  ⟨"浦市历史文化名镇管理机构", "浦市历史文化名镇管理机构", "", "组建巡查队伍，加强对保护范围内消防安全、文物保护、建设活动等日常巡查，做好台账管理，配合相关部门做好整改，消除隐患", .duty⟩
theorem rule_e88c8f675ce4_22 (e : Evidence) :
    review check_e88c8f675ce4_22 e = outcome check_e88c8f675ce4_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_e88c8f675ce4_22.context = .yes ∧ e.party check_e88c8f675ce4_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e88c8f675ce4_22.action = .yes ∧ qualification check_e88c8f675ce4_22 e = .yes :=
  review_iff check_e88c8f675ce4_22 e
example : tests check_e88c8f675ce4_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湘西土家族苗族自治州边城历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692d48b201692e37ae3500d9
原文节选
第二十四条（节选）　管理机构应当组建巡查队伍，加强对保护范围内消防安全、文物保护、建设活动等日常巡查，配合相关部门做好整改，消除隐患。
明示主体的整句履行义务
-/
def check_175780ba3bc3_24 : Rule :=
  ⟨"管理机构", "管理机构", "", "组建巡查队伍，加强对保护范围内消防安全、文物保护、建设活动等日常巡查，配合相关部门做好整改，消除隐患", .duty⟩
theorem rule_175780ba3bc3_24 (e : Evidence) :
    review check_175780ba3bc3_24 e = outcome check_175780ba3bc3_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_175780ba3bc3_24.context = .yes ∧ e.party check_175780ba3bc3_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_175780ba3bc3_24.action = .yes ∧ qualification check_175780ba3bc3_24 e = .yes :=
  review_iff check_175780ba3bc3_24 e
example : tests check_175780ba3bc3_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
