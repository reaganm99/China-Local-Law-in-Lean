import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《山西省人民代表大会代表建议、批评和意见的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b338e72017b37db7c1f083a
原文节选
第五条（节选）　省人民代表大会常务委员会、设区的市人民代表大会常务委员会应当为代表提出建议、批评和意见提供必要的条件。省人民代表大会各专门委员会、常务委员会各工作机构和办事机构应当为代表提出建议、批评和意见提供服务。
两项义务分句核对
-/
def check_3cdd77cc9c63_5 : Rule :=
  ⟨⟨"省人民代表大会常务委员会、设区的市人民代表大会常务委员会", .must, "为代表提出建议、批评和意见提供必要的条件"⟩, ⟨"省人民代表大会各专门委员会、常务委员会各工作机构和办事机构", .must, "为代表提出建议、批评和意见提供服务"⟩⟩
theorem rule_3cdd77cc9c63_5 (e : Evidence) :
    review check_3cdd77cc9c63_5 e = (.satisfied, .satisfied) ↔
      (e.applies true check_3cdd77cc9c63_5.first = .yes ∧ e.happened true check_3cdd77cc9c63_5.first = desired .must) ∧
      (e.applies false check_3cdd77cc9c63_5.second = .yes ∧ e.happened false check_3cdd77cc9c63_5.second = desired .must) :=
  both_iff check_3cdd77cc9c63_5 e
example : tests check_3cdd77cc9c63_5 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《山西省供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e814e6586141e
原文节选
第三十五条（节选）　供热单位应当承担接收的共有供热设施运行、维修和养护责任，相关费用计入经营成本，不得转嫁给热用户。
先义务后禁止分句核对
-/
def check_e238e6cd1021_35 : Rule :=
  ⟨⟨"供热单位", .must, "承担接收的共有供热设施运行、维修和养护责任，相关费用计入经营成本"⟩, ⟨"供热单位", .mustNot, "转嫁给热用户"⟩⟩
theorem rule_e238e6cd1021_35 (e : Evidence) :
    review check_e238e6cd1021_35 e = (.satisfied, .satisfied) ↔
      (e.applies true check_e238e6cd1021_35.first = .yes ∧ e.happened true check_e238e6cd1021_35.first = desired .must) ∧
      (e.applies false check_e238e6cd1021_35.second = .yes ∧ e.happened false check_e238e6cd1021_35.second = desired .mustNot) :=
  both_iff check_e238e6cd1021_35 e
example : tests check_e238e6cd1021_35 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《山西省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdca351ab4430
原文节选
第二十四条（节选）　县级以上人民政府农业农村、林业草原主管部门应当推广应用农产品质量安全追溯管理信息平台，加强追溯信息在线监控和实地核查，对农产品生产经营活动进行日常监督管理。列入追溯目录的农产品生产经营者应当按照规定完成平台注册，及时上传、完善生产记录等追溯信息。
两项义务分句核对
-/
def check_9d0126ff3feb_24 : Rule :=
  ⟨⟨"县级以上人民政府农业农村、林业草原主管部门", .must, "推广应用农产品质量安全追溯管理信息平台，加强追溯信息在线监控和实地核查，对农产品生产经营活动进行日常监督管理"⟩, ⟨"列入追溯目录的农产品生产经营者", .must, "按照规定完成平台注册，及时上传、完善生产记录等追溯信息"⟩⟩
theorem rule_9d0126ff3feb_24 (e : Evidence) :
    review check_9d0126ff3feb_24 e = (.satisfied, .satisfied) ↔
      (e.applies true check_9d0126ff3feb_24.first = .yes ∧ e.happened true check_9d0126ff3feb_24.first = desired .must) ∧
      (e.applies false check_9d0126ff3feb_24.second = .yes ∧ e.happened false check_9d0126ff3feb_24.second = desired .must) :=
  both_iff check_9d0126ff3feb_24 e
example : tests check_9d0126ff3feb_24 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《山西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a1419dc2e667d
原文节选
第十七条（节选）　国家机关、群团组织、企业事业单位应当重视女性领导成员培养、选拔和任用，按照国家和省有关规定配备女性领导成员。女性比较集中的企业事业单位应当适当提高决策管理层中的女性比例。
两项义务分句核对
-/
def check_fac3b17b4d69_17 : Rule :=
  ⟨⟨"国家机关、群团组织、企业事业单位", .must, "重视女性领导成员培养、选拔和任用，按照国家和省有关规定配备女性领导成员"⟩, ⟨"女性比较集中的企业事业单位", .must, "适当提高决策管理层中的女性比例"⟩⟩
theorem rule_fac3b17b4d69_17 (e : Evidence) :
    review check_fac3b17b4d69_17 e = (.satisfied, .satisfied) ↔
      (e.applies true check_fac3b17b4d69_17.first = .yes ∧ e.happened true check_fac3b17b4d69_17.first = desired .must) ∧
      (e.applies false check_fac3b17b4d69_17.second = .yes ∧ e.happened false check_fac3b17b4d69_17.second = desired .must) :=
  both_iff check_fac3b17b4d69_17 e
example : tests check_fac3b17b4d69_17 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《山西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d350909a4a16
原文节选
第三十七条（节选）　工会应当开展困难救助、就业帮扶、子女上学救济、节日慰问等活动，推动建立户外劳动者服务驿站、货车司机之家、女职工卫生室等临时休息场所和设施，帮助职工解决停车、充电、饮水、如厕等工作和生活困难。工会应当建设心理健康服务专业人才队伍，推动建立职工心理健康咨询示范基地、工作点等，开展心理健康知识宣传和心理咨询，为职工提供心理疏导、心理援助等服务。
两项义务分句核对
-/
def check_d71271ee31c6_37 : Rule :=
  ⟨⟨"工会", .must, "开展困难救助、就业帮扶、子女上学救济、节日慰问等活动，推动建立户外劳动者服务驿站、货车司机之家、女职工卫生室等临时休息场所和设施，帮助职工解决停车、充电、饮水、如厕等工作和生活困难"⟩, ⟨"工会", .must, "建设心理健康服务专业人才队伍，推动建立职工心理健康咨询示范基地、工作点等，开展心理健康知识宣传和心理咨询，为职工提供心理疏导、心理援助等服务"⟩⟩
theorem rule_d71271ee31c6_37 (e : Evidence) :
    review check_d71271ee31c6_37 e = (.satisfied, .satisfied) ↔
      (e.applies true check_d71271ee31c6_37.first = .yes ∧ e.happened true check_d71271ee31c6_37.first = desired .must) ∧
      (e.applies false check_d71271ee31c6_37.second = .yes ∧ e.happened false check_d71271ee31c6_37.second = desired .must) :=
  both_iff check_d71271ee31c6_37 e
example : tests check_d71271ee31c6_37 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《山西省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128077bfb4950
原文节选
第十九条（节选）　人民政府教育、人事、劳动和社会保障等行政部门应当保障民办学校的教职工在教师资格认定、专业技术职务评审、业务培训、工龄和教龄计算、科研项目和课题招标、参加先进评选、参加社会活动等方面，享有与同级同类公办学校教职工同等的权利。民办学校应当做好教职工岗位聘任、晋职、晋级、业务培训、工龄和教龄计算等工作。
两项义务分句核对
-/
def check_047247a013ef_19 : Rule :=
  ⟨⟨"人民政府教育、人事、劳动和社会保障等行政部门", .must, "保障民办学校的教职工在教师资格认定、专业技术职务评审、业务培训、工龄和教龄计算、科研项目和课题招标、参加先进评选、参加社会活动等方面，享有与同级同类公办学校教职工同等的权利"⟩, ⟨"民办学校", .must, "做好教职工岗位聘任、晋职、晋级、业务培训、工龄和教龄计算等工作"⟩⟩
theorem rule_047247a013ef_19 (e : Evidence) :
    review check_047247a013ef_19 e = (.satisfied, .satisfied) ↔
      (e.applies true check_047247a013ef_19.first = .yes ∧ e.happened true check_047247a013ef_19.first = desired .must) ∧
      (e.applies false check_047247a013ef_19.second = .yes ∧ e.happened false check_047247a013ef_19.second = desired .must) :=
  both_iff check_047247a013ef_19 e
example : tests check_047247a013ef_19 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《山西省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130165e572c4130095
原文节选
第九条（节选）　父母或者其他监护人应当树立正确的家庭教育观念，学习家庭教育知识，参加家庭教育社会实践活动，提高家庭教育能力，营造和谐的家庭环境，以身作则，教育、引导未成年人养成优良的品德、健康的人格和良好的行为习惯。父母或者其他监护人应当对未成年人进行理想信念、爱国主义、遵纪守法、社会公德、家庭美德、创新精神、生活技能、热爱劳动、安全知识、身心健康教育以及法律、法规规定的其他教育，促进未成年人全面发展。
两项义务分句核对
-/
def check_0ca0daf1bf8e_9 : Rule :=
  ⟨⟨"父母或者其他监护人", .must, "树立正确的家庭教育观念，学习家庭教育知识，参加家庭教育社会实践活动，提高家庭教育能力，营造和谐的家庭环境，以身作则，教育、引导未成年人养成优良的品德、健康的人格和良好的行为习惯"⟩, ⟨"父母或者其他监护人", .must, "对未成年人进行理想信念、爱国主义、遵纪守法、社会公德、家庭美德、创新精神、生活技能、热爱劳动、安全知识、身心健康教育以及法律、法规规定的其他教育，促进未成年人全面发展"⟩⟩
theorem rule_0ca0daf1bf8e_9 (e : Evidence) :
    review check_0ca0daf1bf8e_9 e = (.satisfied, .satisfied) ↔
      (e.applies true check_0ca0daf1bf8e_9.first = .yes ∧ e.happened true check_0ca0daf1bf8e_9.first = desired .must) ∧
      (e.applies false check_0ca0daf1bf8e_9.second = .yes ∧ e.happened false check_0ca0daf1bf8e_9.second = desired .must) :=
  both_iff check_0ca0daf1bf8e_9 e
example : tests check_0ca0daf1bf8e_9 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《山西省律师执业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f85d1038f7
原文节选
第十七条（节选）　律师应当遵守出庭时间，按时到庭参加诉讼活动。律师应当遵守庭审秩序，遵守和执行法律规定的诉讼程序。
两项义务分句核对
-/
def check_772230c88c82_17 : Rule :=
  ⟨⟨"律师", .must, "遵守出庭时间，按时到庭参加诉讼活动"⟩, ⟨"律师", .must, "遵守庭审秩序，遵守和执行法律规定的诉讼程序"⟩⟩
theorem rule_772230c88c82_17 (e : Evidence) :
    review check_772230c88c82_17 e = (.satisfied, .satisfied) ↔
      (e.applies true check_772230c88c82_17.first = .yes ∧ e.happened true check_772230c88c82_17.first = desired .must) ∧
      (e.applies false check_772230c88c82_17.second = .yes ∧ e.happened false check_772230c88c82_17.second = desired .must) :=
  both_iff check_772230c88c82_17 e
example : tests check_772230c88c82_17 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《山西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ccd5c92b15b57
原文节选
第十五条（节选）　提供证券、保险、银行等金融服务的经营者应当建立自有产品或者代销产品销售专门区域，设立明显标识，向消费者说明产品真实情况，不得以误导、诱导、夸大等方式从事宣传推介、销售等活动。
先义务后禁止分句核对
-/
def check_1e40c6ff9d63_15 : Rule :=
  ⟨⟨"提供证券、保险、银行等金融服务的经营者", .must, "建立自有产品或者代销产品销售专门区域，设立明显标识，向消费者说明产品真实情况"⟩, ⟨"提供证券、保险、银行等金融服务的经营者", .mustNot, "以误导、诱导、夸大等方式从事宣传推介、销售等活动"⟩⟩
theorem rule_1e40c6ff9d63_15 (e : Evidence) :
    review check_1e40c6ff9d63_15 e = (.satisfied, .satisfied) ↔
      (e.applies true check_1e40c6ff9d63_15.first = .yes ∧ e.happened true check_1e40c6ff9d63_15.first = desired .must) ∧
      (e.applies false check_1e40c6ff9d63_15.second = .yes ∧ e.happened false check_1e40c6ff9d63_15.second = desired .mustNot) :=
  both_iff check_1e40c6ff9d63_15 e
example : tests check_1e40c6ff9d63_15 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《山西省红色文化遗址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca31d36c094c
原文节选
第二十七条（节选）　国家机关、企业事业单位、社会组织应当利用红色文化遗址及相关博物馆、纪念馆，组织开展爱国主义和革命传统教育。县级以上人民政府教育行政主管部门、各级各类学校应当利用红色文化遗址及相关博物馆、纪念馆，组织开展现场教学、主题教育、社会实践等教育教学活动。
两项义务分句核对
-/
def check_22c37e5f6dd7_27 : Rule :=
  ⟨⟨"国家机关、企业事业单位、社会组织", .must, "利用红色文化遗址及相关博物馆、纪念馆，组织开展爱国主义和革命传统教育"⟩, ⟨"县级以上人民政府教育行政主管部门、各级各类学校", .must, "利用红色文化遗址及相关博物馆、纪念馆，组织开展现场教学、主题教育、社会实践等教育教学活动"⟩⟩
theorem rule_22c37e5f6dd7_27 (e : Evidence) :
    review check_22c37e5f6dd7_27 e = (.satisfied, .satisfied) ↔
      (e.applies true check_22c37e5f6dd7_27.first = .yes ∧ e.happened true check_22c37e5f6dd7_27.first = desired .must) ∧
      (e.applies false check_22c37e5f6dd7_27.second = .yes ∧ e.happened false check_22c37e5f6dd7_27.second = desired .must) :=
  both_iff check_22c37e5f6dd7_27 e
example : tests check_22c37e5f6dd7_27 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《山西省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a62d13a8d4ff8
原文节选
第四十条（节选）　设区的市、县（市、区）人民政府应当确定并公布本行政区域货物装载、配载源头单位。货物运输源头单位应当配置符合国家标准的称重设施和信息监控设施，将货物装载单、监控视频等数据实时传输至源头治超信息管理平台。
两项义务分句核对
-/
def check_299b4f41a4cb_40 : Rule :=
  ⟨⟨"设区的市、县（市、区）人民政府", .must, "确定并公布本行政区域货物装载、配载源头单位"⟩, ⟨"货物运输源头单位", .must, "配置符合国家标准的称重设施和信息监控设施，将货物装载单、监控视频等数据实时传输至源头治超信息管理平台"⟩⟩
theorem rule_299b4f41a4cb_40 (e : Evidence) :
    review check_299b4f41a4cb_40 e = (.satisfied, .satisfied) ↔
      (e.applies true check_299b4f41a4cb_40.first = .yes ∧ e.happened true check_299b4f41a4cb_40.first = desired .must) ∧
      (e.applies false check_299b4f41a4cb_40.second = .yes ∧ e.happened false check_299b4f41a4cb_40.second = desired .must) :=
  both_iff check_299b4f41a4cb_40 e
example : tests check_299b4f41a4cb_40 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
