import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《甘肃省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c73cf31c10
原文节选
第二十条（节选）　生产经营单位新建、改建、扩建工程项目的，其安全设施应当与主体工程同时设计、同时施工、同时投入生产和使用。
明确要求的前件与履行记录
-/
def check_2c9bd9d35166_20 : Rule :=
  ⟨"生产经营单位新建、改建、扩建工程项目的，其安全设施", .condition, "应当与主体工程同时设计、同时施工、同时投入生产和使用"⟩
theorem rule_2c9bd9d35166_20 (e : Evidence) :
    review check_2c9bd9d35166_20 e = .supports ↔ e.scope check_2c9bd9d35166_20.lead = .yes ∧
      e.subject check_2c9bd9d35166_20.lead = .yes ∧ frameMatches check_2c9bd9d35166_20 e = .yes ∧ e.excepted = .no ∧
      found check_2c9bd9d35166_20 e true = true ∧ found check_2c9bd9d35166_20 e false = false :=
  support_iff check_2c9bd9d35166_20 e
example : tests check_2c9bd9d35166_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcca64a153a10
原文节选
第九条（节选）　制定或者修改居民自治章程、居民公约，应当在社区党组织的指导下，广泛征求居民的意见，经居民会议或者居民代表会议讨论通过后报县（市、区）人民政府或者街道办事处备案。
明确要求的主语或事项与履行记录
-/
def check_2a0cb65e55dd_9 : Rule :=
  ⟨"制定或者修改居民自治章程、居民公约，", .subject, "应当在社区党组织的指导下，广泛征求居民的意见，经居民会议或者居民代表会议讨论通过后报县（市、区）人民政府或者街道办事处备案"⟩
theorem rule_2a0cb65e55dd_9 (e : Evidence) :
    review check_2a0cb65e55dd_9 e = .supports ↔ e.scope check_2a0cb65e55dd_9.lead = .yes ∧
      e.subject check_2a0cb65e55dd_9.lead = .yes ∧ frameMatches check_2a0cb65e55dd_9 e = .yes ∧ e.excepted = .no ∧
      found check_2a0cb65e55dd_9 e true = true ∧ found check_2a0cb65e55dd_9 e false = false :=
  support_iff check_2a0cb65e55dd_9 e
example : tests check_2a0cb65e55dd_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《甘肃省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10b375f429f0
原文节选
第四十四条（节选）　发生数据安全事件，网信部门应当会同公安机关、国家安全机关、数据主管部门以及有关行业主管部门依法启动相关应急预案，采取应急处置措施，防止危害扩大，消除安全隐患，并及时向社会发布与公众有关的警示信息。
明确要求的主语或事项与履行记录
-/
def check_178da1c14f8d_44 : Rule :=
  ⟨"发生数据安全事件，网信部门", .subject, "应当会同公安机关、国家安全机关、数据主管部门以及有关行业主管部门依法启动相关应急预案，采取应急处置措施，防止危害扩大，消除安全隐患，并及时向社会发布与公众有关的警示信息"⟩
theorem rule_178da1c14f8d_44 (e : Evidence) :
    review check_178da1c14f8d_44 e = .supports ↔ e.scope check_178da1c14f8d_44.lead = .yes ∧
      e.subject check_178da1c14f8d_44.lead = .yes ∧ frameMatches check_178da1c14f8d_44 e = .yes ∧ e.excepted = .no ∧
      found check_178da1c14f8d_44 e true = true ∧ found check_178da1c14f8d_44 e false = false :=
  support_iff check_178da1c14f8d_44 e
example : tests check_178da1c14f8d_44 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《甘肃省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b2330eab5348
原文节选
第二十七条（节选）　大型群众性活动的主办方和承办方应当将气象因素纳入安全风险评估，主动获取气象预报和气象灾害预警信息，并及时采取应急处置措施，确保活动安全。
明确要求的主语或事项与履行记录
-/
def check_fbe069d32dbf_27 : Rule :=
  ⟨"大型群众性活动的主办方和承办方", .subject, "应当将气象因素纳入安全风险评估，主动获取气象预报和气象灾害预警信息，并及时采取应急处置措施，确保活动安全"⟩
theorem rule_fbe069d32dbf_27 (e : Evidence) :
    review check_fbe069d32dbf_27 e = .supports ↔ e.scope check_fbe069d32dbf_27.lead = .yes ∧
      e.subject check_fbe069d32dbf_27.lead = .yes ∧ frameMatches check_fbe069d32dbf_27 e = .yes ∧ e.excepted = .no ∧
      found check_fbe069d32dbf_27 e true = true ∧ found check_fbe069d32dbf_27 e false = false :=
  support_iff check_fbe069d32dbf_27 e
example : tests check_fbe069d32dbf_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《甘肃省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c345a5ea730f7
原文节选
第二十四条（节选）　生态环境、气象、地震、测绘、通信、供水、供电、供油、供气等有关部门和单位，应当根据执行火灾预防、扑救和应急救援任务的需要，及时、无偿向消防救援机构提供可能影响消防安全、灭火和抢险救援工作的相关信息资料。
明确要求的主语或事项与履行记录
-/
def check_94c68ecf1065_24 : Rule :=
  ⟨"生态环境、气象、地震、测绘、通信、供水、供电、供油、供气等有关部门和单位，", .subject, "应当根据执行火灾预防、扑救和应急救援任务的需要，及时、无偿向消防救援机构提供可能影响消防安全、灭火和抢险救援工作的相关信息资料"⟩
theorem rule_94c68ecf1065_24 (e : Evidence) :
    review check_94c68ecf1065_24 e = .supports ↔ e.scope check_94c68ecf1065_24.lead = .yes ∧
      e.subject check_94c68ecf1065_24.lead = .yes ∧ frameMatches check_94c68ecf1065_24 e = .yes ∧ e.excepted = .no ∧
      found check_94c68ecf1065_24 e true = true ∧ found check_94c68ecf1065_24 e false = false :=
  support_iff check_94c68ecf1065_24 e
example : tests check_94c68ecf1065_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《甘肃省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c345a5ea730f7
原文节选
第四十四条（节选）　公共汽车、电车、出租车、轨道列车、渡轮等公共交通工具应当配备必要的消防器材，保持完好、有效，并设置明显标识和使用说明。
明确要求的主语或事项与履行记录
-/
def check_94c68ecf1065_44 : Rule :=
  ⟨"公共汽车、电车、出租车、轨道列车、渡轮等公共交通工具", .subject, "应当配备必要的消防器材，保持完好、有效，并设置明显标识和使用说明"⟩
theorem rule_94c68ecf1065_44 (e : Evidence) :
    review check_94c68ecf1065_44 e = .supports ↔ e.scope check_94c68ecf1065_44.lead = .yes ∧
      e.subject check_94c68ecf1065_44.lead = .yes ∧ frameMatches check_94c68ecf1065_44 e = .yes ∧ e.excepted = .no ∧
      found check_94c68ecf1065_44 e true = true ∧ found check_94c68ecf1065_44 e false = false :=
  support_iff check_94c68ecf1065_44 e
example : tests check_94c68ecf1065_44 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《甘肃省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de01b462d0684
原文节选
第十六条（节选）　机场、车站、码头以及旅店、娱乐场所等公共场所的经营者、管理者和快递、物流、邮政寄递、仓储、公共交通等企业应当在其经营场所显著位置设立禁毒警示标识，公布举报电话，对从业人员进行禁毒知识培训，对服务对象进行禁毒宣传。
明确要求的主语或事项与履行记录
-/
def check_1856cfe5cbc9_16 : Rule :=
  ⟨"机场、车站、码头以及旅店、娱乐场所等公共场所的经营者、管理者和快递、物流、邮政寄递、仓储、公共交通等企业", .subject, "应当在其经营场所显著位置设立禁毒警示标识，公布举报电话，对从业人员进行禁毒知识培训，对服务对象进行禁毒宣传"⟩
theorem rule_1856cfe5cbc9_16 (e : Evidence) :
    review check_1856cfe5cbc9_16 e = .supports ↔ e.scope check_1856cfe5cbc9_16.lead = .yes ∧
      e.subject check_1856cfe5cbc9_16.lead = .yes ∧ frameMatches check_1856cfe5cbc9_16 e = .yes ∧ e.excepted = .no ∧
      found check_1856cfe5cbc9_16 e true = true ∧ found check_1856cfe5cbc9_16 e false = false :=
  support_iff check_1856cfe5cbc9_16 e
example : tests check_1856cfe5cbc9_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《甘肃省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de01b462d0684
原文节选
第三十八条（节选）　公安机关、司法行政部门应当在强制隔离戒毒场所内设置专门区域，配备必要的医疗设施、执业医师和护理人员，收治病、残强制隔离戒毒人员。
明确要求的主语或事项与履行记录
-/
def check_1856cfe5cbc9_38 : Rule :=
  ⟨"公安机关、司法行政部门", .subject, "应当在强制隔离戒毒场所内设置专门区域，配备必要的医疗设施、执业医师和护理人员，收治病、残强制隔离戒毒人员"⟩
theorem rule_1856cfe5cbc9_38 (e : Evidence) :
    review check_1856cfe5cbc9_38 e = .supports ↔ e.scope check_1856cfe5cbc9_38.lead = .yes ∧
      e.subject check_1856cfe5cbc9_38.lead = .yes ∧ frameMatches check_1856cfe5cbc9_38 e = .yes ∧ e.excepted = .no ∧
      found check_1856cfe5cbc9_38 e true = true ∧ found check_1856cfe5cbc9_38 e false = false :=
  support_iff check_1856cfe5cbc9_38 e
example : tests check_1856cfe5cbc9_38 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《甘肃省鼠疫预防和控制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d877970c9
原文节选
第十八条（节选）　医疗卫生机构发现疑似人间鼠疫病例，应当立即向所在地疾病预防控制机构或者鼠疫防治专业机构报告；
明确要求的主语或事项与履行记录
-/
def check_56fc0a052800_18 : Rule :=
  ⟨"医疗卫生机构发现疑似人间鼠疫病例，", .subject, "应当立即向所在地疾病预防控制机构或者鼠疫防治专业机构报告"⟩
theorem rule_56fc0a052800_18 (e : Evidence) :
    review check_56fc0a052800_18 e = .supports ↔ e.scope check_56fc0a052800_18.lead = .yes ∧
      e.subject check_56fc0a052800_18.lead = .yes ∧ frameMatches check_56fc0a052800_18 e = .yes ∧ e.excepted = .no ∧
      found check_56fc0a052800_18 e true = true ∧ found check_56fc0a052800_18 e false = false :=
  support_iff check_56fc0a052800_18 e
example : tests check_56fc0a052800_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
