import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第七条（节选）　不动产登记应当依当事人的申请进行，
首项明确行为的履行义务
-/
def check_4b6702646b86_7 : Rule :=
  ⟨"本条适用范围与共同条件", "不动产登记", "", "依当事人的申请进行", .duty⟩
theorem rule_4b6702646b86_7 (e : Evidence) :
    review check_4b6702646b86_7 e = outcome check_4b6702646b86_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b6702646b86_7.context = .yes ∧ e.party check_4b6702646b86_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b6702646b86_7.action = .yes ∧ qualification check_4b6702646b86_7 e = .yes :=
  review_iff check_4b6702646b86_7 e
example : tests check_4b6702646b86_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第四十八条（节选）　宅基地或者房屋实际面积超过规定面积标准或者批准面积，符合宅基地使用权申请条件以及当地人民政府规定的分户条件的，可以申请分户登记或者按共用宗地登记，
首项明确行为的选择办理
-/
def check_4b6702646b86_48 : Rule :=
  ⟨"宅基地或者房屋实际面积超过规定面积标准或者批准面积，符合宅基地使用权申请条件以及当地人民政府规定的分户条件的，", "本分句依上下文确定的适用主体", "", "申请分户登记或者按共用宗地登记", .choice⟩
theorem rule_4b6702646b86_48 (e : Evidence) :
    review check_4b6702646b86_48 e = outcome check_4b6702646b86_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b6702646b86_48.context = .yes ∧ e.party check_4b6702646b86_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b6702646b86_48.action = .yes ∧ qualification check_4b6702646b86_48 e = .yes :=
  review_iff check_4b6702646b86_48 e
example : tests check_4b6702646b86_48 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江苏省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b201749a06ea2403e4
原文节选
第十五条（节选）　社区卫生服务中心、乡镇卫生院应当配备中医药专业技术人员，
首项明确行为的履行义务
-/
def check_ce5961234a58_15 : Rule :=
  ⟨"社区卫生服务中心、乡镇卫生院", "本分句依上下文确定的适用主体", "", "配备中医药专业技术人员", .duty⟩
theorem rule_ce5961234a58_15 (e : Evidence) :
    review check_ce5961234a58_15 e = outcome check_ce5961234a58_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce5961234a58_15.context = .yes ∧ e.party check_ce5961234a58_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce5961234a58_15.action = .yes ∧ qualification check_ce5961234a58_15 e = .yes :=
  review_iff check_ce5961234a58_15 e
example : tests check_ce5961234a58_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7c829d4888
原文节选
第十四条（节选）　学校应当加强对学生伤害事故的防范，
首项明确行为的履行义务
-/
def check_14effadbe613_14 : Rule :=
  ⟨"本条适用范围与共同条件", "学校", "", "加强对学生伤害事故的防范", .duty⟩
theorem rule_14effadbe613_14 (e : Evidence) :
    review check_14effadbe613_14 e = outcome check_14effadbe613_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_14effadbe613_14.context = .yes ∧ e.party check_14effadbe613_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_14effadbe613_14.action = .yes ∧ qualification check_14effadbe613_14 e = .yes :=
  review_iff check_14effadbe613_14 e
example : tests check_14effadbe613_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省信访条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76003ac82279
原文节选
第四十三条（节选）　收到复查或者复核请求的行政机关，发现信访人提出的事项已经或者依法应当通过诉讼、仲裁、行政复议等法定途径处理，
首项明确行为的履行义务
-/
def check_b6b5b679d27a_43 : Rule :=
  ⟨"收到复查或者复核请求的行政机关，发现信访人提出的事项已经或者依法", "本分句依上下文确定的适用主体", "", "通过诉讼、仲裁、行政复议等法定途径处理", .duty⟩
theorem rule_b6b5b679d27a_43 (e : Evidence) :
    review check_b6b5b679d27a_43 e = outcome check_b6b5b679d27a_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_b6b5b679d27a_43.context = .yes ∧ e.party check_b6b5b679d27a_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b6b5b679d27a_43.action = .yes ∧ qualification check_b6b5b679d27a_43 e = .yes :=
  review_iff check_b6b5b679d27a_43 e
example : tests check_b6b5b679d27a_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省公共交通治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efb597245684e
原文节选
第三十条（节选）　编制公共交通规划，应当综合考虑乘客流量、无障碍使用需求、治安状况、地理环境等因素，
首项明确行为的履行义务
-/
def check_fc8eb89f6135_30 : Rule :=
  ⟨"编制公共交通规划，", "本分句依上下文确定的适用主体", "", "综合考虑乘客流量、无障碍使用需求、治安状况、地理环境等因素", .duty⟩
theorem rule_fc8eb89f6135_30 (e : Evidence) :
    review check_fc8eb89f6135_30 e = outcome check_fc8eb89f6135_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc8eb89f6135_30.context = .yes ∧ e.party check_fc8eb89f6135_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc8eb89f6135_30.action = .yes ∧ qualification check_fc8eb89f6135_30 e = .yes :=
  review_iff check_fc8eb89f6135_30 e
example : tests check_fc8eb89f6135_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省内河水域船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb997a41604
原文节选
第十八条（节选）　从事危险货物装卸作业的港口、码头、装卸站，应当符合国家有关防污染规范要求，
首项明确行为的履行义务
-/
def check_7881c7da7e2e_18 : Rule :=
  ⟨"从事危险货物装卸作业的港口、码头、装卸站，", "本分句依上下文确定的适用主体", "", "符合国家有关防污染规范要求", .duty⟩
theorem rule_7881c7da7e2e_18 (e : Evidence) :
    review check_7881c7da7e2e_18 e = outcome check_7881c7da7e2e_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_7881c7da7e2e_18.context = .yes ∧ e.party check_7881c7da7e2e_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7881c7da7e2e_18.action = .yes ∧ qualification check_7881c7da7e2e_18 e = .yes :=
  review_iff check_7881c7da7e2e_18 e
example : tests check_7881c7da7e2e_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97ced31e29c5
原文节选
第五十条（节选）　县级以上地方人民政府应当建立健全农产品质量安全检测体系，
首项明确行为的履行义务
-/
def check_712c51b3bf79_50 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上地方人民政府", "", "建立健全农产品质量安全检测体系", .duty⟩
theorem rule_712c51b3bf79_50 (e : Evidence) :
    review check_712c51b3bf79_50 e = outcome check_712c51b3bf79_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_712c51b3bf79_50.context = .yes ∧ e.party check_712c51b3bf79_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_712c51b3bf79_50.action = .yes ∧ qualification check_712c51b3bf79_50 e = .yes :=
  review_iff check_712c51b3bf79_50 e
example : tests check_712c51b3bf79_50 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省制定和批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e
原文节选
第六十条（节选）　设区的市人民代表大会及其常务委员会制定的地方性法规，一般应当在拟提请审议通过的两个月前将法规草案以及有关资料送省人民代表大会常务委员会，
首项明确行为的履行义务
-/
def check_b6c8d2f959a6_60 : Rule :=
  ⟨"设区的市人民代表大会及其常务委员会制定的地方性法规，一般", "本分句依上下文确定的适用主体", "", "在拟提请审议通过的两个月前将法规草案以及有关资料送省人民代表大会常务委员会", .duty⟩
theorem rule_b6c8d2f959a6_60 (e : Evidence) :
    review check_b6c8d2f959a6_60 e = outcome check_b6c8d2f959a6_60.mode true ↔ e.sameEvent = true ∧
    e.applies check_b6c8d2f959a6_60.context = .yes ∧ e.party check_b6c8d2f959a6_60.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b6c8d2f959a6_60.action = .yes ∧ qualification check_b6c8d2f959a6_60 e = .yes :=
  review_iff check_b6c8d2f959a6_60 e
example : tests check_b6c8d2f959a6_60 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e76b192696
原文节选
第七条（节选）　县级以上地方人民政府应当支持司法鉴定行业发展，
首项明确行为的履行义务
-/
def check_8fa0cd95c18d_7 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上地方人民政府", "", "支持司法鉴定行业发展", .duty⟩
theorem rule_8fa0cd95c18d_7 (e : Evidence) :
    review check_8fa0cd95c18d_7 e = outcome check_8fa0cd95c18d_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_8fa0cd95c18d_7.context = .yes ∧ e.party check_8fa0cd95c18d_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8fa0cd95c18d_7.action = .yes ∧ qualification check_8fa0cd95c18d_7 e = .yes :=
  review_iff check_8fa0cd95c18d_7 e
example : tests check_8fa0cd95c18d_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194168c3da86639
原文节选
第二十九条（节选）　对规范性文件进行审查，发现可能存在不符合宪法规定、宪法原则或者宪法精神情形的，应当逐级向省人民代表大会常务委员会报告，
首项明确行为的履行义务
-/
def check_9e5d8d8cfb92_29 : Rule :=
  ⟨"对规范性文件进行审查，发现可能存在不符合宪法规定、宪法原则或者宪法精神情形的，", "本分句依上下文确定的适用主体", "逐级", "向省人民代表大会常务委员会报告", .duty⟩
theorem rule_9e5d8d8cfb92_29 (e : Evidence) :
    review check_9e5d8d8cfb92_29 e = outcome check_9e5d8d8cfb92_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_9e5d8d8cfb92_29.context = .yes ∧ e.party check_9e5d8d8cfb92_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9e5d8d8cfb92_29.action = .yes ∧ qualification check_9e5d8d8cfb92_29 e = .yes :=
  review_iff check_9e5d8d8cfb92_29 e
example : tests check_9e5d8d8cfb92_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《江苏省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f713ffd02b6
原文节选
第七十二条（节选）　自然资源等主管部门应当对土地出让等合同履行情况进行监督检查，
首项明确行为的履行义务
-/
def check_9ab3ca9b6267_72 : Rule :=
  ⟨"本条适用范围与共同条件", "自然资源等主管部门", "", "对土地出让等合同履行情况进行监督检查", .duty⟩
theorem rule_9ab3ca9b6267_72 (e : Evidence) :
    review check_9ab3ca9b6267_72 e = outcome check_9ab3ca9b6267_72.mode true ↔ e.sameEvent = true ∧
    e.applies check_9ab3ca9b6267_72.context = .yes ∧ e.party check_9ab3ca9b6267_72.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9ab3ca9b6267_72.action = .yes ∧ qualification check_9ab3ca9b6267_72 e = .yes :=
  review_iff check_9ab3ca9b6267_72 e
example : tests check_9ab3ca9b6267_72 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省城乡供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb8c5393907
原文节选
第二十九条（节选）　建设工程施工影响供水设施的，建设单位应当与供水设施产权人或者管理者商定供水设施保护措施或者迁移、重置方案，
首项明确行为的履行义务
-/
def check_447d787a3cf1_29 : Rule :=
  ⟨"建设工程施工影响供水设施的", "建设单位", "", "与供水设施产权人或者管理者商定供水设施保护措施或者迁移、重置方案", .duty⟩
theorem rule_447d787a3cf1_29 (e : Evidence) :
    review check_447d787a3cf1_29 e = outcome check_447d787a3cf1_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_447d787a3cf1_29.context = .yes ∧ e.party check_447d787a3cf1_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_447d787a3cf1_29.action = .yes ∧ qualification check_447d787a3cf1_29 e = .yes :=
  review_iff check_447d787a3cf1_29 e
example : tests check_447d787a3cf1_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba6f154f668d
原文节选
第五十三条（节选）　任何单位或者个人都有权对城乡规划的制定和实施提出意见和建议，
首项明确行为的行使权利
-/
def check_29cc7912d1b1_53 : Rule :=
  ⟨"任何单位或者个人都", "本分句依上下文确定的适用主体", "", "对城乡规划的制定和实施提出意见和建议", .right⟩
theorem rule_29cc7912d1b1_53 (e : Evidence) :
    review check_29cc7912d1b1_53 e = outcome check_29cc7912d1b1_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_29cc7912d1b1_53.context = .yes ∧ e.party check_29cc7912d1b1_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_29cc7912d1b1_53.action = .yes ∧ qualification check_29cc7912d1b1_53 e = .yes :=
  review_iff check_29cc7912d1b1_53 e
example : tests check_29cc7912d1b1_53 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《江苏省基层卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018928ed0c49496a
原文节选
第十六条（节选）　基层医疗卫生机构及其从业人员应当按照基本公共卫生服务规范和要求提供服务，
首项明确行为的履行义务
-/
def check_cbe0ac9e59a3_16 : Rule :=
  ⟨"本条适用范围与共同条件", "基层医疗卫生机构及其从业人员", "", "按照基本公共卫生服务规范和要求提供服务", .duty⟩
theorem rule_cbe0ac9e59a3_16 (e : Evidence) :
    review check_cbe0ac9e59a3_16 e = outcome check_cbe0ac9e59a3_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_cbe0ac9e59a3_16.context = .yes ∧ e.party check_cbe0ac9e59a3_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cbe0ac9e59a3_16.action = .yes ∧ qualification check_cbe0ac9e59a3_16 e = .yes :=
  review_iff check_cbe0ac9e59a3_16 e
example : tests check_cbe0ac9e59a3_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省太湖水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb03cd3b4dae
原文节选
第三十二条（节选）　水污染事故发生后，县级以上地方人民政府应当启动并组织实施相应的水污染事故应急预案，
首项明确行为的履行义务
-/
def check_f5c26ac4078e_32 : Rule :=
  ⟨"水污染事故发生后", "县级以上地方人民政府", "", "启动并组织实施相应的水污染事故应急预案", .duty⟩
theorem rule_f5c26ac4078e_32 (e : Evidence) :
    review check_f5c26ac4078e_32 e = outcome check_f5c26ac4078e_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_f5c26ac4078e_32.context = .yes ∧ e.party check_f5c26ac4078e_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f5c26ac4078e_32.action = .yes ∧ qualification check_f5c26ac4078e_32 e = .yes :=
  review_iff check_f5c26ac4078e_32 e
example : tests check_f5c26ac4078e_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df32362d40a9
原文节选
第十二条（节选）　申报、举荐见义勇为人员应当自行为发生之日起两年内提出，
首项明确行为的履行义务
-/
def check_2e4bcff4c1f2_12 : Rule :=
  ⟨"本条适用范围与共同条件", "申报、举荐见义勇为人员", "自行", "为发生之日起两年内提出", .duty⟩
theorem rule_2e4bcff4c1f2_12 (e : Evidence) :
    review check_2e4bcff4c1f2_12 e = outcome check_2e4bcff4c1f2_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_2e4bcff4c1f2_12.context = .yes ∧ e.party check_2e4bcff4c1f2_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2e4bcff4c1f2_12.action = .yes ∧ qualification check_2e4bcff4c1f2_12 e = .yes :=
  review_iff check_2e4bcff4c1f2_12 e
example : tests check_2e4bcff4c1f2_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《江苏省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb03311b48a8
原文节选
第五十条（节选）　开发区、工业园区、港区、风景区等应当推进区域内公共基础设施、上下游产业链、产业集群、物流输送、应急救援等一体化管理，
首项明确行为的履行义务
-/
def check_003a0d56f5bc_50 : Rule :=
  ⟨"开发区、工业园区、港区、风景区等", "本分句依上下文确定的适用主体", "", "推进区域内公共基础设施、上下游产业链、产业集群、物流输送、应急救援等一体化管理", .duty⟩
theorem rule_003a0d56f5bc_50 (e : Evidence) :
    review check_003a0d56f5bc_50 e = outcome check_003a0d56f5bc_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_003a0d56f5bc_50.context = .yes ∧ e.party check_003a0d56f5bc_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_003a0d56f5bc_50.action = .yes ∧ qualification check_003a0d56f5bc_50 e = .yes :=
  review_iff check_003a0d56f5bc_50 e
example : tests check_003a0d56f5bc_50 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705b2e196f6796
原文节选
第十五条（节选）　宗教院校可以根据省宗教团体安排，
首项明确行为的选择办理
-/
def check_35d9f85b351c_15 : Rule :=
  ⟨"宗教院校", "本分句依上下文确定的适用主体", "", "根据省宗教团体安排", .choice⟩
theorem rule_35d9f85b351c_15 (e : Evidence) :
    review check_35d9f85b351c_15 e = outcome check_35d9f85b351c_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_35d9f85b351c_15.context = .yes ∧ e.party check_35d9f85b351c_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_35d9f85b351c_15.action = .yes ∧ qualification check_35d9f85b351c_15 e = .yes :=
  review_iff check_35d9f85b351c_15 e
example : tests check_35d9f85b351c_15 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江苏省实施《中华人民共和国传染病防治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612835fe0475e3
原文节选
第二条（节选）　地方各级人民政府应当实行预防为主的方针，
首项明确行为的履行义务
-/
def check_2393661c19f3_2 : Rule :=
  ⟨"本条适用范围与共同条件", "地方各级人民政府", "", "实行预防为主的方针", .duty⟩
theorem rule_2393661c19f3_2 (e : Evidence) :
    review check_2393661c19f3_2 e = outcome check_2393661c19f3_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_2393661c19f3_2.context = .yes ∧ e.party check_2393661c19f3_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2393661c19f3_2.action = .yes ∧ qualification check_2393661c19f3_2 e = .yes :=
  review_iff check_2393661c19f3_2 e
example : tests check_2393661c19f3_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c5aad95e059e
原文节选
第十四条（节选）　开发区应当发挥规划、环境影响评价在优化空间开发布局、推进区域环境质量改善、推动产业升级转型中的作用，
首项明确行为的履行义务
-/
def check_4b9c0512a750_14 : Rule :=
  ⟨"开发区", "本分句依上下文确定的适用主体", "", "发挥规划、环境影响评价在优化空间开发布局、推进区域环境质量改善、推动产业升级转型中的作用", .duty⟩
theorem rule_4b9c0512a750_14 (e : Evidence) :
    review check_4b9c0512a750_14 e = outcome check_4b9c0512a750_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b9c0512a750_14.context = .yes ∧ e.party check_4b9c0512a750_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b9c0512a750_14.action = .yes ∧ qualification check_4b9c0512a750_14 e = .yes :=
  review_iff check_4b9c0512a750_14 e
example : tests check_4b9c0512a750_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c23eb232052
原文节选
第八十二条（节选）　县级以上地方人民政府以及有关部门应当创新监管理念和方式，
首项明确行为的履行义务
-/
def check_fbaa91550a49_82 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上地方人民政府以及有关部门", "", "创新监管理念和方式", .duty⟩
theorem rule_fbaa91550a49_82 (e : Evidence) :
    review check_fbaa91550a49_82 e = outcome check_fbaa91550a49_82.mode true ↔ e.sameEvent = true ∧
    e.applies check_fbaa91550a49_82.context = .yes ∧ e.party check_fbaa91550a49_82.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fbaa91550a49_82.action = .yes ∧ qualification check_fbaa91550a49_82 e = .yes :=
  review_iff check_fbaa91550a49_82 e
example : tests check_fbaa91550a49_82 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69c04076a
原文节选
第四十六条（节选）　未成年人遭受父母或者其他监护人歧视、虐待、伤害、遗弃的，可以向国家机关、未成年人保护机构、共产主义青年团、妇女联合会、学校、居民委员会、村民委员会等请求保护或者救助，
首项明确行为的选择办理
-/
def check_46d6ebc11c89_46 : Rule :=
  ⟨"未成年人遭受父母或者其他监护人歧视、虐待、伤害、遗弃的，", "本分句依上下文确定的适用主体", "", "向国家机关、未成年人保护机构、共产主义青年团、妇女联合会、学校、居民委员会、村民委员会等请求保护或者救助", .choice⟩
theorem rule_46d6ebc11c89_46 (e : Evidence) :
    review check_46d6ebc11c89_46 e = outcome check_46d6ebc11c89_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_46d6ebc11c89_46.context = .yes ∧ e.party check_46d6ebc11c89_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_46d6ebc11c89_46.action = .yes ∧ qualification check_46d6ebc11c89_46 e = .yes :=
  review_iff check_46d6ebc11c89_46 e
example : tests check_46d6ebc11c89_46 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江苏省机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb39ceb47df
原文节选
第十八条（节选）　在本省注册登记的新购置机动车和由省外迁入本省的机动车应当符合本省执行的国家阶段性机动车排放标准，
首项明确行为的履行义务
-/
def check_8efdf5b0b9d4_18 : Rule :=
  ⟨"在本省注册登记的新购置机动车和由省外迁入本省的机动车", "本分句依上下文确定的适用主体", "", "符合本省执行的国家阶段性机动车排放标准", .duty⟩
theorem rule_8efdf5b0b9d4_18 (e : Evidence) :
    review check_8efdf5b0b9d4_18 e = outcome check_8efdf5b0b9d4_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_8efdf5b0b9d4_18.context = .yes ∧ e.party check_8efdf5b0b9d4_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8efdf5b0b9d4_18.action = .yes ∧ qualification check_8efdf5b0b9d4_18 e = .yes :=
  review_iff check_8efdf5b0b9d4_18 e
example : tests check_8efdf5b0b9d4_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f2fcc90746
原文节选
第三十六条（节选）　经营、加工松属植物及其制品的单位和个人应当健全检验检测和内部管理制度，
首项明确行为的履行义务
-/
def check_e69e766c658f_36 : Rule :=
  ⟨"本条适用范围与共同条件", "经营、加工松属植物及其制品的单位和个人", "", "健全检验检测和内部管理制度", .duty⟩
theorem rule_e69e766c658f_36 (e : Evidence) :
    review check_e69e766c658f_36 e = outcome check_e69e766c658f_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_e69e766c658f_36.context = .yes ∧ e.party check_e69e766c658f_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e69e766c658f_36.action = .yes ∧ qualification check_e69e766c658f_36 e = .yes :=
  review_iff check_e69e766c658f_36 e
example : tests check_e69e766c658f_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb032da389a
原文节选
第四十四条（节选）　从事水产养殖，应当符合养殖水域滩涂规划，
首项明确行为的履行义务
-/
def check_68c7c935e7ba_44 : Rule :=
  ⟨"从事水产养殖，", "本分句依上下文确定的适用主体", "", "符合养殖水域滩涂规划", .duty⟩
theorem rule_68c7c935e7ba_44 (e : Evidence) :
    review check_68c7c935e7ba_44 e = outcome check_68c7c935e7ba_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_68c7c935e7ba_44.context = .yes ∧ e.party check_68c7c935e7ba_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_68c7c935e7ba_44.action = .yes ∧ qualification check_68c7c935e7ba_44 e = .yes :=
  review_iff check_68c7c935e7ba_44 e
example : tests check_68c7c935e7ba_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7f46801885
原文节选
第四十六条（节选）　在内河通航水域或者岸线上从事施工作业、体育竞赛，以及法律、行政法规规定的其他可能影响通航安全的作业、活动，应当按照交通运输综合执法机构的要求设置交通安全警示标志，
首项明确行为的履行义务
-/
def check_cea0c0e1bcaa_46 : Rule :=
  ⟨"在内河通航水域或者岸线上从事施工作业、体育竞赛，以及法律、行政法规规定的其他可能影响通航安全的作业、活动，", "本分句依上下文确定的适用主体", "", "按照交通运输综合执法机构的要求设置交通安全警示标志", .duty⟩
theorem rule_cea0c0e1bcaa_46 (e : Evidence) :
    review check_cea0c0e1bcaa_46 e = outcome check_cea0c0e1bcaa_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_cea0c0e1bcaa_46.context = .yes ∧ e.party check_cea0c0e1bcaa_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cea0c0e1bcaa_46.action = .yes ∧ qualification check_cea0c0e1bcaa_46 e = .yes :=
  review_iff check_cea0c0e1bcaa_46 e
example : tests check_cea0c0e1bcaa_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7f46801885
原文节选
第六十四条（节选）　交通运输综合执法机构的监督检查人员可以在水上检查站、航道、码头、港区、停泊区、经营场所以及施工作业场所实施监督检查，
首项明确行为的选择办理
-/
def check_cea0c0e1bcaa_64 : Rule :=
  ⟨"本条适用范围与共同条件", "交通运输综合执法机构的监督检查人员", "", "在水上检查站、航道、码头、港区、停泊区、经营场所以及施工作业场所实施监督检查", .choice⟩
theorem rule_cea0c0e1bcaa_64 (e : Evidence) :
    review check_cea0c0e1bcaa_64 e = outcome check_cea0c0e1bcaa_64.mode true ↔ e.sameEvent = true ∧
    e.applies check_cea0c0e1bcaa_64.context = .yes ∧ e.party check_cea0c0e1bcaa_64.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cea0c0e1bcaa_64.action = .yes ∧ qualification check_cea0c0e1bcaa_64 e = .yes :=
  review_iff check_cea0c0e1bcaa_64 e
example : tests check_cea0c0e1bcaa_64 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江苏省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f7ae1a077c
原文节选
第二十四条（节选）　申请人存在行动不便等实际情况的，也可以向其住所地或者经常居住地法律援助机构提出申请，
首项明确行为的选择办理
-/
def check_32614bfcebe5_24 : Rule :=
  ⟨"申请人存在行动不便等实际情况的，也", "本分句依上下文确定的适用主体", "", "向其住所地或者经常居住地法律援助机构提出申请", .choice⟩
theorem rule_32614bfcebe5_24 (e : Evidence) :
    review check_32614bfcebe5_24 e = outcome check_32614bfcebe5_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_32614bfcebe5_24.context = .yes ∧ e.party check_32614bfcebe5_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_32614bfcebe5_24.action = .yes ∧ qualification check_32614bfcebe5_24 e = .yes :=
  review_iff check_32614bfcebe5_24 e
example : tests check_32614bfcebe5_24 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江苏省渔业港口和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee403f840242
原文节选
第十二条（节选）　渔业港口危险货物作业场所，应当符合渔业港口总体规划和国家有关安全生产、消防、生态环境保护的要求，
首项明确行为的履行义务
-/
def check_8b440ac3f355_12 : Rule :=
  ⟨"渔业港口危险货物作业场所，", "本分句依上下文确定的适用主体", "", "符合渔业港口总体规划和国家有关安全生产、消防、生态环境保护的要求", .duty⟩
theorem rule_8b440ac3f355_12 (e : Evidence) :
    review check_8b440ac3f355_12 e = outcome check_8b440ac3f355_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_8b440ac3f355_12.context = .yes ∧ e.party check_8b440ac3f355_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8b440ac3f355_12.action = .yes ∧ qualification check_8b440ac3f355_12 e = .yes :=
  review_iff check_8b440ac3f355_12 e
example : tests check_8b440ac3f355_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb086c0c74f8
原文节选
第四十一条（节选）　公安机关应当加强对有吸毒行为记录驾驶人的管理，
首项明确行为的履行义务
-/
def check_e3534dd3b7ce_41 : Rule :=
  ⟨"本条适用范围与共同条件", "公安机关", "", "加强对有吸毒行为记录驾驶人的管理", .duty⟩
theorem rule_e3534dd3b7ce_41 (e : Evidence) :
    review check_e3534dd3b7ce_41 e = outcome check_e3534dd3b7ce_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_e3534dd3b7ce_41.context = .yes ∧ e.party check_e3534dd3b7ce_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e3534dd3b7ce_41.action = .yes ∧ qualification check_e3534dd3b7ce_41 e = .yes :=
  review_iff check_e3534dd3b7ce_41 e
example : tests check_e3534dd3b7ce_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a797a79f1
原文节选
第十七条（节选）　科研单位应当支持和组织科技人员参加科普活动，
首项明确行为的履行义务
-/
def check_612dcd9a0340_17 : Rule :=
  ⟨"本条适用范围与共同条件", "科研单位", "", "支持和组织科技人员参加科普活动", .duty⟩
theorem rule_612dcd9a0340_17 (e : Evidence) :
    review check_612dcd9a0340_17 e = outcome check_612dcd9a0340_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_612dcd9a0340_17.context = .yes ∧ e.party check_612dcd9a0340_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_612dcd9a0340_17.action = .yes ∧ qualification check_612dcd9a0340_17 e = .yes :=
  review_iff check_612dcd9a0340_17 e
example : tests check_612dcd9a0340_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省粮食流通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c26e57f2101
原文节选
第十三条（节选）　从事粮食运输活动，应当严格执行国家有关粮食运输的规定和标准，
首项明确行为的履行义务
-/
def check_41ab8e815aa6_13 : Rule :=
  ⟨"从事粮食运输活动，", "本分句依上下文确定的适用主体", "严格", "执行国家有关粮食运输的规定和标准", .duty⟩
theorem rule_41ab8e815aa6_13 (e : Evidence) :
    review check_41ab8e815aa6_13 e = outcome check_41ab8e815aa6_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_41ab8e815aa6_13.context = .yes ∧ e.party check_41ab8e815aa6_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_41ab8e815aa6_13.action = .yes ∧ qualification check_41ab8e815aa6_13 e = .yes :=
  review_iff check_41ab8e815aa6_13 e
example : tests check_41ab8e815aa6_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《江苏省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc5ae95203886
原文节选
第十六条（节选）　县级以上地方红十字会应当建立红十字人道救助体系，
首项明确行为的履行义务
-/
def check_b65dfe32da79_16 : Rule :=
  ⟨"县级以上地方红十字会", "本分句依上下文确定的适用主体", "", "建立红十字人道救助体系", .duty⟩
theorem rule_b65dfe32da79_16 (e : Evidence) :
    review check_b65dfe32da79_16 e = outcome check_b65dfe32da79_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_b65dfe32da79_16.context = .yes ∧ e.party check_b65dfe32da79_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b65dfe32da79_16.action = .yes ∧ qualification check_b65dfe32da79_16 e = .yes :=
  review_iff check_b65dfe32da79_16 e
example : tests check_b65dfe32da79_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc5ae95203886
原文节选
第十八条（节选）　县级以上地方红十字会应当参与、推动无偿献血的宣传动员和表彰激励，
首项明确行为的履行义务
-/
def check_b65dfe32da79_18 : Rule :=
  ⟨"县级以上地方红十字会", "本分句依上下文确定的适用主体", "", "参与、推动无偿献血的宣传动员和表彰激励", .duty⟩
theorem rule_b65dfe32da79_18 (e : Evidence) :
    review check_b65dfe32da79_18 e = outcome check_b65dfe32da79_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_b65dfe32da79_18.context = .yes ∧ e.party check_b65dfe32da79_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b65dfe32da79_18.action = .yes ∧ qualification check_b65dfe32da79_18 e = .yes :=
  review_iff check_b65dfe32da79_18 e
example : tests check_b65dfe32da79_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省统计条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a199ac5d7f7701
原文节选
第三十四条（节选）　政府统计机构、统计人员应当依法履行职责，
首项明确行为的履行义务
-/
def check_b2af5621c42d_34 : Rule :=
  ⟨"本条适用范围与共同条件", "政府统计机构、统计人员", "依法", "履行职责", .duty⟩
theorem rule_b2af5621c42d_34 (e : Evidence) :
    review check_b2af5621c42d_34 e = outcome check_b2af5621c42d_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_b2af5621c42d_34.context = .yes ∧ e.party check_b2af5621c42d_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b2af5621c42d_34.action = .yes ∧ qualification check_b2af5621c42d_34 e = .yes :=
  review_iff check_b2af5621c42d_34 e
example : tests check_b2af5621c42d_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《江苏省职业病防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc41bd557678f
原文节选
第四条（节选）　劳动者应当遵守职业卫生管理制度，
首项明确行为的履行义务
-/
def check_c8722aaca1a0_4 : Rule :=
  ⟨"劳动者", "本分句依上下文确定的适用主体", "", "遵守职业卫生管理制度", .duty⟩
theorem rule_c8722aaca1a0_4 (e : Evidence) :
    review check_c8722aaca1a0_4 e = outcome check_c8722aaca1a0_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_c8722aaca1a0_4.context = .yes ∧ e.party check_c8722aaca1a0_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c8722aaca1a0_4.action = .yes ∧ qualification check_c8722aaca1a0_4 e = .yes :=
  review_iff check_c8722aaca1a0_4 e
example : tests check_c8722aaca1a0_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第一百一十五条（节选）　行政指导的目的、内容、理由、依据、实施者以及背景资料等事项，应当向当事人或者社会公开，
首项明确行为的履行义务
-/
def check_9058c6e11002_115 : Rule :=
  ⟨"行政指导的目的、内容、理由、依据、实施者以及背景资料等事项，", "本分句依上下文确定的适用主体", "", "向当事人或者社会公开", .duty⟩
theorem rule_9058c6e11002_115 (e : Evidence) :
    review check_9058c6e11002_115 e = outcome check_9058c6e11002_115.mode true ↔ e.sameEvent = true ∧
    e.applies check_9058c6e11002_115.context = .yes ∧ e.party check_9058c6e11002_115.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9058c6e11002_115.action = .yes ∧ qualification check_9058c6e11002_115 e = .yes :=
  review_iff check_9058c6e11002_115 e
example : tests check_9058c6e11002_115 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c853c10eec
原文节选
第八条（节选）　邮政企业、快递企业应当遵守国家有关安全管理规定，
首项明确行为的履行义务
-/
def check_9bfbcb0f3f29_8 : Rule :=
  ⟨"本条适用范围与共同条件", "邮政企业、快递企业", "", "遵守国家有关安全管理规定", .duty⟩
theorem rule_9bfbcb0f3f29_8 (e : Evidence) :
    review check_9bfbcb0f3f29_8 e = outcome check_9bfbcb0f3f29_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_9bfbcb0f3f29_8.context = .yes ∧ e.party check_9bfbcb0f3f29_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9bfbcb0f3f29_8.action = .yes ∧ qualification check_9bfbcb0f3f29_8 e = .yes :=
  review_iff check_9bfbcb0f3f29_8 e
example : tests check_9bfbcb0f3f29_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c853c10eec
原文节选
第四十六条（节选）　邮政企业、快递企业应当加强安全管理，
首项明确行为的履行义务
-/
def check_9bfbcb0f3f29_46 : Rule :=
  ⟨"本条适用范围与共同条件", "邮政企业、快递企业", "", "加强安全管理", .duty⟩
theorem rule_9bfbcb0f3f29_46 (e : Evidence) :
    review check_9bfbcb0f3f29_46 e = outcome check_9bfbcb0f3f29_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_9bfbcb0f3f29_46.context = .yes ∧ e.party check_9bfbcb0f3f29_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9bfbcb0f3f29_46.action = .yes ∧ qualification check_9bfbcb0f3f29_46 e = .yes :=
  review_iff check_9bfbcb0f3f29_46 e
example : tests check_9bfbcb0f3f29_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a1df89122be
原文节选
第五十二条（节选）　设区的市、县（市、区）人民政府应当组织相关部门和单位，
首项明确行为的履行义务
-/
def check_3dd2126df802_52 : Rule :=
  ⟨"本条适用范围与共同条件", "设区的市、县（市、区）人民政府", "", "组织相关部门和单位", .duty⟩
theorem rule_3dd2126df802_52 (e : Evidence) :
    review check_3dd2126df802_52 e = outcome check_3dd2126df802_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_3dd2126df802_52.context = .yes ∧ e.party check_3dd2126df802_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3dd2126df802_52.action = .yes ∧ qualification check_3dd2126df802_52 e = .yes :=
  review_iff check_3dd2126df802_52 e
example : tests check_3dd2126df802_52 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653e0c67f43bf
原文节选
第四十五条（节选）　已订立区域性、行业性集体合同的，区域、行业内用人单位可以根据实际情况与本单位职工方进行集体协商，
首项明确行为的选择办理
-/
def check_7456336c1af2_45 : Rule :=
  ⟨"已订立区域性、行业性集体合同的", "区域、行业内用人单位", "", "根据实际情况与本单位职工方进行集体协商", .choice⟩
theorem rule_7456336c1af2_45 (e : Evidence) :
    review check_7456336c1af2_45 e = outcome check_7456336c1af2_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_7456336c1af2_45.context = .yes ∧ e.party check_7456336c1af2_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7456336c1af2_45.action = .yes ∧ qualification check_7456336c1af2_45 e = .yes :=
  review_iff check_7456336c1af2_45 e
example : tests check_7456336c1af2_45 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
