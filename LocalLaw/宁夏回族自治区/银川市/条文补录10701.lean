import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《银川市人民代表大会常务委员会讨论决定重大事项条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0162b79b3e8c3804
原文节选
第十二条（节选）　市人大常委会会议审议重大事项，市人民政府、市中级人民法院、市人民检察院以及有关部门的主要负责人，应当到会介绍情况，听取意见，回答询问。
主语或事项与履行记录
-/
def check_65b9e3a65d68_12 : Rule :=
  ⟨"市人大常委会会议审议重大事项，市人民政府、市中级人民法院、市人民检察院以及有关部门的主要负责人，", .subject, "应当到会介绍情况，听取意见，回答询问"⟩
theorem rule_65b9e3a65d68_12 (e : Evidence) :
    review check_65b9e3a65d68_12 e = .supports ↔ e.scope check_65b9e3a65d68_12.lead = .yes ∧
      e.subject check_65b9e3a65d68_12.lead = .yes ∧ frameMatches check_65b9e3a65d68_12 e = .yes ∧ e.excepted = .no ∧
      found check_65b9e3a65d68_12 e true = true ∧ found check_65b9e3a65d68_12 e false = false :=
  support_iff check_65b9e3a65d68_12 e
example : tests check_65b9e3a65d68_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《银川市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885c91b3d89
原文节选
第十二条（节选）　劳动保障监察员，应当从熟悉劳动保障业务、掌握劳动保障法律知识、坚持原则、秉公办事、能胜任劳动保障监察工作的人员中选任。
主语或事项与履行记录
-/
def check_c4e0bfa237bb_12 : Rule :=
  ⟨"劳动保障监察员，", .subject, "应当从熟悉劳动保障业务、掌握劳动保障法律知识、坚持原则、秉公办事、能胜任劳动保障监察工作的人员中选任"⟩
theorem rule_c4e0bfa237bb_12 (e : Evidence) :
    review check_c4e0bfa237bb_12 e = .supports ↔ e.scope check_c4e0bfa237bb_12.lead = .yes ∧
      e.subject check_c4e0bfa237bb_12.lead = .yes ∧ frameMatches check_c4e0bfa237bb_12 e = .yes ∧ e.excepted = .no ∧
      found check_c4e0bfa237bb_12 e true = true ∧ found check_c4e0bfa237bb_12 e false = false :=
  support_iff check_c4e0bfa237bb_12 e
example : tests check_c4e0bfa237bb_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《银川市城市供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101638fe39e3b3ae3
原文节选
第二十五条（节选）　采暖期结束前应当全部交清本采暖期采暖费。
主语或事项与履行记录
-/
def check_7643bc850a98_25 : Rule :=
  ⟨"采暖期结束前", .subject, "应当全部交清本采暖期采暖费"⟩
theorem rule_7643bc850a98_25 (e : Evidence) :
    review check_7643bc850a98_25 e = .supports ↔ e.scope check_7643bc850a98_25.lead = .yes ∧
      e.subject check_7643bc850a98_25.lead = .yes ∧ frameMatches check_7643bc850a98_25 e = .yes ∧ e.excepted = .no ∧
      found check_7643bc850a98_25 e true = true ∧ found check_7643bc850a98_25 e false = false :=
  support_iff check_7643bc850a98_25 e
example : tests check_7643bc850a98_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《银川市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f3af5b241062
原文节选
第三条（节选）　开展城市更新，应当坚持以人民为中心，遵循规划引领、统筹推进，政府推动、市场运作，科技赋能、绿色发展，多元参与、共建共享的原则。
主语或事项与履行记录
-/
def check_919a965d6b6f_3 : Rule :=
  ⟨"开展城市更新，", .subject, "应当坚持以人民为中心，遵循规划引领、统筹推进，政府推动、市场运作，科技赋能、绿色发展，多元参与、共建共享的原则"⟩
theorem rule_919a965d6b6f_3 (e : Evidence) :
    review check_919a965d6b6f_3 e = .supports ↔ e.scope check_919a965d6b6f_3.lead = .yes ∧
      e.subject check_919a965d6b6f_3.lead = .yes ∧ frameMatches check_919a965d6b6f_3 e = .yes ∧ e.excepted = .no ∧
      found check_919a965d6b6f_3 e true = true ∧ found check_919a965d6b6f_3 e false = false :=
  support_iff check_919a965d6b6f_3 e
example : tests check_919a965d6b6f_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《银川市户外广告设施设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef416f6ce27be
原文节选
第二十二条（节选）　户外广告设置者应当按照许可的内容、户外广告设置技术规范和国家、自治区有关安全技术规范设置户外广告设施。
主语或事项与履行记录
-/
def check_eb1a1ed4a351_22 : Rule :=
  ⟨"户外广告设置者", .subject, "应当按照许可的内容、户外广告设置技术规范和国家、自治区有关安全技术规范设置户外广告设施"⟩
theorem rule_eb1a1ed4a351_22 (e : Evidence) :
    review check_eb1a1ed4a351_22 e = .supports ↔ e.scope check_eb1a1ed4a351_22.lead = .yes ∧
      e.subject check_eb1a1ed4a351_22.lead = .yes ∧ frameMatches check_eb1a1ed4a351_22 e = .yes ∧ e.excepted = .no ∧
      found check_eb1a1ed4a351_22 e true = true ∧ found check_eb1a1ed4a351_22 e false = false :=
  support_iff check_eb1a1ed4a351_22 e
example : tests check_eb1a1ed4a351_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《银川市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128568c2715e3
原文节选
第二十二条（节选）　房屋租赁当事人办理房屋租赁登记备案、流动人口居住、计划生育等手续，应当到市、县（区、市）政府政务大厅或指定地点办理。
主语或事项与履行记录
-/
def check_a5bef903a226_22 : Rule :=
  ⟨"房屋租赁当事人办理房屋租赁登记备案、流动人口居住、计划生育等手续，", .subject, "应当到市、县（区、市）政府政务大厅或指定地点办理"⟩
theorem rule_a5bef903a226_22 (e : Evidence) :
    review check_a5bef903a226_22 e = .supports ↔ e.scope check_a5bef903a226_22.lead = .yes ∧
      e.subject check_a5bef903a226_22.lead = .yes ∧ frameMatches check_a5bef903a226_22 e = .yes ∧ e.excepted = .no ∧
      found check_a5bef903a226_22 e true = true ∧ found check_a5bef903a226_22 e false = false :=
  support_iff check_a5bef903a226_22 e
example : tests check_a5bef903a226_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《银川市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3ed8300d084f
原文节选
第二十九条（节选）　市、县（市）区精神文明建设工作机构、有关行政主管部门，报纸、广播、电视、网络等媒体应当经常宣传文明行为和文明行为促进工作，倡导文明理念，传播文明行为，监督不文明行为，营造文明行为促进的氛围。
主语或事项与履行记录
-/
def check_c8cd96b0ebe2_29 : Rule :=
  ⟨"市、县（市）区精神文明建设工作机构、有关行政主管部门，报纸、广播、电视、网络等媒体", .subject, "应当经常宣传文明行为和文明行为促进工作，倡导文明理念，传播文明行为，监督不文明行为，营造文明行为促进的氛围"⟩
theorem rule_c8cd96b0ebe2_29 (e : Evidence) :
    review check_c8cd96b0ebe2_29 e = .supports ↔ e.scope check_c8cd96b0ebe2_29.lead = .yes ∧
      e.subject check_c8cd96b0ebe2_29.lead = .yes ∧ frameMatches check_c8cd96b0ebe2_29 e = .yes ∧ e.excepted = .no ∧
      found check_c8cd96b0ebe2_29 e true = true ∧ found check_c8cd96b0ebe2_29 e false = false :=
  support_iff check_c8cd96b0ebe2_29 e
example : tests check_c8cd96b0ebe2_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《银川市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c6e37bd0d13f5
原文节选
第十条（节选）　市、县（市）区人民政府规划和建设道路、公共交通网络，应当配套建设旅游集散中心、停车场（站）、旅游交通标识标牌、旅游集散服务信息查询等交通和公共服务基础设施，开通景区之间的公共交通线路和旅游专用交通线路。
主语或事项与履行记录
-/
def check_1f28022bcdd8_10 : Rule :=
  ⟨"市、县（市）区人民政府规划和建设道路、公共交通网络，", .subject, "应当配套建设旅游集散中心、停车场（站）、旅游交通标识标牌、旅游集散服务信息查询等交通和公共服务基础设施，开通景区之间的公共交通线路和旅游专用交通线路"⟩
theorem rule_1f28022bcdd8_10 (e : Evidence) :
    review check_1f28022bcdd8_10 e = .supports ↔ e.scope check_1f28022bcdd8_10.lead = .yes ∧
      e.subject check_1f28022bcdd8_10.lead = .yes ∧ frameMatches check_1f28022bcdd8_10 e = .yes ∧ e.excepted = .no ∧
      found check_1f28022bcdd8_10 e true = true ∧ found check_1f28022bcdd8_10 e false = false :=
  support_iff check_1f28022bcdd8_10 e
example : tests check_1f28022bcdd8_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《银川市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194071e20c9373e
原文节选
第十条（节选）　自然资源和审批服务部门出具的规划设计条件审定意见书、核发的建设项目用地预审与选址意见书、建设用地规划许可证和建设工程规划许可证应当载明海绵城市建设指标和要求。
主语或事项与履行记录
-/
def check_3d73bede9706_10 : Rule :=
  ⟨"自然资源和审批服务部门出具的规划设计条件审定意见书、核发的建设项目用地预审与选址意见书、建设用地规划许可证和建设工程规划许可证", .subject, "应当载明海绵城市建设指标和要求"⟩
theorem rule_3d73bede9706_10 (e : Evidence) :
    review check_3d73bede9706_10 e = .supports ↔ e.scope check_3d73bede9706_10.lead = .yes ∧
      e.subject check_3d73bede9706_10.lead = .yes ∧ frameMatches check_3d73bede9706_10 e = .yes ∧ e.excepted = .no ∧
      found check_3d73bede9706_10 e true = true ∧ found check_3d73bede9706_10 e false = false :=
  support_iff check_3d73bede9706_10 e
example : tests check_3d73bede9706_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《银川市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5ab01e0781
原文节选
第十一条（节选）　在管道燃气已覆盖区域内的新建住宅小区、大型商业综合体和其他需要使用燃气的新建建筑，应当配套建设管道燃气设施。
主语或事项与履行记录
-/
def check_874ad26f884a_11 : Rule :=
  ⟨"在管道燃气已覆盖区域内的新建住宅小区、大型商业综合体和其他需要使用燃气的新建建筑，", .subject, "应当配套建设管道燃气设施"⟩
theorem rule_874ad26f884a_11 (e : Evidence) :
    review check_874ad26f884a_11 e = .supports ↔ e.scope check_874ad26f884a_11.lead = .yes ∧
      e.subject check_874ad26f884a_11.lead = .yes ∧ frameMatches check_874ad26f884a_11 e = .yes ∧ e.excepted = .no ∧
      found check_874ad26f884a_11 e true = true ∧ found check_874ad26f884a_11 e false = false :=
  support_iff check_874ad26f884a_11 e
example : tests check_874ad26f884a_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《银川市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5ab01e0781
原文节选
第二十三条（节选）　管道燃气的用气量，应当以法定计量检定机构检定合格的燃气计量装置的记录为准。
主语或事项与履行记录
-/
def check_874ad26f884a_23 : Rule :=
  ⟨"管道燃气的用气量，", .subject, "应当以法定计量检定机构检定合格的燃气计量装置的记录为准"⟩
theorem rule_874ad26f884a_23 (e : Evidence) :
    review check_874ad26f884a_23 e = .supports ↔ e.scope check_874ad26f884a_23.lead = .yes ∧
      e.subject check_874ad26f884a_23.lead = .yes ∧ frameMatches check_874ad26f884a_23 e = .yes ∧ e.excepted = .no ∧
      found check_874ad26f884a_23 e true = true ∧ found check_874ad26f884a_23 e false = false :=
  support_iff check_874ad26f884a_23 e
example : tests check_874ad26f884a_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《银川市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d731a668352a
原文节选
第二十四条（节选）　业主大会议事规则应当就业主大会的议事方式、表决程序、业主投票权确定办法、业主委员会的组成和委员任期等事项作出约定。
主语或事项与履行记录
-/
def check_c722dd296872_24 : Rule :=
  ⟨"业主大会议事规则", .subject, "应当就业主大会的议事方式、表决程序、业主投票权确定办法、业主委员会的组成和委员任期等事项作出约定"⟩
theorem rule_c722dd296872_24 (e : Evidence) :
    review check_c722dd296872_24 e = .supports ↔ e.scope check_c722dd296872_24.lead = .yes ∧
      e.subject check_c722dd296872_24.lead = .yes ∧ frameMatches check_c722dd296872_24 e = .yes ∧ e.excepted = .no ∧
      found check_c722dd296872_24 e true = true ∧ found check_c722dd296872_24 e false = false :=
  support_iff check_c722dd296872_24 e
example : tests check_c722dd296872_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《银川市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ec7c86028
原文节选
第十五条（节选）　行政执法主体履行职责，应当以事实为依据，以法律为准绳，做到严格、公正、廉洁、文明执法。
主语或事项与履行记录
-/
def check_2ce60144cea6_15 : Rule :=
  ⟨"行政执法主体履行职责，", .subject, "应当以事实为依据，以法律为准绳，做到严格、公正、廉洁、文明执法"⟩
theorem rule_2ce60144cea6_15 (e : Evidence) :
    review check_2ce60144cea6_15 e = .supports ↔ e.scope check_2ce60144cea6_15.lead = .yes ∧
      e.subject check_2ce60144cea6_15.lead = .yes ∧ frameMatches check_2ce60144cea6_15 e = .yes ∧ e.excepted = .no ∧
      found check_2ce60144cea6_15 e true = true ∧ found check_2ce60144cea6_15 e false = false :=
  support_iff check_2ce60144cea6_15 e
example : tests check_2ce60144cea6_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
