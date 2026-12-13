import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《南宁市中小学校幼儿园用地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bc1827de82eab
原文节选
第八条（节选）　编制城市新区开发、旧区改造和居住区建设、易地扶贫搬迁规划，应当预留中小学校、幼儿园用地。
主语或事项与履行记录
-/
def check_b0480dd66ff8_8 : Rule :=
  ⟨"编制城市新区开发、旧区改造和居住区建设、易地扶贫搬迁规划，", .subject, "应当预留中小学校、幼儿园用地"⟩
theorem rule_b0480dd66ff8_8 (e : Evidence) :
    review check_b0480dd66ff8_8 e = .supports ↔ e.scope check_b0480dd66ff8_8.lead = .yes ∧
      e.subject check_b0480dd66ff8_8.lead = .yes ∧ frameMatches check_b0480dd66ff8_8 e = .yes ∧ e.excepted = .no ∧
      found check_b0480dd66ff8_8 e true = true ∧ found check_b0480dd66ff8_8 e false = false :=
  support_iff check_b0480dd66ff8_8 e
example : tests check_b0480dd66ff8_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《南宁市五象岭保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017baf022ca14fc0
原文节选
第十六条（节选）　五象岭保护范围内的旅游、休闲、环境卫生设施以及服务网点应当统一规划、合理布局、规范设置。
主语或事项与履行记录
-/
def check_ae646ead47a4_16 : Rule :=
  ⟨"五象岭保护范围内的旅游、休闲、环境卫生设施以及服务网点", .subject, "应当统一规划、合理布局、规范设置"⟩
theorem rule_ae646ead47a4_16 (e : Evidence) :
    review check_ae646ead47a4_16 e = .supports ↔ e.scope check_ae646ead47a4_16.lead = .yes ∧
      e.subject check_ae646ead47a4_16.lead = .yes ∧ frameMatches check_ae646ead47a4_16 e = .yes ∧ e.excepted = .no ∧
      found check_ae646ead47a4_16 e true = true ∧ found check_ae646ead47a4_16 e false = false :=
  support_iff check_ae646ead47a4_16 e
example : tests check_ae646ead47a4_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《南宁市五象岭保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017baf022ca14fc0
原文节选
第十八条（节选）　墓园内应当推行绿色环保生态墓葬，并与周边环境景观相协调。
主语或事项与履行记录
-/
def check_ae646ead47a4_18 : Rule :=
  ⟨"墓园内", .subject, "应当推行绿色环保生态墓葬，并与周边环境景观相协调"⟩
theorem rule_ae646ead47a4_18 (e : Evidence) :
    review check_ae646ead47a4_18 e = .supports ↔ e.scope check_ae646ead47a4_18.lead = .yes ∧
      e.subject check_ae646ead47a4_18.lead = .yes ∧ frameMatches check_ae646ead47a4_18 e = .yes ∧ e.excepted = .no ∧
      found check_ae646ead47a4_18 e true = true ∧ found check_ae646ead47a4_18 e false = false :=
  support_iff check_ae646ead47a4_18 e
example : tests check_ae646ead47a4_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《南宁市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8aaffb017a8e632c1e03f9
原文节选
第十条（节选）　编制停车场专项规划应当遵循以建筑物配建停车场为主，独立建设停车场为辅，道路停车位为补充的原则，统筹地上地下空间，综合考虑功能分区的区位特征、用地性质和公共交通发展等状况，科学测算停车需求，合理布局停车场地和设施。
主语或事项与履行记录
-/
def check_22daafd5699d_10 : Rule :=
  ⟨"编制停车场专项规划", .subject, "应当遵循以建筑物配建停车场为主，独立建设停车场为辅，道路停车位为补充的原则，统筹地上地下空间，综合考虑功能分区的区位特征、用地性质和公共交通发展等状况，科学测算停车需求，合理布局停车场地和设施"⟩
theorem rule_22daafd5699d_10 (e : Evidence) :
    review check_22daafd5699d_10 e = .supports ↔ e.scope check_22daafd5699d_10.lead = .yes ∧
      e.subject check_22daafd5699d_10.lead = .yes ∧ frameMatches check_22daafd5699d_10 e = .yes ∧ e.excepted = .no ∧
      found check_22daafd5699d_10 e true = true ∧ found check_22daafd5699d_10 e false = false :=
  support_iff check_22daafd5699d_10 e
example : tests check_22daafd5699d_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《南宁市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe9e8584135f
原文节选
第十九条（节选）　网约车车辆为个人所有的，驾驶员应当为车辆所有人。
前件与履行记录
-/
def check_402b60b11e76_19 : Rule :=
  ⟨"网约车车辆为个人所有的，驾驶员", .condition, "应当为车辆所有人"⟩
theorem rule_402b60b11e76_19 (e : Evidence) :
    review check_402b60b11e76_19 e = .supports ↔ e.scope check_402b60b11e76_19.lead = .yes ∧
      e.subject check_402b60b11e76_19.lead = .yes ∧ frameMatches check_402b60b11e76_19 e = .yes ∧ e.excepted = .no ∧
      found check_402b60b11e76_19 e true = true ∧ found check_402b60b11e76_19 e false = false :=
  support_iff check_402b60b11e76_19 e
example : tests check_402b60b11e76_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《南宁市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea683821485
原文节选
第十五条（节选）　地方性法规规范应当明确、具体，具有针对性和可执行性。
主语或事项与履行记录
-/
def check_1cf7b48db569_15 : Rule :=
  ⟨"地方性法规规范", .subject, "应当明确、具体，具有针对性和可执行性"⟩
theorem rule_1cf7b48db569_15 (e : Evidence) :
    review check_1cf7b48db569_15 e = .supports ↔ e.scope check_1cf7b48db569_15.lead = .yes ∧
      e.subject check_1cf7b48db569_15.lead = .yes ∧ frameMatches check_1cf7b48db569_15 e = .yes ∧ e.excepted = .no ∧
      found check_1cf7b48db569_15 e true = true ∧ found check_1cf7b48db569_15 e false = false :=
  support_iff check_1cf7b48db569_15 e
example : tests check_1cf7b48db569_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《南宁市城市内河湖泊保护管理规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01912ae03f537d1d
原文节选
第十条（节选）　市、城区人民政府应当依托城市内河湖泊自然形态建设沿河沿湖绿色生态廊道，结合内河湖泊各自特点和功能需要，配建旅游、休闲、健身等设施，因地制宜建设亲水生态岸线。
主语或事项与履行记录
-/
def check_fc0bdabb3c50_10 : Rule :=
  ⟨"市、城区人民政府", .subject, "应当依托城市内河湖泊自然形态建设沿河沿湖绿色生态廊道，结合内河湖泊各自特点和功能需要，配建旅游、休闲、健身等设施，因地制宜建设亲水生态岸线"⟩
theorem rule_fc0bdabb3c50_10 (e : Evidence) :
    review check_fc0bdabb3c50_10 e = .supports ↔ e.scope check_fc0bdabb3c50_10.lead = .yes ∧
      e.subject check_fc0bdabb3c50_10.lead = .yes ∧ frameMatches check_fc0bdabb3c50_10 e = .yes ∧ e.excepted = .no ∧
      found check_fc0bdabb3c50_10 e true = true ∧ found check_fc0bdabb3c50_10 e false = false :=
  support_iff check_fc0bdabb3c50_10 e
example : tests check_fc0bdabb3c50_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《南宁市大王滩国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172cc53962f0c01
原文节选
第十六条（节选）　在湿地公园内设置户外广告，应当经市相对集中行政审批部门或者城区户外广告设置行政主管部门批准。
主语或事项与履行记录
-/
def check_73f5c7c48a90_16 : Rule :=
  ⟨"在湿地公园内设置户外广告，", .subject, "应当经市相对集中行政审批部门或者城区户外广告设置行政主管部门批准"⟩
theorem rule_73f5c7c48a90_16 (e : Evidence) :
    review check_73f5c7c48a90_16 e = .supports ↔ e.scope check_73f5c7c48a90_16.lead = .yes ∧
      e.subject check_73f5c7c48a90_16.lead = .yes ∧ frameMatches check_73f5c7c48a90_16 e = .yes ∧ e.excepted = .no ∧
      found check_73f5c7c48a90_16 e true = true ∧ found check_73f5c7c48a90_16 e false = false :=
  support_iff check_73f5c7c48a90_16 e
example : tests check_73f5c7c48a90_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《南宁市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b07ebfb7c675b
原文节选
第六条（节选）　市、县（市、区）志愿服务工作机构应当在学雷锋志愿服务月、国际志愿者日等时间节点，集中开展志愿服务文化宣传、志愿者交流、活动推广和成果展示等主题活动。
主语或事项与履行记录
-/
def check_7f8e15064049_6 : Rule :=
  ⟨"市、县（市、区）志愿服务工作机构", .subject, "应当在学雷锋志愿服务月、国际志愿者日等时间节点，集中开展志愿服务文化宣传、志愿者交流、活动推广和成果展示等主题活动"⟩
theorem rule_7f8e15064049_6 (e : Evidence) :
    review check_7f8e15064049_6 e = .supports ↔ e.scope check_7f8e15064049_6.lead = .yes ∧
      e.subject check_7f8e15064049_6.lead = .yes ∧ frameMatches check_7f8e15064049_6 e = .yes ∧ e.excepted = .no ∧
      found check_7f8e15064049_6 e true = true ∧ found check_7f8e15064049_6 e false = false :=
  support_iff check_7f8e15064049_6 e
example : tests check_7f8e15064049_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《南宁市昆仑关保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017baef2ca353c9b
原文节选
第十七条（节选）　昆仑关内的生产、生活污水应当经过处理，达标排放。
主语或事项与履行记录
-/
def check_7ffb79c0b015_17 : Rule :=
  ⟨"昆仑关内的生产、生活污水", .subject, "应当经过处理，达标排放"⟩
theorem rule_7ffb79c0b015_17 (e : Evidence) :
    review check_7ffb79c0b015_17 e = .supports ↔ e.scope check_7ffb79c0b015_17.lead = .yes ∧
      e.subject check_7ffb79c0b015_17.lead = .yes ∧ frameMatches check_7ffb79c0b015_17 e = .yes ∧ e.excepted = .no ∧
      found check_7ffb79c0b015_17 e true = true ∧ found check_7ffb79c0b015_17 e false = false :=
  support_iff check_7ffb79c0b015_17 e
example : tests check_7ffb79c0b015_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《南宁市水土保持若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817a8aaffb017a8e5c5ee4039a
原文节选
第五条（节选）　城市水土流失治理应当以生态环境治理为主，采用植树种草、固坡护岸、雨水蓄渗、雨水利用等治理措施，恢复和提高水土保持功能。
主语或事项与履行记录
-/
def check_760497c8118b_5 : Rule :=
  ⟨"城市水土流失治理", .subject, "应当以生态环境治理为主，采用植树种草、固坡护岸、雨水蓄渗、雨水利用等治理措施，恢复和提高水土保持功能"⟩
theorem rule_760497c8118b_5 (e : Evidence) :
    review check_760497c8118b_5 e = .supports ↔ e.scope check_760497c8118b_5.lead = .yes ∧
      e.subject check_760497c8118b_5.lead = .yes ∧ frameMatches check_760497c8118b_5 e = .yes ∧ e.excepted = .no ∧
      found check_760497c8118b_5 e true = true ∧ found check_760497c8118b_5 e false = false :=
  support_iff check_760497c8118b_5 e
example : tests check_760497c8118b_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《南宁市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018b07dd185c1697
原文节选
第十八条（节选）　公民是自己健康的第一责任人，应当树立和践行对自己健康负责的健康管理理念，加强健康自我管理，主动学习健康知识和技能，提高健康素养，养成健康饮食习惯，推行分餐，使用公勺公筷。
主语或事项与履行记录
-/
def check_5c3f6b84805c_18 : Rule :=
  ⟨"公民是自己健康的第一责任人，", .subject, "应当树立和践行对自己健康负责的健康管理理念，加强健康自我管理，主动学习健康知识和技能，提高健康素养，养成健康饮食习惯，推行分餐，使用公勺公筷"⟩
theorem rule_5c3f6b84805c_18 (e : Evidence) :
    review check_5c3f6b84805c_18 e = .supports ↔ e.scope check_5c3f6b84805c_18.lead = .yes ∧
      e.subject check_5c3f6b84805c_18.lead = .yes ∧ frameMatches check_5c3f6b84805c_18 e = .yes ∧ e.excepted = .no ∧
      found check_5c3f6b84805c_18 e true = true ∧ found check_5c3f6b84805c_18 e false = false :=
  support_iff check_5c3f6b84805c_18 e
example : tests check_5c3f6b84805c_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《南宁市特种行业治安管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929e1248c54ae6
原文节选
第十二条（节选）　公章应当交由取得特种行业许可的公章刻制业经营者刻制。
主语或事项与履行记录
-/
def check_18dd069506f0_12 : Rule :=
  ⟨"公章", .subject, "应当交由取得特种行业许可的公章刻制业经营者刻制"⟩
theorem rule_18dd069506f0_12 (e : Evidence) :
    review check_18dd069506f0_12 e = .supports ↔ e.scope check_18dd069506f0_12.lead = .yes ∧
      e.subject check_18dd069506f0_12.lead = .yes ∧ frameMatches check_18dd069506f0_12 e = .yes ∧ e.excepted = .no ∧
      found check_18dd069506f0_12 e true = true ∧ found check_18dd069506f0_12 e false = false :=
  support_iff check_18dd069506f0_12 e
example : tests check_18dd069506f0_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《南宁市邕江滨水区域条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e08f792396fd1
原文节选
第十三条（节选）　邕江滨水区域内应当结合功能分区、沿江景观特色、社会公众活动特点等，合理规划、布局安全美观、智慧节能、层次丰富、与所在区域整体光环境相协调的景观照明设施。
主语或事项与履行记录
-/
def check_720546f42490_13 : Rule :=
  ⟨"邕江滨水区域内", .subject, "应当结合功能分区、沿江景观特色、社会公众活动特点等，合理规划、布局安全美观、智慧节能、层次丰富、与所在区域整体光环境相协调的景观照明设施"⟩
theorem rule_720546f42490_13 (e : Evidence) :
    review check_720546f42490_13 e = .supports ↔ e.scope check_720546f42490_13.lead = .yes ∧
      e.subject check_720546f42490_13.lead = .yes ∧ frameMatches check_720546f42490_13 e = .yes ∧ e.excepted = .no ∧
      found check_720546f42490_13 e true = true ∧ found check_720546f42490_13 e false = false :=
  support_iff check_720546f42490_13 e
example : tests check_720546f42490_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《南宁市邕江滨水区域条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e08f792396fd1
原文节选
第十六条（节选）　邕江滨水区域公共空间内应当结合周边环境特点和社会公众亲水近水的活动需求，按照规划建设符合安全要求、美观实用的亲水平台、水上栈桥、观景走廊等亲水设施。
主语或事项与履行记录
-/
def check_720546f42490_16 : Rule :=
  ⟨"邕江滨水区域公共空间内", .subject, "应当结合周边环境特点和社会公众亲水近水的活动需求，按照规划建设符合安全要求、美观实用的亲水平台、水上栈桥、观景走廊等亲水设施"⟩
theorem rule_720546f42490_16 (e : Evidence) :
    review check_720546f42490_16 e = .supports ↔ e.scope check_720546f42490_16.lead = .yes ∧
      e.subject check_720546f42490_16.lead = .yes ∧ frameMatches check_720546f42490_16 e = .yes ∧ e.excepted = .no ∧
      found check_720546f42490_16 e true = true ∧ found check_720546f42490_16 e false = false :=
  support_iff check_720546f42490_16 e
example : tests check_720546f42490_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
