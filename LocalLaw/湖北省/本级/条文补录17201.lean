import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《中国（湖北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528515564f2a
原文节选
第三十七条（节选）　自贸试验区应当加强金融监管协作，配合金融监管部门完善金融风险监测和评估机制，以大数据监管为依托建立与金融业务发展相适应的风险防范机制。
明确要求的主语或事项与履行记录
-/
def check_42a3bf1a96dd_37 : Rule :=
  ⟨"自贸试验区", .subject, "应当加强金融监管协作，配合金融监管部门完善金融风险监测和评估机制，以大数据监管为依托建立与金融业务发展相适应的风险防范机制"⟩
theorem rule_42a3bf1a96dd_37 (e : Evidence) :
    review check_42a3bf1a96dd_37 e = .supports ↔ e.scope check_42a3bf1a96dd_37.lead = .yes ∧
      e.subject check_42a3bf1a96dd_37.lead = .yes ∧ frameMatches check_42a3bf1a96dd_37 e = .yes ∧ e.excepted = .no ∧
      found check_42a3bf1a96dd_37 e true = true ∧ found check_42a3bf1a96dd_37 e false = false :=
  support_iff check_42a3bf1a96dd_37 e
example : tests check_42a3bf1a96dd_37 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖北省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a01816128d4630387
原文节选
第三十六条（节选）　县级以上人民政府有关部门应当促进中医药科技成果的转化和推广，支持与中医药相关的科技企业孵化器建设，保护中医药科研成果、独特诊疗技术和工艺等知识产权。
明确要求的主语或事项与履行记录
-/
def check_b4d0975baf0a_36 : Rule :=
  ⟨"县级以上人民政府有关部门", .subject, "应当促进中医药科技成果的转化和推广，支持与中医药相关的科技企业孵化器建设，保护中医药科研成果、独特诊疗技术和工艺等知识产权"⟩
theorem rule_b4d0975baf0a_36 (e : Evidence) :
    review check_b4d0975baf0a_36 e = .supports ↔ e.scope check_b4d0975baf0a_36.lead = .yes ∧
      e.subject check_b4d0975baf0a_36.lead = .yes ∧ frameMatches check_b4d0975baf0a_36 e = .yes ∧ e.excepted = .no ∧
      found check_b4d0975baf0a_36 e true = true ∧ found check_b4d0975baf0a_36 e false = false :=
  support_iff check_b4d0975baf0a_36 e
example : tests check_b4d0975baf0a_36 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖北省信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86cda3b30bb7
原文节选
第十九条（节选）　设计、制造电子信息产品，应当按照相关行业标准采用资源利用率高、易回收处理、有利于环境保护的材料、技术和工艺，严格控制和限制电子信息产品中含有毒、有害物质或者元素的使用。
明确要求的主语或事项与履行记录
-/
def check_fc111b2819ed_19 : Rule :=
  ⟨"设计、制造电子信息产品，", .subject, "应当按照相关行业标准采用资源利用率高、易回收处理、有利于环境保护的材料、技术和工艺，严格控制和限制电子信息产品中含有毒、有害物质或者元素的使用"⟩
theorem rule_fc111b2819ed_19 (e : Evidence) :
    review check_fc111b2819ed_19 e = .supports ↔ e.scope check_fc111b2819ed_19.lead = .yes ∧
      e.subject check_fc111b2819ed_19.lead = .yes ∧ frameMatches check_fc111b2819ed_19 e = .yes ∧ e.excepted = .no ∧
      found check_fc111b2819ed_19 e true = true ∧ found check_fc111b2819ed_19 e false = false :=
  support_iff check_fc111b2819ed_19 e
example : tests check_fc111b2819ed_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖北省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cba12317ed1
原文节选
第二十七条（节选）　公共图书馆应当建立健全应急处置机制，制定应急预案，配置应急物资，加强应急演练，提高应对自然灾害、事故灾难、公共卫生事件、社会安全事件等应急管理能力。
明确要求的主语或事项与履行记录
-/
def check_50741d75a530_27 : Rule :=
  ⟨"公共图书馆", .subject, "应当建立健全应急处置机制，制定应急预案，配置应急物资，加强应急演练，提高应对自然灾害、事故灾难、公共卫生事件、社会安全事件等应急管理能力"⟩
theorem rule_50741d75a530_27 (e : Evidence) :
    review check_50741d75a530_27 e = .supports ↔ e.scope check_50741d75a530_27.lead = .yes ∧
      e.subject check_50741d75a530_27.lead = .yes ∧ frameMatches check_50741d75a530_27 e = .yes ∧ e.excepted = .no ∧
      found check_50741d75a530_27 e true = true ∧ found check_50741d75a530_27 e false = false :=
  support_iff check_50741d75a530_27 e
example : tests check_50741d75a530_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖北省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d4a0737df8
原文节选
第十五条（节选）　向农业生产区域排放废气、粉尘或者其他含有有毒有害物质的气体，超过国家和地方规定的排放标准的，应当按照国家有关规定限期治理。
明确要求的前件与履行记录
-/
def check_aefc36a52986_15 : Rule :=
  ⟨"向农业生产区域排放废气、粉尘或者其他含有有毒有害物质的气体，超过国家和地方规定的排放标准的，", .condition, "应当按照国家有关规定限期治理"⟩
theorem rule_aefc36a52986_15 (e : Evidence) :
    review check_aefc36a52986_15 e = .supports ↔ e.scope check_aefc36a52986_15.lead = .yes ∧
      e.subject check_aefc36a52986_15.lead = .yes ∧ frameMatches check_aefc36a52986_15 e = .yes ∧ e.excepted = .no ∧
      found check_aefc36a52986_15 e true = true ∧ found check_aefc36a52986_15 e false = false :=
  support_iff check_aefc36a52986_15 e
example : tests check_aefc36a52986_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《湖北省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961498dbbc543d
原文节选
第二十七条（节选）　农业、林业技术推广机构应当通过技术推广、试验示范、培训指导、咨询服务等形式，面向农产品生产经营者普及应用与农产品质量安全和优质农产品生产有关的农业技术。
明确要求的主语或事项与履行记录
-/
def check_c543ab12af9d_27 : Rule :=
  ⟨"农业、林业技术推广机构", .subject, "应当通过技术推广、试验示范、培训指导、咨询服务等形式，面向农产品生产经营者普及应用与农产品质量安全和优质农产品生产有关的农业技术"⟩
theorem rule_c543ab12af9d_27 (e : Evidence) :
    review check_c543ab12af9d_27 e = .supports ↔ e.scope check_c543ab12af9d_27.lead = .yes ∧
      e.subject check_c543ab12af9d_27.lead = .yes ∧ frameMatches check_c543ab12af9d_27 e = .yes ∧ e.excepted = .no ∧
      found check_c543ab12af9d_27 e true = true ∧ found check_c543ab12af9d_27 e false = false :=
  support_iff check_c543ab12af9d_27 e
example : tests check_c543ab12af9d_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖北省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b95c1857bfd
原文节选
第十三条（节选）　如果代理人选不是副职领导人员，应当先决定任命其为副职领导人员，再决定其代理正职。
明确要求的主语或事项与履行记录
-/
def check_6d0701d9bc1f_13 : Rule :=
  ⟨"如果代理人选不是副职领导人员，", .subject, "应当先决定任命其为副职领导人员，再决定其代理正职"⟩
theorem rule_6d0701d9bc1f_13 (e : Evidence) :
    review check_6d0701d9bc1f_13 e = .supports ↔ e.scope check_6d0701d9bc1f_13.lead = .yes ∧
      e.subject check_6d0701d9bc1f_13.lead = .yes ∧ frameMatches check_6d0701d9bc1f_13 e = .yes ∧ e.excepted = .no ∧
      found check_6d0701d9bc1f_13 e true = true ∧ found check_6d0701d9bc1f_13 e false = false :=
  support_iff check_6d0701d9bc1f_13 e
example : tests check_6d0701d9bc1f_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖北省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b95c1857bfd
原文节选
第二十二条（节选）　如果代理人选不是副院长，应当先决定任命其为副院长，再决定其为代理院长。
明确要求的主语或事项与履行记录
-/
def check_6d0701d9bc1f_22 : Rule :=
  ⟨"如果代理人选不是副院长，", .subject, "应当先决定任命其为副院长，再决定其为代理院长"⟩
theorem rule_6d0701d9bc1f_22 (e : Evidence) :
    review check_6d0701d9bc1f_22 e = .supports ↔ e.scope check_6d0701d9bc1f_22.lead = .yes ∧
      e.subject check_6d0701d9bc1f_22.lead = .yes ∧ frameMatches check_6d0701d9bc1f_22 e = .yes ∧ e.excepted = .no ∧
      found check_6d0701d9bc1f_22 e true = true ∧ found check_6d0701d9bc1f_22 e false = false :=
  support_iff check_6d0701d9bc1f_22 e
example : tests check_6d0701d9bc1f_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb295a9350cc4
原文节选
第二十八条（节选）　从事加油、洗染和车船修理、保养、清洗以及化学品贮存经营等活动的单位和个人，应当采取措施防止油品、溶剂等化学品挥发、遗撒、泄漏污染土壤环境。
明确要求的主语或事项与履行记录
-/
def check_b306c911ce54_28 : Rule :=
  ⟨"从事加油、洗染和车船修理、保养、清洗以及化学品贮存经营等活动的单位和个人，", .subject, "应当采取措施防止油品、溶剂等化学品挥发、遗撒、泄漏污染土壤环境"⟩
theorem rule_b306c911ce54_28 (e : Evidence) :
    review check_b306c911ce54_28 e = .supports ↔ e.scope check_b306c911ce54_28.lead = .yes ∧
      e.subject check_b306c911ce54_28.lead = .yes ∧ frameMatches check_b306c911ce54_28 e = .yes ∧ e.excepted = .no ∧
      found check_b306c911ce54_28 e true = true ∧ found check_b306c911ce54_28 e false = false :=
  support_iff check_b306c911ce54_28 e
example : tests check_b306c911ce54_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖北省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f2c6b77283d
原文节选
第十三条（节选）　归侨、侨眷投资开发荒山、荒地、滩涂或者从事农、林、牧、副、渔业生产，各级人民政府应当给予支持，其依法取得的土地使用权及其他合法权益受法律保护。
明确要求的主语或事项与履行记录
-/
def check_51376753f2ce_13 : Rule :=
  ⟨"归侨、侨眷投资开发荒山、荒地、滩涂或者从事农、林、牧、副、渔业生产，各级人民政府", .subject, "应当给予支持，其依法取得的土地使用权及其他合法权益受法律保护"⟩
theorem rule_51376753f2ce_13 (e : Evidence) :
    review check_51376753f2ce_13 e = .supports ↔ e.scope check_51376753f2ce_13.lead = .yes ∧
      e.subject check_51376753f2ce_13.lead = .yes ∧ frameMatches check_51376753f2ce_13 e = .yes ∧ e.excepted = .no ∧
      found check_51376753f2ce_13 e true = true ∧ found check_51376753f2ce_13 e false = false :=
  support_iff check_51376753f2ce_13 e
example : tests check_51376753f2ce_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖北省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185528c1c0d643f
原文节选
第十条（节选）　各级气象主管机构及其所属的气象台站，应当推广先进的气象科学技术，提高公众气象预报和灾害性天气警报的准确率；
明确要求的主语或事项与履行记录
-/
def check_cb57d4479c58_10 : Rule :=
  ⟨"各级气象主管机构及其所属的气象台站，", .subject, "应当推广先进的气象科学技术，提高公众气象预报和灾害性天气警报的准确率"⟩
theorem rule_cb57d4479c58_10 (e : Evidence) :
    review check_cb57d4479c58_10 e = .supports ↔ e.scope check_cb57d4479c58_10.lead = .yes ∧
      e.subject check_cb57d4479c58_10.lead = .yes ∧ frameMatches check_cb57d4479c58_10 e = .yes ∧ e.excepted = .no ∧
      found check_cb57d4479c58_10 e true = true ∧ found check_cb57d4479c58_10 e false = false :=
  support_iff check_cb57d4479c58_10 e
example : tests check_cb57d4479c58_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖北省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528a3aeb4f72
原文节选
第二十三条（节选）　乡镇人民政府、街道办事处的气象灾害防御协理人员，社区、村（居）民委员会的气象灾害防御信息人员和学校、医院、体育场（馆）、机场、高速公路、车站等公共场所的管理单位确定的气象灾害防御联络人员，收到气象主管机构所属气象台（站）提供的灾害性天气警报、预警信号后，应当及时向受影响的公众传播。
明确要求的办理场合与履行记录
-/
def check_8d472559ef07_23 : Rule :=
  ⟨"乡镇人民政府、街道办事处的气象灾害防御协理人员，社区、村（居）民委员会的气象灾害防御信息人员和学校、医院、体育场（馆）、机场、高速公路、车站等公共场所的管理单位确定的气象灾害防御联络人员，收到气象主管机构所属气象台（站）提供的灾害性天气警报、预警信号后，", .event, "应当及时向受影响的公众传播"⟩
theorem rule_8d472559ef07_23 (e : Evidence) :
    review check_8d472559ef07_23 e = .supports ↔ e.scope check_8d472559ef07_23.lead = .yes ∧
      e.subject check_8d472559ef07_23.lead = .yes ∧ frameMatches check_8d472559ef07_23 e = .yes ∧ e.excepted = .no ∧
      found check_8d472559ef07_23 e true = true ∧ found check_8d472559ef07_23 e false = false :=
  support_iff check_8d472559ef07_23 e
example : tests check_8d472559ef07_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《湖北省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86e7e6eb0d98
原文节选
第三十六条（节选）　公众聚集场所的经营者和生产、储存、运输、销售易燃易爆危险品的企业应当健全火灾风险防范机制，保证履行消防安全职责，保障公众安全，投保火灾公众责任保险。
明确要求的主语或事项与履行记录
-/
def check_0292a1a33743_36 : Rule :=
  ⟨"公众聚集场所的经营者和生产、储存、运输、销售易燃易爆危险品的企业", .subject, "应当健全火灾风险防范机制，保证履行消防安全职责，保障公众安全，投保火灾公众责任保险"⟩
theorem rule_0292a1a33743_36 (e : Evidence) :
    review check_0292a1a33743_36 e = .supports ↔ e.scope check_0292a1a33743_36.lead = .yes ∧
      e.subject check_0292a1a33743_36.lead = .yes ∧ frameMatches check_0292a1a33743_36 e = .yes ∧ e.excepted = .no ∧
      found check_0292a1a33743_36 e true = true ∧ found check_0292a1a33743_36 e false = false :=
  support_iff check_0292a1a33743_36 e
example : tests check_0292a1a33743_36 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖北省畜牧条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cfba074587
原文节选
第十二条（节选）　销售种畜禽和商品代仔畜、雏禽，因质量问题给畜禽养殖者造成损失的，应当依法赔偿损失。
明确要求的前件与履行记录
-/
def check_84aaa05e14de_12 : Rule :=
  ⟨"销售种畜禽和商品代仔畜、雏禽，因质量问题给畜禽养殖者造成损失的，", .condition, "应当依法赔偿损失"⟩
theorem rule_84aaa05e14de_12 (e : Evidence) :
    review check_84aaa05e14de_12 e = .supports ↔ e.scope check_84aaa05e14de_12.lead = .yes ∧
      e.subject check_84aaa05e14de_12.lead = .yes ∧ frameMatches check_84aaa05e14de_12 e = .yes ∧ e.excepted = .no ∧
      found check_84aaa05e14de_12 e true = true ∧ found check_84aaa05e14de_12 e false = false :=
  support_iff check_84aaa05e14de_12 e
example : tests check_84aaa05e14de_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《湖北省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811869951fe
原文节选
第三十二条（节选）　地震灾害紧急救援队伍应当配备相应的装备和器材，开展培训和演练，提高救援能力。
明确要求的主语或事项与履行记录
-/
def check_2a344d7569b3_32 : Rule :=
  ⟨"地震灾害紧急救援队伍", .subject, "应当配备相应的装备和器材，开展培训和演练，提高救援能力"⟩
theorem rule_2a344d7569b3_32 (e : Evidence) :
    review check_2a344d7569b3_32 e = .supports ↔ e.scope check_2a344d7569b3_32.lead = .yes ∧
      e.subject check_2a344d7569b3_32.lead = .yes ∧ frameMatches check_2a344d7569b3_32 e = .yes ∧ e.excepted = .no ∧
      found check_2a344d7569b3_32 e true = true ∧ found check_2a344d7569b3_32 e false = false :=
  support_iff check_2a344d7569b3_32 e
example : tests check_2a344d7569b3_32 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖北省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811869951fe
原文节选
第三十七条（节选）　地震灾害发生后，省人民政府应当及时组织对地震灾害损失进行调查评估，为地震应急救援、灾后过渡性安置和恢复重建提供依据。
明确要求的办理场合与履行记录
-/
def check_2a344d7569b3_37 : Rule :=
  ⟨"地震灾害发生后，省人民政府", .event, "应当及时组织对地震灾害损失进行调查评估，为地震应急救援、灾后过渡性安置和恢复重建提供依据"⟩
theorem rule_2a344d7569b3_37 (e : Evidence) :
    review check_2a344d7569b3_37 e = .supports ↔ e.scope check_2a344d7569b3_37.lead = .yes ∧
      e.subject check_2a344d7569b3_37.lead = .yes ∧ frameMatches check_2a344d7569b3_37 e = .yes ∧ e.excepted = .no ∧
      found check_2a344d7569b3_37 e true = true ∧ found check_2a344d7569b3_37 e false = false :=
  support_iff check_2a344d7569b3_37 e
example : tests check_2a344d7569b3_37 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

end LocalLaw.Supplement
