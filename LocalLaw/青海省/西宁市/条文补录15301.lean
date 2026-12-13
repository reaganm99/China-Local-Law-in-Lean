import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《西宁市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d4a9789ec754e
原文节选
第八条（节选）　自然资源规划、生态环境、水务、交通运输、城乡建设、教育等部门应当按照各自职责做好义务植树相关工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_57a001b8b52d_8 : Rule :=
  ⟨"自然资源规划、生态环境、水务、交通运输、城乡建设、教育等部门", "自然资源规划、生态环境、水务、交通运输、城乡建设、教育等部门", "", "按照各自职责做好义务植树相关工作", .duty⟩
theorem rule_57a001b8b52d_8 (e : Evidence) :
    review check_57a001b8b52d_8 e = outcome check_57a001b8b52d_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_57a001b8b52d_8.context = .yes ∧ e.party check_57a001b8b52d_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_57a001b8b52d_8.action = .yes ∧ qualification check_57a001b8b52d_8 e = .yes :=
  review_iff check_57a001b8b52d_8 e
example : tests check_57a001b8b52d_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西宁市南北山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f401537f76e2
原文节选
第三十二条（节选）　南北山绿化主管部门和区（县）人民政府应当组织承包方建立防火队伍，划定防火区域，落实防火责任。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_313ea1f1c963_32 : Rule :=
  ⟨"南北山绿化主管部门和区（县）人民政府", "南北山绿化主管部门和区（县）人民政府", "", "组织承包方建立防火队伍，划定防火区域，落实防火责任", .duty⟩
theorem rule_313ea1f1c963_32 (e : Evidence) :
    review check_313ea1f1c963_32 e = outcome check_313ea1f1c963_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_313ea1f1c963_32.context = .yes ∧ e.party check_313ea1f1c963_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_313ea1f1c963_32.action = .yes ∧ qualification check_313ea1f1c963_32 e = .yes :=
  review_iff check_313ea1f1c963_32 e
example : tests check_313ea1f1c963_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西宁市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18bd9a6181729
原文节选
第十五条（节选）　在街道、广场、公园等公共场所组织或者开展娱乐、健身等活动，应当遵守公共场所管理者有关活动区域、时段、音量等规定，采取有效措施，防止噪声污染；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c2cb99ba4d3c_15 : Rule :=
  ⟨"在街道、广场、公园等公共场所组织或者开展娱乐、健身等活动，", "本分句依上下文确定的适用主体", "", "遵守公共场所管理者有关活动区域、时段、音量等规定，采取有效措施，防止噪声污染", .duty⟩
theorem rule_c2cb99ba4d3c_15 (e : Evidence) :
    review check_c2cb99ba4d3c_15 e = outcome check_c2cb99ba4d3c_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_c2cb99ba4d3c_15.context = .yes ∧ e.party check_c2cb99ba4d3c_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c2cb99ba4d3c_15.action = .yes ∧ qualification check_c2cb99ba4d3c_15 e = .yes :=
  review_iff check_c2cb99ba4d3c_15 e
example : tests check_c2cb99ba4d3c_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西宁市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ab07ea0f6f61
原文节选
第三十四条（节选）　劝阻、制止无效的，应当及时向市、县（区）园林绿化行政主管部门报告；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1afd785b7837_34 : Rule :=
  ⟨"劝阻、制止无效的，", "本分句依上下文确定的适用主体", "及时", "向市、县（区）园林绿化行政主管部门报告", .duty⟩
theorem rule_1afd785b7837_34 (e : Evidence) :
    review check_1afd785b7837_34 e = outcome check_1afd785b7837_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_1afd785b7837_34.context = .yes ∧ e.party check_1afd785b7837_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1afd785b7837_34.action = .yes ∧ qualification check_1afd785b7837_34 e = .yes :=
  review_iff check_1afd785b7837_34 e
example : tests check_1afd785b7837_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《西宁市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019443a064176cde
原文节选
第十二条（节选）　管廊建设应当办理建设工程手续。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fc1a75d9e9cf_12 : Rule :=
  ⟨"管廊建设", "管廊建设", "", "办理建设工程手续", .duty⟩
theorem rule_fc1a75d9e9cf_12 (e : Evidence) :
    review check_fc1a75d9e9cf_12 e = outcome check_fc1a75d9e9cf_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc1a75d9e9cf_12.context = .yes ∧ e.party check_fc1a75d9e9cf_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc1a75d9e9cf_12.action = .yes ∧ qualification check_fc1a75d9e9cf_12 e = .yes :=
  review_iff check_fc1a75d9e9cf_12 e
example : tests check_fc1a75d9e9cf_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西宁市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe940a3fbf
原文节选
第十条（节选）　市辖县内形成的，向所在地城建档案馆（室）移交，列入市级以上的重点建设工程项目，应当同时向市城建档案馆移交；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a064dd8dea17_10 : Rule :=
  ⟨"市辖县内形成的，向所在地城建档案馆（室）移交，列入市级以上的重点建设工程项目，", "本分句依上下文确定的适用主体", "", "同时向市城建档案馆移交", .duty⟩
theorem rule_a064dd8dea17_10 (e : Evidence) :
    review check_a064dd8dea17_10 e = outcome check_a064dd8dea17_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_a064dd8dea17_10.context = .yes ∧ e.party check_a064dd8dea17_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a064dd8dea17_10.action = .yes ∧ qualification check_a064dd8dea17_10 e = .yes :=
  review_iff check_a064dd8dea17_10 e
example : tests check_a064dd8dea17_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西宁市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cda30c906293
原文节选
第十九条（节选）　市、县人民政府住房保障房产主管部门对已核发商品房预售许可证的项目进行跟踪监督，发现有不符合预售许可的行为时，应当责令预售人限期改正。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9fb75a0608cc_19 : Rule :=
  ⟨"市、县人民政府住房保障房产主管部门对已核发商品房预售许可证的项目进行跟踪监督，发现有不符合预售许可的行为时，", "本分句依上下文确定的适用主体", "", "责令预售人限期改正", .duty⟩
theorem rule_9fb75a0608cc_19 (e : Evidence) :
    review check_9fb75a0608cc_19 e = outcome check_9fb75a0608cc_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_9fb75a0608cc_19.context = .yes ∧ e.party check_9fb75a0608cc_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9fb75a0608cc_19.action = .yes ∧ qualification check_9fb75a0608cc_19 e = .yes :=
  review_iff check_9fb75a0608cc_19 e
example : tests check_9fb75a0608cc_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西宁市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019f07250cce707c
原文节选
第十二条（节选）　生产经营单位应当依法参加工伤保险，为从业人员缴纳保险费。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_19e1887cc19d_12 : Rule :=
  ⟨"生产经营单位", "生产经营单位", "依法", "参加工伤保险，为从业人员缴纳保险费", .duty⟩
theorem rule_19e1887cc19d_12 (e : Evidence) :
    review check_19e1887cc19d_12 e = outcome check_19e1887cc19d_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_19e1887cc19d_12.context = .yes ∧ e.party check_19e1887cc19d_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_19e1887cc19d_12.action = .yes ∧ qualification check_19e1887cc19d_12 e = .yes :=
  review_iff check_19e1887cc19d_12 e
example : tests check_19e1887cc19d_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《西宁市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f10959292252
原文节选
第三十一条（节选）　因紧急抢修供水、排水、供气、供电、通信等设施需要挖掘城市道路的，可以先行破路抢修，同时向市、县（区）市政设施行政主管部门和公安机关交通管理部门报告，在24小时内按照规定补办批准手续。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_972e51a6eb71_31 : Rule :=
  ⟨"因紧急抢修供水、排水、供气、供电、通信等设施需要挖掘城市道路的，", "本分句依上下文确定的适用主体", "", "先行破路抢修，同时向市、县（区）市政设施行政主管部门和公安机关交通管理部门报告，在24小时内按照规定补办批准手续", .choice⟩
theorem rule_972e51a6eb71_31 (e : Evidence) :
    review check_972e51a6eb71_31 e = outcome check_972e51a6eb71_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_972e51a6eb71_31.context = .yes ∧ e.party check_972e51a6eb71_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_972e51a6eb71_31.action = .yes ∧ qualification check_972e51a6eb71_31 e = .yes :=
  review_iff check_972e51a6eb71_31 e
example : tests check_972e51a6eb71_31 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《西宁市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f10959292252
原文节选
第三十六条（节选）　在城市桥梁上架设市政管线的，应当取得原设计单位的技术安全意见后报市、县（区）市政设施行政主管部门审批。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_972e51a6eb71_36 : Rule :=
  ⟨"在城市桥梁上架设市政管线的，", "本分句依上下文确定的适用主体", "", "取得原设计单位的技术安全意见后报市、县（区）市政设施行政主管部门审批", .duty⟩
theorem rule_972e51a6eb71_36 (e : Evidence) :
    review check_972e51a6eb71_36 e = outcome check_972e51a6eb71_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_972e51a6eb71_36.context = .yes ∧ e.party check_972e51a6eb71_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_972e51a6eb71_36.action = .yes ∧ qualification check_972e51a6eb71_36 e = .yes :=
  review_iff check_972e51a6eb71_36 e
example : tests check_972e51a6eb71_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西宁市建设绿色发展样板城市促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3155582451e
原文节选
第十五条（节选）　市、县（区）人民政府、园区管委会应当培育高原民族文化产业发展基地，实施多元文化品牌，建设绿色生活体验馆、文化创意孵化基地等文化设施，发展体现生态文化、地方特色、民族民俗的绿色文化事业和文化产业。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1445905ad4fa_15 : Rule :=
  ⟨"市、县（区）人民政府、园区管委会", "本分句依上下文确定的适用主体", "", "培育高原民族文化产业发展基地，实施多元文化品牌，建设绿色生活体验馆、文化创意孵化基地等文化设施，发展体现生态文化、地方特色、民族民俗的绿色文化事业和文化产业", .duty⟩
theorem rule_1445905ad4fa_15 (e : Evidence) :
    review check_1445905ad4fa_15 e = outcome check_1445905ad4fa_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_1445905ad4fa_15.context = .yes ∧ e.party check_1445905ad4fa_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1445905ad4fa_15.action = .yes ∧ qualification check_1445905ad4fa_15 e = .yes :=
  review_iff check_1445905ad4fa_15 e
example : tests check_1445905ad4fa_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d2473f95425de
原文节选
第十七条（节选）　赡养人与老年人分开居住的，应当经常看望或者问候老年人；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c36ce0762149_17 : Rule :=
  ⟨"赡养人与老年人分开居住的，", "本分句依上下文确定的适用主体", "", "经常看望或者问候老年人", .duty⟩
theorem rule_c36ce0762149_17 (e : Evidence) :
    review check_c36ce0762149_17 e = outcome check_c36ce0762149_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_c36ce0762149_17.context = .yes ∧ e.party check_c36ce0762149_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c36ce0762149_17.action = .yes ∧ qualification check_c36ce0762149_17 e = .yes :=
  review_iff check_c36ce0762149_17 e
example : tests check_c36ce0762149_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d2473f95425de
原文节选
第十八条（节选）　鼓励见义勇为，对见义勇为者除按照规定予以表彰和奖励外，生活有困难的，市、县（区）人民政府应当予以救助。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c36ce0762149_18 : Rule :=
  ⟨"鼓励见义勇为，对见义勇为者除按照规定予以表彰和奖励外，生活有困难的", "市、县（区）人民政府", "", "予以救助", .duty⟩
theorem rule_c36ce0762149_18 (e : Evidence) :
    review check_c36ce0762149_18 e = outcome check_c36ce0762149_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_c36ce0762149_18.context = .yes ∧ e.party check_c36ce0762149_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c36ce0762149_18.action = .yes ∧ qualification check_c36ce0762149_18 e = .yes :=
  review_iff check_c36ce0762149_18 e
example : tests check_c36ce0762149_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西宁市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192700a348173d0
原文节选
第二十八条（节选）　任何单位和个人未取得旅行社业务经营许可，不得以购物（会员）送旅游，旅游赠礼品和康养活动等名义，或者以宾馆酒店、行业组织、车友会、驴友会、俱乐部等形式以及其他名义或者利用网络社交工具等手段，从事旅行社业务。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_282bce5024c0_28 : Rule :=
  ⟨"任何单位和个人未取得旅行社业务经营许可，", "本分句依上下文确定的适用主体", "", "以购物（会员）送旅游，旅游赠礼品和康养活动等名义，或者以宾馆酒店、行业组织、车友会、驴友会、俱乐部等形式以及其他名义或者利用网络社交工具等手段，从事旅行社业务", .ban⟩
theorem rule_282bce5024c0_28 (e : Evidence) :
    review check_282bce5024c0_28 e = outcome check_282bce5024c0_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_282bce5024c0_28.context = .yes ∧ e.party check_282bce5024c0_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_282bce5024c0_28.action = .yes ∧ qualification check_282bce5024c0_28 e = .yes :=
  review_iff check_282bce5024c0_28 e
example : tests check_282bce5024c0_28 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《西宁市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192700a348173d0
原文节选
第三十五条（节选）　旅行社、景区、景点、住宿、旅游交通以及从事高空、高速、水上、潜水、探险等高风险旅游项目经营者应当依法投保相关责任保险，提示旅游者投保人身意外伤害保险。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_282bce5024c0_35 : Rule :=
  ⟨"旅行社、景区、景点、住宿、旅游交通以及从事高空、高速、水上、潜水、探险等高风险旅游项目经营者", "旅行社、景区、景点、住宿、旅游交通以及从事高空、高速、水上、潜水、探险等高风险旅游项目经营者", "依法", "投保相关责任保险，提示旅游者投保人身意外伤害保险", .duty⟩
theorem rule_282bce5024c0_35 (e : Evidence) :
    review check_282bce5024c0_35 e = outcome check_282bce5024c0_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_282bce5024c0_35.context = .yes ∧ e.party check_282bce5024c0_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_282bce5024c0_35.action = .yes ∧ qualification check_282bce5024c0_35 e = .yes :=
  review_iff check_282bce5024c0_35 e
example : tests check_282bce5024c0_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《西宁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c6266e2ec70d4
原文节选
第十一条（节选）　有固定生产经营场所的个体工商户应当负责本场所消防安全，落实消防安全职责。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_628a85878e3b_11 : Rule :=
  ⟨"有固定生产经营场所的个体工商户", "本分句依上下文确定的适用主体", "", "负责本场所消防安全，落实消防安全职责", .duty⟩
theorem rule_628a85878e3b_11 (e : Evidence) :
    review check_628a85878e3b_11 e = outcome check_628a85878e3b_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_628a85878e3b_11.context = .yes ∧ e.party check_628a85878e3b_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_628a85878e3b_11.action = .yes ∧ qualification check_628a85878e3b_11 e = .yes :=
  review_iff check_628a85878e3b_11 e
example : tests check_628a85878e3b_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西宁市湟水流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194438ef0106e6d
原文节选
第八条（节选）　本市湟水流域水生态环境保护规划应当包含湟水流域重要河流水质、生物多样性、饮用水水源地、自然保护区、自然人工湿地、水环境功能区、生态流量等内容。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6ace1ba4279a_8 : Rule :=
  ⟨"本市湟水流域水生态环境保护规划", "本市湟水流域水生态环境保护规划", "", "包含湟水流域重要河流水质、生物多样性、饮用水水源地、自然保护区、自然人工湿地、水环境功能区、生态流量等内容", .duty⟩
theorem rule_6ace1ba4279a_8 (e : Evidence) :
    review check_6ace1ba4279a_8 e = outcome check_6ace1ba4279a_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ace1ba4279a_8.context = .yes ∧ e.party check_6ace1ba4279a_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ace1ba4279a_8.action = .yes ∧ qualification check_6ace1ba4279a_8 e = .yes :=
  review_iff check_6ace1ba4279a_8 e
example : tests check_6ace1ba4279a_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西宁市湟水流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194438ef0106e6d
原文节选
第二十六条（节选）　可能发生水污染事故的企业事业单位，应当制定有关水污染事故的应急方案，并定期进行演练。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6ace1ba4279a_26 : Rule :=
  ⟨"可能发生水污染事故的企业事业单位，", "本分句依上下文确定的适用主体", "", "制定有关水污染事故的应急方案，并定期进行演练", .duty⟩
theorem rule_6ace1ba4279a_26 (e : Evidence) :
    review check_6ace1ba4279a_26 e = outcome check_6ace1ba4279a_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ace1ba4279a_26.context = .yes ∧ e.party check_6ace1ba4279a_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ace1ba4279a_26.action = .yes ∧ qualification check_6ace1ba4279a_26 e = .yes :=
  review_iff check_6ace1ba4279a_26 e
example : tests check_6ace1ba4279a_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西宁市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b59eb9a10e3
原文节选
第十七条（节选）　市、县（区）人民政府在城市开发建设中应当依法同步规划和建设城市污水处理、垃圾转运和处理、医疗废物集中处理以及其他危险废物集中处理等环境保护基础设施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_666ea80f18bf_17 : Rule :=
  ⟨"市、县（区）人民政府在城市开发建设中", "本分句依上下文确定的适用主体", "依法", "同步规划和建设城市污水处理、垃圾转运和处理、医疗废物集中处理以及其他危险废物集中处理等环境保护基础设施", .duty⟩
theorem rule_666ea80f18bf_17 (e : Evidence) :
    review check_666ea80f18bf_17 e = outcome check_666ea80f18bf_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_666ea80f18bf_17.context = .yes ∧ e.party check_666ea80f18bf_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_666ea80f18bf_17.action = .yes ∧ qualification check_666ea80f18bf_17 e = .yes :=
  review_iff check_666ea80f18bf_17 e
example : tests check_666ea80f18bf_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《西宁市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b59eb9a10e3
原文节选
第十九条（节选）　市、县（区）人民政府应当采取有效措施，加强对具有重要生态服务功能和生态价值的生态系统的保护。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_666ea80f18bf_19 : Rule :=
  ⟨"市、县（区）人民政府", "市、县（区）人民政府", "", "采取有效措施，加强对具有重要生态服务功能和生态价值的生态系统的保护", .duty⟩
theorem rule_666ea80f18bf_19 (e : Evidence) :
    review check_666ea80f18bf_19 e = outcome check_666ea80f18bf_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_666ea80f18bf_19.context = .yes ∧ e.party check_666ea80f18bf_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_666ea80f18bf_19.action = .yes ∧ qualification check_666ea80f18bf_19 e = .yes :=
  review_iff check_666ea80f18bf_19 e
example : tests check_666ea80f18bf_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西宁市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b59eb9a10e3
原文节选
第三十六条（节选）　市、县（区）人民政府农业农村主管部门应当对畜禽、水产养殖废弃物综合利用以及化肥、农药等投入品的使用进行指导和服务，合理控制化肥农药施用强度，防止造成环境污染或者其他生态破坏。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_666ea80f18bf_36 : Rule :=
  ⟨"市、县（区）人民政府农业农村主管部门", "市、县（区）人民政府农业农村主管部门", "", "对畜禽、水产养殖废弃物综合利用以及化肥、农药等投入品的使用进行指导和服务，合理控制化肥农药施用强度，防止造成环境污染或者其他生态破坏", .duty⟩
theorem rule_666ea80f18bf_36 (e : Evidence) :
    review check_666ea80f18bf_36 e = outcome check_666ea80f18bf_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_666ea80f18bf_36.context = .yes ∧ e.party check_666ea80f18bf_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_666ea80f18bf_36.action = .yes ∧ qualification check_666ea80f18bf_36 e = .yes :=
  review_iff check_666ea80f18bf_36 e
example : tests check_666ea80f18bf_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西宁市防御雷电灾害条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179cfc4c1951fb7
原文节选
第七条（节选）　新建、改建、扩建建（构）筑物、场所和设施的雷电防护装置应当与主体工程同时设计、同时施工、同时投入使用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c9ecac3a64b9_7 : Rule :=
  ⟨"新建、改建、扩建建（构）筑物、场所和设施的雷电防护装置", "本分句依上下文确定的适用主体", "", "与主体工程同时设计、同时施工、同时投入使用", .duty⟩
theorem rule_c9ecac3a64b9_7 (e : Evidence) :
    review check_c9ecac3a64b9_7 e = outcome check_c9ecac3a64b9_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_c9ecac3a64b9_7.context = .yes ∧ e.party check_c9ecac3a64b9_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c9ecac3a64b9_7.action = .yes ∧ qualification check_c9ecac3a64b9_7 e = .yes :=
  review_iff check_c9ecac3a64b9_7 e
example : tests check_c9ecac3a64b9_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西宁市防御雷电灾害条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179cfc4c1951fb7
原文节选
第十条（节选）　雷电防护装置检测单位应当按照国家有关标准和规范，进行雷电防护装置检测，对检测结果负责，并接受当地气象主管机构的抽检。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c9ecac3a64b9_10 : Rule :=
  ⟨"雷电防护装置检测单位", "雷电防护装置检测单位", "", "按照国家有关标准和规范，进行雷电防护装置检测，对检测结果负责，并接受当地气象主管机构的抽检", .duty⟩
theorem rule_c9ecac3a64b9_10 (e : Evidence) :
    review check_c9ecac3a64b9_10 e = outcome check_c9ecac3a64b9_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_c9ecac3a64b9_10.context = .yes ∧ e.party check_c9ecac3a64b9_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c9ecac3a64b9_10.action = .yes ∧ qualification check_c9ecac3a64b9_10 e = .yes :=
  review_iff check_c9ecac3a64b9_10 e
example : tests check_c9ecac3a64b9_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
