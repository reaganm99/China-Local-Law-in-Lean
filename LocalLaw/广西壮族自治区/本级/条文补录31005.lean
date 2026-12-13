import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《广西壮族自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5c713e12fab
原文节选
第二条（节选）　各级人民政府应当根据实际情况组织有关部门、单位，有计划地治理江河，建设防洪工程设施和洪水预警预报系统及洪涝灾害监测系统，建立并完善防洪体系；
整句前提与履行义务
-/
def check_a284f41ce930_2 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "", "根据实际情况组织有关部门、单位，有计划地治理江河，建设防洪工程设施和洪水预警预报系统及洪涝灾害监测系统，建立并完善防洪体系", .duty⟩
theorem rule_a284f41ce930_2 (e : Evidence) :
    review check_a284f41ce930_2 e = outcome check_a284f41ce930_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_a284f41ce930_2.context = .yes ∧ e.party check_a284f41ce930_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a284f41ce930_2.action = .yes ∧ qualification check_a284f41ce930_2 e = .yes :=
  review_iff check_a284f41ce930_2 e
example : tests check_a284f41ce930_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5c713e12fab
原文节选
第三条（节选）　任何单位和个人都有保护防洪设施和依法参加防汛抗洪的义务，
明文义务的履行记录
-/
def check_a284f41ce930_3 : Rule :=
  ⟨"本条适用范围与共同条件", "任何单位和个人", "", "保护防洪设施和依法参加防汛抗洪", .duty⟩
theorem rule_a284f41ce930_3 (e : Evidence) :
    review check_a284f41ce930_3 e = outcome check_a284f41ce930_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_a284f41ce930_3.context = .yes ∧ e.party check_a284f41ce930_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a284f41ce930_3.action = .yes ∧ qualification check_a284f41ce930_3 e = .yes :=
  review_iff check_a284f41ce930_3 e
example : tests check_a284f41ce930_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5c713e12fab
原文节选
第十四条（节选）　建设与防洪有关的水工程，应当按照经批准的设计，建设相应的防洪治涝设施，保证工程设施的安全运行。
同一事项的主体范围与履行义务
-/
def check_a284f41ce930_14 : Rule :=
  ⟨"建设与防洪有关的水工程", "依原条核实的行为主体或事项", "", "按照经批准的设计，建设相应的防洪治涝设施，保证工程设施的安全运行", .duty⟩
theorem rule_a284f41ce930_14 (e : Evidence) :
    review check_a284f41ce930_14 e = outcome check_a284f41ce930_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_a284f41ce930_14.context = .yes ∧ e.party check_a284f41ce930_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a284f41ce930_14.action = .yes ∧ qualification check_a284f41ce930_14 e = .yes :=
  review_iff check_a284f41ce930_14 e
example : tests check_a284f41ce930_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5c713e12fab
原文节选
第十五条（节选）　采用租赁等方式经营管理的与防洪有关的水工程，经营管理者和所有者应当在合同中明确防洪责任和工程管理维护责任。
整句前提与履行义务
-/
def check_a284f41ce930_15 : Rule :=
  ⟨"采用租赁等方式经营管理的与防洪有关的水工程", "经营管理者和所有者", "", "在合同中明确防洪责任和工程管理维护责任", .duty⟩
theorem rule_a284f41ce930_15 (e : Evidence) :
    review check_a284f41ce930_15 e = outcome check_a284f41ce930_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_a284f41ce930_15.context = .yes ∧ e.party check_a284f41ce930_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a284f41ce930_15.action = .yes ∧ qualification check_a284f41ce930_15 e = .yes :=
  review_iff check_a284f41ce930_15 e
example : tests check_a284f41ce930_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5c713e12fab
原文节选
第十六条（节选）　矿山企业的尾矿坝应当按照国家技术标准和防洪要求进行建设，并有相应的防洪设施和措施。
同一事项的主体范围与履行义务
-/
def check_a284f41ce930_16 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "矿山企业的尾矿坝", "", "按照国家技术标准和防洪要求进行建设，并有相应的防洪设施和措施", .duty⟩
theorem rule_a284f41ce930_16 (e : Evidence) :
    review check_a284f41ce930_16 e = outcome check_a284f41ce930_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_a284f41ce930_16.context = .yes ∧ e.party check_a284f41ce930_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a284f41ce930_16.action = .yes ∧ qualification check_a284f41ce930_16 e = .yes :=
  review_iff check_a284f41ce930_16 e
example : tests check_a284f41ce930_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5c713e12fab
原文节选
第二十二条（节选）　设障者拒不承担清除费用的，县级以上人民政府防汛指挥机构可以依法申请强制执行。
整句前提与选择办理
-/
def check_a284f41ce930_22 : Rule :=
  ⟨"设障者拒不承担清除费用的", "县级以上人民政府防汛指挥机构", "依法", "申请强制执行", .choice⟩
theorem rule_a284f41ce930_22 (e : Evidence) :
    review check_a284f41ce930_22 e = outcome check_a284f41ce930_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_a284f41ce930_22.context = .yes ∧ e.party check_a284f41ce930_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a284f41ce930_22.action = .yes ∧ qualification check_a284f41ce930_22 e = .yes :=
  review_iff check_a284f41ce930_22 e
example : tests check_a284f41ce930_22 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

end LocalLaw.Supplement
