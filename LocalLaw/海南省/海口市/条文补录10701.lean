import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《海口市人民代表大会常务委员会讨论决定重大事项办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a085acb7823d9d
原文节选
第十二条（节选）　市人大常委会审议重大事项时，提出议案或者报告的机关负责人应当到会说明情况，回答询问。
办理场合与履行记录
-/
def check_c70c2068c099_12 : Rule :=
  ⟨"市人大常委会审议重大事项时，提出议案或者报告的机关负责人", .event, "应当到会说明情况，回答询问"⟩
theorem rule_c70c2068c099_12 (e : Evidence) :
    review check_c70c2068c099_12 e = .supports ↔ e.scope check_c70c2068c099_12.lead = .yes ∧
      e.subject check_c70c2068c099_12.lead = .yes ∧ frameMatches check_c70c2068c099_12 e = .yes ∧ e.excepted = .no ∧
      found check_c70c2068c099_12 e true = true ∧ found check_c70c2068c099_12 e false = false :=
  support_iff check_c70c2068c099_12 e
example : tests check_c70c2068c099_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《海口市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eeee414760f85
原文节选
第五十九条（节选）　代表在市人民代表大会各种会议上发言，应当围绕会议确定的议题进行。
主语或事项与履行记录
-/
def check_7088bbed4a44_59 : Rule :=
  ⟨"代表在市人民代表大会各种会议上发言，", .subject, "应当围绕会议确定的议题进行"⟩
theorem rule_7088bbed4a44_59 (e : Evidence) :
    review check_7088bbed4a44_59 e = .supports ↔ e.scope check_7088bbed4a44_59.lead = .yes ∧
      e.subject check_7088bbed4a44_59.lead = .yes ∧ frameMatches check_7088bbed4a44_59 e = .yes ∧ e.excepted = .no ∧
      found check_7088bbed4a44_59 e true = true ∧ found check_7088bbed4a44_59 e false = false :=
  support_iff check_7088bbed4a44_59 e
example : tests check_7088bbed4a44_59 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《海口市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd7bf740550a
原文节选
第十八条（节选）　公园的绿化应当以植物造景为主，以乡土植物和遮荫植物为主，合理配植乔木、灌木和草皮（地被），做到物种多样、季相丰富、景观优美。
主语或事项与履行记录
-/
def check_91a3e2e534f7_18 : Rule :=
  ⟨"公园的绿化", .subject, "应当以植物造景为主，以乡土植物和遮荫植物为主，合理配植乔木、灌木和草皮（地被），做到物种多样、季相丰富、景观优美"⟩
theorem rule_91a3e2e534f7_18 (e : Evidence) :
    review check_91a3e2e534f7_18 e = .supports ↔ e.scope check_91a3e2e534f7_18.lead = .yes ∧
      e.subject check_91a3e2e534f7_18.lead = .yes ∧ frameMatches check_91a3e2e534f7_18 e = .yes ∧ e.excepted = .no ∧
      found check_91a3e2e534f7_18 e true = true ∧ found check_91a3e2e534f7_18 e false = false :=
  support_iff check_91a3e2e534f7_18 e
example : tests check_91a3e2e534f7_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《海口市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd7bf740550a
原文节选
第二十二条（节选）　综合公园、社区公园和游园应当因地制宜配套建设全民健身或者游乐设施。
主语或事项与履行记录
-/
def check_91a3e2e534f7_22 : Rule :=
  ⟨"综合公园、社区公园和游园", .subject, "应当因地制宜配套建设全民健身或者游乐设施"⟩
theorem rule_91a3e2e534f7_22 (e : Evidence) :
    review check_91a3e2e534f7_22 e = .supports ↔ e.scope check_91a3e2e534f7_22.lead = .yes ∧
      e.subject check_91a3e2e534f7_22.lead = .yes ∧ frameMatches check_91a3e2e534f7_22 e = .yes ∧ e.excepted = .no ∧
      found check_91a3e2e534f7_22 e true = true ∧ found check_91a3e2e534f7_22 e false = false :=
  support_iff check_91a3e2e534f7_22 e
example : tests check_91a3e2e534f7_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《海口市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd7bf740550a
原文节选
第三十一条（节选）　公园应当以开放式管理为主要管理方式。
主语或事项与履行记录
-/
def check_91a3e2e534f7_31 : Rule :=
  ⟨"公园", .subject, "应当以开放式管理为主要管理方式"⟩
theorem rule_91a3e2e534f7_31 (e : Evidence) :
    review check_91a3e2e534f7_31 e = .supports ↔ e.scope check_91a3e2e534f7_31.lead = .yes ∧
      e.subject check_91a3e2e534f7_31.lead = .yes ∧ frameMatches check_91a3e2e534f7_31 e = .yes ∧ e.excepted = .no ∧
      found check_91a3e2e534f7_31 e true = true ∧ found check_91a3e2e534f7_31 e false = false :=
  support_iff check_91a3e2e534f7_31 e
example : tests check_91a3e2e534f7_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《海口市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176888b79460748
原文节选
第二十九条（节选）　养犬人应当为犬只提供必要的饮食条件、活动空间和生活环境。
主语或事项与履行记录
-/
def check_46551f9efa12_29 : Rule :=
  ⟨"养犬人", .subject, "应当为犬只提供必要的饮食条件、活动空间和生活环境"⟩
theorem rule_46551f9efa12_29 (e : Evidence) :
    review check_46551f9efa12_29 e = .supports ↔ e.scope check_46551f9efa12_29.lead = .yes ∧
      e.subject check_46551f9efa12_29.lead = .yes ∧ frameMatches check_46551f9efa12_29 e = .yes ∧ e.excepted = .no ∧
      found check_46551f9efa12_29 e true = true ∧ found check_46551f9efa12_29 e false = false :=
  support_iff check_46551f9efa12_29 e
example : tests check_46551f9efa12_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《海口市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282722bc69d4
原文节选
第四条（节选）　制定地方性法规应当充分发扬社会主义民主，坚持立法公开，保障人民群众通过多种途径参与地方立法活动，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任。
主语或事项与履行记录
-/
def check_8857ef91bd5b_4 : Rule :=
  ⟨"制定地方性法规", .subject, "应当充分发扬社会主义民主，坚持立法公开，保障人民群众通过多种途径参与地方立法活动，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任"⟩
theorem rule_8857ef91bd5b_4 (e : Evidence) :
    review check_8857ef91bd5b_4 e = .supports ↔ e.scope check_8857ef91bd5b_4.lead = .yes ∧
      e.subject check_8857ef91bd5b_4.lead = .yes ∧ frameMatches check_8857ef91bd5b_4 e = .yes ∧ e.excepted = .no ∧
      found check_8857ef91bd5b_4 e true = true ∧ found check_8857ef91bd5b_4 e false = false :=
  support_iff check_8857ef91bd5b_4 e
example : tests check_8857ef91bd5b_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《海口市噪声污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ddd9d9650db7
原文节选
第十五条（节选）　运行使用垃圾收集、转运和道路清扫、冲洗、洒水等城市公共服务设施设备，管理者或者使用者应当合理安排作业时间，采取有效措施，防止、减轻噪声污染。
主语或事项与履行记录
-/
def check_c6b1965e2153_15 : Rule :=
  ⟨"运行使用垃圾收集、转运和道路清扫、冲洗、洒水等城市公共服务设施设备，管理者或者使用者", .subject, "应当合理安排作业时间，采取有效措施，防止、减轻噪声污染"⟩
theorem rule_c6b1965e2153_15 (e : Evidence) :
    review check_c6b1965e2153_15 e = .supports ↔ e.scope check_c6b1965e2153_15.lead = .yes ∧
      e.subject check_c6b1965e2153_15.lead = .yes ∧ frameMatches check_c6b1965e2153_15 e = .yes ∧ e.excepted = .no ∧
      found check_c6b1965e2153_15 e true = true ∧ found check_c6b1965e2153_15 e false = false :=
  support_iff check_c6b1965e2153_15 e
example : tests check_c6b1965e2153_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《海口市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280def044e5f
原文节选
第五十五条（节选）　建设工程规划许可证或者乡村建设规划许可证规定应予拆除的原有建（构）筑物和因施工需要搭建的临时设施等其他设施，建设单位或者个人应当在建设工程竣工规划核实前予以拆除并清理场地。
主语或事项与履行记录
-/
def check_bfbbf9ab7d58_55 : Rule :=
  ⟨"建设工程规划许可证或者乡村建设规划许可证规定应予拆除的原有建（构）筑物和因施工需要搭建的临时设施等其他设施，建设单位或者个人", .subject, "应当在建设工程竣工规划核实前予以拆除并清理场地"⟩
theorem rule_bfbbf9ab7d58_55 (e : Evidence) :
    review check_bfbbf9ab7d58_55 e = .supports ↔ e.scope check_bfbbf9ab7d58_55.lead = .yes ∧
      e.subject check_bfbbf9ab7d58_55.lead = .yes ∧ frameMatches check_bfbbf9ab7d58_55 e = .yes ∧ e.excepted = .no ∧
      found check_bfbbf9ab7d58_55 e true = true ∧ found check_bfbbf9ab7d58_55 e false = false :=
  support_iff check_bfbbf9ab7d58_55 e
example : tests check_bfbbf9ab7d58_55 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《海口市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e96678ebd42a3
原文节选
第三十三条（节选）　综合执法部门和有关行政管理部门对函告或者移送处理的情况应当予以登记，及时调查处理，并将处理结果及时予以反馈。
主语或事项与履行记录
-/
def check_d98fb19957b8_33 : Rule :=
  ⟨"综合执法部门和有关行政管理部门对函告或者移送处理的情况", .subject, "应当予以登记，及时调查处理，并将处理结果及时予以反馈"⟩
theorem rule_d98fb19957b8_33 (e : Evidence) :
    review check_d98fb19957b8_33 e = .supports ↔ e.scope check_d98fb19957b8_33.lead = .yes ∧
      e.subject check_d98fb19957b8_33.lead = .yes ∧ frameMatches check_d98fb19957b8_33 e = .yes ∧ e.excepted = .no ∧
      found check_d98fb19957b8_33 e true = true ∧ found check_d98fb19957b8_33 e false = false :=
  support_iff check_d98fb19957b8_33 e
example : tests check_d98fb19957b8_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《海口市民办教育促进和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f706860e5
原文节选
第二十条（节选）　民办学校教职工在资格认定、职称评定、岗位聘用、业务培训、教龄和工龄计算等方面，应当与公办学校的教职工同等对待。
主语或事项与履行记录
-/
def check_039f9bb9df6c_20 : Rule :=
  ⟨"民办学校教职工在资格认定、职称评定、岗位聘用、业务培训、教龄和工龄计算等方面，", .subject, "应当与公办学校的教职工同等对待"⟩
theorem rule_039f9bb9df6c_20 (e : Evidence) :
    review check_039f9bb9df6c_20 e = .supports ↔ e.scope check_039f9bb9df6c_20.lead = .yes ∧
      e.subject check_039f9bb9df6c_20.lead = .yes ∧ frameMatches check_039f9bb9df6c_20 e = .yes ∧ e.excepted = .no ∧
      found check_039f9bb9df6c_20 e true = true ∧ found check_039f9bb9df6c_20 e false = false :=
  support_iff check_039f9bb9df6c_20 e
example : tests check_039f9bb9df6c_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《海口市民办教育促进和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f706860e5
原文节选
第二十二条（节选）　教育行政部门和其他有关行政部门组织科研项目、课题招标，应当为民办学校及其教师、职员和受教育者提供与同级同类公办学校及其教师、职员和受教育者同等的机会。
主语或事项与履行记录
-/
def check_039f9bb9df6c_22 : Rule :=
  ⟨"教育行政部门和其他有关行政部门组织科研项目、课题招标，", .subject, "应当为民办学校及其教师、职员和受教育者提供与同级同类公办学校及其教师、职员和受教育者同等的机会"⟩
theorem rule_039f9bb9df6c_22 (e : Evidence) :
    review check_039f9bb9df6c_22 e = .supports ↔ e.scope check_039f9bb9df6c_22.lead = .yes ∧
      e.subject check_039f9bb9df6c_22.lead = .yes ∧ frameMatches check_039f9bb9df6c_22 e = .yes ∧ e.excepted = .no ∧
      found check_039f9bb9df6c_22 e true = true ∧ found check_039f9bb9df6c_22 e false = false :=
  support_iff check_039f9bb9df6c_22 e
example : tests check_039f9bb9df6c_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《海口市电动自行车管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f9b112dbe
原文节选
第十一条（节选）　电动自行车销售商应当建立进货、销售台账，并验明所销售电动自行车产品的合格证明和其他标识，核查电动自行车的整车质量（重量）、设计最高时速、外形尺寸等参数，确保销售的电动自行车符合国家标准要求。
主语或事项与履行记录
-/
def check_c6156c519629_11 : Rule :=
  ⟨"电动自行车销售商", .subject, "应当建立进货、销售台账，并验明所销售电动自行车产品的合格证明和其他标识，核查电动自行车的整车质量（重量）、设计最高时速、外形尺寸等参数，确保销售的电动自行车符合国家标准要求"⟩
theorem rule_c6156c519629_11 (e : Evidence) :
    review check_c6156c519629_11 e = .supports ↔ e.scope check_c6156c519629_11.lead = .yes ∧
      e.subject check_c6156c519629_11.lead = .yes ∧ frameMatches check_c6156c519629_11 e = .yes ∧ e.excepted = .no ∧
      found check_c6156c519629_11 e true = true ∧ found check_c6156c519629_11 e false = false :=
  support_iff check_c6156c519629_11 e
example : tests check_c6156c519629_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《海口市电动自行车管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f9b112dbe
原文节选
第三十六条（节选）　在有人行横道或者行人过街设施的路段，驾驶电动自行车、超标电动自行车应当从人行横道或者行人过街设施下车推行横过机动车道。
主语或事项与履行记录
-/
def check_c6156c519629_36 : Rule :=
  ⟨"在有人行横道或者行人过街设施的路段，驾驶电动自行车、超标电动自行车", .subject, "应当从人行横道或者行人过街设施下车推行横过机动车道"⟩
theorem rule_c6156c519629_36 (e : Evidence) :
    review check_c6156c519629_36 e = .supports ↔ e.scope check_c6156c519629_36.lead = .yes ∧
      e.subject check_c6156c519629_36.lead = .yes ∧ frameMatches check_c6156c519629_36 e = .yes ∧ e.excepted = .no ∧
      found check_c6156c519629_36 e true = true ∧ found check_c6156c519629_36 e false = false :=
  support_iff check_c6156c519629_36 e
example : tests check_c6156c519629_36 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《海口市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281148a951ba
原文节选
第十五条（节选）　科技馆（站）、博物馆、图书馆、群众艺术馆、青少年科技活动中心、科普活动站、文化馆（站）、青少年文化宫、科普教育基地、示范基地等场馆应当利用其资源和设施，开展科普活动，定期向中小学生和社会公众免费开放。
主语或事项与履行记录
-/
def check_beea3571e9a6_15 : Rule :=
  ⟨"科技馆（站）、博物馆、图书馆、群众艺术馆、青少年科技活动中心、科普活动站、文化馆（站）、青少年文化宫、科普教育基地、示范基地等场馆", .subject, "应当利用其资源和设施，开展科普活动，定期向中小学生和社会公众免费开放"⟩
theorem rule_beea3571e9a6_15 (e : Evidence) :
    review check_beea3571e9a6_15 e = .supports ↔ e.scope check_beea3571e9a6_15.lead = .yes ∧
      e.subject check_beea3571e9a6_15.lead = .yes ∧ frameMatches check_beea3571e9a6_15 e = .yes ∧ e.excepted = .no ∧
      found check_beea3571e9a6_15 e true = true ∧ found check_beea3571e9a6_15 e false = false :=
  support_iff check_beea3571e9a6_15 e
example : tests check_beea3571e9a6_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
