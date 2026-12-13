import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《凉山彝族自治州中医药保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b2e7d9f3f38
原文节选
第十七条（节选）　自治州、县（市）人民政府应当合理规划和设置中医医疗机构，建立健全中医医疗服务体系。
明示主体的整句履行义务
-/
def check_570e1d1c54eb_17 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "", "合理规划和设置中医医疗机构，建立健全中医医疗服务体系", .duty⟩
theorem rule_570e1d1c54eb_17 (e : Evidence) :
    review check_570e1d1c54eb_17 e = outcome check_570e1d1c54eb_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_570e1d1c54eb_17.context = .yes ∧ e.party check_570e1d1c54eb_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_570e1d1c54eb_17.action = .yes ∧ qualification check_570e1d1c54eb_17 e = .yes :=
  review_iff check_570e1d1c54eb_17 e
example : tests check_570e1d1c54eb_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《凉山彝族自治州中医药保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b2e7d9f3f38
原文节选
第十八条（节选）　自治州、县（市）人民政府应当采取有效措施，促进全州优质中医医疗资源扩容下沉。
明示主体的整句履行义务
-/
def check_570e1d1c54eb_18 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "", "采取有效措施，促进全州优质中医医疗资源扩容下沉", .duty⟩
theorem rule_570e1d1c54eb_18 (e : Evidence) :
    review check_570e1d1c54eb_18 e = outcome check_570e1d1c54eb_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_570e1d1c54eb_18.context = .yes ∧ e.party check_570e1d1c54eb_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_570e1d1c54eb_18.action = .yes ∧ qualification check_570e1d1c54eb_18 e = .yes :=
  review_iff check_570e1d1c54eb_18 e
example : tests check_570e1d1c54eb_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《凉山彝族自治州安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7827e3e0a75
原文节选
第八条（节选）　安宁河流域县级以上地方人民政府应当加强应急管理，加强安宁河流域洪涝干旱、森林草原火灾、地质灾害、地震等灾害的监测预报预警、防御、应急处置、转移避险与恢复重建体系建设，提高防灾、减灾、抗灾、救灾能力。
明示主体的整句履行义务
-/
def check_25d18bb74d44_8 : Rule :=
  ⟨"安宁河流域县级以上地方人民政府", "安宁河流域县级以上地方人民政府", "", "加强应急管理，加强安宁河流域洪涝干旱、森林草原火灾、地质灾害、地震等灾害的监测预报预警、防御、应急处置、转移避险与恢复重建体系建设，提高防灾、减灾、抗灾、救灾能力", .duty⟩
theorem rule_25d18bb74d44_8 (e : Evidence) :
    review check_25d18bb74d44_8 e = outcome check_25d18bb74d44_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_25d18bb74d44_8.context = .yes ∧ e.party check_25d18bb74d44_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_25d18bb74d44_8.action = .yes ∧ qualification check_25d18bb74d44_8 e = .yes :=
  review_iff check_25d18bb74d44_8 e
example : tests check_25d18bb74d44_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《凉山彝族自治州安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7827e3e0a75
原文节选
第六十六条（节选）　自治州、安宁河流域县（市）司法机关应当与相邻同级司法机关协同建立健全安宁河流域保护司法工作协作机制，加强行政执法与刑事司法衔接，完善落实生态环境损害赔偿机制，支持和推动流域生态环境保护公益诉讼，共同预防和惩治安宁河流域破坏生态环境的各类违法犯罪活动。
明示主体的整句履行义务
-/
def check_25d18bb74d44_66 : Rule :=
  ⟨"自治州、安宁河流域县（市）司法机关", "自治州、安宁河流域县（市）司法机关", "", "与相邻同级司法机关协同建立健全安宁河流域保护司法工作协作机制，加强行政执法与刑事司法衔接，完善落实生态环境损害赔偿机制，支持和推动流域生态环境保护公益诉讼，共同预防和惩治安宁河流域破坏生态环境的各类违法犯罪活动", .duty⟩
theorem rule_25d18bb74d44_66 (e : Evidence) :
    review check_25d18bb74d44_66 e = outcome check_25d18bb74d44_66.mode true ↔ e.sameEvent = true ∧
    e.applies check_25d18bb74d44_66.context = .yes ∧ e.party check_25d18bb74d44_66.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_25d18bb74d44_66.action = .yes ∧ qualification check_25d18bb74d44_66 e = .yes :=
  review_iff check_25d18bb74d44_66 e
example : tests check_25d18bb74d44_66 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《凉山彝族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e74449040e5
原文节选
第二十八条（节选）　卫生健康部门、医疗机构应当加强文明行医、文明就医宣传，加强医护人员职业道德建设，进一步优化服务流程，改善医疗服务态度，加强医患沟通，营造良好的就医环境。
明示主体的整句履行义务
-/
def check_73fb3fb68f61_28 : Rule :=
  ⟨"卫生健康部门、医疗机构", "卫生健康部门、医疗机构", "", "加强文明行医、文明就医宣传，加强医护人员职业道德建设，进一步优化服务流程，改善医疗服务态度，加强医患沟通，营造良好的就医环境", .duty⟩
theorem rule_73fb3fb68f61_28 (e : Evidence) :
    review check_73fb3fb68f61_28 e = outcome check_73fb3fb68f61_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_73fb3fb68f61_28.context = .yes ∧ e.party check_73fb3fb68f61_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_73fb3fb68f61_28.action = .yes ∧ qualification check_73fb3fb68f61_28 e = .yes :=
  review_iff check_73fb3fb68f61_28 e
example : tests check_73fb3fb68f61_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
