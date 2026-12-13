import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《内蒙古自治区人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f0fa0bc753f
原文节选
第二十三条（节选）　所提问题在本年度内能够解决的，应当明确答复代表并尽快解决；
明确要求的前件与履行记录
-/
def check_9fc243516b90_23 : Rule :=
  ⟨"所提问题在本年度内能够解决的，", .condition, "应当明确答复代表并尽快解决"⟩
theorem rule_9fc243516b90_23 (e : Evidence) :
    review check_9fc243516b90_23 e = .supports ↔ e.scope check_9fc243516b90_23.lead = .yes ∧
      e.subject check_9fc243516b90_23.lead = .yes ∧ frameMatches check_9fc243516b90_23 e = .yes ∧ e.excepted = .no ∧
      found check_9fc243516b90_23 e true = true ∧ found check_9fc243516b90_23 e false = false :=
  support_iff check_9fc243516b90_23 e
example : tests check_9fc243516b90_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《内蒙古自治区供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a18538f72f6e
原文节选
第十六条（节选）　供销合作社应当推进再生资源业务提质升级，不断完善再生资源回收利用网络，参与农业面源污染防治，拓展废旧农膜和农药包装废弃物回收处置业务。
明确要求的主语或事项与履行记录
-/
def check_a4a016223cd9_16 : Rule :=
  ⟨"供销合作社", .subject, "应当推进再生资源业务提质升级，不断完善再生资源回收利用网络，参与农业面源污染防治，拓展废旧农膜和农药包装废弃物回收处置业务"⟩
theorem rule_a4a016223cd9_16 (e : Evidence) :
    review check_a4a016223cd9_16 e = .supports ↔ e.scope check_a4a016223cd9_16.lead = .yes ∧
      e.subject check_a4a016223cd9_16.lead = .yes ∧ frameMatches check_a4a016223cd9_16 e = .yes ∧ e.excepted = .no ∧
      found check_a4a016223cd9_16 e true = true ∧ found check_a4a016223cd9_16 e false = false :=
  support_iff check_a4a016223cd9_16 e
example : tests check_a4a016223cd9_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区公共安全技术防范管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289264084903
原文节选
第十五条（节选）　从事技防系统的设计、施工、监理和维修的单位应当具备法律、法规规定的条件，并向自治区公安机关备案。
明确要求的主语或事项与履行记录
-/
def check_6747831494dc_15 : Rule :=
  ⟨"从事技防系统的设计、施工、监理和维修的单位", .subject, "应当具备法律、法规规定的条件，并向自治区公安机关备案"⟩
theorem rule_6747831494dc_15 (e : Evidence) :
    review check_6747831494dc_15 e = .supports ↔ e.scope check_6747831494dc_15.lead = .yes ∧
      e.subject check_6747831494dc_15.lead = .yes ∧ frameMatches check_6747831494dc_15 e = .yes ∧ e.excepted = .no ∧
      found check_6747831494dc_15 e true = true ∧ found check_6747831494dc_15 e false = false :=
  support_iff check_6747831494dc_15 e
example : tests check_6747831494dc_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534c10c8c7f99
原文节选
第十五条（节选）　携带犬只出户的，应当按照规定佩戴犬牌并采取系犬绳等措施，防止犬只伤人、疫病传播。
明确要求的前件与履行记录
-/
def check_5ece0de69ede_15 : Rule :=
  ⟨"携带犬只出户的，", .condition, "应当按照规定佩戴犬牌并采取系犬绳等措施，防止犬只伤人、疫病传播"⟩
theorem rule_5ece0de69ede_15 (e : Evidence) :
    review check_5ece0de69ede_15 e = .supports ↔ e.scope check_5ece0de69ede_15.lead = .yes ∧
      e.subject check_5ece0de69ede_15.lead = .yes ∧ frameMatches check_5ece0de69ede_15 e = .yes ∧ e.excepted = .no ∧
      found check_5ece0de69ede_15 e true = true ∧ found check_5ece0de69ede_15 e false = false :=
  support_iff check_5ece0de69ede_15 e
example : tests check_5ece0de69ede_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《内蒙古自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019544cc789d02cf
原文节选
第三十一条（节选）　用于证明人的身份或者身份关系的鉴定，从人体提取生物检材的工作应当由办案机关或者司法鉴定机构完成，并保证生物检材与被取样人的一致性。
明确要求的主语或事项与履行记录
-/
def check_0db48b5bed72_31 : Rule :=
  ⟨"用于证明人的身份或者身份关系的鉴定，从人体提取生物检材的工作", .subject, "应当由办案机关或者司法鉴定机构完成，并保证生物检材与被取样人的一致性"⟩
theorem rule_0db48b5bed72_31 (e : Evidence) :
    review check_0db48b5bed72_31 e = .supports ↔ e.scope check_0db48b5bed72_31.lead = .yes ∧
      e.subject check_0db48b5bed72_31.lead = .yes ∧ frameMatches check_0db48b5bed72_31 e = .yes ∧ e.excepted = .no ∧
      found check_0db48b5bed72_31 e true = true ∧ found check_0db48b5bed72_31 e false = false :=
  support_iff check_0db48b5bed72_31 e
example : tests check_0db48b5bed72_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018541f6ac170ee1
原文节选
第十九条（节选）　生产经营单位新建、改建、扩建工程项目（以下统称建设项目）的安全设施投资应当纳入建设项目概算。
明确要求的主语或事项与履行记录
-/
def check_fafc701849f9_19 : Rule :=
  ⟨"生产经营单位新建、改建、扩建工程项目（以下统称建设项目）的安全设施投资", .subject, "应当纳入建设项目概算"⟩
theorem rule_fafc701849f9_19 (e : Evidence) :
    review check_fafc701849f9_19 e = .supports ↔ e.scope check_fafc701849f9_19.lead = .yes ∧
      e.subject check_fafc701849f9_19.lead = .yes ∧ frameMatches check_fafc701849f9_19 e = .yes ∧ e.excepted = .no ∧
      found check_fafc701849f9_19 e true = true ∧ found check_fafc701849f9_19 e false = false :=
  support_iff check_fafc701849f9_19 e
example : tests check_fafc701849f9_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed558eed7561e
原文节选
第十三条（节选）　大中型客运机动车驾驶室两侧应当喷涂经营单位名称、核定的载客人数、监督电话等，并按照规定配备消防器材。
明确要求的主语或事项与履行记录
-/
def check_01492ff1935c_13 : Rule :=
  ⟨"大中型客运机动车驾驶室两侧", .subject, "应当喷涂经营单位名称、核定的载客人数、监督电话等，并按照规定配备消防器材"⟩
theorem rule_01492ff1935c_13 (e : Evidence) :
    review check_01492ff1935c_13 e = .supports ↔ e.scope check_01492ff1935c_13.lead = .yes ∧
      e.subject check_01492ff1935c_13.lead = .yes ∧ frameMatches check_01492ff1935c_13 e = .yes ∧ e.excepted = .no ∧
      found check_01492ff1935c_13 e true = true ∧ found check_01492ff1935c_13 e false = false :=
  support_iff check_01492ff1935c_13 e
example : tests check_01492ff1935c_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区建设国家向北开放重要桥头堡促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fce984a92860
原文节选
第七十三条（节选）　旗县级以上人民政府及农牧、应急管理、林业和草原等部门应当同相关国家协作开展跨境森林和草原火灾、动植物疫病防控，提高突发环境事件联合应急处置能力。
明确要求的主语或事项与履行记录
-/
def check_2f8fc2b24433_73 : Rule :=
  ⟨"旗县级以上人民政府及农牧、应急管理、林业和草原等部门", .subject, "应当同相关国家协作开展跨境森林和草原火灾、动植物疫病防控，提高突发环境事件联合应急处置能力"⟩
theorem rule_2f8fc2b24433_73 (e : Evidence) :
    review check_2f8fc2b24433_73 e = .supports ↔ e.scope check_2f8fc2b24433_73.lead = .yes ∧
      e.subject check_2f8fc2b24433_73.lead = .yes ∧ frameMatches check_2f8fc2b24433_73 e = .yes ∧ e.excepted = .no ∧
      found check_2f8fc2b24433_73 e true = true ∧ found check_2f8fc2b24433_73 e false = false :=
  support_iff check_2f8fc2b24433_73 e
example : tests check_2f8fc2b24433_73 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区建设我国北方重要生态安全屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc68a706269a
原文节选
第三十条（节选）　旗县级以上人民政府农牧主管部门应当依法规范、限制使用抗生素等化学药品，采取畜禽集中养殖区域环境激素类化学品限制、替代、淘汰等措施，防止兽药、饲料添加剂中的有害成分污染农田生态环境。
明确要求的主语或事项与履行记录
-/
def check_32c322bcd58d_30 : Rule :=
  ⟨"旗县级以上人民政府农牧主管部门", .subject, "应当依法规范、限制使用抗生素等化学药品，采取畜禽集中养殖区域环境激素类化学品限制、替代、淘汰等措施，防止兽药、饲料添加剂中的有害成分污染农田生态环境"⟩
theorem rule_32c322bcd58d_30 (e : Evidence) :
    review check_32c322bcd58d_30 e = .supports ↔ e.scope check_32c322bcd58d_30.lead = .yes ∧
      e.subject check_32c322bcd58d_30.lead = .yes ∧ frameMatches check_32c322bcd58d_30 e = .yes ∧ e.excepted = .no ∧
      found check_32c322bcd58d_30 e true = true ∧ found check_32c322bcd58d_30 e false = false :=
  support_iff check_32c322bcd58d_30 e
example : tests check_32c322bcd58d_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5333936d02e5
原文节选
第二十四条（节选）　在城市建成区饲养其他动物，应当遵守相关法律法规，尊重社会公德，不妨碍他人生活。
明确要求的主语或事项与履行记录
-/
def check_65c2a0754ffb_24 : Rule :=
  ⟨"在城市建成区饲养其他动物，", .subject, "应当遵守相关法律法规，尊重社会公德，不妨碍他人生活"⟩
theorem rule_65c2a0754ffb_24 (e : Evidence) :
    review check_65c2a0754ffb_24 e = .supports ↔ e.scope check_65c2a0754ffb_24.lead = .yes ∧
      e.subject check_65c2a0754ffb_24.lead = .yes ∧ frameMatches check_65c2a0754ffb_24 e = .yes ∧ e.excepted = .no ∧
      found check_65c2a0754ffb_24 e true = true ∧ found check_65c2a0754ffb_24 e false = false :=
  support_iff check_65c2a0754ffb_24 e
example : tests check_65c2a0754ffb_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f22bd989f0eb7
原文节选
第十二条（节选）　各级气象主管机构及其所属的气象台站应当提高公众气象预报和灾害性天气警报的准确性、及时性和服务水平。
明确要求的主语或事项与履行记录
-/
def check_eb56db333575_12 : Rule :=
  ⟨"各级气象主管机构及其所属的气象台站", .subject, "应当提高公众气象预报和灾害性天气警报的准确性、及时性和服务水平"⟩
theorem rule_eb56db333575_12 (e : Evidence) :
    review check_eb56db333575_12 e = .supports ↔ e.scope check_eb56db333575_12.lead = .yes ∧
      e.subject check_eb56db333575_12.lead = .yes ∧ frameMatches check_eb56db333575_12 e = .yes ∧ e.excepted = .no ∧
      found check_eb56db333575_12 e true = true ∧ found check_eb56db333575_12 e false = false :=
  support_iff check_eb56db333575_12 e
example : tests check_eb56db333575_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b62c7c4660b65
原文节选
第四十三条（节选）　发现危害测量标志的行为和测量标志遭受损害时，应当及时向当地的苏木乡级人民政府或者旗县级人民政府测绘行政主管部门报告。
明确要求的办理场合与履行记录
-/
def check_4b2772e0d3f8_43 : Rule :=
  ⟨"发现危害测量标志的行为和测量标志遭受损害时，", .event, "应当及时向当地的苏木乡级人民政府或者旗县级人民政府测绘行政主管部门报告"⟩
theorem rule_4b2772e0d3f8_43 (e : Evidence) :
    review check_4b2772e0d3f8_43 e = .supports ↔ e.scope check_4b2772e0d3f8_43.lead = .yes ∧
      e.subject check_4b2772e0d3f8_43.lead = .yes ∧ frameMatches check_4b2772e0d3f8_43 e = .yes ∧ e.excepted = .no ∧
      found check_4b2772e0d3f8_43 e true = true ∧ found check_4b2772e0d3f8_43 e false = false :=
  support_iff check_4b2772e0d3f8_43 e
example : tests check_4b2772e0d3f8_43 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《内蒙古自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534bc611a7f79
原文节选
第二十九条（节选）　生产、储存、运输、销售、使用、销毁易燃易爆化学危险品，应当执行消防技术标准和管理规定。
明确要求的主语或事项与履行记录
-/
def check_f1006d1b24f5_29 : Rule :=
  ⟨"生产、储存、运输、销售、使用、销毁易燃易爆化学危险品，", .subject, "应当执行消防技术标准和管理规定"⟩
theorem rule_f1006d1b24f5_29 (e : Evidence) :
    review check_f1006d1b24f5_29 e = .supports ↔ e.scope check_f1006d1b24f5_29.lead = .yes ∧
      e.subject check_f1006d1b24f5_29.lead = .yes ∧ frameMatches check_f1006d1b24f5_29 e = .yes ∧ e.excepted = .no ∧
      found check_f1006d1b24f5_29 e true = true ∧ found check_f1006d1b24f5_29 e false = false :=
  support_iff check_f1006d1b24f5_29 e
example : tests check_f1006d1b24f5_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534bc611a7f79
原文节选
第三十一条（节选）　公众聚集场所和生产、储存、运输、销售易燃易爆化学危险品的单位，应当按照国家和自治区有关规定投保火灾公众责任保险。
明确要求的主语或事项与履行记录
-/
def check_f1006d1b24f5_31 : Rule :=
  ⟨"公众聚集场所和生产、储存、运输、销售易燃易爆化学危险品的单位，", .subject, "应当按照国家和自治区有关规定投保火灾公众责任保险"⟩
theorem rule_f1006d1b24f5_31 (e : Evidence) :
    review check_f1006d1b24f5_31 e = .supports ↔ e.scope check_f1006d1b24f5_31.lead = .yes ∧
      e.subject check_f1006d1b24f5_31.lead = .yes ∧ frameMatches check_f1006d1b24f5_31 e = .yes ∧ e.excepted = .no ∧
      found check_f1006d1b24f5_31 e true = true ∧ found check_f1006d1b24f5_31 e false = false :=
  support_iff check_f1006d1b24f5_31 e
example : tests check_f1006d1b24f5_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534bc611a7f79
原文节选
第四十一条（节选）　使用具有阻燃性能要求的建筑装修材料应当进行燃烧性能检验，检验结果作为消防验收、抽查依据。
明确要求的主语或事项与履行记录
-/
def check_f1006d1b24f5_41 : Rule :=
  ⟨"使用具有阻燃性能要求的建筑装修材料", .subject, "应当进行燃烧性能检验，检验结果作为消防验收、抽查依据"⟩
theorem rule_f1006d1b24f5_41 (e : Evidence) :
    review check_f1006d1b24f5_41 e = .supports ↔ e.scope check_f1006d1b24f5_41.lead = .yes ∧
      e.subject check_f1006d1b24f5_41.lead = .yes ∧ frameMatches check_f1006d1b24f5_41 e = .yes ∧ e.excepted = .no ∧
      found check_f1006d1b24f5_41 e true = true ∧ found check_f1006d1b24f5_41 e false = false :=
  support_iff check_f1006d1b24f5_41 e
example : tests check_f1006d1b24f5_41 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区煤炭管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f4b380f0c71
原文节选
第十二条（节选）　煤矿建设项目安全设施、生态环境保护设施应当与主体工程同时设计、同时施工、同时验收、同时投入使用。
明确要求的主语或事项与履行记录
-/
def check_907ec407a9dd_12 : Rule :=
  ⟨"煤矿建设项目安全设施、生态环境保护设施", .subject, "应当与主体工程同时设计、同时施工、同时验收、同时投入使用"⟩
theorem rule_907ec407a9dd_12 (e : Evidence) :
    review check_907ec407a9dd_12 e = .supports ↔ e.scope check_907ec407a9dd_12.lead = .yes ∧
      e.subject check_907ec407a9dd_12.lead = .yes ∧ frameMatches check_907ec407a9dd_12 e = .yes ∧ e.excepted = .no ∧
      found check_907ec407a9dd_12 e true = true ∧ found check_907ec407a9dd_12 e false = false :=
  support_iff check_907ec407a9dd_12 e
example : tests check_907ec407a9dd_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1997b972e33
原文节选
第二十一条（节选）　医疗卫生机构、养老服务机构、托育服务机构、学校、宾馆、住宅小区、旅游景区、交通场站、体育场馆、商场超市、粮食储备场所、食品生产经营场所、家畜家禽饲养场所、建筑工地、农（集）贸市场、废品收购站、垃圾转运站、市政管井、污水管网、河道等重点场所和设施的经营者或者管理者，应当指定人员或者委托第三方经常性开展病媒生物预防控制工作，采取病媒生物预防控制措施，使病媒生物密度控制水平符合国家标准。
明确要求的主语或事项与履行记录
-/
def check_4cac192cc90b_21 : Rule :=
  ⟨"医疗卫生机构、养老服务机构、托育服务机构、学校、宾馆、住宅小区、旅游景区、交通场站、体育场馆、商场超市、粮食储备场所、食品生产经营场所、家畜家禽饲养场所、建筑工地、农（集）贸市场、废品收购站、垃圾转运站、市政管井、污水管网、河道等重点场所和设施的经营者或者管理者，", .subject, "应当指定人员或者委托第三方经常性开展病媒生物预防控制工作，采取病媒生物预防控制措施，使病媒生物密度控制水平符合国家标准"⟩
theorem rule_4cac192cc90b_21 (e : Evidence) :
    review check_4cac192cc90b_21 e = .supports ↔ e.scope check_4cac192cc90b_21.lead = .yes ∧
      e.subject check_4cac192cc90b_21.lead = .yes ∧ frameMatches check_4cac192cc90b_21 e = .yes ∧ e.excepted = .no ∧
      found check_4cac192cc90b_21 e true = true ∧ found check_4cac192cc90b_21 e false = false :=
  support_iff check_4cac192cc90b_21 e
example : tests check_4cac192cc90b_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2297a4270d5e
原文节选
第三条（节选）　矛盾纠纷多元化解工作，应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，坚持以人民为中心的发展思想，坚持和发展新时代“枫桥经验”，坚持党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的社会治理体系，以非诉讼纠纷解决机制为先，统筹优化社会资源，加强矛盾纠纷源头预防和诉源治理，有效防范化解社会风险，提升社会治理效能。
明确要求的主语或事项与履行记录
-/
def check_e2f459ca545e_3 : Rule :=
  ⟨"矛盾纠纷多元化解工作，", .subject, "应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，坚持以人民为中心的发展思想，坚持和发展新时代“枫桥经验”，坚持党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的社会治理体系，以非诉讼纠纷解决机制为先，统筹优化社会资源，加强矛盾纠纷源头预防和诉源治理，有效防范化解社会风险，提升社会治理效能"⟩
theorem rule_e2f459ca545e_3 (e : Evidence) :
    review check_e2f459ca545e_3 e = .supports ↔ e.scope check_e2f459ca545e_3.lead = .yes ∧
      e.subject check_e2f459ca545e_3.lead = .yes ∧ frameMatches check_e2f459ca545e_3 e = .yes ∧ e.excepted = .no ∧
      found check_e2f459ca545e_3 e true = true ∧ found check_e2f459ca545e_3 e false = false :=
  support_iff check_e2f459ca545e_3 e
set_option maxRecDepth 4096 in
example : tests check_e2f459ca545e_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3f5810182d7d3752b0898
原文节选
第四十条（节选）　强制隔离戒毒场所对严重残疾或者患有疾病的戒毒人员，应当给予必要的看护和治疗；
明确要求的主语或事项与履行记录
-/
def check_ebdd3694c9a4_40 : Rule :=
  ⟨"强制隔离戒毒场所对严重残疾或者患有疾病的戒毒人员，", .subject, "应当给予必要的看护和治疗"⟩
theorem rule_ebdd3694c9a4_40 (e : Evidence) :
    review check_ebdd3694c9a4_40 e = .supports ↔ e.scope check_ebdd3694c9a4_40.lead = .yes ∧
      e.subject check_ebdd3694c9a4_40.lead = .yes ∧ frameMatches check_ebdd3694c9a4_40 e = .yes ∧ e.excepted = .no ∧
      found check_ebdd3694c9a4_40 e true = true ∧ found check_ebdd3694c9a4_40 e false = false :=
  support_iff check_ebdd3694c9a4_40 e
example : tests check_ebdd3694c9a4_40 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区筑牢祖国北疆安全稳定屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc7f7155428f
原文节选
第十四条（节选）　维护国家政治安全应当加强国家安全人民防线建设，做好国家安全风险研判、防控协同、防范化解工作，不断提升防范化解政治安全风险的能力。
明确要求的主语或事项与履行记录
-/
def check_18b607b76238_14 : Rule :=
  ⟨"维护国家政治安全", .subject, "应当加强国家安全人民防线建设，做好国家安全风险研判、防控协同、防范化解工作，不断提升防范化解政治安全风险的能力"⟩
theorem rule_18b607b76238_14 (e : Evidence) :
    review check_18b607b76238_14 e = .supports ↔ e.scope check_18b607b76238_14.lead = .yes ∧
      e.subject check_18b607b76238_14.lead = .yes ∧ frameMatches check_18b607b76238_14 e = .yes ∧ e.excepted = .no ∧
      found check_18b607b76238_14 e true = true ∧ found check_18b607b76238_14 e false = false :=
  support_iff check_18b607b76238_14 e
example : tests check_18b607b76238_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区肉业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae4362ff245c
原文节选
第二十三条（节选）　畜禽屠宰企业应当建立畜禽屠宰质量安全管理制度。
明确要求的主语或事项与履行记录
-/
def check_8c196b277867_23 : Rule :=
  ⟨"畜禽屠宰企业", .subject, "应当建立畜禽屠宰质量安全管理制度"⟩
theorem rule_8c196b277867_23 (e : Evidence) :
    review check_8c196b277867_23 e = .supports ↔ e.scope check_8c196b277867_23.lead = .yes ∧
      e.subject check_8c196b277867_23.lead = .yes ∧ frameMatches check_8c196b277867_23 e = .yes ∧ e.excepted = .no ∧
      found check_8c196b277867_23 e true = true ∧ found check_8c196b277867_23 e false = false :=
  support_iff check_8c196b277867_23 e
example : tests check_8c196b277867_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892362148d6
原文节选
第二条（节选）　在自治区行政区域内从事地震监测预报、地震灾害预防、地震应急救援、地震灾后过渡性安置和恢复重建等防震减灾活动，应当遵守本条例。
明确要求的主语或事项与履行记录
-/
def check_92768b507d8b_2 : Rule :=
  ⟨"在自治区行政区域内从事地震监测预报、地震灾害预防、地震应急救援、地震灾后过渡性安置和恢复重建等防震减灾活动，", .subject, "应当遵守本条例"⟩
theorem rule_92768b507d8b_2 (e : Evidence) :
    review check_92768b507d8b_2 e = .supports ↔ e.scope check_92768b507d8b_2.lead = .yes ∧
      e.subject check_92768b507d8b_2.lead = .yes ∧ frameMatches check_92768b507d8b_2 e = .yes ∧ e.excepted = .no ∧
      found check_92768b507d8b_2 e true = true ∧ found check_92768b507d8b_2 e false = false :=
  support_iff check_92768b507d8b_2 e
example : tests check_92768b507d8b_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
