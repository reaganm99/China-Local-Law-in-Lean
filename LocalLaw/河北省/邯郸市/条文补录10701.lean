import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《邯郸市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8f49a15101e
原文节选
第十六条（节选）　起草地方性法规案，应当就需要立法解决的问题进行调查研究，通过召开座谈会、论证会、听证会、协商会或者向社会公开法规草案等形式征求人民代表大会代表、相关部门、基层单位、有关专家和社会公众等方面意见。
主语或事项与履行记录
-/
def check_578ea3df8164_16 : Rule :=
  ⟨"起草地方性法规案，", .subject, "应当就需要立法解决的问题进行调查研究，通过召开座谈会、论证会、听证会、协商会或者向社会公开法规草案等形式征求人民代表大会代表、相关部门、基层单位、有关专家和社会公众等方面意见"⟩
theorem rule_578ea3df8164_16 (e : Evidence) :
    review check_578ea3df8164_16 e = .supports ↔ e.scope check_578ea3df8164_16.lead = .yes ∧
      e.subject check_578ea3df8164_16.lead = .yes ∧ frameMatches check_578ea3df8164_16 e = .yes ∧ e.excepted = .no ∧
      found check_578ea3df8164_16 e true = true ∧ found check_578ea3df8164_16 e false = false :=
  support_iff check_578ea3df8164_16 e
example : tests check_578ea3df8164_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《邯郸市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d0255696
原文节选
第二十三条（节选）　沿道路两侧的建筑物、构筑物应当退让道路红绿线。
主语或事项与履行记录
-/
def check_9bed9089730c_23 : Rule :=
  ⟨"沿道路两侧的建筑物、构筑物", .subject, "应当退让道路红绿线"⟩
theorem rule_9bed9089730c_23 (e : Evidence) :
    review check_9bed9089730c_23 e = .supports ↔ e.scope check_9bed9089730c_23.lead = .yes ∧
      e.subject check_9bed9089730c_23.lead = .yes ∧ frameMatches check_9bed9089730c_23 e = .yes ∧ e.excepted = .no ∧
      found check_9bed9089730c_23 e true = true ∧ found check_9bed9089730c_23 e false = false :=
  support_iff check_9bed9089730c_23 e
example : tests check_9bed9089730c_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《邯郸市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d0255696
原文节选
第四十七条（节选）　现有各类架空管线应当逐步改为入地敷设。
主语或事项与履行记录
-/
def check_9bed9089730c_47 : Rule :=
  ⟨"现有各类架空管线", .subject, "应当逐步改为入地敷设"⟩
theorem rule_9bed9089730c_47 (e : Evidence) :
    review check_9bed9089730c_47 e = .supports ↔ e.scope check_9bed9089730c_47.lead = .yes ∧
      e.subject check_9bed9089730c_47.lead = .yes ∧ frameMatches check_9bed9089730c_47 e = .yes ∧ e.excepted = .no ∧
      found check_9bed9089730c_47 e true = true ∧ found check_9bed9089730c_47 e false = false :=
  support_iff check_9bed9089730c_47 e
example : tests check_9bed9089730c_47 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《邯郸市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4998a07f72c8
原文节选
第十八条（节选）　新建、扩建和改建城市主要街道、重要路段、各类小区、大型公共设施的区域景观设计，应当体现本地特色并与周围环境相协调。
主语或事项与履行记录
-/
def check_2b7615f24642_18 : Rule :=
  ⟨"新建、扩建和改建城市主要街道、重要路段、各类小区、大型公共设施的区域景观设计，", .subject, "应当体现本地特色并与周围环境相协调"⟩
theorem rule_2b7615f24642_18 (e : Evidence) :
    review check_2b7615f24642_18 e = .supports ↔ e.scope check_2b7615f24642_18.lead = .yes ∧
      e.subject check_2b7615f24642_18.lead = .yes ∧ frameMatches check_2b7615f24642_18 e = .yes ∧ e.excepted = .no ∧
      found check_2b7615f24642_18 e true = true ∧ found check_2b7615f24642_18 e false = false :=
  support_iff check_2b7615f24642_18 e
example : tests check_2b7615f24642_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《邯郸市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4998a07f72c8
原文节选
第四十条（节选）　城市标志性建筑物、构筑物，繁华商业区的建筑物、构筑物，城市道路、桥梁、广场、街道游园、园林绿地、城区河道两侧游园及其他露天公共场所，应当按照城市夜景灯饰规划设置夜景灯饰，按时启闭。
主语或事项与履行记录
-/
def check_2b7615f24642_40 : Rule :=
  ⟨"城市标志性建筑物、构筑物，繁华商业区的建筑物、构筑物，城市道路、桥梁、广场、街道游园、园林绿地、城区河道两侧游园及其他露天公共场所，", .subject, "应当按照城市夜景灯饰规划设置夜景灯饰，按时启闭"⟩
theorem rule_2b7615f24642_40 (e : Evidence) :
    review check_2b7615f24642_40 e = .supports ↔ e.scope check_2b7615f24642_40.lead = .yes ∧
      e.subject check_2b7615f24642_40.lead = .yes ∧ frameMatches check_2b7615f24642_40 e = .yes ∧ e.excepted = .no ∧
      found check_2b7615f24642_40 e true = true ∧ found check_2b7615f24642_40 e false = false :=
  support_iff check_2b7615f24642_40 e
example : tests check_2b7615f24642_40 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《邯郸市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4998a07f72c8
原文节选
第五十五条（节选）　城市废弃物应当逐步做到分类收集、贮存、运输和处理。
主语或事项与履行记录
-/
def check_2b7615f24642_55 : Rule :=
  ⟨"城市废弃物", .subject, "应当逐步做到分类收集、贮存、运输和处理"⟩
theorem rule_2b7615f24642_55 (e : Evidence) :
    review check_2b7615f24642_55 e = .supports ↔ e.scope check_2b7615f24642_55.lead = .yes ∧
      e.subject check_2b7615f24642_55.lead = .yes ∧ frameMatches check_2b7615f24642_55 e = .yes ∧ e.excepted = .no ∧
      found check_2b7615f24642_55 e true = true ∧ found check_2b7615f24642_55 e false = false :=
  support_iff check_2b7615f24642_55 e
example : tests check_2b7615f24642_55 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《邯郸市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4998a07f72c8
原文节选
第七十六条（节选）　全社会都应当尊重环境卫生工作人员的劳动，服从城市管理行政执法人员的管理、监督、检查，为其履行职责提供便利。
主语或事项与履行记录
-/
def check_2b7615f24642_76 : Rule :=
  ⟨"全社会都", .subject, "应当尊重环境卫生工作人员的劳动，服从城市管理行政执法人员的管理、监督、检查，为其履行职责提供便利"⟩
theorem rule_2b7615f24642_76 (e : Evidence) :
    review check_2b7615f24642_76 e = .supports ↔ e.scope check_2b7615f24642_76.lead = .yes ∧
      e.subject check_2b7615f24642_76.lead = .yes ∧ frameMatches check_2b7615f24642_76 e = .yes ∧ e.excepted = .no ∧
      found check_2b7615f24642_76 e true = true ∧ found check_2b7615f24642_76 e false = false :=
  support_iff check_2b7615f24642_76 e
example : tests check_2b7615f24642_76 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《邯郸市基本农田保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287cba7f3839
原文节选
第七条（节选）　划定基本农田保护区，应当按照保证农业用地，兼顾非农业建设用地的原则，以土地利用总体规划和农业资源调查区划为依据，并与城市规划、村镇建设规划相协调。
主语或事项与履行记录
-/
def check_057d1334abd3_7 : Rule :=
  ⟨"划定基本农田保护区，", .subject, "应当按照保证农业用地，兼顾非农业建设用地的原则，以土地利用总体规划和农业资源调查区划为依据，并与城市规划、村镇建设规划相协调"⟩
theorem rule_057d1334abd3_7 (e : Evidence) :
    review check_057d1334abd3_7 e = .supports ↔ e.scope check_057d1334abd3_7.lead = .yes ∧
      e.subject check_057d1334abd3_7.lead = .yes ∧ frameMatches check_057d1334abd3_7 e = .yes ∧ e.excepted = .no ∧
      found check_057d1334abd3_7 e true = true ∧ found check_057d1334abd3_7 e false = false :=
  support_iff check_057d1334abd3_7 e
example : tests check_057d1334abd3_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《邯郸市市政设施条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016247ac85821d7f
原文节选
第十四条（节选）　新建、扩建、改建的市政设施鼓励采用新技术、新材料、新工艺，城市道路照明设施应当积极采用节能、环保的照明新光源、新产品。
主语或事项与履行记录
-/
def check_5357dddde63f_14 : Rule :=
  ⟨"新建、扩建、改建的市政设施鼓励采用新技术、新材料、新工艺，城市道路照明设施", .subject, "应当积极采用节能、环保的照明新光源、新产品"⟩
theorem rule_5357dddde63f_14 (e : Evidence) :
    review check_5357dddde63f_14 e = .supports ↔ e.scope check_5357dddde63f_14.lead = .yes ∧
      e.subject check_5357dddde63f_14.lead = .yes ∧ frameMatches check_5357dddde63f_14 e = .yes ∧ e.excepted = .no ∧
      found check_5357dddde63f_14 e true = true ∧ found check_5357dddde63f_14 e false = false :=
  support_iff check_5357dddde63f_14 e
example : tests check_5357dddde63f_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《邯郸市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9080f4854bcc
原文节选
第十二条（节选）　市、县级人民政府及其有关部门和单位应当根据大风、大雾、暴雨（雪）、寒潮的预警、发生情况，及时对供水、供电、燃气、供暖、通信等线路进行巡查，做好交通疏导、积水（雪、冰）清除、线路维护等工作。
主语或事项与履行记录
-/
def check_f1b305a135e4_12 : Rule :=
  ⟨"市、县级人民政府及其有关部门和单位", .subject, "应当根据大风、大雾、暴雨（雪）、寒潮的预警、发生情况，及时对供水、供电、燃气、供暖、通信等线路进行巡查，做好交通疏导、积水（雪、冰）清除、线路维护等工作"⟩
theorem rule_f1b305a135e4_12 (e : Evidence) :
    review check_f1b305a135e4_12 e = .supports ↔ e.scope check_f1b305a135e4_12.lead = .yes ∧
      e.subject check_f1b305a135e4_12.lead = .yes ∧ frameMatches check_f1b305a135e4_12 e = .yes ∧ e.excepted = .no ∧
      found check_f1b305a135e4_12 e true = true ∧ found check_f1b305a135e4_12 e false = false :=
  support_iff check_f1b305a135e4_12 e
example : tests check_f1b305a135e4_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《邯郸市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d907fab204bbc
原文节选
第十条（节选）　在管道燃气供气规划区域内，与新建、改建、扩建工程配套建设的管道燃气设施，应当与主体工程同时设计、同时施工、同时竣工验收。
主语或事项与履行记录
-/
def check_d2e797ab5d2c_10 : Rule :=
  ⟨"在管道燃气供气规划区域内，与新建、改建、扩建工程配套建设的管道燃气设施，", .subject, "应当与主体工程同时设计、同时施工、同时竣工验收"⟩
theorem rule_d2e797ab5d2c_10 (e : Evidence) :
    review check_d2e797ab5d2c_10 e = .supports ↔ e.scope check_d2e797ab5d2c_10.lead = .yes ∧
      e.subject check_d2e797ab5d2c_10.lead = .yes ∧ frameMatches check_d2e797ab5d2c_10 e = .yes ∧ e.excepted = .no ∧
      found check_d2e797ab5d2c_10 e true = true ∧ found check_d2e797ab5d2c_10 e false = false :=
  support_iff check_d2e797ab5d2c_10 e
example : tests check_d2e797ab5d2c_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《邯郸市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc126711d2dbc
原文节选
第十四条（节选）　移装电梯应当符合法律法规、安全技术规范以及相关标准要求。
主语或事项与履行记录
-/
def check_27b225a0a9f6_14 : Rule :=
  ⟨"移装电梯", .subject, "应当符合法律法规、安全技术规范以及相关标准要求"⟩
theorem rule_27b225a0a9f6_14 (e : Evidence) :
    review check_27b225a0a9f6_14 e = .supports ↔ e.scope check_27b225a0a9f6_14.lead = .yes ∧
      e.subject check_27b225a0a9f6_14.lead = .yes ∧ frameMatches check_27b225a0a9f6_14 e = .yes ∧ e.excepted = .no ∧
      found check_27b225a0a9f6_14 e true = true ∧ found check_27b225a0a9f6_14 e false = false :=
  support_iff check_27b225a0a9f6_14 e
example : tests check_27b225a0a9f6_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《邯郸市见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca538a6960270
原文节选
第四条（节选）　见义勇为人员的确认、奖励和保障，应当客观、公正、及时、有效，遵循政府主导与社会参与相结合、精神鼓励与物质奖励相结合、抚恤优待与社会保障相结合的原则。
主语或事项与履行记录
-/
def check_4c1e339b97ca_4 : Rule :=
  ⟨"见义勇为人员的确认、奖励和保障，", .subject, "应当客观、公正、及时、有效，遵循政府主导与社会参与相结合、精神鼓励与物质奖励相结合、抚恤优待与社会保障相结合的原则"⟩
theorem rule_4c1e339b97ca_4 (e : Evidence) :
    review check_4c1e339b97ca_4 e = .supports ↔ e.scope check_4c1e339b97ca_4.lead = .yes ∧
      e.subject check_4c1e339b97ca_4.lead = .yes ∧ frameMatches check_4c1e339b97ca_4 e = .yes ∧ e.excepted = .no ∧
      found check_4c1e339b97ca_4 e true = true ∧ found check_4c1e339b97ca_4 e false = false :=
  support_iff check_4c1e339b97ca_4 e
example : tests check_4c1e339b97ca_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
