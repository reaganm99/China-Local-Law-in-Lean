import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《吉林省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282968796c3f
原文节选
第四条（节选）　中小企业应当依法经营，遵守国家劳动用工、安全生产、职业卫生、社会保障、资源环境、质量标准、知识产权、财政税收等方面的法律、法规,恪守严格自律、诚信经营原则，规范企业管理，履行社会义务，不得损害劳动者合法权益和社会公共利益。
先义务后禁止分句核对
-/
def check_29f2b5dcb97a_4 : Rule :=
  ⟨⟨"中小企业", .must, "依法经营，遵守国家劳动用工、安全生产、职业卫生、社会保障、资源环境、质量标准、知识产权、财政税收等方面的法律、法规,恪守严格自律、诚信经营原则，规范企业管理，履行社会义务"⟩, ⟨"中小企业", .mustNot, "损害劳动者合法权益和社会公共利益"⟩⟩
theorem rule_29f2b5dcb97a_4 (e : Evidence) :
    review check_29f2b5dcb97a_4 e = (.satisfied, .satisfied) ↔
      (e.applies true check_29f2b5dcb97a_4.first = .yes ∧ e.happened true check_29f2b5dcb97a_4.first = desired .must) ∧
      (e.applies false check_29f2b5dcb97a_4.second = .yes ∧ e.happened false check_29f2b5dcb97a_4.second = desired .mustNot) :=
  both_iff check_29f2b5dcb97a_4 e
example : tests check_29f2b5dcb97a_4 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《吉林省公路水运工程质量和安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186018f7abe3eaa
原文节选
第三十条（节选）　施工单位应当依法取得相应等级的资质证书和安全生产许可证，并在其资质等级许可范围内承揽公路水运工程，不得转包或者违法分包。
先义务后禁止分句核对
-/
def check_67bb7440d11e_30 : Rule :=
  ⟨⟨"施工单位", .must, "依法取得相应等级的资质证书和安全生产许可证，并在其资质等级许可范围内承揽公路水运工程"⟩, ⟨"施工单位", .mustNot, "转包或者违法分包"⟩⟩
theorem rule_67bb7440d11e_30 (e : Evidence) :
    review check_67bb7440d11e_30 e = (.satisfied, .satisfied) ↔
      (e.applies true check_67bb7440d11e_30.first = .yes ∧ e.happened true check_67bb7440d11e_30.first = desired .must) ∧
      (e.applies false check_67bb7440d11e_30.second = .yes ∧ e.happened false check_67bb7440d11e_30.second = desired .mustNot) :=
  both_iff check_67bb7440d11e_30 e
example : tests check_67bb7440d11e_30 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《吉林省哲学社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5f26ff2c4f26
原文节选
第二十条（节选）　广场、公园、机场、车站、商场、景区等公共场所经营管理单位应当利用宣传栏、信息橱窗、电子显示屏等设施，开展哲学社会科学普及活动。有关单位应当对公共场所经营管理单位开展哲学社会科学普及活动给予必要的支持。
两项义务分句核对
-/
def check_1496b6826732_20 : Rule :=
  ⟨⟨"广场、公园、机场、车站、商场、景区等公共场所经营管理单位", .must, "利用宣传栏、信息橱窗、电子显示屏等设施，开展哲学社会科学普及活动"⟩, ⟨"有关单位", .must, "对公共场所经营管理单位开展哲学社会科学普及活动给予必要的支持"⟩⟩
theorem rule_1496b6826732_20 (e : Evidence) :
    review check_1496b6826732_20 e = (.satisfied, .satisfied) ↔
      (e.applies true check_1496b6826732_20.first = .yes ∧ e.happened true check_1496b6826732_20.first = desired .must) ∧
      (e.applies false check_1496b6826732_20.second = .yes ∧ e.happened false check_1496b6826732_20.second = desired .must) :=
  both_iff check_1496b6826732_20 e
example : tests check_1496b6826732_20 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《吉林省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7229cb7023c
原文节选
第十九条（节选）　地方金融组织应当建立健全保障金融消费者信息安全制度，遵循合法、正当、必要原则，按照法律法规和国家规定以及合同约定收集、使用信息，妥善保存经营过程中获取的信息，不得泄露、出售或者非法向他人提供信息。
先义务后禁止分句核对
-/
def check_3654ed5b08b4_19 : Rule :=
  ⟨⟨"地方金融组织", .must, "建立健全保障金融消费者信息安全制度，遵循合法、正当、必要原则，按照法律法规和国家规定以及合同约定收集、使用信息，妥善保存经营过程中获取的信息"⟩, ⟨"地方金融组织", .mustNot, "泄露、出售或者非法向他人提供信息"⟩⟩
theorem rule_3654ed5b08b4_19 (e : Evidence) :
    review check_3654ed5b08b4_19 e = (.satisfied, .satisfied) ↔
      (e.applies true check_3654ed5b08b4_19.first = .yes ∧ e.happened true check_3654ed5b08b4_19.first = desired .must) ∧
      (e.applies false check_3654ed5b08b4_19.second = .yes ∧ e.happened false check_3654ed5b08b4_19.second = desired .mustNot) :=
  both_iff check_3654ed5b08b4_19 e
example : tests check_3654ed5b08b4_19 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《吉林省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de480e01bf5
原文节选
第二十六条（节选）　互联网租赁自行车、电动车运营企业应当履行企业主体责任，遵守市（州）、县（市）人民政府及有关部门公布的允许投放范围、数量和相关管理要求，规范承租人停放车辆，对车辆进行跟踪管理和日常养护，保持车辆有序停放，及时回收故障、破损、废弃车辆。公民应当文明使用互联网租赁自行车、电动车，使用后有序停放。
两项义务分句核对
-/
def check_fc175734a1ee_26 : Rule :=
  ⟨⟨"互联网租赁自行车、电动车运营企业", .must, "履行企业主体责任，遵守市（州）、县（市）人民政府及有关部门公布的允许投放范围、数量和相关管理要求，规范承租人停放车辆，对车辆进行跟踪管理和日常养护，保持车辆有序停放，及时回收故障、破损、废弃车辆"⟩, ⟨"公民", .must, "文明使用互联网租赁自行车、电动车，使用后有序停放"⟩⟩
theorem rule_fc175734a1ee_26 (e : Evidence) :
    review check_fc175734a1ee_26 e = (.satisfied, .satisfied) ↔
      (e.applies true check_fc175734a1ee_26.first = .yes ∧ e.happened true check_fc175734a1ee_26.first = desired .must) ∧
      (e.applies false check_fc175734a1ee_26.second = .yes ∧ e.happened false check_fc175734a1ee_26.second = desired .must) :=
  both_iff check_fc175734a1ee_26 e
example : tests check_fc175734a1ee_26 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《吉林省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d33ebd1274
原文节选
第三十条（节选）　本级人民政府应当在决议规定的期限内，向常务委员会书面报告执行决议的情况。人民政府应当在每年年底以前，向本级人民代表大会常务委员会报告上年度本级预算执行和其他财政收支审计有关问题整改情况的报告。
两项义务分句核对
-/
def check_8c311be551e7_30 : Rule :=
  ⟨⟨"本级人民政府", .must, "在决议规定的期限内，向常务委员会书面报告执行决议的情况"⟩, ⟨"人民政府", .must, "在每年年底以前，向本级人民代表大会常务委员会报告上年度本级预算执行和其他财政收支审计有关问题整改情况的报告"⟩⟩
theorem rule_8c311be551e7_30 (e : Evidence) :
    review check_8c311be551e7_30 e = (.satisfied, .satisfied) ↔
      (e.applies true check_8c311be551e7_30.first = .yes ∧ e.happened true check_8c311be551e7_30.first = desired .must) ∧
      (e.applies false check_8c311be551e7_30.second = .yes ∧ e.happened false check_8c311be551e7_30.second = desired .must) :=
  both_iff check_8c311be551e7_30 e
example : tests check_8c311be551e7_30 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《吉林省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666823e2d77bf
原文节选
第二十二条（节选）　设区的市、县、乡级人民政府应当结合当地实际采取措施，对流动未成年人、留守未成年人和困境未成年人的家庭提供生活帮扶、创业就业支持等关爱服务，为其父母或者其他监护人实施家庭教育创造条件，并指导居民委员会、村民委员会支持儿童督导员、儿童主任开展家庭监护监督和评估工作。教育部门、妇女联合会及其他有关部门和单位应当采取有针对性的措施，为流动未成年人、留守未成年人和困境未成年人提供生活照料、学业辅导、关爱陪伴、困难帮扶等服务，并为其父母或者其他监护人实施家庭教育提供指导服务。
两项义务分句核对
-/
def check_2c2c9f7ed72f_22 : Rule :=
  ⟨⟨"设区的市、县、乡级人民政府", .must, "结合当地实际采取措施，对流动未成年人、留守未成年人和困境未成年人的家庭提供生活帮扶、创业就业支持等关爱服务，为其父母或者其他监护人实施家庭教育创造条件，并指导居民委员会、村民委员会支持儿童督导员、儿童主任开展家庭监护监督和评估工作"⟩, ⟨"教育部门、妇女联合会及其他有关部门和单位", .must, "采取有针对性的措施，为流动未成年人、留守未成年人和困境未成年人提供生活照料、学业辅导、关爱陪伴、困难帮扶等服务，并为其父母或者其他监护人实施家庭教育提供指导服务"⟩⟩
theorem rule_2c2c9f7ed72f_22 (e : Evidence) :
    review check_2c2c9f7ed72f_22 e = (.satisfied, .satisfied) ↔
      (e.applies true check_2c2c9f7ed72f_22.first = .yes ∧ e.happened true check_2c2c9f7ed72f_22.first = desired .must) ∧
      (e.applies false check_2c2c9f7ed72f_22.second = .yes ∧ e.happened false check_2c2c9f7ed72f_22.second = desired .must) :=
  both_iff check_2c2c9f7ed72f_22 e
example : tests check_2c2c9f7ed72f_22 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《吉林省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0136bf4e47fb3
原文节选
第十一条（节选）　省人民政府林业草原、自然资源主管部门应当会同有关部门，根据国家确定的湿地面积总量管控目标，结合本省湿地资源状况和自然变化情况确定市（州）湿地面积总量管控目标，报省人民政府批准。市（州）人民政府应当确定县级湿地面积总量管控目标。
两项义务分句核对
-/
def check_09d8848d4898_11 : Rule :=
  ⟨⟨"省人民政府林业草原、自然资源主管部门", .must, "会同有关部门，根据国家确定的湿地面积总量管控目标，结合本省湿地资源状况和自然变化情况确定市（州）湿地面积总量管控目标，报省人民政府批准"⟩, ⟨"市（州）人民政府", .must, "确定县级湿地面积总量管控目标"⟩⟩
theorem rule_09d8848d4898_11 (e : Evidence) :
    review check_09d8848d4898_11 e = (.satisfied, .satisfied) ↔
      (e.applies true check_09d8848d4898_11.first = .yes ∧ e.happened true check_09d8848d4898_11.first = desired .must) ∧
      (e.applies false check_09d8848d4898_11.second = .yes ∧ e.happened false check_09d8848d4898_11.second = desired .must) :=
  both_iff check_09d8848d4898_11 e
example : tests check_09d8848d4898_11 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《吉林省粮食流通条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191741e5ff6769f
原文节选
第二十二条（节选）　承储政府粮食储备的企业或者其他组织应当保证政府粮食储备账实相符、账账相符，实行专仓储存、专人保管、专账记载，不得虚报、瞒报政府粮食储备数量、质量、品种。
先义务后禁止分句核对
-/
def check_48e77c1b2f4f_22 : Rule :=
  ⟨⟨"承储政府粮食储备的企业或者其他组织", .must, "保证政府粮食储备账实相符、账账相符，实行专仓储存、专人保管、专账记载"⟩, ⟨"承储政府粮食储备的企业或者其他组织", .mustNot, "虚报、瞒报政府粮食储备数量、质量、品种"⟩⟩
theorem rule_48e77c1b2f4f_22 (e : Evidence) :
    review check_48e77c1b2f4f_22 e = (.satisfied, .satisfied) ↔
      (e.applies true check_48e77c1b2f4f_22.first = .yes ∧ e.happened true check_48e77c1b2f4f_22.first = desired .must) ∧
      (e.applies false check_48e77c1b2f4f_22.second = .yes ∧ e.happened false check_48e77c1b2f4f_22.second = desired .mustNot) :=
  both_iff check_48e77c1b2f4f_22 e
example : tests check_48e77c1b2f4f_22 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《吉林省统计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166beb46d9d09a0
原文节选
第二十九条（节选）　乡镇人民政府、街道办事处应当设置统计工作岗位，配备专职或者兼职统计人员；村民委员会和社区居民委员会应当指定专人，依法协助乡镇人民政府、街道办事处开展统计调查工作。
两项义务分句核对
-/
def check_b0296096f321_29 : Rule :=
  ⟨⟨"乡镇人民政府、街道办事处", .must, "设置统计工作岗位，配备专职或者兼职统计人员"⟩, ⟨"村民委员会和社区居民委员会", .must, "指定专人，依法协助乡镇人民政府、街道办事处开展统计调查工作"⟩⟩
theorem rule_b0296096f321_29 (e : Evidence) :
    review check_b0296096f321_29 e = (.satisfied, .satisfied) ↔
      (e.applies true check_b0296096f321_29.first = .yes ∧ e.happened true check_b0296096f321_29.first = desired .must) ∧
      (e.applies false check_b0296096f321_29.second = .yes ∧ e.happened false check_b0296096f321_29.second = desired .must) :=
  both_iff check_b0296096f321_29 e
example : tests check_b0296096f321_29 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《吉林省罚没和扣押财物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ed6e21e8
原文节选
第十四条（节选）　执法机关和财政公物仓管理单位应当对扣押物品妥善保管，定期检查清点，防止丢失和损坏，不得截留、挪用、借用、调换、私分或者变相私分。
先义务后禁止分句核对
-/
def check_f01f6b2c7517_14 : Rule :=
  ⟨⟨"执法机关和财政公物仓管理单位", .must, "对扣押物品妥善保管，定期检查清点，防止丢失和损坏"⟩, ⟨"执法机关和财政公物仓管理单位", .mustNot, "截留、挪用、借用、调换、私分或者变相私分"⟩⟩
theorem rule_f01f6b2c7517_14 (e : Evidence) :
    review check_f01f6b2c7517_14 e = (.satisfied, .satisfied) ↔
      (e.applies true check_f01f6b2c7517_14.first = .yes ∧ e.happened true check_f01f6b2c7517_14.first = desired .must) ∧
      (e.applies false check_f01f6b2c7517_14.second = .yes ∧ e.happened false check_f01f6b2c7517_14.second = desired .mustNot) :=
  both_iff check_f01f6b2c7517_14 e
example : tests check_f01f6b2c7517_14 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《吉林省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c60c5ee990344
原文节选
第二十四条（节选）　公共场所经营者应当在重点公共场所内放置艾滋病防治宣传材料、安全套或者设置安全套发售设施，配合有关部门做好防治艾滋病宣传教育。各级卫生监督机构应当对公共场所经营者在公共场所内放置艾滋病防治宣传材料、安全套或者设置安全套发售设施情况进行监督。
两项义务分句核对
-/
def check_5bf8b144e547_24 : Rule :=
  ⟨⟨"公共场所经营者", .must, "在重点公共场所内放置艾滋病防治宣传材料、安全套或者设置安全套发售设施，配合有关部门做好防治艾滋病宣传教育"⟩, ⟨"各级卫生监督机构", .must, "对公共场所经营者在公共场所内放置艾滋病防治宣传材料、安全套或者设置安全套发售设施情况进行监督"⟩⟩
theorem rule_5bf8b144e547_24 (e : Evidence) :
    review check_5bf8b144e547_24 e = (.satisfied, .satisfied) ↔
      (e.applies true check_5bf8b144e547_24.first = .yes ∧ e.happened true check_5bf8b144e547_24.first = desired .must) ∧
      (e.applies false check_5bf8b144e547_24.second = .yes ∧ e.happened false check_5bf8b144e547_24.second = desired .must) :=
  both_iff check_5bf8b144e547_24 e
example : tests check_5bf8b144e547_24 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《吉林省财会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175a85bbf4ead
原文节选
第九条（节选）　注册会计师协会、资产评估协会、注册税务师协会、代理记账协会等行业协会应当发挥督促引导作用，依照法律、法规和章程加强行业诚信建设，健全行业诚信档案，建立投诉举报处理机制，运用综合评价、行业诚信管理、任职资格检查、执业质量检查等方式开展自律监督。行业协会应当对中介机构及其从业人员违反执业准则、规则、规范和职业道德守则的行为，采取警示提醒、约谈等自律监管措施或者给予行业惩戒。
两项义务分句核对
-/
def check_1dc403572e10_9 : Rule :=
  ⟨⟨"注册会计师协会、资产评估协会、注册税务师协会、代理记账协会等行业协会", .must, "发挥督促引导作用，依照法律、法规和章程加强行业诚信建设，健全行业诚信档案，建立投诉举报处理机制，运用综合评价、行业诚信管理、任职资格检查、执业质量检查等方式开展自律监督"⟩, ⟨"行业协会", .must, "对中介机构及其从业人员违反执业准则、规则、规范和职业道德守则的行为，采取警示提醒、约谈等自律监管措施或者给予行业惩戒"⟩⟩
theorem rule_1dc403572e10_9 (e : Evidence) :
    review check_1dc403572e10_9 e = (.satisfied, .satisfied) ↔
      (e.applies true check_1dc403572e10_9.first = .yes ∧ e.happened true check_1dc403572e10_9.first = desired .must) ∧
      (e.applies false check_1dc403572e10_9.second = .yes ∧ e.happened false check_1dc403572e10_9.second = desired .must) :=
  both_iff check_1dc403572e10_9 e
example : tests check_1dc403572e10_9 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《吉林省辽河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4697326c8a
原文节选
第五条（节选）　企业事业单位和其他生产经营者应当防止、减少流域水环境污染和生态破坏，对所造成的损害依法承担责任。公民应当增强流域水环境保护意识，自觉履行保护义务，防止、减少流域水环境污染和生态破坏。
两项义务分句核对
-/
def check_219ff7648ca9_5 : Rule :=
  ⟨⟨"企业事业单位和其他生产经营者", .must, "防止、减少流域水环境污染和生态破坏，对所造成的损害依法承担责任"⟩, ⟨"公民", .must, "增强流域水环境保护意识，自觉履行保护义务，防止、减少流域水环境污染和生态破坏"⟩⟩
theorem rule_219ff7648ca9_5 (e : Evidence) :
    review check_219ff7648ca9_5 e = (.satisfied, .satisfied) ↔
      (e.applies true check_219ff7648ca9_5.first = .yes ∧ e.happened true check_219ff7648ca9_5.first = desired .must) ∧
      (e.applies false check_219ff7648ca9_5.second = .yes ∧ e.happened false check_219ff7648ca9_5.second = desired .must) :=
  both_iff check_219ff7648ca9_5 e
example : tests check_219ff7648ca9_5 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《吉林省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de33b3e1bd1
原文节选
第七条（节选）　道路运输经营者以及道路运输相关业务经营者应当依法经营，诚实守信，公平竞争，不得垄断经营和不正当竞争。
先义务后禁止分句核对
-/
def check_116a26f32e0c_7 : Rule :=
  ⟨⟨"道路运输经营者以及道路运输相关业务经营者", .must, "依法经营，诚实守信，公平竞争"⟩, ⟨"道路运输经营者以及道路运输相关业务经营者", .mustNot, "垄断经营和不正当竞争"⟩⟩
theorem rule_116a26f32e0c_7 (e : Evidence) :
    review check_116a26f32e0c_7 e = (.satisfied, .satisfied) ↔
      (e.applies true check_116a26f32e0c_7.first = .yes ∧ e.happened true check_116a26f32e0c_7.first = desired .must) ∧
      (e.applies false check_116a26f32e0c_7.second = .yes ∧ e.happened false check_116a26f32e0c_7.second = desired .mustNot) :=
  both_iff check_116a26f32e0c_7 e
example : tests check_116a26f32e0c_7 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
