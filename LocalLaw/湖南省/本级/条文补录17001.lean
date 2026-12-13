import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《湖南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01851a52f15c5ce4
原文节选
第八条（节选）　乡镇人民代表大会应当根据本行政区域实际情况依法合理安排会议议程，进行选举，听取和审查本级人民政府工作报告、主席团工作报告，审查和批准本级财政预算，听取和审议本级人民政府专项工作报告，审查和批准本级财政预算执行情况报告、预算调整方案和本级决算，讨论、决定本条例第十二条第一款规定的事项等。
同一主体整组行为的履行义务
-/
def check_42ec4a660a56_8 : Rule :=
  ⟨"本条适用范围与共同条件", "乡镇人民代表大会", "", "根据本行政区域实际情况依法合理安排会议议程，进行选举，听取和审查本级人民政府工作报告、主席团工作报告，审查和批准本级财政预算，听取和审议本级人民政府专项工作报告，审查和批准本级财政预算执行情况报告、预算调整方案和本级决算，讨论、决定本条例第十二条第一款规定的事项等", .duty⟩
theorem rule_42ec4a660a56_8 (e : Evidence) :
    review check_42ec4a660a56_8 e = outcome check_42ec4a660a56_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_42ec4a660a56_8.context = .yes ∧ e.party check_42ec4a660a56_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_42ec4a660a56_8.action = .yes ∧ qualification check_42ec4a660a56_8 e = .yes :=
  review_iff check_42ec4a660a56_8 e
example : tests check_42ec4a660a56_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省外来物种管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017693950f2817d4
原文节选
第二十二条（节选）　土地、水域的所有权人或者使用权人应当在有关部门的指导下采取措施清除其所有或者使用土地、水域内的外来有害物种。
同一主体整组行为的履行义务
-/
def check_a23e6517915b_22 : Rule :=
  ⟨"本条适用范围与共同条件", "土地、水域的所有权人或者使用权人", "", "在有关部门的指导下采取措施清除其所有或者使用土地、水域内的外来有害物种", .duty⟩
theorem rule_a23e6517915b_22 (e : Evidence) :
    review check_a23e6517915b_22 e = outcome check_a23e6517915b_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_a23e6517915b_22.context = .yes ∧ e.party check_a23e6517915b_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a23e6517915b_22.action = .yes ∧ qualification check_a23e6517915b_22 e = .yes :=
  review_iff check_a23e6517915b_22 e
example : tests check_a23e6517915b_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c84e78f6d66b9
原文节选
第三十二条（节选）　县级人民政府应当为参加城乡居民养老保险的重度残疾人代缴最低缴费档次的保险费，对其他缴费困难残疾人给予部分补助；
同一主体整组行为的履行义务
-/
def check_8ff6bb81b949_32 : Rule :=
  ⟨"本条适用范围与共同条件", "县级人民政府", "", "为参加城乡居民养老保险的重度残疾人代缴最低缴费档次的保险费，对其他缴费困难残疾人给予部分补助", .duty⟩
theorem rule_8ff6bb81b949_32 (e : Evidence) :
    review check_8ff6bb81b949_32 e = outcome check_8ff6bb81b949_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_8ff6bb81b949_32.context = .yes ∧ e.party check_8ff6bb81b949_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8ff6bb81b949_32.action = .yes ∧ qualification check_8ff6bb81b949_32 e = .yes :=
  review_iff check_8ff6bb81b949_32 e
example : tests check_8ff6bb81b949_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176938f6b721774
原文节选
第十七条（节选）　设区的市、自治州、县(市、区)人民政府应当统筹规划、建设应急避难场所，设置明显标志，并通过广播、电视、报纸、电子显示屏、手机短信等方式公示具体地址。
同一主体整组行为的履行义务
-/
def check_29affa43c86a_17 : Rule :=
  ⟨"本条适用范围与共同条件", "设区的市、自治州、县(市、区)人民政府", "", "统筹规划、建设应急避难场所，设置明显标志，并通过广播、电视、报纸、电子显示屏、手机短信等方式公示具体地址", .duty⟩
theorem rule_29affa43c86a_17 (e : Evidence) :
    review check_29affa43c86a_17 e = outcome check_29affa43c86a_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_29affa43c86a_17.context = .yes ∧ e.party check_29affa43c86a_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_29affa43c86a_17.action = .yes ∧ qualification check_29affa43c86a_17 e = .yes :=
  review_iff check_29affa43c86a_17 e
example : tests check_29affa43c86a_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省生猪屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50191300be672609e
原文节选
第十六条（节选）　县级以上人民政府农业农村主管部门应当建立举报奖励制度，公布举报电话、信箱或者电子邮箱，受理生猪屠宰违法行为的举报；
同一主体整组行为的履行义务
-/
def check_05bbd60d7081_16 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府农业农村主管部门", "", "建立举报奖励制度，公布举报电话、信箱或者电子邮箱，受理生猪屠宰违法行为的举报", .duty⟩
theorem rule_05bbd60d7081_16 (e : Evidence) :
    review check_05bbd60d7081_16 e = outcome check_05bbd60d7081_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_05bbd60d7081_16.context = .yes ∧ e.party check_05bbd60d7081_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_05bbd60d7081_16.action = .yes ∧ qualification check_05bbd60d7081_16 e = .yes :=
  review_iff check_05bbd60d7081_16 e
example : tests check_05bbd60d7081_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
