import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《贵州省噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5d05b5d61
原文节选
第三十三条（节选）　生态环境主管部门会同公安机关根据声环境保护的需要，可以划定禁止机动车行驶和使用喇叭等声响装置的路段和时间，向社会公告，并由公安机关交通管理部门依法设置相关标志、标线。
分句前提与独立选择许可核查
-/
def check_b581e6e7ef0b_33 : Rule :=
  ⟨"生态环境主管部门会同公安机关根据声环境保护的需要，", "本分句依上下文确定的适用主体", "", "划定禁止机动车行驶和使用喇叭等声响装置的路段和时间", .choice⟩
theorem rule_b581e6e7ef0b_33 (e : Evidence) :
    review check_b581e6e7ef0b_33 e = outcome check_b581e6e7ef0b_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_b581e6e7ef0b_33.context = .yes ∧ e.party check_b581e6e7ef0b_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b581e6e7ef0b_33.action = .yes ∧ qualification check_b581e6e7ef0b_33 e = .yes :=
  review_iff check_b581e6e7ef0b_33 e
example : tests check_b581e6e7ef0b_33 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《贵州省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d780aad2b14c2
原文节选
第十三条（节选）　省人民代表大会法制委员会（以下简称法制委员会）根据各代表团和有关专门委员会的审议意见，对法规案进行统一审议，向主席团提出审议结果报告和法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议。
分句前提与独立义务核查
-/
def check_3f94a88eb82f_13 : Rule :=
  ⟨"省人民代表大会法制委员会（以下简称法制委员会）根据各代表团和有关专门委员会的审议意见，对法规案进行统一审议，向主席团提出审议结果报告和法规草案修改稿", "对重要的不同意见", "", "在审议结果报告中予以说明", .duty⟩
theorem rule_3f94a88eb82f_13 (e : Evidence) :
    review check_3f94a88eb82f_13 e = outcome check_3f94a88eb82f_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_3f94a88eb82f_13.context = .yes ∧ e.party check_3f94a88eb82f_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3f94a88eb82f_13.action = .yes ∧ qualification check_3f94a88eb82f_13 e = .yes :=
  review_iff check_3f94a88eb82f_13 e
example : tests check_3f94a88eb82f_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省大数据安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d13ff31d657d6
原文节选
第十六条（节选）　采集数据应当具有合法目的和用途，遵循最小且必要和正当原则，禁止过度采集；
分句前提与独立义务核查
-/
def check_a29264758ec6_16 : Rule :=
  ⟨"采集数据", "本分句依上下文确定的适用主体", "", "具有合法目的和用途", .duty⟩
theorem rule_a29264758ec6_16 (e : Evidence) :
    review check_a29264758ec6_16 e = outcome check_a29264758ec6_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_a29264758ec6_16.context = .yes ∧ e.party check_a29264758ec6_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a29264758ec6_16.action = .yes ∧ qualification check_a29264758ec6_16 e = .yes :=
  review_iff check_a29264758ec6_16 e
example : tests check_a29264758ec6_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a7452ef1a74
原文节选
第十二条（节选）　参与建筑活动的劳务作业人员，用人单位应当对其进行岗前技术、安全生产培训，经考核合格方可上岗。
分句前提与独立义务核查
-/
def check_314e16b7b217_12 : Rule :=
  ⟨"参与建筑活动的劳务作业人员", "用人单位", "", "对其进行岗前技术、安全生产培训", .duty⟩
theorem rule_314e16b7b217_12 (e : Evidence) :
    review check_314e16b7b217_12 e = outcome check_314e16b7b217_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_314e16b7b217_12.context = .yes ∧ e.party check_314e16b7b217_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_314e16b7b217_12.action = .yes ∧ qualification check_314e16b7b217_12 e = .yes :=
  review_iff check_314e16b7b217_12 e
example : tests check_314e16b7b217_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181900f8e940190108d0da606b0
原文节选
第八条（节选）　应当火化的遗体，死者原所在单位或者其亲属一般应当在24小时内通知殡仪馆、火葬场或者殡仪服务站接运。
分句前提与独立义务核查
-/
def check_d2ece5196b79_8 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "火化的遗体", .duty⟩
theorem rule_d2ece5196b79_8 (e : Evidence) :
    review check_d2ece5196b79_8 e = outcome check_d2ece5196b79_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_d2ece5196b79_8.context = .yes ∧ e.party check_d2ece5196b79_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d2ece5196b79_8.action = .yes ∧ qualification check_d2ece5196b79_8 e = .yes :=
  review_iff check_d2ece5196b79_8 e
example : tests check_d2ece5196b79_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ad8f5191465
原文节选
第十九条（节选）　任何单位和个人不得侵占、破坏水利工程建筑物及其观测、防汛、通讯、输变电、水文、交通等附属设施，不得擅自移动、覆盖、涂改、拆除、损毁界桩、界碑、标识，不得在水利工程专用输电、通信线路上架线和接线。
分句前提与独立禁止事项核查
-/
def check_7a1225cc6167_19 : Rule :=
  ⟨"本条适用范围与共同条件", "任何单位和个人", "", "侵占、破坏水利工程建筑物及其观测、防汛、通讯、输变电、水文、交通等附属设施", .ban⟩
theorem rule_7a1225cc6167_19 (e : Evidence) :
    review check_7a1225cc6167_19 e = outcome check_7a1225cc6167_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_7a1225cc6167_19.context = .yes ∧ e.party check_7a1225cc6167_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7a1225cc6167_19.action = .yes ∧ qualification check_7a1225cc6167_19 e = .yes :=
  review_iff check_7a1225cc6167_19 e
example : tests check_7a1225cc6167_19 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《贵州省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196138661df4bf3
原文节选
第二十七条（节选）　专职消防队等消防组织的执勤消防车，按照特种车辆登记和管理，可以安装、使用警报器、标志灯具和消防专用标志。
分句前提与独立选择许可核查
-/
def check_662daf1c56b6_27 : Rule :=
  ⟨"专职消防队等消防组织的执勤消防车，按照特种车辆登记和管理，", "本分句依上下文确定的适用主体", "", "安装、使用警报器、标志灯具和消防专用标志", .choice⟩
theorem rule_662daf1c56b6_27 (e : Evidence) :
    review check_662daf1c56b6_27 e = outcome check_662daf1c56b6_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_662daf1c56b6_27.context = .yes ∧ e.party check_662daf1c56b6_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_662daf1c56b6_27.action = .yes ∧ qualification check_662daf1c56b6_27 e = .yes :=
  review_iff check_662daf1c56b6_27 e
example : tests check_662daf1c56b6_27 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《贵州省生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05add768e14a1
原文节选
第二十六条（节选）　各级人民政府应当对划入生态保护红线区域的禁止开发区、自然保护区、风景名胜区、森林公园、湿地公园、集中式饮用水水源地及重要地质遗迹、自然遗迹、人文遗迹和一千亩以上集中连片优质耕地实行永久性保护，确保红线区域面积占全省国土面积的百分之三十以上。
分句前提与独立义务核查
-/
def check_7dcdcdea39ef_26 : Rule :=
  ⟨"本条适用范围与共同条件", "各级人民政府", "", "对划入生态保护红线区域的禁止开发区、自然保护区、风景名胜区、森林公园、湿地公园、集中式饮用水水源地及重要地质遗迹、自然遗迹、人文遗迹和一千亩以上集中连片优质耕地实行永久性保护", .duty⟩
theorem rule_7dcdcdea39ef_26 (e : Evidence) :
    review check_7dcdcdea39ef_26 e = outcome check_7dcdcdea39ef_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_7dcdcdea39ef_26.context = .yes ∧ e.party check_7dcdcdea39ef_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7dcdcdea39ef_26.action = .yes ∧ qualification check_7dcdcdea39ef_26 e = .yes :=
  review_iff check_7dcdcdea39ef_26 e
example : tests check_7dcdcdea39ef_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116c27d91ca9
原文节选
第二十条（节选）　因特殊情况不能依法履行植树义务的单位和个人，应当提出申请，经当地绿化委员会批准，可以交纳一定数额的绿化费，由当地绿化委员会或者其委托的单位组织绿化，并保证绿化质量。
分句前提与独立义务核查
-/
def check_e9f8a6ff89a5_20 : Rule :=
  ⟨"因特殊情况不能依法履行植树义务的单位和个人，", "本分句依上下文确定的适用主体", "", "提出申请", .duty⟩
theorem rule_e9f8a6ff89a5_20 (e : Evidence) :
    review check_e9f8a6ff89a5_20 e = outcome check_e9f8a6ff89a5_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_e9f8a6ff89a5_20.context = .yes ∧ e.party check_e9f8a6ff89a5_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e9f8a6ff89a5_20.action = .yes ∧ qualification check_e9f8a6ff89a5_20 e = .yes :=
  review_iff check_e9f8a6ff89a5_20 e
example : tests check_e9f8a6ff89a5_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省黔中水利枢纽工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad81f595e5c
原文节选
第二十四条（节选）　禁止任何单位和个人在黔中水利枢纽工程管理和保护范围内拦截和抢占水源，擅自引水、提水或者实施其他破坏正常调水、供水秩序的行为。
分句前提与独立禁止事项核查
-/
def check_707974229dac_24 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "任何单位和个人在黔中水利枢纽工程管理和保护范围内拦截和抢占水源", .ban⟩
theorem rule_707974229dac_24 (e : Evidence) :
    review check_707974229dac_24 e = outcome check_707974229dac_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_707974229dac_24.context = .yes ∧ e.party check_707974229dac_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_707974229dac_24.action = .yes ∧ qualification check_707974229dac_24 e = .yes :=
  review_iff check_707974229dac_24 e
example : tests check_707974229dac_24 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
