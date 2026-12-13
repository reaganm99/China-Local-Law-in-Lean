import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《沈阳市义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805c5a0476d
原文节选
第十四条（节选）　市和区、县（市）人民政府教育、编制和财政等行政部门应当根据本行政区域义务教育发展规划，按照国家有关规定核定教师编制，并依据生源、学校和课程设置变化等情况，适时调整教师编制，及时补充教师，保证教育教学需要。
主语或事项与履行记录
-/
def check_2f77d31f0e78_14 : Rule :=
  ⟨"市和区、县（市）人民政府教育、编制和财政等行政部门", .subject, "应当根据本行政区域义务教育发展规划，按照国家有关规定核定教师编制，并依据生源、学校和课程设置变化等情况，适时调整教师编制，及时补充教师，保证教育教学需要"⟩
theorem rule_2f77d31f0e78_14 (e : Evidence) :
    review check_2f77d31f0e78_14 e = .supports ↔ e.scope check_2f77d31f0e78_14.lead = .yes ∧
      e.subject check_2f77d31f0e78_14.lead = .yes ∧ frameMatches check_2f77d31f0e78_14 e = .yes ∧ e.excepted = .no ∧
      found check_2f77d31f0e78_14 e true = true ∧ found check_2f77d31f0e78_14 e false = false :=
  support_iff check_2f77d31f0e78_14 e
example : tests check_2f77d31f0e78_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《沈阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c60de891a226b
原文节选
第三条（节选）　市和区、县（市）人民政府应当全力打造办事方便、法治良好、成本竞争力强、生态宜居的营商环境，为沈阳全面振兴提供强有力支撑。
主语或事项与履行记录
-/
def check_1374f146715e_3 : Rule :=
  ⟨"市和区、县（市）人民政府", .subject, "应当全力打造办事方便、法治良好、成本竞争力强、生态宜居的营商环境，为沈阳全面振兴提供强有力支撑"⟩
theorem rule_1374f146715e_3 (e : Evidence) :
    review check_1374f146715e_3 e = .supports ↔ e.scope check_1374f146715e_3.lead = .yes ∧
      e.subject check_1374f146715e_3.lead = .yes ∧ frameMatches check_1374f146715e_3 e = .yes ∧ e.excepted = .no ∧
      found check_1374f146715e_3 e true = true ∧ found check_1374f146715e_3 e false = false :=
  support_iff check_1374f146715e_3 e
example : tests check_1374f146715e_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《沈阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c60de891a226b
原文节选
第四十七条（节选）　市和区、县（市）人民政府及其有关主管部门应当依托国家统一建立的在线监管系统，推行远程监管、移动监管、预警防控等非现场监管，提升监管的精准化、智能化水平。
主语或事项与履行记录
-/
def check_1374f146715e_47 : Rule :=
  ⟨"市和区、县（市）人民政府及其有关主管部门", .subject, "应当依托国家统一建立的在线监管系统，推行远程监管、移动监管、预警防控等非现场监管，提升监管的精准化、智能化水平"⟩
theorem rule_1374f146715e_47 (e : Evidence) :
    review check_1374f146715e_47 e = .supports ↔ e.scope check_1374f146715e_47.lead = .yes ∧
      e.subject check_1374f146715e_47.lead = .yes ∧ frameMatches check_1374f146715e_47 e = .yes ∧ e.excepted = .no ∧
      found check_1374f146715e_47 e true = true ∧ found check_1374f146715e_47 e false = false :=
  support_iff check_1374f146715e_47 e
example : tests check_1374f146715e_47 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《沈阳市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7ace83831
原文节选
第二十八条（节选）　住房公积金的增值收益应当存入管理中心在受委托银行开立的住房公积金增值收益专户，用于建立住房公积金贷款风险准备金、管理中心的管理费用和建设城市廉租住房的补充资金。
主语或事项与履行记录
-/
def check_6ea5e7686920_28 : Rule :=
  ⟨"住房公积金的增值收益", .subject, "应当存入管理中心在受委托银行开立的住房公积金增值收益专户，用于建立住房公积金贷款风险准备金、管理中心的管理费用和建设城市廉租住房的补充资金"⟩
theorem rule_6ea5e7686920_28 (e : Evidence) :
    review check_6ea5e7686920_28 e = .supports ↔ e.scope check_6ea5e7686920_28.lead = .yes ∧
      e.subject check_6ea5e7686920_28.lead = .yes ∧ frameMatches check_6ea5e7686920_28 e = .yes ∧ e.excepted = .no ∧
      found check_6ea5e7686920_28 e true = true ∧ found check_6ea5e7686920_28 e false = false :=
  support_iff check_6ea5e7686920_28 e
example : tests check_6ea5e7686920_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《沈阳市农田水利设施条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128208871622b
原文节选
第八条（节选）　建设农田水利工程设施，应当根据运行、维护的实际需要配备相应的配套设施。
主语或事项与履行记录
-/
def check_3bf5821a4a0a_8 : Rule :=
  ⟨"建设农田水利工程设施，", .subject, "应当根据运行、维护的实际需要配备相应的配套设施"⟩
theorem rule_3bf5821a4a0a_8 (e : Evidence) :
    review check_3bf5821a4a0a_8 e = .supports ↔ e.scope check_3bf5821a4a0a_8.lead = .yes ∧
      e.subject check_3bf5821a4a0a_8.lead = .yes ∧ frameMatches check_3bf5821a4a0a_8 e = .yes ∧ e.excepted = .no ∧
      found check_3bf5821a4a0a_8 e true = true ∧ found check_3bf5821a4a0a_8 e false = false :=
  support_iff check_3bf5821a4a0a_8 e
example : tests check_3bf5821a4a0a_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《沈阳市农田水利设施条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128208871622b
原文节选
第十九条（节选）　市和区、县（市）人民政府应当对农村集体经济组织、农民用水合作组织、农民和其他社会力量依法投资建设的农田水利设施，按照财政奖补、民办公助等方式予以支持。
主语或事项与履行记录
-/
def check_3bf5821a4a0a_19 : Rule :=
  ⟨"市和区、县（市）人民政府", .subject, "应当对农村集体经济组织、农民用水合作组织、农民和其他社会力量依法投资建设的农田水利设施，按照财政奖补、民办公助等方式予以支持"⟩
theorem rule_3bf5821a4a0a_19 (e : Evidence) :
    review check_3bf5821a4a0a_19 e = .supports ↔ e.scope check_3bf5821a4a0a_19.lead = .yes ∧
      e.subject check_3bf5821a4a0a_19.lead = .yes ∧ frameMatches check_3bf5821a4a0a_19 e = .yes ∧ e.excepted = .no ∧
      found check_3bf5821a4a0a_19 e true = true ∧ found check_3bf5821a4a0a_19 e false = false :=
  support_iff check_3bf5821a4a0a_19 e
example : tests check_3bf5821a4a0a_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《沈阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b3cbd14108ff
原文节选
第四条（节选）　制定地方性法规应当以经济建设为中心，坚持改革开放，完整、准确、全面贯彻新发展理念，为推进中国式现代化沈阳实践提供法治保障。
主语或事项与履行记录
-/
def check_cbc36c1f145c_4 : Rule :=
  ⟨"制定地方性法规", .subject, "应当以经济建设为中心，坚持改革开放，完整、准确、全面贯彻新发展理念，为推进中国式现代化沈阳实践提供法治保障"⟩
theorem rule_cbc36c1f145c_4 (e : Evidence) :
    review check_cbc36c1f145c_4 e = .supports ↔ e.scope check_cbc36c1f145c_4.lead = .yes ∧
      e.subject check_cbc36c1f145c_4.lead = .yes ∧ frameMatches check_cbc36c1f145c_4 e = .yes ∧ e.excepted = .no ∧
      found check_cbc36c1f145c_4 e true = true ∧ found check_cbc36c1f145c_4 e false = false :=
  support_iff check_cbc36c1f145c_4 e
example : tests check_cbc36c1f145c_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《沈阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b3cbd14108ff
原文节选
第七条（节选）　制定地方性法规应当从实际出发，适应经济社会发展和全面深化改革的要求，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任。
主语或事项与履行记录
-/
def check_cbc36c1f145c_7 : Rule :=
  ⟨"制定地方性法规", .subject, "应当从实际出发，适应经济社会发展和全面深化改革的要求，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任"⟩
theorem rule_cbc36c1f145c_7 (e : Evidence) :
    review check_cbc36c1f145c_7 e = .supports ↔ e.scope check_cbc36c1f145c_7.lead = .yes ∧
      e.subject check_cbc36c1f145c_7.lead = .yes ∧ frameMatches check_cbc36c1f145c_7 e = .yes ∧ e.excepted = .no ∧
      found check_cbc36c1f145c_7 e true = true ∧ found check_cbc36c1f145c_7 e false = false :=
  support_iff check_cbc36c1f145c_7 e
example : tests check_cbc36c1f145c_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《沈阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b3cbd14108ff
原文节选
第八条（节选）　制定地方性法规应当倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设。
主语或事项与履行记录
-/
def check_cbc36c1f145c_8 : Rule :=
  ⟨"制定地方性法规", .subject, "应当倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设"⟩
theorem rule_cbc36c1f145c_8 (e : Evidence) :
    review check_cbc36c1f145c_8 e = .supports ↔ e.scope check_cbc36c1f145c_8.lead = .yes ∧
      e.subject check_cbc36c1f145c_8.lead = .yes ∧ frameMatches check_cbc36c1f145c_8 e = .yes ∧ e.excepted = .no ∧
      found check_cbc36c1f145c_8 e true = true ∧ found check_cbc36c1f145c_8 e false = false :=
  support_iff check_cbc36c1f145c_8 e
example : tests check_cbc36c1f145c_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《沈阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b3cbd14108ff
原文节选
第三十四条（节选）　市人民政府、各专门委员会提出的地方性法规案，应当分别经市人民政府常务会议、专门委员会会议讨论通过。
主语或事项与履行记录
-/
def check_cbc36c1f145c_34 : Rule :=
  ⟨"市人民政府、各专门委员会提出的地方性法规案，", .subject, "应当分别经市人民政府常务会议、专门委员会会议讨论通过"⟩
theorem rule_cbc36c1f145c_34 (e : Evidence) :
    review check_cbc36c1f145c_34 e = .supports ↔ e.scope check_cbc36c1f145c_34.lead = .yes ∧
      e.subject check_cbc36c1f145c_34.lead = .yes ∧ frameMatches check_cbc36c1f145c_34 e = .yes ∧ e.excepted = .no ∧
      found check_cbc36c1f145c_34 e true = true ∧ found check_cbc36c1f145c_34 e false = false :=
  support_iff check_cbc36c1f145c_34 e
example : tests check_cbc36c1f145c_34 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《沈阳市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282091f96234
原文节选
第十条（节选）　编制公共汽车客运发展规划，应当科学合理布局公共汽车客运线网，实现公共汽车客运与铁路、公路、民航、轨道交通等客运方式的有效衔接。
主语或事项与履行记录
-/
def check_d2495461dbe2_10 : Rule :=
  ⟨"编制公共汽车客运发展规划，", .subject, "应当科学合理布局公共汽车客运线网，实现公共汽车客运与铁路、公路、民航、轨道交通等客运方式的有效衔接"⟩
theorem rule_d2495461dbe2_10 (e : Evidence) :
    review check_d2495461dbe2_10 e = .supports ↔ e.scope check_d2495461dbe2_10.lead = .yes ∧
      e.subject check_d2495461dbe2_10.lead = .yes ∧ frameMatches check_d2495461dbe2_10 e = .yes ∧ e.excepted = .no ∧
      found check_d2495461dbe2_10 e true = true ∧ found check_d2495461dbe2_10 e false = false :=
  support_iff check_d2495461dbe2_10 e
example : tests check_d2495461dbe2_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《沈阳市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282091f96234
原文节选
第二十九条（节选）　经营者应当按照市或者县（市）公共交通管理机构确定的线路走向、车站、车辆配置数量、班次、车型、首末车时间等组织运营。
主语或事项与履行记录
-/
def check_d2495461dbe2_29 : Rule :=
  ⟨"经营者", .subject, "应当按照市或者县（市）公共交通管理机构确定的线路走向、车站、车辆配置数量、班次、车型、首末车时间等组织运营"⟩
theorem rule_d2495461dbe2_29 (e : Evidence) :
    review check_d2495461dbe2_29 e = .supports ↔ e.scope check_d2495461dbe2_29.lead = .yes ∧
      e.subject check_d2495461dbe2_29.lead = .yes ∧ frameMatches check_d2495461dbe2_29 e = .yes ∧ e.excepted = .no ∧
      found check_d2495461dbe2_29 e true = true ∧ found check_d2495461dbe2_29 e false = false :=
  support_iff check_d2495461dbe2_29 e
example : tests check_d2495461dbe2_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《沈阳市城市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a72faea70b93
原文节选
第十二条（节选）　规划条件应当明确城市地下空间规划用途或者使用功能、建设范围、开发强度、建设配套、开发深度、出入口、互连互通及连接通道出入口位置要求等，作为城市地下空间供地文件组成部分。
主语或事项与履行记录
-/
def check_bb6f50f8b131_12 : Rule :=
  ⟨"规划条件", .subject, "应当明确城市地下空间规划用途或者使用功能、建设范围、开发强度、建设配套、开发深度、出入口、互连互通及连接通道出入口位置要求等，作为城市地下空间供地文件组成部分"⟩
theorem rule_bb6f50f8b131_12 (e : Evidence) :
    review check_bb6f50f8b131_12 e = .supports ↔ e.scope check_bb6f50f8b131_12.lead = .yes ∧
      e.subject check_bb6f50f8b131_12.lead = .yes ∧ frameMatches check_bb6f50f8b131_12 e = .yes ∧ e.excepted = .no ∧
      found check_bb6f50f8b131_12 e true = true ∧ found check_bb6f50f8b131_12 e false = false :=
  support_iff check_bb6f50f8b131_12 e
example : tests check_bb6f50f8b131_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《沈阳市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e2ecdc29a7bcf
原文节选
第二十九条（节选）　市城建档案馆和区、县（市）城建档案馆（室）提供、利用重要、珍贵的城建档案，应当用复制件代替原件。
主语或事项与履行记录
-/
def check_0567c9cbefc0_29 : Rule :=
  ⟨"市城建档案馆和区、县（市）城建档案馆（室）提供、利用重要、珍贵的城建档案，", .subject, "应当用复制件代替原件"⟩
theorem rule_0567c9cbefc0_29 (e : Evidence) :
    review check_0567c9cbefc0_29 e = .supports ↔ e.scope check_0567c9cbefc0_29.lead = .yes ∧
      e.subject check_0567c9cbefc0_29.lead = .yes ∧ frameMatches check_0567c9cbefc0_29 e = .yes ∧ e.excepted = .no ∧
      found check_0567c9cbefc0_29 e true = true ∧ found check_0567c9cbefc0_29 e false = false :=
  support_iff check_0567c9cbefc0_29 e
example : tests check_0567c9cbefc0_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《沈阳市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128070b0248cd
原文节选
第十九条（节选）　重点排水户应当每季度向市城市建设管理部门报告水量、水质检测数据。
主语或事项与履行记录
-/
def check_e391dbe112de_19 : Rule :=
  ⟨"重点排水户", .subject, "应当每季度向市城市建设管理部门报告水量、水质检测数据"⟩
theorem rule_e391dbe112de_19 (e : Evidence) :
    review check_e391dbe112de_19 e = .supports ↔ e.scope check_e391dbe112de_19.lead = .yes ∧
      e.subject check_e391dbe112de_19.lead = .yes ∧ frameMatches check_e391dbe112de_19 e = .yes ∧ e.excepted = .no ∧
      found check_e391dbe112de_19 e true = true ∧ found check_e391dbe112de_19 e false = false :=
  support_iff check_e391dbe112de_19 e
example : tests check_e391dbe112de_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《沈阳市多规合一条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882b325d1178d
原文节选
第七条（节选）　市和区、县（市）综合平台应当信息资源共享，双向业务互联互通。
主语或事项与履行记录
-/
def check_0126f2501054_7 : Rule :=
  ⟨"市和区、县（市）综合平台", .subject, "应当信息资源共享，双向业务互联互通"⟩
theorem rule_0126f2501054_7 (e : Evidence) :
    review check_0126f2501054_7 e = .supports ↔ e.scope check_0126f2501054_7.lead = .yes ∧
      e.subject check_0126f2501054_7.lead = .yes ∧ frameMatches check_0126f2501054_7 e = .yes ∧ e.excepted = .no ∧
      found check_0126f2501054_7 e true = true ∧ found check_0126f2501054_7 e false = false :=
  support_iff check_0126f2501054_7 e
example : tests check_0126f2501054_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《沈阳市多规合一条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882b325d1178d
原文节选
第十六条（节选）　涉及空间的规划的成果，应当经市规划国土主管部门审核。
主语或事项与履行记录
-/
def check_0126f2501054_16 : Rule :=
  ⟨"涉及空间的规划的成果，", .subject, "应当经市规划国土主管部门审核"⟩
theorem rule_0126f2501054_16 (e : Evidence) :
    review check_0126f2501054_16 e = .supports ↔ e.scope check_0126f2501054_16.lead = .yes ∧
      e.subject check_0126f2501054_16.lead = .yes ∧ frameMatches check_0126f2501054_16 e = .yes ∧ e.excepted = .no ∧
      found check_0126f2501054_16 e true = true ∧ found check_0126f2501054_16 e false = false :=
  support_iff check_0126f2501054_16 e
example : tests check_0126f2501054_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《沈阳市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802089a4397
原文节选
第十三条（节选）　工会对涉及用人单位侵犯劳动者合法权益的投诉、举报，应当予以受理。
主语或事项与履行记录
-/
def check_fe5935cf430c_13 : Rule :=
  ⟨"工会对涉及用人单位侵犯劳动者合法权益的投诉、举报，", .subject, "应当予以受理"⟩
theorem rule_fe5935cf430c_13 (e : Evidence) :
    review check_fe5935cf430c_13 e = .supports ↔ e.scope check_fe5935cf430c_13.lead = .yes ∧
      e.subject check_fe5935cf430c_13.lead = .yes ∧ frameMatches check_fe5935cf430c_13 e = .yes ∧ e.excepted = .no ∧
      found check_fe5935cf430c_13 e true = true ∧ found check_fe5935cf430c_13 e false = false :=
  support_iff check_fe5935cf430c_13 e
example : tests check_fe5935cf430c_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《沈阳市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1f98bd9663c7
原文节选
第九条（节选）　志愿者参与志愿服务活动，应当具有从事志愿服务的意愿、时间和相应的服务能力，具有相关志愿服务所需要的身体和心理健康条件。
主语或事项与履行记录
-/
def check_f4a13763b3db_9 : Rule :=
  ⟨"志愿者参与志愿服务活动，", .subject, "应当具有从事志愿服务的意愿、时间和相应的服务能力，具有相关志愿服务所需要的身体和心理健康条件"⟩
theorem rule_f4a13763b3db_9 (e : Evidence) :
    review check_f4a13763b3db_9 e = .supports ↔ e.scope check_f4a13763b3db_9.lead = .yes ∧
      e.subject check_f4a13763b3db_9.lead = .yes ∧ frameMatches check_f4a13763b3db_9 e = .yes ∧ e.excepted = .no ∧
      found check_f4a13763b3db_9 e true = true ∧ found check_f4a13763b3db_9 e false = false :=
  support_iff check_f4a13763b3db_9 e
example : tests check_f4a13763b3db_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《沈阳市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa572ddde7089
原文节选
第三条（节选）　数字经济发展应当坚持创新引领、融合发展，应用牵引、数据赋能，公平竞争、安全有序，系统推进、协同高效的原则。
主语或事项与履行记录
-/
def check_290cf068bc0e_3 : Rule :=
  ⟨"数字经济发展", .subject, "应当坚持创新引领、融合发展，应用牵引、数据赋能，公平竞争、安全有序，系统推进、协同高效的原则"⟩
theorem rule_290cf068bc0e_3 (e : Evidence) :
    review check_290cf068bc0e_3 e = .supports ↔ e.scope check_290cf068bc0e_3.lead = .yes ∧
      e.subject check_290cf068bc0e_3.lead = .yes ∧ frameMatches check_290cf068bc0e_3 e = .yes ∧ e.excepted = .no ∧
      found check_290cf068bc0e_3 e true = true ∧ found check_290cf068bc0e_3 e false = false :=
  support_iff check_290cf068bc0e_3 e
example : tests check_290cf068bc0e_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《沈阳市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa572ddde7089
原文节选
第三十八条（节选）　市和区、县（市）人民政府应当创新数字经济监管理念和方式，对数字经济新技术、新产业、新业态、新模式等实行包容审慎监管，依法依规开展容错纠错工作。
主语或事项与履行记录
-/
def check_290cf068bc0e_38 : Rule :=
  ⟨"市和区、县（市）人民政府", .subject, "应当创新数字经济监管理念和方式，对数字经济新技术、新产业、新业态、新模式等实行包容审慎监管，依法依规开展容错纠错工作"⟩
theorem rule_290cf068bc0e_38 (e : Evidence) :
    review check_290cf068bc0e_38 e = .supports ↔ e.scope check_290cf068bc0e_38.lead = .yes ∧
      e.subject check_290cf068bc0e_38.lead = .yes ∧ frameMatches check_290cf068bc0e_38 e = .yes ∧ e.excepted = .no ∧
      found check_290cf068bc0e_38 e true = true ∧ found check_290cf068bc0e_38 e false = false :=
  support_iff check_290cf068bc0e_38 e
example : tests check_290cf068bc0e_38 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《沈阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c8a134510895
原文节选
第三十二条（节选）　市和区、县（市）人民政府应当对有关主管部门办理投诉、举报事项的情况实施考评。
主语或事项与履行记录
-/
def check_4d4d502c67ce_32 : Rule :=
  ⟨"市和区、县（市）人民政府", .subject, "应当对有关主管部门办理投诉、举报事项的情况实施考评"⟩
theorem rule_4d4d502c67ce_32 (e : Evidence) :
    review check_4d4d502c67ce_32 e = .supports ↔ e.scope check_4d4d502c67ce_32.lead = .yes ∧
      e.subject check_4d4d502c67ce_32.lead = .yes ∧ frameMatches check_4d4d502c67ce_32 e = .yes ∧ e.excepted = .no ∧
      found check_4d4d502c67ce_32 e true = true ∧ found check_4d4d502c67ce_32 e false = false :=
  support_iff check_4d4d502c67ce_32 e
example : tests check_4d4d502c67ce_32 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《沈阳市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21c8a31719ca
原文节选
第二十二条（节选）　市和区、县（市）人民政府应当帮助和扶持残疾人参加各类社会保险。
主语或事项与履行记录
-/
def check_b8507bae058c_22 : Rule :=
  ⟨"市和区、县（市）人民政府", .subject, "应当帮助和扶持残疾人参加各类社会保险"⟩
theorem rule_b8507bae058c_22 (e : Evidence) :
    review check_b8507bae058c_22 e = .supports ↔ e.scope check_b8507bae058c_22.lead = .yes ∧
      e.subject check_b8507bae058c_22.lead = .yes ∧ frameMatches check_b8507bae058c_22 e = .yes ∧ e.excepted = .no ∧
      found check_b8507bae058c_22 e true = true ∧ found check_b8507bae058c_22 e false = false :=
  support_iff check_b8507bae058c_22 e
example : tests check_b8507bae058c_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《沈阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a094e4af011711
原文节选
第十五条（节选）　排污许可证应当明确排放水污染物的种类、浓度、总量和排放去向等要求。
主语或事项与履行记录
-/
def check_f52b376657da_15 : Rule :=
  ⟨"排污许可证", .subject, "应当明确排放水污染物的种类、浓度、总量和排放去向等要求"⟩
theorem rule_f52b376657da_15 (e : Evidence) :
    review check_f52b376657da_15 e = .supports ↔ e.scope check_f52b376657da_15.lead = .yes ∧
      e.subject check_f52b376657da_15.lead = .yes ∧ frameMatches check_f52b376657da_15 e = .yes ∧ e.excepted = .no ∧
      found check_f52b376657da_15 e true = true ∧ found check_f52b376657da_15 e false = false :=
  support_iff check_f52b376657da_15 e
example : tests check_f52b376657da_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《沈阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a094e4af011711
原文节选
第四十九条（节选）　污水处理设施运行经费应当由市和区、县（市）人民政府保障的部分，纳入政府城建计划。
主语或事项与履行记录
-/
def check_f52b376657da_49 : Rule :=
  ⟨"污水处理设施运行经费", .subject, "应当由市和区、县（市）人民政府保障的部分，纳入政府城建计划"⟩
theorem rule_f52b376657da_49 (e : Evidence) :
    review check_f52b376657da_49 e = .supports ↔ e.scope check_f52b376657da_49.lead = .yes ∧
      e.subject check_f52b376657da_49.lead = .yes ∧ frameMatches check_f52b376657da_49 e = .yes ∧ e.excepted = .no ∧
      found check_f52b376657da_49 e true = true ∧ found check_f52b376657da_49 e false = false :=
  support_iff check_f52b376657da_49 e
example : tests check_f52b376657da_49 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《沈阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dc14bdf008f2
原文节选
第九条（节选）　市和区、县（市）城乡建设主管部门应当会同发展改革、自然资源等主管部门，依据国民经济和社会发展规划、国土空间规划、能源规划以及上一级燃气发展规划，编制本行政区域的燃气发展规划，报本级人民政府批准后组织实施，并报上一级城乡建设主管部门备案。
主语或事项与履行记录
-/
def check_0c4013472330_9 : Rule :=
  ⟨"市和区、县（市）城乡建设主管部门", .subject, "应当会同发展改革、自然资源等主管部门，依据国民经济和社会发展规划、国土空间规划、能源规划以及上一级燃气发展规划，编制本行政区域的燃气发展规划，报本级人民政府批准后组织实施，并报上一级城乡建设主管部门备案"⟩
theorem rule_0c4013472330_9 (e : Evidence) :
    review check_0c4013472330_9 e = .supports ↔ e.scope check_0c4013472330_9.lead = .yes ∧
      e.subject check_0c4013472330_9.lead = .yes ∧ frameMatches check_0c4013472330_9 e = .yes ∧ e.excepted = .no ∧
      found check_0c4013472330_9 e true = true ∧ found check_0c4013472330_9 e false = false :=
  support_iff check_0c4013472330_9 e
example : tests check_0c4013472330_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《沈阳市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a69ee697a577c
原文节选
第十二条（节选）　社会信用信息的收集、加工、提供和保存，应当以统一社会信用代码为基础。
主语或事项与履行记录
-/
def check_7964b1f8de6f_12 : Rule :=
  ⟨"社会信用信息的收集、加工、提供和保存，", .subject, "应当以统一社会信用代码为基础"⟩
theorem rule_7964b1f8de6f_12 (e : Evidence) :
    review check_7964b1f8de6f_12 e = .supports ↔ e.scope check_7964b1f8de6f_12.lead = .yes ∧
      e.subject check_7964b1f8de6f_12.lead = .yes ∧ frameMatches check_7964b1f8de6f_12 e = .yes ∧ e.excepted = .no ∧
      found check_7964b1f8de6f_12 e true = true ∧ found check_7964b1f8de6f_12 e false = false :=
  support_iff check_7964b1f8de6f_12 e
example : tests check_7964b1f8de6f_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
