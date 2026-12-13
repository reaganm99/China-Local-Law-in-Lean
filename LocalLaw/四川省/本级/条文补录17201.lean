import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《中国（四川）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7945be712410
原文节选
第四十一条（节选）　自贸试验区应当建立金融风险监管体系，保障自贸试验区内的金融安全与稳定。
明确要求的主语或事项与履行记录
-/
def check_ad3144615eaa_41 : Rule :=
  ⟨"自贸试验区", .subject, "应当建立金融风险监管体系，保障自贸试验区内的金融安全与稳定"⟩
theorem rule_ad3144615eaa_41 (e : Evidence) :
    review check_ad3144615eaa_41 e = .supports ↔ e.scope check_ad3144615eaa_41.lead = .yes ∧
      e.subject check_ad3144615eaa_41.lead = .yes ∧ frameMatches check_ad3144615eaa_41 e = .yes ∧ e.excepted = .no ∧
      found check_ad3144615eaa_41 e true = true ∧ found check_ad3144615eaa_41 e false = false :=
  support_iff check_ad3144615eaa_41 e
example : tests check_ad3144615eaa_41 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川天府新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7ce205747b
原文节选
第五十条（节选）　天府新区应当探索社区发展和社会治理相融合的基层自治模式，推动治理重心和配套资源下沉，深化一站解纷平台职能，健全矛盾纠纷多元化解工作体系，健全城市安全风险信息管理系统和应急管理制度，提升安全保障和应急处置能力。
明确要求的主语或事项与履行记录
-/
def check_58ca21d3338a_50 : Rule :=
  ⟨"天府新区", .subject, "应当探索社区发展和社会治理相融合的基层自治模式，推动治理重心和配套资源下沉，深化一站解纷平台职能，健全矛盾纠纷多元化解工作体系，健全城市安全风险信息管理系统和应急管理制度，提升安全保障和应急处置能力"⟩
theorem rule_58ca21d3338a_50 (e : Evidence) :
    review check_58ca21d3338a_50 e = .supports ↔ e.scope check_58ca21d3338a_50.lead = .yes ∧
      e.subject check_58ca21d3338a_50.lead = .yes ∧ frameMatches check_58ca21d3338a_50 e = .yes ∧ e.excepted = .no ∧
      found check_58ca21d3338a_50 e true = true ∧ found check_58ca21d3338a_50 e false = false :=
  support_iff check_58ca21d3338a_50 e
example : tests check_58ca21d3338a_50 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016436069cac5eb8
原文节选
第六条（节选）　我省各级国家机关、各政党、部队、社会团体、企业事业单位、城乡基层群众组织，都应当为代表执行代表职务提供保障。
明确要求的主语或事项与履行记录
-/
def check_2b47bed82cb9_6 : Rule :=
  ⟨"我省各级国家机关、各政党、部队、社会团体、企业事业单位、城乡基层群众组织，都", .subject, "应当为代表执行代表职务提供保障"⟩
theorem rule_2b47bed82cb9_6 (e : Evidence) :
    review check_2b47bed82cb9_6 e = .supports ↔ e.scope check_2b47bed82cb9_6.lead = .yes ∧
      e.subject check_2b47bed82cb9_6.lead = .yes ∧ frameMatches check_2b47bed82cb9_6 e = .yes ∧ e.excepted = .no ∧
      found check_2b47bed82cb9_6 e true = true ∧ found check_2b47bed82cb9_6 e false = false :=
  support_iff check_2b47bed82cb9_6 e
example : tests check_2b47bed82cb9_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省《中华人民共和国气象法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813163953a1
原文节选
第十二条（节选）　各级气象主管机构所属的气象台站应当提高公众气象预报和灾害性天气警报的准确性、及时性和服务水平，并根据社会发展的需要，发布农业气象预报、城市环境气象预报、火险气象等级预报和大气污染气象潜势预报等专业气象预报。
明确要求的主语或事项与履行记录
-/
def check_d23a15aa40df_12 : Rule :=
  ⟨"各级气象主管机构所属的气象台站", .subject, "应当提高公众气象预报和灾害性天气警报的准确性、及时性和服务水平，并根据社会发展的需要，发布农业气象预报、城市环境气象预报、火险气象等级预报和大气污染气象潜势预报等专业气象预报"⟩
theorem rule_d23a15aa40df_12 (e : Evidence) :
    review check_d23a15aa40df_12 e = .supports ↔ e.scope check_d23a15aa40df_12.lead = .yes ∧
      e.subject check_d23a15aa40df_12.lead = .yes ∧ frameMatches check_d23a15aa40df_12 e = .yes ∧ e.excepted = .no ∧
      found check_d23a15aa40df_12 e true = true ∧ found check_d23a15aa40df_12 e false = false :=
  support_iff check_d23a15aa40df_12 e
example : tests check_d23a15aa40df_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省农药管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fe0bd062551b
原文节选
第六条（节选）　农药生产企业、农药经营者应当依照法律法规规章、相关标准及规范从事生产经营活动，对其生产、经营的农药的安全性、有效性负责，自觉接受政府监管和社会监督。
明确要求的主语或事项与履行记录
-/
def check_feb8921bf9fd_6 : Rule :=
  ⟨"农药生产企业、农药经营者", .subject, "应当依照法律法规规章、相关标准及规范从事生产经营活动，对其生产、经营的农药的安全性、有效性负责，自觉接受政府监管和社会监督"⟩
theorem rule_feb8921bf9fd_6 (e : Evidence) :
    review check_feb8921bf9fd_6 e = .supports ↔ e.scope check_feb8921bf9fd_6.lead = .yes ∧
      e.subject check_feb8921bf9fd_6.lead = .yes ∧ frameMatches check_feb8921bf9fd_6 e = .yes ∧ e.excepted = .no ∧
      found check_feb8921bf9fd_6 e true = true ∧ found check_feb8921bf9fd_6 e false = false :=
  support_iff check_feb8921bf9fd_6 e
example : tests check_feb8921bf9fd_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b124d623df3
原文节选
第三十七条（节选）　对限于设备或者技术条件不能诊治的病人，应当在不影响病人安危的情况下及时转诊。
明确要求的主语或事项与履行记录
-/
def check_c250768a7f1e_37 : Rule :=
  ⟨"对限于设备或者技术条件不能诊治的病人，", .subject, "应当在不影响病人安危的情况下及时转诊"⟩
theorem rule_c250768a7f1e_37 (e : Evidence) :
    review check_c250768a7f1e_37 e = .supports ↔ e.scope check_c250768a7f1e_37.lead = .yes ∧
      e.subject check_c250768a7f1e_37.lead = .yes ∧ frameMatches check_c250768a7f1e_37 e = .yes ∧ e.excepted = .no ∧
      found check_c250768a7f1e_37 e true = true ∧ found check_c250768a7f1e_37 e false = false :=
  support_iff check_c250768a7f1e_37 e
example : tests check_c250768a7f1e_37 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省嘉陵江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d455bf13c42
原文节选
第九十四条（节选）　嘉陵江流域县级以上地方人民政府根据需要，与相邻省、直辖市同级人民政府协商建立健全生态环境突发事件预警和协同处置机制，加强对流域船舶、运输车辆、输油管道、港口、矿山、化工厂、尾矿库等领域生态环境风险联合防控以及突发生态环境事件应急演练和联动处置，可能或者发生跨区域突发生态环境事件时应当及时相互通报，协同采取措施预防和控制污染，共同推动突发生态环境事件后生态环境恢复工作。
明确要求的办理场合与履行记录
-/
def check_2776517efd7d_94 : Rule :=
  ⟨"嘉陵江流域县级以上地方人民政府根据需要，与相邻省、直辖市同级人民政府协商建立健全生态环境突发事件预警和协同处置机制，加强对流域船舶、运输车辆、输油管道、港口、矿山、化工厂、尾矿库等领域生态环境风险联合防控以及突发生态环境事件应急演练和联动处置，可能或者发生跨区域突发生态环境事件时", .event, "应当及时相互通报，协同采取措施预防和控制污染，共同推动突发生态环境事件后生态环境恢复工作"⟩
theorem rule_2776517efd7d_94 (e : Evidence) :
    review check_2776517efd7d_94 e = .supports ↔ e.scope check_2776517efd7d_94.lead = .yes ∧
      e.subject check_2776517efd7d_94.lead = .yes ∧ frameMatches check_2776517efd7d_94 e = .yes ∧ e.excepted = .no ∧
      found check_2776517efd7d_94 e true = true ∧ found check_2776517efd7d_94 e false = false :=
  support_iff check_2776517efd7d_94 e
example : tests check_2776517efd7d_94 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《四川省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281657425718
原文节选
第四十二条（节选）　高层建筑物、构筑物，安放重要设备、仪器、装置的建筑物，易燃易爆物品生产经营储存场所和其他露天堆放高大设备的场所，应当安装避雷装置。
明确要求的主语或事项与履行记录
-/
def check_57de30009e03_42 : Rule :=
  ⟨"高层建筑物、构筑物，安放重要设备、仪器、装置的建筑物，易燃易爆物品生产经营储存场所和其他露天堆放高大设备的场所，", .subject, "应当安装避雷装置"⟩
theorem rule_57de30009e03_42 (e : Evidence) :
    review check_57de30009e03_42 e = .supports ↔ e.scope check_57de30009e03_42.lead = .yes ∧
      e.subject check_57de30009e03_42.lead = .yes ∧ frameMatches check_57de30009e03_42 e = .yes ∧ e.excepted = .no ∧
      found check_57de30009e03_42 e true = true ∧ found check_57de30009e03_42 e false = false :=
  support_iff check_57de30009e03_42 e
example : tests check_57de30009e03_42 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281657425718
原文节选
第四十七条（节选）　生产、使用、储存、运输剧毒物品，应当采取严格的安全和防毒救护措施。
明确要求的主语或事项与履行记录
-/
def check_57de30009e03_47 : Rule :=
  ⟨"生产、使用、储存、运输剧毒物品，", .subject, "应当采取严格的安全和防毒救护措施"⟩
theorem rule_57de30009e03_47 (e : Evidence) :
    review check_57de30009e03_47 e = .supports ↔ e.scope check_57de30009e03_47.lead = .yes ∧
      e.subject check_57de30009e03_47.lead = .yes ∧ frameMatches check_57de30009e03_47 e = .yes ∧ e.excepted = .no ∧
      found check_57de30009e03_47 e true = true ∧ found check_57de30009e03_47 e false = false :=
  support_iff check_57de30009e03_47 e
example : tests check_57de30009e03_47 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281657425718
原文节选
第四十八条（节选）　放散粉尘和有毒有害物质的作业场所，应当采取机械化、自动化、密闭式或者湿式作业，并结合工艺采取通风除尘，降低毒害和净化处理措施。
明确要求的主语或事项与履行记录
-/
def check_57de30009e03_48 : Rule :=
  ⟨"放散粉尘和有毒有害物质的作业场所，", .subject, "应当采取机械化、自动化、密闭式或者湿式作业，并结合工艺采取通风除尘，降低毒害和净化处理措施"⟩
theorem rule_57de30009e03_48 (e : Evidence) :
    review check_57de30009e03_48 e = .supports ↔ e.scope check_57de30009e03_48.lead = .yes ∧
      e.subject check_57de30009e03_48.lead = .yes ∧ frameMatches check_57de30009e03_48 e = .yes ∧ e.excepted = .no ∧
      found check_57de30009e03_48 e true = true ∧ found check_57de30009e03_48 e false = false :=
  support_iff check_57de30009e03_48 e
example : tests check_57de30009e03_48 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db92879256974
原文节选
第四十二条（节选）　气象灾害防御重点单位收到气象灾害预警信号后，应当根据气象灾害情况和气象灾害应急预案，按照相应的防御指南或者标准规范，组织实施本单位的应急处置工作，采取加固施工作业设施、应急疏散、向滞留人员提供临时安全避险场所等气象灾害防御措施。
明确要求的办理场合与履行记录
-/
def check_4be96bf117c6_42 : Rule :=
  ⟨"气象灾害防御重点单位收到气象灾害预警信号后，", .event, "应当根据气象灾害情况和气象灾害应急预案，按照相应的防御指南或者标准规范，组织实施本单位的应急处置工作，采取加固施工作业设施、应急疏散、向滞留人员提供临时安全避险场所等气象灾害防御措施"⟩
theorem rule_4be96bf117c6_42 (e : Evidence) :
    review check_4be96bf117c6_42 e = .supports ↔ e.scope check_4be96bf117c6_42.lead = .yes ∧
      e.subject check_4be96bf117c6_42.lead = .yes ∧ frameMatches check_4be96bf117c6_42 e = .yes ∧ e.excepted = .no ∧
      found check_4be96bf117c6_42 e true = true ∧ found check_4be96bf117c6_42 e false = false :=
  support_iff check_4be96bf117c6_42 e
example : tests check_4be96bf117c6_42 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《四川省水文条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b21d4453ed0
原文节选
第十二条（节选）　大中型及重要小型水利水电工程、水资源配置工程等水工程，应当配套建设专用水文测站，其建设及运行管理经费，分别列入工程建设概算和运行管理经费。
明确要求的主语或事项与履行记录
-/
def check_4a58e0a5b1a2_12 : Rule :=
  ⟨"大中型及重要小型水利水电工程、水资源配置工程等水工程，", .subject, "应当配套建设专用水文测站，其建设及运行管理经费，分别列入工程建设概算和运行管理经费"⟩
theorem rule_4a58e0a5b1a2_12 (e : Evidence) :
    review check_4a58e0a5b1a2_12 e = .supports ↔ e.scope check_4a58e0a5b1a2_12.lead = .yes ∧
      e.subject check_4a58e0a5b1a2_12.lead = .yes ∧ frameMatches check_4a58e0a5b1a2_12 e = .yes ∧ e.excepted = .no ∧
      found check_4a58e0a5b1a2_12 e true = true ∧ found check_4a58e0a5b1a2_12 e false = false :=
  support_iff check_4a58e0a5b1a2_12 e
example : tests check_4a58e0a5b1a2_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601735015415a1c7c
原文节选
第二十八条（节选）　基础测绘成果和国家投资完成的其他测绘成果，用于政府决策、国防建设和公共服务的，应当无偿提供。
明确要求的前件与履行记录
-/
def check_1e26ca2df728_28 : Rule :=
  ⟨"基础测绘成果和国家投资完成的其他测绘成果，用于政府决策、国防建设和公共服务的，", .condition, "应当无偿提供"⟩
theorem rule_1e26ca2df728_28 (e : Evidence) :
    review check_1e26ca2df728_28 e = .supports ↔ e.scope check_1e26ca2df728_28.lead = .yes ∧
      e.subject check_1e26ca2df728_28.lead = .yes ∧ frameMatches check_1e26ca2df728_28 e = .yes ∧ e.excepted = .no ∧
      found check_1e26ca2df728_28 e true = true ∧ found check_1e26ca2df728_28 e false = false :=
  support_iff check_1e26ca2df728_28 e
example : tests check_1e26ca2df728_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《四川省港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821190562cb
原文节选
第六条（节选）　编制港口规划应当根据国民经济和社会发展的要求，以及国防建设的需要，体现保护和合理利用岸线资源的原则，符合城乡规划，并与土地利用总体规划、江河流域规划、防洪规划、产业布局规划、交通运输发展规划、生态环境保护规划以及法律、行政法规规定的其他有关规划相衔接、协调。
明确要求的主语或事项与履行记录
-/
def check_23adc7135764_6 : Rule :=
  ⟨"编制港口规划", .subject, "应当根据国民经济和社会发展的要求，以及国防建设的需要，体现保护和合理利用岸线资源的原则，符合城乡规划，并与土地利用总体规划、江河流域规划、防洪规划、产业布局规划、交通运输发展规划、生态环境保护规划以及法律、行政法规规定的其他有关规划相衔接、协调"⟩
theorem rule_23adc7135764_6 (e : Evidence) :
    review check_23adc7135764_6 e = .supports ↔ e.scope check_23adc7135764_6.lead = .yes ∧
      e.subject check_23adc7135764_6.lead = .yes ∧ frameMatches check_23adc7135764_6 e = .yes ∧ e.excepted = .no ∧
      found check_23adc7135764_6 e true = true ∧ found check_23adc7135764_6 e false = false :=
  support_iff check_23adc7135764_6 e
set_option maxRecDepth 4096 in
example : tests check_23adc7135764_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ed70d10c48bf
原文节选
第十三条（节选）　新闻出版、广播电视、报刊杂志等传播媒体和互联网信息提供者，应当面向社会开展禁毒宣传教育，免费刊登、播放禁毒公益广告。
明确要求的主语或事项与履行记录
-/
def check_7458e3c7f8a3_13 : Rule :=
  ⟨"新闻出版、广播电视、报刊杂志等传播媒体和互联网信息提供者，", .subject, "应当面向社会开展禁毒宣传教育，免费刊登、播放禁毒公益广告"⟩
theorem rule_7458e3c7f8a3_13 (e : Evidence) :
    review check_7458e3c7f8a3_13 e = .supports ↔ e.scope check_7458e3c7f8a3_13.lead = .yes ∧
      e.subject check_7458e3c7f8a3_13.lead = .yes ∧ frameMatches check_7458e3c7f8a3_13 e = .yes ∧ e.excepted = .no ∧
      found check_7458e3c7f8a3_13 e true = true ∧ found check_7458e3c7f8a3_13 e false = false :=
  support_iff check_7458e3c7f8a3_13 e
example : tests check_7458e3c7f8a3_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ed70d10c48bf
原文节选
第二十条（节选）　发现流入非法渠道或者异常情况的，应当及时向相关主管部门和公安机关报告。
明确要求的前件与履行记录
-/
def check_7458e3c7f8a3_20 : Rule :=
  ⟨"发现流入非法渠道或者异常情况的，", .condition, "应当及时向相关主管部门和公安机关报告"⟩
theorem rule_7458e3c7f8a3_20 (e : Evidence) :
    review check_7458e3c7f8a3_20 e = .supports ↔ e.scope check_7458e3c7f8a3_20.lead = .yes ∧
      e.subject check_7458e3c7f8a3_20.lead = .yes ∧ frameMatches check_7458e3c7f8a3_20 e = .yes ∧ e.excepted = .no ∧
      found check_7458e3c7f8a3_20 e true = true ∧ found check_7458e3c7f8a3_20 e false = false :=
  support_iff check_7458e3c7f8a3_20 e
example : tests check_7458e3c7f8a3_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《四川省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4510374670
原文节选
第四十二条（节选）　泸州市及合江县、叙永县、古蔺县人民政府及其有关部门、乡（镇）人民政府和街道办事处应当加强赤水河流域农业面源污染防治，加大科技投入，推广使用安全、高效、低毒和低残留农药以及生物可降解农用薄膜，指导农民科学处置农作物秸秆，减少化肥和农药的施用。
明确要求的主语或事项与履行记录
-/
def check_f328f43bb027_42 : Rule :=
  ⟨"泸州市及合江县、叙永县、古蔺县人民政府及其有关部门、乡（镇）人民政府和街道办事处", .subject, "应当加强赤水河流域农业面源污染防治，加大科技投入，推广使用安全、高效、低毒和低残留农药以及生物可降解农用薄膜，指导农民科学处置农作物秸秆，减少化肥和农药的施用"⟩
theorem rule_f328f43bb027_42 (e : Evidence) :
    review check_f328f43bb027_42 e = .supports ↔ e.scope check_f328f43bb027_42.lead = .yes ∧
      e.subject check_f328f43bb027_42.lead = .yes ∧ frameMatches check_f328f43bb027_42 e = .yes ∧ e.excepted = .no ∧
      found check_f328f43bb027_42 e true = true ∧ found check_f328f43bb027_42 e false = false :=
  support_iff check_f328f43bb027_42 e
example : tests check_f328f43bb027_42 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d76cf4c4820
原文节选
第二十三条（节选）　发现监测结果异常的，应当及时向地方人民政府生态环境主管部门报告。
明确要求的前件与履行记录
-/
def check_a693e8884dc3_23 : Rule :=
  ⟨"发现监测结果异常的，", .condition, "应当及时向地方人民政府生态环境主管部门报告"⟩
theorem rule_a693e8884dc3_23 (e : Evidence) :
    review check_a693e8884dc3_23 e = .supports ↔ e.scope check_a693e8884dc3_23.lead = .yes ∧
      e.subject check_a693e8884dc3_23.lead = .yes ∧ frameMatches check_a693e8884dc3_23 e = .yes ∧ e.excepted = .no ∧
      found check_a693e8884dc3_23 e true = true ∧ found check_a693e8884dc3_23 e false = false :=
  support_iff check_a693e8884dc3_23 e
example : tests check_a693e8884dc3_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《四川省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128286d506b39
原文节选
第三十七条（节选）　非物质文化遗产保护机构、学术研究机构，图书馆、文化馆、博物馆、科技馆、美术馆、档案馆、青少年活动中心、基层文化活动中心等公共文化机构，以及利用财政性资金举办的文艺表演团体、演出场所经营单位等，应当根据各自业务范围，有计划地开展代表性项目的研究、收藏、展示、传承等活动。
明确要求的主语或事项与履行记录
-/
def check_250e377c926c_37 : Rule :=
  ⟨"非物质文化遗产保护机构、学术研究机构，图书馆、文化馆、博物馆、科技馆、美术馆、档案馆、青少年活动中心、基层文化活动中心等公共文化机构，以及利用财政性资金举办的文艺表演团体、演出场所经营单位等，", .subject, "应当根据各自业务范围，有计划地开展代表性项目的研究、收藏、展示、传承等活动"⟩
theorem rule_250e377c926c_37 (e : Evidence) :
    review check_250e377c926c_37 e = .supports ↔ e.scope check_250e377c926c_37.lead = .yes ∧
      e.subject check_250e377c926c_37.lead = .yes ∧ frameMatches check_250e377c926c_37 e = .yes ∧ e.excepted = .no ∧
      found check_250e377c926c_37 e true = true ∧ found check_250e377c926c_37 e false = false :=
  support_iff check_250e377c926c_37 e
example : tests check_250e377c926c_37 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宜宾三江新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7d3c6f488c
原文节选
第三条（节选）　三江新区应当全面贯彻新发展理念，因地制宜发展新质生产力，建设川南省域经济副中心重要支撑平台，发挥“一带一路”建设和长江经济带发展重要节点优势，打造长江上游绿色低碳发展示范区、创新型现代产业集聚区、国家产教融合建设示范区和四川南向开放合作先行区。
明确要求的主语或事项与履行记录
-/
def check_0f9fd624a703_3 : Rule :=
  ⟨"三江新区", .subject, "应当全面贯彻新发展理念，因地制宜发展新质生产力，建设川南省域经济副中心重要支撑平台，发挥“一带一路”建设和长江经济带发展重要节点优势，打造长江上游绿色低碳发展示范区、创新型现代产业集聚区、国家产教融合建设示范区和四川南向开放合作先行区"⟩
theorem rule_0f9fd624a703_3 (e : Evidence) :
    review check_0f9fd624a703_3 e = .supports ↔ e.scope check_0f9fd624a703_3.lead = .yes ∧
      e.subject check_0f9fd624a703_3.lead = .yes ∧ frameMatches check_0f9fd624a703_3 e = .yes ∧ e.excepted = .no ∧
      found check_0f9fd624a703_3 e true = true ∧ found check_0f9fd624a703_3 e false = false :=
  support_iff check_0f9fd624a703_3 e
set_option maxRecDepth 4096 in
example : tests check_0f9fd624a703_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《成都东部新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7d231d748b
原文节选
第六十二条（节选）　东部新区应当坚持和发展新时代“枫桥经验”，不断健全调解、信访、仲裁、行政裁决、行政复议、诉讼等矛盾纠纷多元化解机制，推动诉求响应与法律服务衔接协同，构建一站式矛盾纠纷联动多元化解体系。
明确要求的主语或事项与履行记录
-/
def check_422eb1c415b2_62 : Rule :=
  ⟨"东部新区", .subject, "应当坚持和发展新时代“枫桥经验”，不断健全调解、信访、仲裁、行政裁决、行政复议、诉讼等矛盾纠纷多元化解机制，推动诉求响应与法律服务衔接协同，构建一站式矛盾纠纷联动多元化解体系"⟩
theorem rule_422eb1c415b2_62 (e : Evidence) :
    review check_422eb1c415b2_62 e = .supports ↔ e.scope check_422eb1c415b2_62.lead = .yes ∧
      e.subject check_422eb1c415b2_62.lead = .yes ∧ frameMatches check_422eb1c415b2_62 e = .yes ∧ e.excepted = .no ∧
      found check_422eb1c415b2_62 e true = true ∧ found check_422eb1c415b2_62 e false = false :=
  support_iff check_422eb1c415b2_62 e
example : tests check_422eb1c415b2_62 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
