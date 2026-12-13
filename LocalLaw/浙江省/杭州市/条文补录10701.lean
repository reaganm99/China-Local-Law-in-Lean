import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《杭州市专利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecdeb22c9a
原文节选
第十六条（节选）　企事业单位出口技术、设备、货物涉及新技术和发明创造，应当就所涉及技术领域检索进口方所在国家或地区的专利文献，避免出口产品在该国或该地区侵犯专利权。
主语或事项与履行记录
-/
def check_515045575a24_16 : Rule :=
  ⟨"企事业单位出口技术、设备、货物涉及新技术和发明创造，", .subject, "应当就所涉及技术领域检索进口方所在国家或地区的专利文献，避免出口产品在该国或该地区侵犯专利权"⟩
theorem rule_515045575a24_16 (e : Evidence) :
    review check_515045575a24_16 e = .supports ↔ e.scope check_515045575a24_16.lead = .yes ∧
      e.subject check_515045575a24_16.lead = .yes ∧ frameMatches check_515045575a24_16 e = .yes ∧ e.excepted = .no ∧
      found check_515045575a24_16 e true = true ∧ found check_515045575a24_16 e false = false :=
  support_iff check_515045575a24_16 e
example : tests check_515045575a24_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《杭州市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ece3cd2c9e
原文节选
第十一条（节选）　多民族居住地区的人民调解委员会中，应当有少数民族的成员。
主语或事项与履行记录
-/
def check_dffff1f9936f_11 : Rule :=
  ⟨"多民族居住地区的人民调解委员会中，", .subject, "应当有少数民族的成员"⟩
theorem rule_dffff1f9936f_11 (e : Evidence) :
    review check_dffff1f9936f_11 e = .supports ↔ e.scope check_dffff1f9936f_11.lead = .yes ∧
      e.subject check_dffff1f9936f_11.lead = .yes ∧ frameMatches check_dffff1f9936f_11 e = .yes ∧ e.excepted = .no ∧
      found check_dffff1f9936f_11 e true = true ∧ found check_dffff1f9936f_11 e false = false :=
  support_iff check_dffff1f9936f_11 e
example : tests check_dffff1f9936f_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《杭州市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ece3cd2c9e
原文节选
第十六条（节选）　乡镇、街道人民调解委员会的人民调解员应当具备高中以上文化程度。
主语或事项与履行记录
-/
def check_dffff1f9936f_16 : Rule :=
  ⟨"乡镇、街道人民调解委员会的人民调解员", .subject, "应当具备高中以上文化程度"⟩
theorem rule_dffff1f9936f_16 (e : Evidence) :
    review check_dffff1f9936f_16 e = .supports ↔ e.scope check_dffff1f9936f_16.lead = .yes ∧
      e.subject check_dffff1f9936f_16.lead = .yes ∧ frameMatches check_dffff1f9936f_16 e = .yes ∧ e.excepted = .no ∧
      found check_dffff1f9936f_16 e true = true ∧ found check_dffff1f9936f_16 e false = false :=
  support_iff check_dffff1f9936f_16 e
example : tests check_dffff1f9936f_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《杭州市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ece3cd2c9e
原文节选
第二十条（节选）　人民调解员调解民间纠纷，应当坚持原则，诚实守信，廉洁自律。
主语或事项与履行记录
-/
def check_dffff1f9936f_20 : Rule :=
  ⟨"人民调解员调解民间纠纷，", .subject, "应当坚持原则，诚实守信，廉洁自律"⟩
theorem rule_dffff1f9936f_20 (e : Evidence) :
    review check_dffff1f9936f_20 e = .supports ↔ e.scope check_dffff1f9936f_20.lead = .yes ∧
      e.subject check_dffff1f9936f_20.lead = .yes ∧ frameMatches check_dffff1f9936f_20 e = .yes ∧ e.excepted = .no ∧
      found check_dffff1f9936f_20 e true = true ∧ found check_dffff1f9936f_20 e false = false :=
  support_iff check_dffff1f9936f_20 e
example : tests check_dffff1f9936f_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《杭州市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec4e222c05
原文节选
第十一条（节选）　工资专项集体合同确定的工资标准应当高于当地人民政府规定的最低工资标准。
主语或事项与履行记录
-/
def check_e54f0ca5cc62_11 : Rule :=
  ⟨"工资专项集体合同确定的工资标准", .subject, "应当高于当地人民政府规定的最低工资标准"⟩
theorem rule_e54f0ca5cc62_11 (e : Evidence) :
    review check_e54f0ca5cc62_11 e = .supports ↔ e.scope check_e54f0ca5cc62_11.lead = .yes ∧
      e.subject check_e54f0ca5cc62_11.lead = .yes ∧ frameMatches check_e54f0ca5cc62_11 e = .yes ∧ e.excepted = .no ∧
      found check_e54f0ca5cc62_11 e true = true ∧ found check_e54f0ca5cc62_11 e false = false :=
  support_iff check_e54f0ca5cc62_11 e
example : tests check_e54f0ca5cc62_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《杭州市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec4e222c05
原文节选
第二十六条（节选）　工资集体协商会议记录应当经首席代表签字确认。
主语或事项与履行记录
-/
def check_e54f0ca5cc62_26 : Rule :=
  ⟨"工资集体协商会议记录", .subject, "应当经首席代表签字确认"⟩
theorem rule_e54f0ca5cc62_26 (e : Evidence) :
    review check_e54f0ca5cc62_26 e = .supports ↔ e.scope check_e54f0ca5cc62_26.lead = .yes ∧
      e.subject check_e54f0ca5cc62_26.lead = .yes ∧ frameMatches check_e54f0ca5cc62_26 e = .yes ∧ e.excepted = .no ∧
      found check_e54f0ca5cc62_26 e true = true ∧ found check_e54f0ca5cc62_26 e false = false :=
  support_iff check_e54f0ca5cc62_26 e
example : tests check_e54f0ca5cc62_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《杭州市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec4e222c05
原文节选
第三十六条（节选）　依法签订的工资专项集体合同具有约束力，双方应当全面履行。
主语或事项与履行记录
-/
def check_e54f0ca5cc62_36 : Rule :=
  ⟨"依法签订的工资专项集体合同具有约束力，双方", .subject, "应当全面履行"⟩
theorem rule_e54f0ca5cc62_36 (e : Evidence) :
    review check_e54f0ca5cc62_36 e = .supports ↔ e.scope check_e54f0ca5cc62_36.lead = .yes ∧
      e.subject check_e54f0ca5cc62_36.lead = .yes ∧ frameMatches check_e54f0ca5cc62_36 e = .yes ∧ e.excepted = .no ∧
      found check_e54f0ca5cc62_36 e true = true ∧ found check_e54f0ca5cc62_36 e false = false :=
  support_iff check_e54f0ca5cc62_36 e
example : tests check_e54f0ca5cc62_36 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《杭州市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b96a62a12
原文节选
第四条（节选）　全社会应当关心和支持老年人、残疾人参加全民健身活动。
主语或事项与履行记录
-/
def check_30e8f663053d_4 : Rule :=
  ⟨"全社会", .subject, "应当关心和支持老年人、残疾人参加全民健身活动"⟩
theorem rule_30e8f663053d_4 (e : Evidence) :
    review check_30e8f663053d_4 e = .supports ↔ e.scope check_30e8f663053d_4.lead = .yes ∧
      e.subject check_30e8f663053d_4.lead = .yes ∧ frameMatches check_30e8f663053d_4 e = .yes ∧ e.excepted = .no ∧
      found check_30e8f663053d_4 e true = true ∧ found check_30e8f663053d_4 e false = false :=
  support_iff check_30e8f663053d_4 e
example : tests check_30e8f663053d_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《杭州市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cbef81bf9
原文节选
第二十三条（节选）　公园应当定时开放，具体开放时间由公园业主单位报市、区公园行政主管部门备案。
主语或事项与履行记录
-/
def check_f8c0ebd8656b_23 : Rule :=
  ⟨"公园", .subject, "应当定时开放，具体开放时间由公园业主单位报市、区公园行政主管部门备案"⟩
theorem rule_f8c0ebd8656b_23 (e : Evidence) :
    review check_f8c0ebd8656b_23 e = .supports ↔ e.scope check_f8c0ebd8656b_23.lead = .yes ∧
      e.subject check_f8c0ebd8656b_23.lead = .yes ∧ frameMatches check_f8c0ebd8656b_23 e = .yes ∧ e.excepted = .no ∧
      found check_f8c0ebd8656b_23 e true = true ∧ found check_f8c0ebd8656b_23 e false = false :=
  support_iff check_f8c0ebd8656b_23 e
example : tests check_f8c0ebd8656b_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《杭州市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5300475b632c
原文节选
第二十二条（节选）　市和区、县（市）交通运输主管部门应当依托一体化智能化公共数据平台，推进农村公路数字化建设，运用大数据、物联网等信息技术，实现农村公路管理的数字化、智慧化。
主语或事项与履行记录
-/
def check_70255d153d62_22 : Rule :=
  ⟨"市和区、县（市）交通运输主管部门", .subject, "应当依托一体化智能化公共数据平台，推进农村公路数字化建设，运用大数据、物联网等信息技术，实现农村公路管理的数字化、智慧化"⟩
theorem rule_70255d153d62_22 (e : Evidence) :
    review check_70255d153d62_22 e = .supports ↔ e.scope check_70255d153d62_22.lead = .yes ∧
      e.subject check_70255d153d62_22.lead = .yes ∧ frameMatches check_70255d153d62_22 e = .yes ∧ e.excepted = .no ∧
      found check_70255d153d62_22 e true = true ∧ found check_70255d153d62_22 e false = false :=
  support_iff check_70255d153d62_22 e
example : tests check_70255d153d62_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《杭州市地名管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8412438d5
原文节选
第二十七条（节选）　公告、文件、证件、地图、地理教科书、地名志、地名词典、房地产广告必须使用依法批准的地名。
主语或事项与履行记录
-/
def check_de0b118bafec_27 : Rule :=
  ⟨"公告、文件、证件、地图、地理教科书、地名志、地名词典、房地产广告", .subject, "必须使用依法批准的地名"⟩
theorem rule_de0b118bafec_27 (e : Evidence) :
    review check_de0b118bafec_27 e = .supports ↔ e.scope check_de0b118bafec_27.lead = .yes ∧
      e.subject check_de0b118bafec_27.lead = .yes ∧ frameMatches check_de0b118bafec_27 e = .yes ∧ e.excepted = .no ∧
      found check_de0b118bafec_27 e true = true ∧ found check_de0b118bafec_27 e false = false :=
  support_iff check_de0b118bafec_27 e
example : tests check_de0b118bafec_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《杭州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c43ff1b89
原文节选
第十六条（节选）　城市公共供水工程和自建设施供水工程的新建、改建、扩建，应当按照城市供水专项规划及其年度建设计划实施。
主语或事项与履行记录
-/
def check_0d59ff57251f_16 : Rule :=
  ⟨"城市公共供水工程和自建设施供水工程的新建、改建、扩建，", .subject, "应当按照城市供水专项规划及其年度建设计划实施"⟩
theorem rule_0d59ff57251f_16 (e : Evidence) :
    review check_0d59ff57251f_16 e = .supports ↔ e.scope check_0d59ff57251f_16.lead = .yes ∧
      e.subject check_0d59ff57251f_16.lead = .yes ∧ frameMatches check_0d59ff57251f_16 e = .yes ∧ e.excepted = .no ∧
      found check_0d59ff57251f_16 e true = true ∧ found check_0d59ff57251f_16 e false = false :=
  support_iff check_0d59ff57251f_16 e
example : tests check_0d59ff57251f_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《杭州市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900ad00fe280e
原文节选
第十条（节选）　市和区、县（市）人民政府应当在此期间组织开展国际经贸科技文化交流等促进城市国际化的活动。
主语或事项与履行记录
-/
def check_b7fbb9fe4361_10 : Rule :=
  ⟨"市和区、县（市）人民政府", .subject, "应当在此期间组织开展国际经贸科技文化交流等促进城市国际化的活动"⟩
theorem rule_b7fbb9fe4361_10 (e : Evidence) :
    review check_b7fbb9fe4361_10 e = .supports ↔ e.scope check_b7fbb9fe4361_10.lead = .yes ∧
      e.subject check_b7fbb9fe4361_10.lead = .yes ∧ frameMatches check_b7fbb9fe4361_10 e = .yes ∧ e.excepted = .no ∧
      found check_b7fbb9fe4361_10 e true = true ∧ found check_b7fbb9fe4361_10 e false = false :=
  support_iff check_b7fbb9fe4361_10 e
example : tests check_b7fbb9fe4361_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《杭州市数据流通交易促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944a53f2c10bf0
原文节选
第十条（节选）　数据处理者所处理的数据应当具有合法来源。
主语或事项与履行记录
-/
def check_920313a43a78_10 : Rule :=
  ⟨"数据处理者所处理的数据", .subject, "应当具有合法来源"⟩
theorem rule_920313a43a78_10 (e : Evidence) :
    review check_920313a43a78_10 e = .supports ↔ e.scope check_920313a43a78_10.lead = .yes ∧
      e.subject check_920313a43a78_10.lead = .yes ∧ frameMatches check_920313a43a78_10 e = .yes ∧ e.excepted = .no ∧
      found check_920313a43a78_10 e true = true ∧ found check_920313a43a78_10 e false = false :=
  support_iff check_920313a43a78_10 e
example : tests check_920313a43a78_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《杭州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5fe61cd32456
原文节选
第二十七条（节选）　市场监管、商务等部门应当规范和维护市场秩序，营造诚信经营、公平竞争、理性消费的市场环境，制止虚假宣传、价格欺诈、食品浪费等行为。
主语或事项与履行记录
-/
def check_6f77528500ac_27 : Rule :=
  ⟨"市场监管、商务等部门", .subject, "应当规范和维护市场秩序，营造诚信经营、公平竞争、理性消费的市场环境，制止虚假宣传、价格欺诈、食品浪费等行为"⟩
theorem rule_6f77528500ac_27 (e : Evidence) :
    review check_6f77528500ac_27 e = .supports ↔ e.scope check_6f77528500ac_27.lead = .yes ∧
      e.subject check_6f77528500ac_27.lead = .yes ∧ frameMatches check_6f77528500ac_27 e = .yes ∧ e.excepted = .no ∧
      found check_6f77528500ac_27 e true = true ∧ found check_6f77528500ac_27 e false = false :=
  support_iff check_6f77528500ac_27 e
example : tests check_6f77528500ac_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《杭州市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd6b9b3e6d
原文节选
第三十五条（节选）　受援人应当向法律援助人员如实陈述案件情况，提供有关的证明和证据材料，协助法律援助人员调查案件事实。
主语或事项与履行记录
-/
def check_d8f27f9cc890_35 : Rule :=
  ⟨"受援人", .subject, "应当向法律援助人员如实陈述案件情况，提供有关的证明和证据材料，协助法律援助人员调查案件事实"⟩
theorem rule_d8f27f9cc890_35 (e : Evidence) :
    review check_d8f27f9cc890_35 e = .supports ↔ e.scope check_d8f27f9cc890_35.lead = .yes ∧
      e.subject check_d8f27f9cc890_35.lead = .yes ∧ frameMatches check_d8f27f9cc890_35 e = .yes ∧ e.excepted = .no ∧
      found check_d8f27f9cc890_35 e true = true ∧ found check_d8f27f9cc890_35 e false = false :=
  support_iff check_d8f27f9cc890_35 e
example : tests check_d8f27f9cc890_35 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《杭州市生态文明之都建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e027055609e6
原文节选
第四十五条（节选）　市和区、县（市）人民政府应当把保护好西湖、西溪湿地作为城市发展和治理的鲜明导向，以江、河、湖、溪为依托，以保护健康稳定的湿地生态系统为重点，加强湿地保护、修复、利用和管理。
主语或事项与履行记录
-/
def check_f0b4232fc984_45 : Rule :=
  ⟨"市和区、县（市）人民政府", .subject, "应当把保护好西湖、西溪湿地作为城市发展和治理的鲜明导向，以江、河、湖、溪为依托，以保护健康稳定的湿地生态系统为重点，加强湿地保护、修复、利用和管理"⟩
theorem rule_f0b4232fc984_45 (e : Evidence) :
    review check_f0b4232fc984_45 e = .supports ↔ e.scope check_f0b4232fc984_45.lead = .yes ∧
      e.subject check_f0b4232fc984_45.lead = .yes ∧ frameMatches check_f0b4232fc984_45 e = .yes ∧ e.excepted = .no ∧
      found check_f0b4232fc984_45 e true = true ∧ found check_f0b4232fc984_45 e false = false :=
  support_iff check_f0b4232fc984_45 e
example : tests check_f0b4232fc984_45 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《杭州市生态文明之都建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e027055609e6
原文节选
第五十六条（节选）　市和区、县（市）人民政府应当挖掘特色农产品、农家小吃、农耕文化、山水风景、农事民俗等乡土资源的生态价值、文化价值，推动乡村传统产业转型升级，培育乡村新业态，实现美丽乡村建设成果向美丽经济转化。
主语或事项与履行记录
-/
def check_f0b4232fc984_56 : Rule :=
  ⟨"市和区、县（市）人民政府", .subject, "应当挖掘特色农产品、农家小吃、农耕文化、山水风景、农事民俗等乡土资源的生态价值、文化价值，推动乡村传统产业转型升级，培育乡村新业态，实现美丽乡村建设成果向美丽经济转化"⟩
theorem rule_f0b4232fc984_56 (e : Evidence) :
    review check_f0b4232fc984_56 e = .supports ↔ e.scope check_f0b4232fc984_56.lead = .yes ∧
      e.subject check_f0b4232fc984_56.lead = .yes ∧ frameMatches check_f0b4232fc984_56 e = .yes ∧ e.excepted = .no ∧
      found check_f0b4232fc984_56 e true = true ∧ found check_f0b4232fc984_56 e false = false :=
  support_iff check_f0b4232fc984_56 e
example : tests check_f0b4232fc984_56 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《杭州市生态文明之都建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e027055609e6
原文节选
第八十二条（节选）　市和区、县（市）人民政府应当围绕生态文明之都建设，完善人才引进培育机制，完善薪酬待遇、激励评价等政策体系，发挥高等院校、科研院所和企业的人才引进培育主体作用，引进培育掌握绿色低碳关键核心技术的人才及团队。
主语或事项与履行记录
-/
def check_f0b4232fc984_82 : Rule :=
  ⟨"市和区、县（市）人民政府", .subject, "应当围绕生态文明之都建设，完善人才引进培育机制，完善薪酬待遇、激励评价等政策体系，发挥高等院校、科研院所和企业的人才引进培育主体作用，引进培育掌握绿色低碳关键核心技术的人才及团队"⟩
theorem rule_f0b4232fc984_82 (e : Evidence) :
    review check_f0b4232fc984_82 e = .supports ↔ e.scope check_f0b4232fc984_82.lead = .yes ∧
      e.subject check_f0b4232fc984_82.lead = .yes ∧ frameMatches check_f0b4232fc984_82 e = .yes ∧ e.excepted = .no ∧
      found check_f0b4232fc984_82 e true = true ∧ found check_f0b4232fc984_82 e false = false :=
  support_iff check_f0b4232fc984_82 e
example : tests check_f0b4232fc984_82 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《杭州市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a7079e03835
原文节选
第四十九条（节选）　市和区、县（市）应当依托一体化智能化公共数据平台，开展矛盾纠纷预防和多元化解相关数据汇集、治理和应用，统筹建设矛盾纠纷预防和多元化解信息平台，依法提供在线矛盾纠纷化解服务，推进矛盾纠纷化解工作便利化、智慧化。
主语或事项与履行记录
-/
def check_903ecd00d8eb_49 : Rule :=
  ⟨"市和区、县（市）", .subject, "应当依托一体化智能化公共数据平台，开展矛盾纠纷预防和多元化解相关数据汇集、治理和应用，统筹建设矛盾纠纷预防和多元化解信息平台，依法提供在线矛盾纠纷化解服务，推进矛盾纠纷化解工作便利化、智慧化"⟩
theorem rule_903ecd00d8eb_49 (e : Evidence) :
    review check_903ecd00d8eb_49 e = .supports ↔ e.scope check_903ecd00d8eb_49.lead = .yes ∧
      e.subject check_903ecd00d8eb_49.lead = .yes ∧ frameMatches check_903ecd00d8eb_49 e = .yes ∧ e.excepted = .no ∧
      found check_903ecd00d8eb_49 e true = true ∧ found check_903ecd00d8eb_49 e false = false :=
  support_iff check_903ecd00d8eb_49 e
example : tests check_903ecd00d8eb_49 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《杭州市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6a3173707
原文节选
第十八条（节选）　各级财政应当逐年提高用于科学技术普及活动的专项经费。
主语或事项与履行记录
-/
def check_36a13ff6c870_18 : Rule :=
  ⟨"各级财政", .subject, "应当逐年提高用于科学技术普及活动的专项经费"⟩
theorem rule_36a13ff6c870_18 (e : Evidence) :
    review check_36a13ff6c870_18 e = .supports ↔ e.scope check_36a13ff6c870_18.lead = .yes ∧
      e.subject check_36a13ff6c870_18.lead = .yes ∧ frameMatches check_36a13ff6c870_18 e = .yes ∧ e.excepted = .no ∧
      found check_36a13ff6c870_18 e true = true ∧ found check_36a13ff6c870_18 e false = false :=
  support_iff check_36a13ff6c870_18 e
example : tests check_36a13ff6c870_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《杭州市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6a3173707
原文节选
第二十六条（节选）　市和区、县（市）人民政府应当积极培育战略性新兴产业和发展高新技术产业，改造提升优势传统产业，发展现代服务业，优化产业结构，转变经济发展方式，推动产业转型升级。
主语或事项与履行记录
-/
def check_36a13ff6c870_26 : Rule :=
  ⟨"市和区、县（市）人民政府", .subject, "应当积极培育战略性新兴产业和发展高新技术产业，改造提升优势传统产业，发展现代服务业，优化产业结构，转变经济发展方式，推动产业转型升级"⟩
theorem rule_36a13ff6c870_26 (e : Evidence) :
    review check_36a13ff6c870_26 e = .supports ↔ e.scope check_36a13ff6c870_26.lead = .yes ∧
      e.subject check_36a13ff6c870_26.lead = .yes ∧ frameMatches check_36a13ff6c870_26 e = .yes ∧ e.excepted = .no ∧
      found check_36a13ff6c870_26 e true = true ∧ found check_36a13ff6c870_26 e false = false :=
  support_iff check_36a13ff6c870_26 e
example : tests check_36a13ff6c870_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《杭州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd44e23e4d
原文节选
第三十九条（节选）　法制委员会、有关的专门委员会和常务委员会工作机构进行立法调研，应当通过多种方式发挥市人民代表大会代表的作用。
主语或事项与履行记录
-/
def check_5a09125f22fb_39 : Rule :=
  ⟨"法制委员会、有关的专门委员会和常务委员会工作机构进行立法调研，", .subject, "应当通过多种方式发挥市人民代表大会代表的作用"⟩
theorem rule_5a09125f22fb_39 (e : Evidence) :
    review check_5a09125f22fb_39 e = .supports ↔ e.scope check_5a09125f22fb_39.lead = .yes ∧
      e.subject check_5a09125f22fb_39.lead = .yes ∧ frameMatches check_5a09125f22fb_39 e = .yes ∧ e.excepted = .no ∧
      found check_5a09125f22fb_39 e true = true ∧ found check_5a09125f22fb_39 e false = false :=
  support_iff check_5a09125f22fb_39 e
example : tests check_5a09125f22fb_39 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《杭州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd44e23e4d
原文节选
第四十九条（节选）　常务委员会公告及其颁布的地方性法规，应当在杭州市人民代表大会常务委员会公报和杭州人大网以及《杭州日报》上全文刊载。
主语或事项与履行记录
-/
def check_5a09125f22fb_49 : Rule :=
  ⟨"常务委员会公告及其颁布的地方性法规，", .subject, "应当在杭州市人民代表大会常务委员会公报和杭州人大网以及《杭州日报》上全文刊载"⟩
theorem rule_5a09125f22fb_49 (e : Evidence) :
    review check_5a09125f22fb_49 e = .supports ↔ e.scope check_5a09125f22fb_49.lead = .yes ∧
      e.subject check_5a09125f22fb_49.lead = .yes ∧ frameMatches check_5a09125f22fb_49 e = .yes ∧ e.excepted = .no ∧
      found check_5a09125f22fb_49 e true = true ∧ found check_5a09125f22fb_49 e false = false :=
  support_iff check_5a09125f22fb_49 e
example : tests check_5a09125f22fb_49 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《杭州市萧山湘湖旅游度假区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130167073089931472
原文节选
第十一条（节选）　建设控制区内应当合理控制建筑容积率、建筑密度，保证绿地率对资源进行合理开发。
主语或事项与履行记录
-/
def check_88206e577cde_11 : Rule :=
  ⟨"建设控制区内", .subject, "应当合理控制建筑容积率、建筑密度，保证绿地率对资源进行合理开发"⟩
theorem rule_88206e577cde_11 (e : Evidence) :
    review check_88206e577cde_11 e = .supports ↔ e.scope check_88206e577cde_11.lead = .yes ∧
      e.subject check_88206e577cde_11.lead = .yes ∧ frameMatches check_88206e577cde_11 e = .yes ∧ e.excepted = .no ∧
      found check_88206e577cde_11 e true = true ∧ found check_88206e577cde_11 e false = false :=
  support_iff check_88206e577cde_11 e
example : tests check_88206e577cde_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《杭州市西湖龙井茶保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de13ac6612c47
原文节选
第三条（节选）　西湖龙井专用标识应当清晰，包含使用主体、年份、规格、编号、防伪信息等内容。
主语或事项与履行记录
-/
def check_102a912afffd_3 : Rule :=
  ⟨"西湖龙井专用标识", .subject, "应当清晰，包含使用主体、年份、规格、编号、防伪信息等内容"⟩
theorem rule_102a912afffd_3 (e : Evidence) :
    review check_102a912afffd_3 e = .supports ↔ e.scope check_102a912afffd_3.lead = .yes ∧
      e.subject check_102a912afffd_3.lead = .yes ∧ frameMatches check_102a912afffd_3 e = .yes ∧ e.excepted = .no ∧
      found check_102a912afffd_3 e true = true ∧ found check_102a912afffd_3 e false = false :=
  support_iff check_102a912afffd_3 e
example : tests check_102a912afffd_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《杭州市跨境电子商务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128088e214a88
原文节选
第四十条（节选）　本市应当加强与国际各类经济组织的合作，探索建立适合跨境电子商务发展的国际通用规则。
主语或事项与履行记录
-/
def check_1397956036ca_40 : Rule :=
  ⟨"本市", .subject, "应当加强与国际各类经济组织的合作，探索建立适合跨境电子商务发展的国际通用规则"⟩
theorem rule_1397956036ca_40 (e : Evidence) :
    review check_1397956036ca_40 e = .supports ↔ e.scope check_1397956036ca_40.lead = .yes ∧
      e.subject check_1397956036ca_40.lead = .yes ∧ frameMatches check_1397956036ca_40 e = .yes ∧ e.excepted = .no ∧
      found check_1397956036ca_40 e true = true ∧ found check_1397956036ca_40 e false = false :=
  support_iff check_1397956036ca_40 e
example : tests check_1397956036ca_40 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《杭州市限制养犬规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cabaa1be9
原文节选
第十五条（节选）　开办犬类诊疗所，必须远离公共场所和居民聚居区，拥有一定的场地，具有兽医师以上职称并有从业许可证的兽医人员和必要的诊疗设施。
主语或事项与履行记录
-/
def check_f08faaa45063_15 : Rule :=
  ⟨"开办犬类诊疗所，", .subject, "必须远离公共场所和居民聚居区，拥有一定的场地，具有兽医师以上职称并有从业许可证的兽医人员和必要的诊疗设施"⟩
theorem rule_f08faaa45063_15 (e : Evidence) :
    review check_f08faaa45063_15 e = .supports ↔ e.scope check_f08faaa45063_15.lead = .yes ∧
      e.subject check_f08faaa45063_15.lead = .yes ∧ frameMatches check_f08faaa45063_15 e = .yes ∧ e.excepted = .no ∧
      found check_f08faaa45063_15 e true = true ∧ found check_f08faaa45063_15 e false = false :=
  support_iff check_f08faaa45063_15 e
example : tests check_f08faaa45063_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《杭州市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7577f37d3
原文节选
第五条（节选）　家庭成员间应当互相尊重，敬老爱幼，互相帮助，维护平等、和睦、文明的家庭关系。
主语或事项与履行记录
-/
def check_2b9df8162897_5 : Rule :=
  ⟨"家庭成员间", .subject, "应当互相尊重，敬老爱幼，互相帮助，维护平等、和睦、文明的家庭关系"⟩
theorem rule_2b9df8162897_5 (e : Evidence) :
    review check_2b9df8162897_5 e = .supports ↔ e.scope check_2b9df8162897_5.lead = .yes ∧
      e.subject check_2b9df8162897_5.lead = .yes ∧ frameMatches check_2b9df8162897_5 e = .yes ∧ e.excepted = .no ∧
      found check_2b9df8162897_5 e true = true ∧ found check_2b9df8162897_5 e false = false :=
  support_iff check_2b9df8162897_5 e
example : tests check_2b9df8162897_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《杭州西湖文化景观保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6a01e3703
原文节选
第十四条（节选）　西湖文化景观遗产区内文物古迹、历史遗存、风景名胜、自然景点和自然山水的维护和修复，应当按照《中华人民共和国文物保护法》、国务院《风景名胜区条例》等法律、法规执行。
主语或事项与履行记录
-/
def check_e0a9b96423fb_14 : Rule :=
  ⟨"西湖文化景观遗产区内文物古迹、历史遗存、风景名胜、自然景点和自然山水的维护和修复，", .subject, "应当按照《中华人民共和国文物保护法》、国务院《风景名胜区条例》等法律、法规执行"⟩
theorem rule_e0a9b96423fb_14 (e : Evidence) :
    review check_e0a9b96423fb_14 e = .supports ↔ e.scope check_e0a9b96423fb_14.lead = .yes ∧
      e.subject check_e0a9b96423fb_14.lead = .yes ∧ frameMatches check_e0a9b96423fb_14 e = .yes ∧ e.excepted = .no ∧
      found check_e0a9b96423fb_14 e true = true ∧ found check_e0a9b96423fb_14 e false = false :=
  support_iff check_e0a9b96423fb_14 e
example : tests check_e0a9b96423fb_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《杭州西湖风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f745c137c3
原文节选
第二十五条（节选）　严格控制风景区内的环境污染，风景区内的空气质量、水环境质量应当逐步达到国家规定的功能区标准。
主语或事项与履行记录
-/
def check_c7039608f55f_25 : Rule :=
  ⟨"严格控制风景区内的环境污染，风景区内的空气质量、水环境质量", .subject, "应当逐步达到国家规定的功能区标准"⟩
theorem rule_c7039608f55f_25 (e : Evidence) :
    review check_c7039608f55f_25 e = .supports ↔ e.scope check_c7039608f55f_25.lead = .yes ∧
      e.subject check_c7039608f55f_25.lead = .yes ∧ frameMatches check_c7039608f55f_25 e = .yes ∧ e.excepted = .no ∧
      found check_c7039608f55f_25 e true = true ∧ found check_c7039608f55f_25 e false = false :=
  support_iff check_c7039608f55f_25 e
example : tests check_c7039608f55f_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《杭州西湖风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f745c137c3
原文节选
第三十五条（节选）　风景区内各单位已有的住宅应当逐步搬迁。
主语或事项与履行记录
-/
def check_c7039608f55f_35 : Rule :=
  ⟨"风景区内各单位已有的住宅", .subject, "应当逐步搬迁"⟩
theorem rule_c7039608f55f_35 (e : Evidence) :
    review check_c7039608f55f_35 e = .supports ↔ e.scope check_c7039608f55f_35.lead = .yes ∧
      e.subject check_c7039608f55f_35.lead = .yes ∧ frameMatches check_c7039608f55f_35 e = .yes ∧ e.excepted = .no ∧
      found check_c7039608f55f_35 e true = true ∧ found check_c7039608f55f_35 e false = false :=
  support_iff check_c7039608f55f_35 e
example : tests check_c7039608f55f_35 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《杭州西湖风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f745c137c3
原文节选
第四十五条（节选）　进入风景区内行驶的车辆应当保持车体清洁，按指定的路线行驶，在规定的地点停放。
主语或事项与履行记录
-/
def check_c7039608f55f_45 : Rule :=
  ⟨"进入风景区内行驶的车辆", .subject, "应当保持车体清洁，按指定的路线行驶，在规定的地点停放"⟩
theorem rule_c7039608f55f_45 (e : Evidence) :
    review check_c7039608f55f_45 e = .supports ↔ e.scope check_c7039608f55f_45.lead = .yes ∧
      e.subject check_c7039608f55f_45.lead = .yes ∧ frameMatches check_c7039608f55f_45 e = .yes ∧ e.excepted = .no ∧
      found check_c7039608f55f_45 e true = true ∧ found check_c7039608f55f_45 e false = false :=
  support_iff check_c7039608f55f_45 e
example : tests check_c7039608f55f_45 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《杭州西湖风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f745c137c3
原文节选
第四十九条（节选）　翻修、改建革命烈士坟墓、列入文物保护单位（点）或具有一定社会、历史价值的坟墓，应当经风景区管委会同意。
主语或事项与履行记录
-/
def check_c7039608f55f_49 : Rule :=
  ⟨"翻修、改建革命烈士坟墓、列入文物保护单位（点）或具有一定社会、历史价值的坟墓，", .subject, "应当经风景区管委会同意"⟩
theorem rule_c7039608f55f_49 (e : Evidence) :
    review check_c7039608f55f_49 e = .supports ↔ e.scope check_c7039608f55f_49.lead = .yes ∧
      e.subject check_c7039608f55f_49.lead = .yes ∧ frameMatches check_c7039608f55f_49 e = .yes ∧ e.excepted = .no ∧
      found check_c7039608f55f_49 e true = true ∧ found check_c7039608f55f_49 e false = false :=
  support_iff check_c7039608f55f_49 e
example : tests check_c7039608f55f_49 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《杭州钱塘新区条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900a7869238de
原文节选
第十八条（节选）　钱塘新区应当培育科技创新服务体系，支持研发设计、信用、金融、法律、保险、知识产权、信息咨询、人才服务、软件和信息技术、资产评估、审计、会计、国际标准认证等服务组织在钱塘新区建立机构和开展业务，推动现代服务业与先进制造业深度融合。
主语或事项与履行记录
-/
def check_00a0a3d1088b_18 : Rule :=
  ⟨"钱塘新区", .subject, "应当培育科技创新服务体系，支持研发设计、信用、金融、法律、保险、知识产权、信息咨询、人才服务、软件和信息技术、资产评估、审计、会计、国际标准认证等服务组织在钱塘新区建立机构和开展业务，推动现代服务业与先进制造业深度融合"⟩
theorem rule_00a0a3d1088b_18 (e : Evidence) :
    review check_00a0a3d1088b_18 e = .supports ↔ e.scope check_00a0a3d1088b_18.lead = .yes ∧
      e.subject check_00a0a3d1088b_18.lead = .yes ∧ frameMatches check_00a0a3d1088b_18 e = .yes ∧ e.excepted = .no ∧
      found check_00a0a3d1088b_18 e true = true ∧ found check_00a0a3d1088b_18 e false = false :=
  support_iff check_00a0a3d1088b_18 e
set_option maxRecDepth 4096 in
example : tests check_00a0a3d1088b_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
