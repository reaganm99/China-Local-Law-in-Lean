import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《中国（广西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fcbb6f41fab
原文节选
第十六条（节选）　自治区商务主管部门应当对自贸试验区试点政策执行情况和改革创新工作进行综合评估、专项评估，可以组织市场主体、专业机构对自治区人民政府有关部门、片区所在地设区的市人民政府及其有关部门支持自贸试验区改革创新工作进行评估。
相邻行为分别核对义务与可选行为
-/
def check_c0adb6b0108b_16 : Rule :=
  ⟨⟨"自治区商务主管部门", .duty, "对自贸试验区试点政策执行情况和改革创新工作进行综合评估、专项评估"⟩, ⟨"", .option, "组织市场主体、专业机构对自治区人民政府有关部门、片区所在地设区的市人民政府及其有关部门支持自贸试验区改革创新工作进行评估"⟩⟩
theorem rule_c0adb6b0108b_16 (a b : Evidence) :
    review check_c0adb6b0108b_16 a b =
      (interpret check_c0adb6b0108b_16.first.mode .yes, interpret check_c0adb6b0108b_16.second.mode .yes) ↔
      (a.applies check_c0adb6b0108b_16.first = .yes ∧ a.occurrence check_c0adb6b0108b_16.first = .yes) ∧
      (b.applies check_c0adb6b0108b_16.second = .yes ∧ b.occurrence check_c0adb6b0108b_16.second = .yes) :=
  review_iff check_c0adb6b0108b_16 a b
example : tests check_c0adb6b0108b_16 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《广西壮族自治区个体工商户条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b0064c4c4b
原文节选
第五条（节选）　县级以上人民政府有关行政主管部门应当简化个体工商户有关证照的办理手续，对需要审批、核准或者备案的事项，应当公开相关的制度、条件和程序。
相邻行为分别核对义务与义务
-/
def check_7dfbe8463b86_5 : Rule :=
  ⟨⟨"县级以上人民政府有关行政主管部门", .duty, "简化个体工商户有关证照的办理手续，对需要审批、核准或者备案的事项"⟩, ⟨"", .duty, "公开相关的制度、条件和程序"⟩⟩
theorem rule_7dfbe8463b86_5 (a b : Evidence) :
    review check_7dfbe8463b86_5 a b =
      (interpret check_7dfbe8463b86_5.first.mode .yes, interpret check_7dfbe8463b86_5.second.mode .yes) ↔
      (a.applies check_7dfbe8463b86_5.first = .yes ∧ a.occurrence check_7dfbe8463b86_5.first = .yes) ∧
      (b.applies check_7dfbe8463b86_5.second = .yes ∧ b.occurrence check_7dfbe8463b86_5.second = .yes) :=
  review_iff check_7dfbe8463b86_5 a b
example : tests check_7dfbe8463b86_5 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182106ea352275c
原文节选
第十条（节选）　乡、民族乡、镇人民代表大会有权罢免本级人民代表大会主席、副主席，有权罢免乡长、副乡长，镇长、副镇长。
相邻行为分别核对权利与权利
-/
def check_d4a1151fe19d_10 : Rule :=
  ⟨⟨"乡、民族乡、镇人民代表大会", .right, "罢免本级人民代表大会主席、副主席"⟩, ⟨"", .right, "罢免乡长、副乡长，镇长、副镇长"⟩⟩
theorem rule_d4a1151fe19d_10 (a b : Evidence) :
    review check_d4a1151fe19d_10 a b =
      (interpret check_d4a1151fe19d_10.first.mode .yes, interpret check_d4a1151fe19d_10.second.mode .yes) ↔
      (a.applies check_d4a1151fe19d_10.first = .yes ∧ a.occurrence check_d4a1151fe19d_10.first = .yes) ∧
      (b.applies check_d4a1151fe19d_10.second = .yes ∧ b.occurrence check_d4a1151fe19d_10.second = .yes) :=
  review_iff check_d4a1151fe19d_10 a b
example : tests check_d4a1151fe19d_10 =
    [.exercised, .notExercised, .notExercised, .exercised, .pending, .pending, .outside, .outside,
     .pending, .pending, .exercised, .exercised] := by rfl

/- 《广西壮族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b7a725ac018e
原文节选
第四十三条（节选）　房屋建筑工程项目和土方作业量大的市政工程项目，项目单位取得项目设计方案审查意见且施工现场具备条件的，可以先期开展土方、护坡、降水等作业，但是应当在主体工程施工前取得建设工程施工许可证。
相邻行为分别核对可选行为与义务
-/
def check_07de1756cc35_43 : Rule :=
  ⟨⟨"房屋建筑工程项目和土方作业量大的市政工程项目，项目单位取得项目设计方案审查意见且施工现场具备条件的，", .option, "先期开展土方、护坡、降水等作业"⟩, ⟨"但是", .duty, "在主体工程施工前取得建设工程施工许可证"⟩⟩
theorem rule_07de1756cc35_43 (a b : Evidence) :
    review check_07de1756cc35_43 a b =
      (interpret check_07de1756cc35_43.first.mode .yes, interpret check_07de1756cc35_43.second.mode .yes) ↔
      (a.applies check_07de1756cc35_43.first = .yes ∧ a.occurrence check_07de1756cc35_43.first = .yes) ∧
      (b.applies check_07de1756cc35_43.second = .yes ∧ b.occurrence check_07de1756cc35_43.second = .yes) :=
  review_iff check_07de1756cc35_43 a b
example : tests check_07de1756cc35_43 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《广西壮族自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552f4c10d6752
原文节选
第四十三条（节选）　县级以上人民政府卫生健康、民政等部门应当支持医疗卫生机构举办养老机构，也可以将床位利用率较低的医疗卫生机构转型为提供养老、康复、护理等服务的医养结合机构。
相邻行为分别核对义务与可选行为
-/
def check_9d2660b36a4d_43 : Rule :=
  ⟨⟨"县级以上人民政府卫生健康、民政等部门", .duty, "支持医疗卫生机构举办养老机构"⟩, ⟨"也", .option, "将床位利用率较低的医疗卫生机构转型为提供养老、康复、护理等服务的医养结合机构"⟩⟩
theorem rule_9d2660b36a4d_43 (a b : Evidence) :
    review check_9d2660b36a4d_43 a b =
      (interpret check_9d2660b36a4d_43.first.mode .yes, interpret check_9d2660b36a4d_43.second.mode .yes) ↔
      (a.applies check_9d2660b36a4d_43.first = .yes ∧ a.occurrence check_9d2660b36a4d_43.first = .yes) ∧
      (b.applies check_9d2660b36a4d_43.second = .yes ∧ b.occurrence check_9d2660b36a4d_43.second = .yes) :=
  review_iff check_9d2660b36a4d_43 a b
example : tests check_9d2660b36a4d_43 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《广西壮族自治区反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0adc90f4c11
原文节选
第六条（节选）　一切组织和个人都有权检举、揭发并协助监督检查部门查处不正当竞争行为，监督检查部门应当为举报人保密。
相邻行为分别核对权利与义务
-/
def check_1249672d3bd7_6 : Rule :=
  ⟨⟨"一切组织和个人都", .right, "检举、揭发并协助监督检查部门查处不正当竞争行为"⟩, ⟨"监督检查部门", .duty, "为举报人保密"⟩⟩
theorem rule_1249672d3bd7_6 (a b : Evidence) :
    review check_1249672d3bd7_6 a b =
      (interpret check_1249672d3bd7_6.first.mode .yes, interpret check_1249672d3bd7_6.second.mode .yes) ↔
      (a.applies check_1249672d3bd7_6.first = .yes ∧ a.occurrence check_1249672d3bd7_6.first = .yes) ∧
      (b.applies check_1249672d3bd7_6.second = .yes ∧ b.occurrence check_1249672d3bd7_6.second = .yes) :=
  review_iff check_1249672d3bd7_6 a b
example : tests check_1249672d3bd7_6 =
    [.exercised, .absent, .notExercised, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .exercised] := by rfl

/- 《广西壮族自治区合同格式条款监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b587cf4d2a
原文节选
第五条（节选）　市场监督管理部门和其他有关行政主管部门在对合同格式条款进行监督管理过程中，应当依法保护当事人的商业秘密和个人隐私，不得非法干涉当事人的合同行为和损害当事人的合法权益。
相邻行为分别核对义务与禁止
-/
def check_27510068e21b_5 : Rule :=
  ⟨⟨"市场监督管理部门和其他有关行政主管部门在对合同格式条款进行监督管理过程中，", .duty, "依法保护当事人的商业秘密和个人隐私"⟩, ⟨"", .ban, "非法干涉当事人的合同行为和损害当事人的合法权益"⟩⟩
theorem rule_27510068e21b_5 (a b : Evidence) :
    review check_27510068e21b_5 a b =
      (interpret check_27510068e21b_5.first.mode .yes, interpret check_27510068e21b_5.second.mode .yes) ↔
      (a.applies check_27510068e21b_5.first = .yes ∧ a.occurrence check_27510068e21b_5.first = .yes) ∧
      (b.applies check_27510068e21b_5.second = .yes ∧ b.occurrence check_27510068e21b_5.second = .yes) :=
  review_iff check_27510068e21b_5 a b
example : tests check_27510068e21b_5 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《广西壮族自治区外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e56ce32479
原文节选
第二十条（节选）　工会有权参加伤亡事故和其他重要危害职工健康问题的调查，向有关部门提出处理意见，并有权要求追究直接负责的中外双方领导人和有关责任人员的责任。
相邻行为分别核对权利与权利
-/
def check_56290dbb403d_20 : Rule :=
  ⟨⟨"工会", .right, "参加伤亡事故和其他重要危害职工健康问题的调查，向有关部门提出处理意见"⟩, ⟨"并", .right, "要求追究直接负责的中外双方领导人和有关责任人员的责任"⟩⟩
theorem rule_56290dbb403d_20 (a b : Evidence) :
    review check_56290dbb403d_20 a b =
      (interpret check_56290dbb403d_20.first.mode .yes, interpret check_56290dbb403d_20.second.mode .yes) ↔
      (a.applies check_56290dbb403d_20.first = .yes ∧ a.occurrence check_56290dbb403d_20.first = .yes) ∧
      (b.applies check_56290dbb403d_20.second = .yes ∧ b.occurrence check_56290dbb403d_20.second = .yes) :=
  review_iff check_56290dbb403d_20 a b
example : tests check_56290dbb403d_20 =
    [.exercised, .notExercised, .notExercised, .exercised, .pending, .pending, .outside, .outside,
     .pending, .pending, .exercised, .exercised] := by rfl

/- 《广西壮族自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d47ec9a474bc1
原文节选
第三十一条（节选）　村民委员会成员要求辞去职务的，应当以书面形式向村民委员会提出，村民委员会应当自收到辞职申请之日起三十日内召集村民会议或者村民代表会议进行讨论决定，自决定之日起五日内向村民公告，并同时报乡、民族乡、镇人民政府或者街道办事处，以及县级基层群众自治指导监督部门备案。
相邻行为分别核对义务与义务
-/
def check_94fa0fd9c1e6_31 : Rule :=
  ⟨⟨"村民委员会成员要求辞去职务的，", .duty, "以书面形式向村民委员会提出"⟩, ⟨"村民委员会", .duty, "自收到辞职申请之日起三十日内召集村民会议或者村民代表会议进行讨论决定，自决定之日起五日内向村民公告，并同时报乡、民族乡、镇人民政府或者街道办事处，以及县级基层群众自治指导监督部门备案"⟩⟩
theorem rule_94fa0fd9c1e6_31 (a b : Evidence) :
    review check_94fa0fd9c1e6_31 a b =
      (interpret check_94fa0fd9c1e6_31.first.mode .yes, interpret check_94fa0fd9c1e6_31.second.mode .yes) ↔
      (a.applies check_94fa0fd9c1e6_31.first = .yes ∧ a.occurrence check_94fa0fd9c1e6_31.first = .yes) ∧
      (b.applies check_94fa0fd9c1e6_31.second = .yes ∧ b.occurrence check_94fa0fd9c1e6_31.second = .yes) :=
  review_iff check_94fa0fd9c1e6_31 a b
example : tests check_94fa0fd9c1e6_31 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区柑橘黄龙病防控规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e01cdf42a06a6
原文节选
第十二条（节选）　有关单位和个人应当予以配合，不得拒绝、阻碍。
相邻行为分别核对义务与禁止
-/
def check_869e5ca53212_12 : Rule :=
  ⟨⟨"有关单位和个人", .duty, "予以配合"⟩, ⟨"", .ban, "拒绝、阻碍"⟩⟩
theorem rule_869e5ca53212_12 (a b : Evidence) :
    review check_869e5ca53212_12 a b =
      (interpret check_869e5ca53212_12.first.mode .yes, interpret check_869e5ca53212_12.second.mode .yes) ↔
      (a.applies check_869e5ca53212_12.first = .yes ∧ a.occurrence check_869e5ca53212_12.first = .yes) ∧
      (b.applies check_869e5ca53212_12.second = .yes ∧ b.occurrence check_869e5ca53212_12.second = .yes) :=
  review_iff check_869e5ca53212_12 a b
example : tests check_869e5ca53212_12 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《广西壮族自治区海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2661147a9
原文节选
第二十五条（节选）　沿海县级以上人民政府及其海洋行政主管部门应当严格用海标准，控制用海规模和开发强度，严格控制和管理填海、围海等改变海域自然属性的用海活动，维护海域自然状况，加强海洋生态环境以及入海河口的监测和保护，对受到损害的海洋生态环境，应当组织修复。
相邻行为分别核对义务与义务
-/
def check_ed6d36e39005_25 : Rule :=
  ⟨⟨"沿海县级以上人民政府及其海洋行政主管部门", .duty, "严格用海标准，控制用海规模和开发强度，严格控制和管理填海、围海等改变海域自然属性的用海活动，维护海域自然状况，加强海洋生态环境以及入海河口的监测和保护，对受到损害的海洋生态环境"⟩, ⟨"", .duty, "组织修复"⟩⟩
theorem rule_ed6d36e39005_25 (a b : Evidence) :
    review check_ed6d36e39005_25 a b =
      (interpret check_ed6d36e39005_25.first.mode .yes, interpret check_ed6d36e39005_25.second.mode .yes) ↔
      (a.applies check_ed6d36e39005_25.first = .yes ∧ a.occurrence check_ed6d36e39005_25.first = .yes) ∧
      (b.applies check_ed6d36e39005_25.second = .yes ∧ b.occurrence check_ed6d36e39005_25.second = .yes) :=
  review_iff check_ed6d36e39005_25 a b
example : tests check_ed6d36e39005_25 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区私营企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0de3de85288
原文节选
第五条（节选）　县级以上人民政府有关行政主管部门应当简化私营企业有关证照的办理手续，对需要审批、核准或者备案的事项，应当公开相关的制度、条件和程序。
相邻行为分别核对义务与义务
-/
def check_7a9b32ae00ee_5 : Rule :=
  ⟨⟨"县级以上人民政府有关行政主管部门", .duty, "简化私营企业有关证照的办理手续，对需要审批、核准或者备案的事项"⟩, ⟨"", .duty, "公开相关的制度、条件和程序"⟩⟩
theorem rule_7a9b32ae00ee_5 (a b : Evidence) :
    review check_7a9b32ae00ee_5 a b =
      (interpret check_7a9b32ae00ee_5.first.mode .yes, interpret check_7a9b32ae00ee_5.second.mode .yes) ↔
      (a.applies check_7a9b32ae00ee_5.first = .yes ∧ a.occurrence check_7a9b32ae00ee_5.first = .yes) ∧
      (b.applies check_7a9b32ae00ee_5.second = .yes ∧ b.occurrence check_7a9b32ae00ee_5.second = .yes) :=
  review_iff check_7a9b32ae00ee_5 a b
example : tests check_7a9b32ae00ee_5 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区税收保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef59fabc83660
原文节选
第十三条（节选）　税务机关以及有关部门和单位依法收集、使用和保管纳税人涉税信息时，对涉税信息涉及的国家秘密、商业秘密和个人隐私应当予以保密，不得将涉税信息用于履行法定职责之外的用途。
相邻行为分别核对义务与禁止
-/
def check_7fee84fa050b_13 : Rule :=
  ⟨⟨"税务机关以及有关部门和单位依法收集、使用和保管纳税人涉税信息时，对涉税信息涉及的国家秘密、商业秘密和个人隐私", .duty, "予以保密"⟩, ⟨"", .ban, "将涉税信息用于履行法定职责之外的用途"⟩⟩
theorem rule_7fee84fa050b_13 (a b : Evidence) :
    review check_7fee84fa050b_13 a b =
      (interpret check_7fee84fa050b_13.first.mode .yes, interpret check_7fee84fa050b_13.second.mode .yes) ↔
      (a.applies check_7fee84fa050b_13.first = .yes ∧ a.occurrence check_7fee84fa050b_13.first = .yes) ∧
      (b.applies check_7fee84fa050b_13.second = .yes ∧ b.occurrence check_7fee84fa050b_13.second = .yes) :=
  review_iff check_7fee84fa050b_13 a b
example : tests check_7fee84fa050b_13 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《广西壮族自治区著作权管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857d4281725
原文节选
第五条（节选）　对侵犯著作权以及与著作权有关的权益的行为，任何单位和个人都有权检举和控告，对检举揭发侵权行为有功的人员，有关部门应当给予表彰或者奖励。
相邻行为分别核对权利与义务
-/
def check_efda952372af_5 : Rule :=
  ⟨⟨"对侵犯著作权以及与著作权有关的权益的行为，任何单位和个人都", .right, "检举和控告，对检举揭发侵权行为有功的人员"⟩, ⟨"有关部门", .duty, "给予表彰或者奖励"⟩⟩
theorem rule_efda952372af_5 (a b : Evidence) :
    review check_efda952372af_5 a b =
      (interpret check_efda952372af_5.first.mode .yes, interpret check_efda952372af_5.second.mode .yes) ↔
      (a.applies check_efda952372af_5.first = .yes ∧ a.occurrence check_efda952372af_5.first = .yes) ∧
      (b.applies check_efda952372af_5.second = .yes ∧ b.occurrence check_efda952372af_5.second = .yes) :=
  review_iff check_efda952372af_5 a b
example : tests check_efda952372af_5 =
    [.exercised, .absent, .notExercised, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .exercised] := by rfl

/- 《广西壮族自治区行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef59be0057969
原文节选
第二十二条（节选）　罚没收入应当按规定的时间全额上缴财政，任何部门及个人不得拖欠、截留、坐支、挪用、私分或者提成。
相邻行为分别核对义务与禁止
-/
def check_78251c3ff5b0_22 : Rule :=
  ⟨⟨"罚没收入", .duty, "按规定的时间全额上缴财政"⟩, ⟨"任何部门及个人", .ban, "拖欠、截留、坐支、挪用、私分或者提成"⟩⟩
theorem rule_78251c3ff5b0_22 (a b : Evidence) :
    review check_78251c3ff5b0_22 a b =
      (interpret check_78251c3ff5b0_22.first.mode .yes, interpret check_78251c3ff5b0_22.second.mode .yes) ↔
      (a.applies check_78251c3ff5b0_22.first = .yes ∧ a.occurrence check_78251c3ff5b0_22.first = .yes) ∧
      (b.applies check_78251c3ff5b0_22.second = .yes ∧ b.occurrence check_78251c3ff5b0_22.second = .yes) :=
  review_iff check_78251c3ff5b0_22 a b
example : tests check_78251c3ff5b0_22 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《广西壮族自治区计量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e09e171f7f
原文节选
第十七条（节选）　前款规定以外的其他计量活动使用的计量标准器具和工作计量器具，使用单位应当自行定期检定或者送计量检定机构检定，质量技术监督行政部门应当进行监督检查。
相邻行为分别核对义务与义务
-/
def check_0e9ac936dafa_17 : Rule :=
  ⟨⟨"前款规定以外的其他计量活动使用的计量标准器具和工作计量器具，使用单位", .duty, "自行定期检定或者送计量检定机构检定"⟩, ⟨"质量技术监督行政部门", .duty, "进行监督检查"⟩⟩
theorem rule_0e9ac936dafa_17 (a b : Evidence) :
    review check_0e9ac936dafa_17 a b =
      (interpret check_0e9ac936dafa_17.first.mode .yes, interpret check_0e9ac936dafa_17.second.mode .yes) ↔
      (a.applies check_0e9ac936dafa_17.first = .yes ∧ a.occurrence check_0e9ac936dafa_17.first = .yes) ∧
      (b.applies check_0e9ac936dafa_17.second = .yes ∧ b.occurrence check_0e9ac936dafa_17.second = .yes) :=
  review_iff check_0e9ac936dafa_17 a b
example : tests check_0e9ac936dafa_17 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a17666aa50f60
原文节选
第十四条（节选）　学校应当聘任从事法治教育的专职或者兼职教师，并可以从司法、执法机关和法学教育机构以及律师事务所等法律服务机构聘请具有预防未成年人犯罪工作经验的人员担任法治副校长、校外法治辅导员。
相邻行为分别核对义务与可选行为
-/
def check_7fb4ee274020_14 : Rule :=
  ⟨⟨"学校", .duty, "聘任从事法治教育的专职或者兼职教师"⟩, ⟨"并", .option, "从司法、执法机关和法学教育机构以及律师事务所等法律服务机构聘请具有预防未成年人犯罪工作经验的人员担任法治副校长、校外法治辅导员"⟩⟩
theorem rule_7fb4ee274020_14 (a b : Evidence) :
    review check_7fb4ee274020_14 a b =
      (interpret check_7fb4ee274020_14.first.mode .yes, interpret check_7fb4ee274020_14.second.mode .yes) ↔
      (a.applies check_7fb4ee274020_14.first = .yes ∧ a.occurrence check_7fb4ee274020_14.first = .yes) ∧
      (b.applies check_7fb4ee274020_14.second = .yes ∧ b.occurrence check_7fb4ee274020_14.second = .yes) :=
  review_iff check_7fb4ee274020_14 a b
example : tests check_7fb4ee274020_14 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《广西壮族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a17666aa50f60
原文节选
第二十三条（节选）　学校发现未成年学生有不良行为的，应当对其进行教育，并及时与其父母或者其他监护人沟通联系，共同帮助其纠正不良行为，不得违反国家规定开除、变相开除义务教育阶段的未成年学生。
相邻行为分别核对义务与禁止
-/
def check_7fb4ee274020_23 : Rule :=
  ⟨⟨"学校发现未成年学生有不良行为的，", .duty, "对其进行教育，并及时与其父母或者其他监护人沟通联系，共同帮助其纠正不良行为"⟩, ⟨"", .ban, "违反国家规定开除、变相开除义务教育阶段的未成年学生"⟩⟩
theorem rule_7fb4ee274020_23 (a b : Evidence) :
    review check_7fb4ee274020_23 a b =
      (interpret check_7fb4ee274020_23.first.mode .yes, interpret check_7fb4ee274020_23.second.mode .yes) ↔
      (a.applies check_7fb4ee274020_23.first = .yes ∧ a.occurrence check_7fb4ee274020_23.first = .yes) ∧
      (b.applies check_7fb4ee274020_23.second = .yes ∧ b.occurrence check_7fb4ee274020_23.second = .yes) :=
  review_iff check_7fb4ee274020_23 a b
example : tests check_7fb4ee274020_23 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
