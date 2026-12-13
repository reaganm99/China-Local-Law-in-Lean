import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《兰州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e4a49b1e51b2
原文节选
第五十一条（节选）　市、县（区）供水行政主管部门应当建立健全二次供水监督管理制度，
首项明确行为的履行义务
-/
def check_e6bc8387b3b0_51 : Rule :=
  ⟨"本条适用范围与共同条件", "市、县（区）供水行政主管部门", "", "建立健全二次供水监督管理制度", .duty⟩
theorem rule_e6bc8387b3b0_51 (e : Evidence) :
    review check_e6bc8387b3b0_51 e = outcome check_e6bc8387b3b0_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_e6bc8387b3b0_51.context = .yes ∧ e.party check_e6bc8387b3b0_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e6bc8387b3b0_51.action = .yes ∧ qualification check_e6bc8387b3b0_51 e = .yes :=
  review_iff check_e6bc8387b3b0_51 e
example : tests check_e6bc8387b3b0_51 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《兰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b6db5a6734c
原文节选
第十六条（节选）　养老服务设施建设应当符合国家相关标准，
首项明确行为的履行义务
-/
def check_e0f019f0edb5_16 : Rule :=
  ⟨"本条适用范围与共同条件", "养老服务设施建设", "", "符合国家相关标准", .duty⟩
theorem rule_e0f019f0edb5_16 (e : Evidence) :
    review check_e0f019f0edb5_16 e = outcome check_e0f019f0edb5_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_e0f019f0edb5_16.context = .yes ∧ e.party check_e0f019f0edb5_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e0f019f0edb5_16.action = .yes ∧ qualification check_e0f019f0edb5_16 e = .yes :=
  review_iff check_e0f019f0edb5_16 e
example : tests check_e0f019f0edb5_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《兰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b6db5a6734c
原文节选
第三十五条（节选）　市、县（区）民政、卫生健康、医保部门应当推动养老机构引进医疗资源，
首项明确行为的履行义务
-/
def check_e0f019f0edb5_35 : Rule :=
  ⟨"本条适用范围与共同条件", "市、县（区）民政、卫生健康、医保部门", "", "推动养老机构引进医疗资源", .duty⟩
theorem rule_e0f019f0edb5_35 (e : Evidence) :
    review check_e0f019f0edb5_35 e = outcome check_e0f019f0edb5_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_e0f019f0edb5_35.context = .yes ∧ e.party check_e0f019f0edb5_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e0f019f0edb5_35.action = .yes ∧ qualification check_e0f019f0edb5_35 e = .yes :=
  review_iff check_e0f019f0edb5_35 e
example : tests check_e0f019f0edb5_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《兰州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03dbcef3c49a3
原文节选
第五十四条（节选）　运输垃圾、渣土、砂石、土方、灰浆、煤炭等散装、流体物料的车辆和船舶应当采取密闭或者其他有效措施防止物料遗撒造成扬尘污染，
首项明确行为的履行义务
-/
def check_50618bb65177_54 : Rule :=
  ⟨"运输垃圾、渣土、砂石、土方、灰浆、煤炭等散装、流体物料的车辆和船舶", "本分句依上下文确定的适用主体", "", "采取密闭或者其他有效措施防止物料遗撒造成扬尘污染", .duty⟩
theorem rule_50618bb65177_54 (e : Evidence) :
    review check_50618bb65177_54 e = outcome check_50618bb65177_54.mode true ↔ e.sameEvent = true ∧
    e.applies check_50618bb65177_54.context = .yes ∧ e.party check_50618bb65177_54.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50618bb65177_54.action = .yes ∧ qualification check_50618bb65177_54 e = .yes :=
  review_iff check_50618bb65177_54 e
example : tests check_50618bb65177_54 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《兰州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0ade770f69e8
原文节选
第二十七条（节选）　新建、改建、扩建地下管线等需要挖掘城市道路的单位，应当于每年一月三十一日前向市政设施行政主管部门报送本年度道路挖掘计划，
首项明确行为的履行义务
-/
def check_2d08586e9de8_27 : Rule :=
  ⟨"新建、改建、扩建地下管线等需要挖掘城市道路的单位，", "本分句依上下文确定的适用主体", "", "于每年一月三十一日前向市政设施行政主管部门报送本年度道路挖掘计划", .duty⟩
theorem rule_2d08586e9de8_27 (e : Evidence) :
    review check_2d08586e9de8_27 e = outcome check_2d08586e9de8_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_2d08586e9de8_27.context = .yes ∧ e.party check_2d08586e9de8_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2d08586e9de8_27.action = .yes ∧ qualification check_2d08586e9de8_27 e = .yes :=
  review_iff check_2d08586e9de8_27 e
example : tests check_2d08586e9de8_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《兰州市文明城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199287d786275eb
原文节选
第十七条（节选）　市、县（区）人民政府及其有关部门应当积极推进爱国卫生运动，
首项明确行为的履行义务
-/
def check_24ab4220355f_17 : Rule :=
  ⟨"本条适用范围与共同条件", "市、县（区）人民政府及其有关部门", "", "积极推进爱国卫生运动", .duty⟩
theorem rule_24ab4220355f_17 (e : Evidence) :
    review check_24ab4220355f_17 e = outcome check_24ab4220355f_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_24ab4220355f_17.context = .yes ∧ e.party check_24ab4220355f_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_24ab4220355f_17.action = .yes ∧ qualification check_24ab4220355f_17 e = .yes :=
  review_iff check_24ab4220355f_17 e
example : tests check_24ab4220355f_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《兰州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4d346e33515
原文节选
第四十条（节选）　病媒生物预防控制应当采用科学方法，
首项明确行为的履行义务
-/
def check_8633607682b5_40 : Rule :=
  ⟨"病媒生物预防控制", "本分句依上下文确定的适用主体", "", "采用科学方法", .duty⟩
theorem rule_8633607682b5_40 (e : Evidence) :
    review check_8633607682b5_40 e = outcome check_8633607682b5_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_8633607682b5_40.context = .yes ∧ e.party check_8633607682b5_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8633607682b5_40.action = .yes ∧ qualification check_8633607682b5_40 e = .yes :=
  review_iff check_8633607682b5_40 e
example : tests check_8633607682b5_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
