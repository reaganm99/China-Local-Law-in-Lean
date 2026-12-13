import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《中国（辽宁）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168829a589f172a
原文节选
第三十八条（节选）　自贸试验区政策应当与国家东北振兴重大政策举措，以及沈阳经济区新型工业化综合配套改革试验总体方案等政策相衔接。
明确要求的主语或事项与履行记录
-/
def check_717d784f77f3_38 : Rule :=
  ⟨"自贸试验区政策", .subject, "应当与国家东北振兴重大政策举措，以及沈阳经济区新型工业化综合配套改革试验总体方案等政策相衔接"⟩
theorem rule_717d784f77f3_38 (e : Evidence) :
    review check_717d784f77f3_38 e = .supports ↔ e.scope check_717d784f77f3_38.lead = .yes ∧
      e.subject check_717d784f77f3_38.lead = .yes ∧ frameMatches check_717d784f77f3_38 e = .yes ∧ e.excepted = .no ∧
      found check_717d784f77f3_38 e true = true ∧ found check_717d784f77f3_38 e false = false :=
  support_iff check_717d784f77f3_38 e
example : tests check_717d784f77f3_38 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《辽宁省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1fe608a873ea
原文节选
第二十二条（节选）　发生突发公共卫生事件时，中医药主管部门应当根据应急预案，及时制定中医药防控和救治方案，指导医疗卫生机构在预防、救治和康复中运用中医药技术方法。
明确要求的办理场合与履行记录
-/
def check_83c1cf6cfbdb_22 : Rule :=
  ⟨"发生突发公共卫生事件时，中医药主管部门", .event, "应当根据应急预案，及时制定中医药防控和救治方案，指导医疗卫生机构在预防、救治和康复中运用中医药技术方法"⟩
theorem rule_83c1cf6cfbdb_22 (e : Evidence) :
    review check_83c1cf6cfbdb_22 e = .supports ↔ e.scope check_83c1cf6cfbdb_22.lead = .yes ∧
      e.subject check_83c1cf6cfbdb_22.lead = .yes ∧ frameMatches check_83c1cf6cfbdb_22 e = .yes ∧ e.excepted = .no ∧
      found check_83c1cf6cfbdb_22 e true = true ∧ found check_83c1cf6cfbdb_22 e false = false :=
  support_iff check_83c1cf6cfbdb_22 e
example : tests check_83c1cf6cfbdb_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《辽宁省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a75c8673b0f97
原文节选
第十八条（节选）　省、市、县人民政府应当大力发展数字农业，推进数字农业综合服务平台建设，推动现代信息技术在生产监测、精准作业、智能指挥、疫病监测预警等农业生产全过程应用。
明确要求的主语或事项与履行记录
-/
def check_eb0bbe4c8b6d_18 : Rule :=
  ⟨"省、市、县人民政府", .subject, "应当大力发展数字农业，推进数字农业综合服务平台建设，推动现代信息技术在生产监测、精准作业、智能指挥、疫病监测预警等农业生产全过程应用"⟩
theorem rule_eb0bbe4c8b6d_18 (e : Evidence) :
    review check_eb0bbe4c8b6d_18 e = .supports ↔ e.scope check_eb0bbe4c8b6d_18.lead = .yes ∧
      e.subject check_eb0bbe4c8b6d_18.lead = .yes ∧ frameMatches check_eb0bbe4c8b6d_18 e = .yes ∧ e.excepted = .no ∧
      found check_eb0bbe4c8b6d_18 e true = true ∧ found check_eb0bbe4c8b6d_18 e false = false :=
  support_iff check_eb0bbe4c8b6d_18 e
example : tests check_eb0bbe4c8b6d_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《辽宁省人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f760e1ea5
原文节选
第二条（节选）　代表应当密切联系原选举单位和人民群众，经常倾听人民群众呼声，反映人民群众的意见和要求，努力履行代表职责。
明确要求的主语或事项与履行记录
-/
def check_e9a340d2d2fb_2 : Rule :=
  ⟨"代表", .subject, "应当密切联系原选举单位和人民群众，经常倾听人民群众呼声，反映人民群众的意见和要求，努力履行代表职责"⟩
theorem rule_e9a340d2d2fb_2 (e : Evidence) :
    review check_e9a340d2d2fb_2 e = .supports ↔ e.scope check_e9a340d2d2fb_2.lead = .yes ∧
      e.subject check_e9a340d2d2fb_2.lead = .yes ∧ frameMatches check_e9a340d2d2fb_2 e = .yes ∧ e.excepted = .no ∧
      found check_e9a340d2d2fb_2 e true = true ∧ found check_e9a340d2d2fb_2 e false = false :=
  support_iff check_e9a340d2d2fb_2 e
example : tests check_e9a340d2d2fb_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《辽宁省公共安全技术防范条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805f7a647a5
原文节选
第八条（节选）　社会公共区域的技防系统属于市政基础设施，应当由市或者县人民政府指派有关部门统一组织规划建设、运行维护，并提供建设、运行、维护的资金。
明确要求的主语或事项与履行记录
-/
def check_e126017d3aba_8 : Rule :=
  ⟨"社会公共区域的技防系统属于市政基础设施，", .subject, "应当由市或者县人民政府指派有关部门统一组织规划建设、运行维护，并提供建设、运行、维护的资金"⟩
theorem rule_e126017d3aba_8 (e : Evidence) :
    review check_e126017d3aba_8 e = .supports ↔ e.scope check_e126017d3aba_8.lead = .yes ∧
      e.subject check_e126017d3aba_8.lead = .yes ∧ frameMatches check_e126017d3aba_8 e = .yes ∧ e.excepted = .no ∧
      found check_e126017d3aba_8 e true = true ∧ found check_e126017d3aba_8 e false = false :=
  support_iff check_e126017d3aba_8 e
example : tests check_e126017d3aba_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《辽宁省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128681fac26d3
原文节选
第七条（节选）　矿山企业新建、改建、扩建及技术改造工程项目（以下统称建设项目）必须有保障安全生产，防止事故、尘毒危害和其他有害因素的安全设施。
明确要求的主语或事项与履行记录
-/
def check_8b7aaf407bf8_7 : Rule :=
  ⟨"矿山企业新建、改建、扩建及技术改造工程项目（以下统称建设项目）", .subject, "必须有保障安全生产，防止事故、尘毒危害和其他有害因素的安全设施"⟩
theorem rule_8b7aaf407bf8_7 (e : Evidence) :
    review check_8b7aaf407bf8_7 e = .supports ↔ e.scope check_8b7aaf407bf8_7.lead = .yes ∧
      e.subject check_8b7aaf407bf8_7.lead = .yes ∧ frameMatches check_8b7aaf407bf8_7 e = .yes ∧ e.excepted = .no ∧
      found check_8b7aaf407bf8_7 e true = true ∧ found check_8b7aaf407bf8_7 e false = false :=
  support_iff check_8b7aaf407bf8_7 e
example : tests check_8b7aaf407bf8_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《辽宁省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da2ad1c2d56
原文节选
第二十六条（节选）　引进后，应当按照国家有关规定进行隔离试种；
明确要求的办理场合与履行记录
-/
def check_a57b32c2d1d4_26 : Rule :=
  ⟨"引进后，", .event, "应当按照国家有关规定进行隔离试种"⟩
theorem rule_a57b32c2d1d4_26 (e : Evidence) :
    review check_a57b32c2d1d4_26 e = .supports ↔ e.scope check_a57b32c2d1d4_26.lead = .yes ∧
      e.subject check_a57b32c2d1d4_26.lead = .yes ∧ frameMatches check_a57b32c2d1d4_26 e = .yes ∧ e.excepted = .no ∧
      found check_a57b32c2d1d4_26 e true = true ∧ found check_a57b32c2d1d4_26 e false = false :=
  support_iff check_a57b32c2d1d4_26 e
example : tests check_a57b32c2d1d4_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《辽宁省母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f1c5f1e4f
原文节选
第九条（节选）　从事婚前医学检查的人员，应当符合国务院卫生行政部门规定的条件，经市卫生行政部门考核，取得相应的合格证书。
明确要求的主语或事项与履行记录
-/
def check_e4c371b8f299_9 : Rule :=
  ⟨"从事婚前医学检查的人员，", .subject, "应当符合国务院卫生行政部门规定的条件，经市卫生行政部门考核，取得相应的合格证书"⟩
theorem rule_e4c371b8f299_9 (e : Evidence) :
    review check_e4c371b8f299_9 e = .supports ↔ e.scope check_e4c371b8f299_9.lead = .yes ∧
      e.subject check_e4c371b8f299_9.lead = .yes ∧ frameMatches check_e4c371b8f299_9 e = .yes ∧ e.excepted = .no ∧
      found check_e4c371b8f299_9 e true = true ∧ found check_e4c371b8f299_9 e false = false :=
  support_iff check_e4c371b8f299_9 e
example : tests check_e4c371b8f299_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《辽宁省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168829fb94c170a
原文节选
第十三条（节选）　省、市、县人民政府应当根据防灾减灾的需要，建立统一的人工影响天气作业、指挥和安全管理体系，配备必需的设备、设施。
明确要求的主语或事项与履行记录
-/
def check_bb2b6795256d_13 : Rule :=
  ⟨"省、市、县人民政府", .subject, "应当根据防灾减灾的需要，建立统一的人工影响天气作业、指挥和安全管理体系，配备必需的设备、设施"⟩
theorem rule_bb2b6795256d_13 (e : Evidence) :
    review check_bb2b6795256d_13 e = .supports ↔ e.scope check_bb2b6795256d_13.lead = .yes ∧
      e.subject check_bb2b6795256d_13.lead = .yes ∧ frameMatches check_bb2b6795256d_13 e = .yes ∧ e.excepted = .no ∧
      found check_bb2b6795256d_13 e true = true ∧ found check_bb2b6795256d_13 e false = false :=
  support_iff check_bb2b6795256d_13 e
example : tests check_bb2b6795256d_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《辽宁省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da9490e2d96
原文节选
第十六条（节选）　对不听劝阻和制止的，应当及时向消防救援机构和其他负责消防监督检查的部门报告并协助处理；
明确要求的前件与履行记录
-/
def check_7de84bb45287_16 : Rule :=
  ⟨"对不听劝阻和制止的，", .condition, "应当及时向消防救援机构和其他负责消防监督检查的部门报告并协助处理"⟩
theorem rule_7de84bb45287_16 (e : Evidence) :
    review check_7de84bb45287_16 e = .supports ↔ e.scope check_7de84bb45287_16.lead = .yes ∧
      e.subject check_7de84bb45287_16.lead = .yes ∧ frameMatches check_7de84bb45287_16 e = .yes ∧ e.excepted = .no ∧
      found check_7de84bb45287_16 e true = true ∧ found check_7de84bb45287_16 e false = false :=
  support_iff check_7de84bb45287_16 e
example : tests check_7de84bb45287_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《辽宁省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da9490e2d96
原文节选
第三十一条（节选）　生产、储存、运输、销售、使用、销毁易燃易爆危险品和在燃气、油气管线的消防安全距离内生产、施工，应当遵守消防技术标准和安全生产管理规定。
明确要求的主语或事项与履行记录
-/
def check_7de84bb45287_31 : Rule :=
  ⟨"生产、储存、运输、销售、使用、销毁易燃易爆危险品和在燃气、油气管线的消防安全距离内生产、施工，", .subject, "应当遵守消防技术标准和安全生产管理规定"⟩
theorem rule_7de84bb45287_31 (e : Evidence) :
    review check_7de84bb45287_31 e = .supports ↔ e.scope check_7de84bb45287_31.lead = .yes ∧
      e.subject check_7de84bb45287_31.lead = .yes ∧ frameMatches check_7de84bb45287_31 e = .yes ∧ e.excepted = .no ∧
      found check_7de84bb45287_31 e true = true ∧ found check_7de84bb45287_31 e false = false :=
  support_iff check_7de84bb45287_31 e
example : tests check_7de84bb45287_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《辽宁省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da9490e2d96
原文节选
第四十七条（节选）　生态环境、自然资源、气象、地震、通信、供水、供电、供油、供气等有关部门和单位，应当根据执行火灾预防、扑救和应急救援任务的需要，及时、无偿向消防救援机构提供可能影响消防安全、灭火和抢险救援工作的相关信息资料。
明确要求的主语或事项与履行记录
-/
def check_7de84bb45287_47 : Rule :=
  ⟨"生态环境、自然资源、气象、地震、通信、供水、供电、供油、供气等有关部门和单位，", .subject, "应当根据执行火灾预防、扑救和应急救援任务的需要，及时、无偿向消防救援机构提供可能影响消防安全、灭火和抢险救援工作的相关信息资料"⟩
theorem rule_7de84bb45287_47 (e : Evidence) :
    review check_7de84bb45287_47 e = .supports ↔ e.scope check_7de84bb45287_47.lead = .yes ∧
      e.subject check_7de84bb45287_47.lead = .yes ∧ frameMatches check_7de84bb45287_47 e = .yes ∧ e.excepted = .no ∧
      found check_7de84bb45287_47 e true = true ∧ found check_7de84bb45287_47 e false = false :=
  support_iff check_7de84bb45287_47 e
example : tests check_7de84bb45287_47 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《辽宁省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01723aeed88112d6
原文节选
第二十四条（节选）　畜禽定点屠宰厂对未能及时销售或者及时出厂的畜禽产品，应当采取冷冻或者冷藏等必要措施予以储存。
明确要求的主语或事项与履行记录
-/
def check_c7178334f4ab_24 : Rule :=
  ⟨"畜禽定点屠宰厂对未能及时销售或者及时出厂的畜禽产品，", .subject, "应当采取冷冻或者冷藏等必要措施予以储存"⟩
theorem rule_c7178334f4ab_24 (e : Evidence) :
    review check_c7178334f4ab_24 e = .supports ↔ e.scope check_c7178334f4ab_24.lead = .yes ∧
      e.subject check_c7178334f4ab_24.lead = .yes ∧ frameMatches check_c7178334f4ab_24 e = .yes ∧ e.excepted = .no ∧
      found check_c7178334f4ab_24 e true = true ∧ found check_c7178334f4ab_24 e false = false :=
  support_iff check_c7178334f4ab_24 e
example : tests check_c7178334f4ab_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《辽宁省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b34c496217f81
原文节选
第十一条（节选）　航空、铁路、公路、水路、城市轨道交通等交通运输经营单位以及有关站（场），邮政、快递等物流经营单位，旅馆等经营性住宿场所，歌舞厅、洗浴、酒吧等娱乐服务场所，应当在显著位置设立禁毒警示标志，公布举报方式，开展禁毒宣传。
明确要求的主语或事项与履行记录
-/
def check_cb6b65fc9be5_11 : Rule :=
  ⟨"航空、铁路、公路、水路、城市轨道交通等交通运输经营单位以及有关站（场），邮政、快递等物流经营单位，旅馆等经营性住宿场所，歌舞厅、洗浴、酒吧等娱乐服务场所，", .subject, "应当在显著位置设立禁毒警示标志，公布举报方式，开展禁毒宣传"⟩
theorem rule_cb6b65fc9be5_11 (e : Evidence) :
    review check_cb6b65fc9be5_11 e = .supports ↔ e.scope check_cb6b65fc9be5_11.lead = .yes ∧
      e.subject check_cb6b65fc9be5_11.lead = .yes ∧ frameMatches check_cb6b65fc9be5_11 e = .yes ∧ e.excepted = .no ∧
      found check_cb6b65fc9be5_11 e true = true ∧ found check_cb6b65fc9be5_11 e false = false :=
  support_iff check_cb6b65fc9be5_11 e
example : tests check_cb6b65fc9be5_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《辽宁省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b34c496217f81
原文节选
第二十三条（节选）　戒毒工作应当采取自愿戒毒、社区戒毒、强制隔离戒毒、社区康复等多种措施，建立戒毒治疗、心理矫治、康复指导、救助服务兼备的工作体系。
明确要求的主语或事项与履行记录
-/
def check_cb6b65fc9be5_23 : Rule :=
  ⟨"戒毒工作", .subject, "应当采取自愿戒毒、社区戒毒、强制隔离戒毒、社区康复等多种措施，建立戒毒治疗、心理矫治、康复指导、救助服务兼备的工作体系"⟩
theorem rule_cb6b65fc9be5_23 (e : Evidence) :
    review check_cb6b65fc9be5_23 e = .supports ↔ e.scope check_cb6b65fc9be5_23.lead = .yes ∧
      e.subject check_cb6b65fc9be5_23.lead = .yes ∧ frameMatches check_cb6b65fc9be5_23 e = .yes ∧ e.excepted = .no ∧
      found check_cb6b65fc9be5_23 e true = true ∧ found check_cb6b65fc9be5_23 e false = false :=
  support_iff check_cb6b65fc9be5_23 e
example : tests check_cb6b65fc9be5_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《辽宁省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202f8bea633a6
原文节选
第三十三条（节选）　发布警报并宣布进入预警期后，省、市、县人民政府应急指挥机构应当根据预警级别，按照《中华人民共和国突发事件应对法》第四十四条、第四十五条的规定，启动相关应急预案，并根据事态发展适时调整预警级别或者终止预警期，解除有关应急措施。
明确要求的办理场合与履行记录
-/
def check_d8ce8b1f2201_33 : Rule :=
  ⟨"发布警报并宣布进入预警期后，省、市、县人民政府应急指挥机构", .event, "应当根据预警级别，按照《中华人民共和国突发事件应对法》第四十四条、第四十五条的规定，启动相关应急预案，并根据事态发展适时调整预警级别或者终止预警期，解除有关应急措施"⟩
theorem rule_d8ce8b1f2201_33 (e : Evidence) :
    review check_d8ce8b1f2201_33 e = .supports ↔ e.scope check_d8ce8b1f2201_33.lead = .yes ∧
      e.subject check_d8ce8b1f2201_33.lead = .yes ∧ frameMatches check_d8ce8b1f2201_33 e = .yes ∧ e.excepted = .no ∧
      found check_d8ce8b1f2201_33 e true = true ∧ found check_d8ce8b1f2201_33 e false = false :=
  support_iff check_d8ce8b1f2201_33 e
example : tests check_d8ce8b1f2201_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《辽宁省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdd3863ee7
原文节选
第十七条（节选）　财政部门查询存款时，还应当持有财政部门签发的查询存款通知书，并负有保密义务。
明确要求的办理场合与履行记录
-/
def check_3a5c9980dd4d_17 : Rule :=
  ⟨"财政部门查询存款时，还", .event, "应当持有财政部门签发的查询存款通知书，并负有保密义务"⟩
theorem rule_3a5c9980dd4d_17 (e : Evidence) :
    review check_3a5c9980dd4d_17 e = .supports ↔ e.scope check_3a5c9980dd4d_17.lead = .yes ∧
      e.subject check_3a5c9980dd4d_17.lead = .yes ∧ frameMatches check_3a5c9980dd4d_17 e = .yes ∧ e.excepted = .no ∧
      found check_3a5c9980dd4d_17 e true = true ∧ found check_3a5c9980dd4d_17 e false = false :=
  support_iff check_3a5c9980dd4d_17 e
example : tests check_3a5c9980dd4d_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

end LocalLaw.Supplement
