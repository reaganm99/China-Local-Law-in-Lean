import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《广西北部湾经济区条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174423586e403ac
原文节选
第十一条（节选）　北部湾经济区应当充分利用中国---东盟博览会、中国---东盟商务与投资峰会等平台，
首项明确行为的履行义务
-/
def check_2448ebc1a6ee_11 : Rule :=
  ⟨"北部湾经济区", "本分句依上下文确定的适用主体", "", "充分利用中国---东盟博览会、中国---东盟商务与投资峰会等平台", .duty⟩
theorem rule_2448ebc1a6ee_11 (e : Evidence) :
    review check_2448ebc1a6ee_11 e = outcome check_2448ebc1a6ee_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_2448ebc1a6ee_11.context = .yes ∧ e.party check_2448ebc1a6ee_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2448ebc1a6ee_11.action = .yes ∧ qualification check_2448ebc1a6ee_11 e = .yes :=
  review_iff check_2448ebc1a6ee_11 e
example : tests check_2448ebc1a6ee_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4f69623fc
原文节选
第二十九条（节选）　展览会、展示会、推广会、交易会等会展举办者对标注专利标记的参展产品或者技术，应当查验其专利登记簿副本，
首项明确行为的履行义务
-/
def check_eff5ff5e8164_29 : Rule :=
  ⟨"展览会、展示会、推广会、交易会等会展举办者对标注专利标记的参展产品或者技术，", "本分句依上下文确定的适用主体", "", "查验其专利登记簿副本", .duty⟩
theorem rule_eff5ff5e8164_29 (e : Evidence) :
    review check_eff5ff5e8164_29 e = outcome check_eff5ff5e8164_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_eff5ff5e8164_29.context = .yes ∧ e.party check_eff5ff5e8164_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eff5ff5e8164_29.action = .yes ∧ qualification check_eff5ff5e8164_29 e = .yes :=
  review_iff check_eff5ff5e8164_29 e
example : tests check_eff5ff5e8164_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a176a4cd80f48
原文节选
第四十八条（节选）　县级以上人民政府应当加强中医药应急物资、设备、设施、技术与人才资源、中药材以及中药饮片的储备，
首项明确行为的履行义务
-/
def check_3caa8f7fb4e6_48 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府", "", "加强中医药应急物资、设备、设施、技术与人才资源、中药材以及中药饮片的储备", .duty⟩
theorem rule_3caa8f7fb4e6_48 (e : Evidence) :
    review check_3caa8f7fb4e6_48 e = outcome check_3caa8f7fb4e6_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_3caa8f7fb4e6_48.context = .yes ∧ e.party check_3caa8f7fb4e6_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3caa8f7fb4e6_48.action = .yes ∧ qualification check_3caa8f7fb4e6_48 e = .yes :=
  review_iff check_3caa8f7fb4e6_48 e
example : tests check_3caa8f7fb4e6_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301910be0e5067621
原文节选
第五十条（节选）　县级以上人民政府应当建立健全涉及中小企业相关政策跟踪落实制度，
首项明确行为的履行义务
-/
def check_1d5c2d7c2c8b_50 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府", "", "建立健全涉及中小企业相关政策跟踪落实制度", .duty⟩
theorem rule_1d5c2d7c2c8b_50 (e : Evidence) :
    review check_1d5c2d7c2c8b_50 e = outcome check_1d5c2d7c2c8b_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_1d5c2d7c2c8b_50.context = .yes ∧ e.party check_1d5c2d7c2c8b_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1d5c2d7c2c8b_50.action = .yes ∧ qualification check_1d5c2d7c2c8b_50 e = .yes :=
  review_iff check_1d5c2d7c2c8b_50 e
example : tests check_1d5c2d7c2c8b_50 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区乡村规划建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c13af11f2dcb
原文节选
第十九条（节选）　经依法批准的乡村规划应当由组织编制机关自批准之日起三十日内公布，
首项明确行为的履行义务
-/
def check_0506156c8070_19 : Rule :=
  ⟨"本条适用范围与共同条件", "经依法批准的乡村规划", "", "由组织编制机关自批准之日起三十日内公布", .duty⟩
theorem rule_0506156c8070_19 (e : Evidence) :
    review check_0506156c8070_19 e = outcome check_0506156c8070_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_0506156c8070_19.context = .yes ∧ e.party check_0506156c8070_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0506156c8070_19.action = .yes ∧ qualification check_0506156c8070_19 e = .yes :=
  review_iff check_0506156c8070_19 e
example : tests check_0506156c8070_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bb874be56a4
原文节选
第四十九条（节选）　县级以上人民政府人力资源社会保障行政部门应当建立警示约谈制度，
首项明确行为的履行义务
-/
def check_9384ca51bc0b_49 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府人力资源社会保障行政部门", "", "建立警示约谈制度", .duty⟩
theorem rule_9384ca51bc0b_49 (e : Evidence) :
    review check_9384ca51bc0b_49 e = outcome check_9384ca51bc0b_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_9384ca51bc0b_49.context = .yes ∧ e.party check_9384ca51bc0b_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9384ca51bc0b_49.action = .yes ∧ qualification check_9384ca51bc0b_49 e = .yes :=
  review_iff check_9384ca51bc0b_49 e
example : tests check_9384ca51bc0b_49 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ef63f8ef54791
原文节选
第五十五条（节选）　质询案以书面答复的，应当由受质询机关的负责人签署，
首项明确行为的履行义务
-/
def check_b0c84ee8f95e_55 : Rule :=
  ⟨"质询案以书面答复的，", "本分句依上下文确定的适用主体", "", "由受质询机关的负责人签署", .duty⟩
theorem rule_b0c84ee8f95e_55 (e : Evidence) :
    review check_b0c84ee8f95e_55 e = outcome check_b0c84ee8f95e_55.mode true ↔ e.sameEvent = true ∧
    e.applies check_b0c84ee8f95e_55.context = .yes ∧ e.party check_b0c84ee8f95e_55.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b0c84ee8f95e_55.action = .yes ∧ qualification check_b0c84ee8f95e_55 e = .yes :=
  review_iff check_b0c84ee8f95e_55 e
example : tests check_b0c84ee8f95e_55 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b7a725ac018e
原文节选
第四十四条（节选）　设区的市级以上人民政府应当按照国家有关规定优化工程建设项目审批流程，
首项明确行为的履行义务
-/
def check_07de1756cc35_44 : Rule :=
  ⟨"本条适用范围与共同条件", "设区的市级以上人民政府", "", "按照国家有关规定优化工程建设项目审批流程", .duty⟩
theorem rule_07de1756cc35_44 (e : Evidence) :
    review check_07de1756cc35_44 e = outcome check_07de1756cc35_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_07de1756cc35_44.context = .yes ∧ e.party check_07de1756cc35_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_07de1756cc35_44.action = .yes ∧ qualification check_07de1756cc35_44 e = .yes :=
  review_iff check_07de1756cc35_44 e
example : tests check_07de1756cc35_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552f4c10d6752
原文节选
第十五条（节选）　养老服务设施应当符合国家和自治区规定的建设标准和设计规范，
首项明确行为的履行义务
-/
def check_9d2660b36a4d_15 : Rule :=
  ⟨"本条适用范围与共同条件", "养老服务设施", "", "符合国家和自治区规定的建设标准和设计规范", .duty⟩
theorem rule_9d2660b36a4d_15 (e : Evidence) :
    review check_9d2660b36a4d_15 e = outcome check_9d2660b36a4d_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_9d2660b36a4d_15.context = .yes ∧ e.party check_9d2660b36a4d_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9d2660b36a4d_15.action = .yes ∧ qualification check_9d2660b36a4d_15 e = .yes :=
  review_iff check_9d2660b36a4d_15 e
example : tests check_9d2660b36a4d_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199855cba019993319f091ca7
原文节选
第十二条（节选）　县级以上人民政府及其有关部门应当支持种业重大科技基础设施建设，
首项明确行为的履行义务
-/
def check_d4664004c6ae_12 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府及其有关部门", "", "支持种业重大科技基础设施建设", .duty⟩
theorem rule_d4664004c6ae_12 (e : Evidence) :
    review check_d4664004c6ae_12 e = outcome check_d4664004c6ae_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4664004c6ae_12.context = .yes ∧ e.party check_d4664004c6ae_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4664004c6ae_12.action = .yes ∧ qualification check_d4664004c6ae_12 e = .yes :=
  review_iff check_d4664004c6ae_12 e
example : tests check_d4664004c6ae_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199855cba019993319f091ca7
原文节选
第二十五条（节选）　承印种子包装物、标签的企业和个人，应当验证委托印制者的种子生产经营许可证以及与需要印制内容相关的证件和证明，
首项明确行为的履行义务
-/
def check_d4664004c6ae_25 : Rule :=
  ⟨"承印种子包装物、标签的企业和个人，", "本分句依上下文确定的适用主体", "", "验证委托印制者的种子生产经营许可证以及与需要印制内容相关的证件和证明", .duty⟩
theorem rule_d4664004c6ae_25 (e : Evidence) :
    review check_d4664004c6ae_25 e = outcome check_d4664004c6ae_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4664004c6ae_25.context = .yes ∧ e.party check_d4664004c6ae_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4664004c6ae_25.action = .yes ∧ qualification check_d4664004c6ae_25 e = .yes :=
  review_iff check_d4664004c6ae_25 e
example : tests check_d4664004c6ae_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区农村集体经济承包合同管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b4f580a28
原文节选
第九条（节选）　发包的项目、方式和承包的指标、期限、方式，应当经农村集体经济组织成员大会或者成员代表会议讨论决定，
首项明确行为的履行义务
-/
def check_3b4bc875ad85_9 : Rule :=
  ⟨"发包的项目、方式和承包的指标、期限、方式，", "本分句依上下文确定的适用主体", "", "经农村集体经济组织成员大会或者成员代表会议讨论决定", .duty⟩
theorem rule_3b4bc875ad85_9 (e : Evidence) :
    review check_3b4bc875ad85_9 e = outcome check_3b4bc875ad85_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_3b4bc875ad85_9.context = .yes ∧ e.party check_3b4bc875ad85_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3b4bc875ad85_9.action = .yes ∧ qualification check_3b4bc875ad85_9 e = .yes :=
  review_iff check_3b4bc875ad85_9 e
example : tests check_3b4bc875ad85_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区农村集体经济承包合同管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b4f580a28
原文节选
第二十条（节选）　因变更或者解除承包合同使对方遭受损失的，应当负责赔偿，
首项明确行为的履行义务
-/
def check_3b4bc875ad85_20 : Rule :=
  ⟨"因变更或者解除承包合同使对方遭受损失的，", "本分句依上下文确定的适用主体", "", "负责赔偿", .duty⟩
theorem rule_3b4bc875ad85_20 (e : Evidence) :
    review check_3b4bc875ad85_20 e = outcome check_3b4bc875ad85_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_3b4bc875ad85_20.context = .yes ∧ e.party check_3b4bc875ad85_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3b4bc875ad85_20.action = .yes ∧ qualification check_3b4bc875ad85_20 e = .yes :=
  review_iff check_3b4bc875ad85_20 e
example : tests check_3b4bc875ad85_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff1fb1c7c3d4f
原文节选
第三十条（节选）　县级以上人民政府市场监督管理部门应当加强对食用动物产品的食品安全日常监管，
首项明确行为的履行义务
-/
def check_3e6731c08208_30 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府市场监督管理部门", "", "加强对食用动物产品的食品安全日常监管", .duty⟩
theorem rule_3e6731c08208_30 (e : Evidence) :
    review check_3e6731c08208_30 e = outcome check_3e6731c08208_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_3e6731c08208_30.context = .yes ∧ e.party check_3e6731c08208_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3e6731c08208_30.action = .yes ∧ qualification check_3e6731c08208_30 e = .yes :=
  review_iff check_3e6731c08208_30 e
example : tests check_3e6731c08208_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a16650eed021d4
原文节选
第十七条（节选）　工会、共产主义青年团、妇女联合会、残疾人联合会等人民团体应当利用维权服务热线、基层维权站点、网络等公共服务平台，
首项明确行为的履行义务
-/
def check_4857007dc93b_17 : Rule :=
  ⟨"工会、共产主义青年团、妇女联合会、残疾人联合会等人民团体", "本分句依上下文确定的适用主体", "", "利用维权服务热线、基层维权站点、网络等公共服务平台", .duty⟩
theorem rule_4857007dc93b_17 (e : Evidence) :
    review check_4857007dc93b_17 e = outcome check_4857007dc93b_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_4857007dc93b_17.context = .yes ∧ e.party check_4857007dc93b_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4857007dc93b_17.action = .yes ∧ qualification check_4857007dc93b_17 e = .yes :=
  review_iff check_4857007dc93b_17 e
example : tests check_4857007dc93b_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a16650eed021d4
原文节选
第二十条（节选）　县级以上人民政府负责妇女儿童工作的机构应当组织公安、民政、司法行政、教育、卫生健康等部门，
首项明确行为的履行义务
-/
def check_4857007dc93b_20 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府负责妇女儿童工作的机构", "", "组织公安、民政、司法行政、教育、卫生健康等部门", .duty⟩
theorem rule_4857007dc93b_20 (e : Evidence) :
    review check_4857007dc93b_20 e = outcome check_4857007dc93b_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_4857007dc93b_20.context = .yes ∧ e.party check_4857007dc93b_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4857007dc93b_20.action = .yes ∧ qualification check_4857007dc93b_20 e = .yes :=
  review_iff check_4857007dc93b_20 e
example : tests check_4857007dc93b_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c238f161792
原文节选
第二十五条（节选）　县级以上人民政府农业农村、林业等主管部门应当开展农用地土壤污染防治宣传和技术培训活动，
首项明确行为的履行义务
-/
def check_47c7ed41ecfb_25 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府农业农村、林业等主管部门", "", "开展农用地土壤污染防治宣传和技术培训活动", .duty⟩
theorem rule_47c7ed41ecfb_25 (e : Evidence) :
    review check_47c7ed41ecfb_25 e = outcome check_47c7ed41ecfb_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_47c7ed41ecfb_25.context = .yes ∧ e.party check_47c7ed41ecfb_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_47c7ed41ecfb_25.action = .yes ∧ qualification check_47c7ed41ecfb_25 e = .yes :=
  review_iff check_47c7ed41ecfb_25 e
example : tests check_47c7ed41ecfb_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c238f161792
原文节选
第二十七条（节选）　从事废旧电子产品、电池、车船、轮胎、塑料制品等回收利用活动的单位和个人，应当采取预防土壤污染的措施，
首项明确行为的履行义务
-/
def check_47c7ed41ecfb_27 : Rule :=
  ⟨"从事废旧电子产品、电池、车船、轮胎、塑料制品等回收利用活动的单位和个人，", "本分句依上下文确定的适用主体", "", "采取预防土壤污染的措施", .duty⟩
theorem rule_47c7ed41ecfb_27 (e : Evidence) :
    review check_47c7ed41ecfb_27 e = outcome check_47c7ed41ecfb_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_47c7ed41ecfb_27.context = .yes ∧ e.party check_47c7ed41ecfb_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_47c7ed41ecfb_27.action = .yes ∧ qualification check_47c7ed41ecfb_27 e = .yes :=
  review_iff check_47c7ed41ecfb_27 e
example : tests check_47c7ed41ecfb_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e265e047a5
原文节选
第十六条（节选）　城乡居民建房应当避免进行山体削坡，
首项明确行为的履行义务
-/
def check_092116ffa523_16 : Rule :=
  ⟨"城乡居民建房", "本分句依上下文确定的适用主体", "", "避免进行山体削坡", .duty⟩
theorem rule_092116ffa523_16 (e : Evidence) :
    review check_092116ffa523_16 e = outcome check_092116ffa523_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_092116ffa523_16.context = .yes ∧ e.party check_092116ffa523_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_092116ffa523_16.action = .yes ∧ qualification check_092116ffa523_16 e = .yes :=
  review_iff check_092116ffa523_16 e
example : tests check_092116ffa523_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ea5c1105be9
原文节选
第十一条（节选）　公安机关应当建立健全治安案件调解、道路交通事故损害赔偿争议调解等工作机制，
首项明确行为的履行义务
-/
def check_e482dc81a3c5_11 : Rule :=
  ⟨"本条适用范围与共同条件", "公安机关", "", "建立健全治安案件调解、道路交通事故损害赔偿争议调解等工作机制", .duty⟩
theorem rule_e482dc81a3c5_11 (e : Evidence) :
    review check_e482dc81a3c5_11 e = outcome check_e482dc81a3c5_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_e482dc81a3c5_11.context = .yes ∧ e.party check_e482dc81a3c5_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e482dc81a3c5_11.action = .yes ∧ qualification check_e482dc81a3c5_11 e = .yes :=
  review_iff check_e482dc81a3c5_11 e
example : tests check_e482dc81a3c5_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288f0055454c
原文节选
第二十九条（节选）　公安机关应当加强校园周边治安、交通和消防安全管理，
首项明确行为的履行义务
-/
def check_8874921c0d76_29 : Rule :=
  ⟨"本条适用范围与共同条件", "公安机关", "", "加强校园周边治安、交通和消防安全管理", .duty⟩
theorem rule_8874921c0d76_29 (e : Evidence) :
    review check_8874921c0d76_29 e = outcome check_8874921c0d76_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_8874921c0d76_29.context = .yes ∧ e.party check_8874921c0d76_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8874921c0d76_29.action = .yes ∧ qualification check_8874921c0d76_29 e = .yes :=
  review_iff check_8874921c0d76_29 e
example : tests check_8874921c0d76_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188f52ff905048e
原文节选
第五十九条（节选）　县级以上人民政府有关部门应当定期对本系统、本行业的消防安全工作进行监督检查，
首项明确行为的履行义务
-/
def check_c72ecc48ed37_59 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府有关部门", "定期", "对本系统、本行业的消防安全工作进行监督检查", .duty⟩
theorem rule_c72ecc48ed37_59 (e : Evidence) :
    review check_c72ecc48ed37_59 e = outcome check_c72ecc48ed37_59.mode true ↔ e.sameEvent = true ∧
    e.applies check_c72ecc48ed37_59.context = .yes ∧ e.party check_c72ecc48ed37_59.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c72ecc48ed37_59.action = .yes ∧ qualification check_c72ecc48ed37_59 e = .yes :=
  review_iff check_c72ecc48ed37_59 e
example : tests check_c72ecc48ed37_59 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e273a12161
原文节选
第三十七条（节选）　突发事件发生后，事发地人民政府应当采取措施控制事态发展，
首项明确行为的履行义务
-/
def check_1f21668d2bba_37 : Rule :=
  ⟨"突发事件发生后", "事发地人民政府", "", "采取措施控制事态发展", .duty⟩
theorem rule_1f21668d2bba_37 (e : Evidence) :
    review check_1f21668d2bba_37 e = outcome check_1f21668d2bba_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_1f21668d2bba_37.context = .yes ∧ e.party check_1f21668d2bba_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1f21668d2bba_37.action = .yes ∧ qualification check_1f21668d2bba_37 e = .yes :=
  review_iff check_1f21668d2bba_37 e
example : tests check_1f21668d2bba_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed50019e30bc3
原文节选
第十七条（节选）　县级以上红十字会可以兴办或者参与医疗、康复、养老等与其宗旨相符的公益事业，
首项明确行为的选择办理
-/
def check_bedbd3cbe742_17 : Rule :=
  ⟨"县级以上红十字会", "本分句依上下文确定的适用主体", "", "兴办或者参与医疗、康复、养老等与其宗旨相符的公益事业", .choice⟩
theorem rule_bedbd3cbe742_17 (e : Evidence) :
    review check_bedbd3cbe742_17 e = outcome check_bedbd3cbe742_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_bedbd3cbe742_17.context = .yes ∧ e.party check_bedbd3cbe742_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bedbd3cbe742_17.action = .yes ∧ qualification check_bedbd3cbe742_17 e = .yes :=
  review_iff check_bedbd3cbe742_17 e
example : tests check_bedbd3cbe742_17 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区巴马盘阳河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7cb5516c3
原文节选
第三十条（节选）　巴马盘阳河流域县级人民政府应当鼓励发展生态、有机循环农业，
首项明确行为的履行义务
-/
def check_43f787d9297f_30 : Rule :=
  ⟨"本条适用范围与共同条件", "巴马盘阳河流域县级人民政府", "", "鼓励发展生态、有机循环农业", .duty⟩
theorem rule_43f787d9297f_30 (e : Evidence) :
    review check_43f787d9297f_30 e = outcome check_43f787d9297f_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_43f787d9297f_30.context = .yes ∧ e.party check_43f787d9297f_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_43f787d9297f_30.action = .yes ∧ qualification check_43f787d9297f_30 e = .yes :=
  review_iff check_43f787d9297f_30 e
example : tests check_43f787d9297f_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb523e50b224a
原文节选
第三十一条（节选）　发生合同纠纷时，当事人可以通过协商解决，
首项明确行为的选择办理
-/
def check_6dcfe50c32d3_31 : Rule :=
  ⟨"发生合同纠纷时", "当事人", "", "通过协商解决", .choice⟩
theorem rule_6dcfe50c32d3_31 (e : Evidence) :
    review check_6dcfe50c32d3_31 e = outcome check_6dcfe50c32d3_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_6dcfe50c32d3_31.context = .yes ∧ e.party check_6dcfe50c32d3_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6dcfe50c32d3_31.action = .yes ∧ qualification check_6dcfe50c32d3_31 e = .yes :=
  review_iff check_6dcfe50c32d3_31 e
example : tests check_6dcfe50c32d3_31 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb50f14b020cd
原文节选
第二十四条（节选）　工程勘察设计文件必须由具有工程勘察、工程设计资质的单位进行编制，
首项明确行为的履行义务
-/
def check_992dd5d68951_24 : Rule :=
  ⟨"本条适用范围与共同条件", "工程勘察设计文件", "", "由具有工程勘察、工程设计资质的单位进行编制", .duty⟩
theorem rule_992dd5d68951_24 (e : Evidence) :
    review check_992dd5d68951_24 e = outcome check_992dd5d68951_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_992dd5d68951_24.context = .yes ∧ e.party check_992dd5d68951_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_992dd5d68951_24.action = .yes ∧ qualification check_992dd5d68951_24 e = .yes :=
  review_iff check_992dd5d68951_24 e
example : tests check_992dd5d68951_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区开发区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174443a6e4602b6
原文节选
第四十四条（节选）　开发区管理机构对权限范围内的审批事项，应当简化审批流程，
首项明确行为的履行义务
-/
def check_be749c895b3d_44 : Rule :=
  ⟨"开发区管理机构对权限范围内的审批事项，", "本分句依上下文确定的适用主体", "", "简化审批流程", .duty⟩
theorem rule_be749c895b3d_44 (e : Evidence) :
    review check_be749c895b3d_44 e = outcome check_be749c895b3d_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_be749c895b3d_44.context = .yes ∧ e.party check_be749c895b3d_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_be749c895b3d_44.action = .yes ∧ qualification check_be749c895b3d_44 e = .yes :=
  review_iff check_be749c895b3d_44 e
example : tests check_be749c895b3d_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0096fd437b00
原文节选
第八条（节选）　县级以上人民政府兵役机关和教育、人力资源社会保障等有关部门以及共青团应当指导、支持和协调普通高等学校、技师学院、高级技工学校建立兵员预征预储工作机制，
首项明确行为的履行义务
-/
def check_e77a4d17dba5_8 : Rule :=
  ⟨"县级以上人民政府兵役机关和教育、人力资源社会保障等有关部门以及共青团", "本分句依上下文确定的适用主体", "", "指导、支持和协调普通高等学校、技师学院、高级技工学校建立兵员预征预储工作机制", .duty⟩
theorem rule_e77a4d17dba5_8 (e : Evidence) :
    review check_e77a4d17dba5_8 e = outcome check_e77a4d17dba5_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_e77a4d17dba5_8.context = .yes ∧ e.party check_e77a4d17dba5_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e77a4d17dba5_8.action = .yes ∧ qualification check_e77a4d17dba5_8 e = .yes :=
  review_iff check_e77a4d17dba5_8 e
example : tests check_e77a4d17dba5_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a3a49eade0769
原文节选
第十七条（节选）　自治区人民政府无线电主管部门应当依法定期对使用无线电频率，
首项明确行为的履行义务
-/
def check_1b91ffc9bf2c_17 : Rule :=
  ⟨"本条适用范围与共同条件", "自治区人民政府无线电主管部门", "依法", "定期对使用无线电频率", .duty⟩
theorem rule_1b91ffc9bf2c_17 (e : Evidence) :
    review check_1b91ffc9bf2c_17 e = outcome check_1b91ffc9bf2c_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_1b91ffc9bf2c_17.context = .yes ∧ e.party check_1b91ffc9bf2c_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1b91ffc9bf2c_17.action = .yes ∧ qualification check_1b91ffc9bf2c_17 e = .yes :=
  review_iff check_1b91ffc9bf2c_17 e
example : tests check_1b91ffc9bf2c_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广西壮族自治区柑橘黄龙病防控规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e01cdf42a06a6
原文节选
第七条（节选）　柑橘产区县级以上人民政府应当制定本行政区域内的柑橘产业发展规划，
首项明确行为的履行义务
-/
def check_869e5ca53212_7 : Rule :=
  ⟨"本条适用范围与共同条件", "柑橘产区县级以上人民政府", "", "制定本行政区域内的柑橘产业发展规划", .duty⟩
theorem rule_869e5ca53212_7 (e : Evidence) :
    review check_869e5ca53212_7 e = outcome check_869e5ca53212_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_869e5ca53212_7.context = .yes ∧ e.party check_869e5ca53212_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_869e5ca53212_7.action = .yes ∧ qualification check_869e5ca53212_7 e = .yes :=
  review_iff check_869e5ca53212_7 e
example : tests check_869e5ca53212_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区柑橘黄龙病防控规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e01cdf42a06a6
原文节选
第十条（节选）　自治区人民政府和柑橘产区设区的市、县级人民政府应当制定政策措施，
首项明确行为的履行义务
-/
def check_869e5ca53212_10 : Rule :=
  ⟨"本条适用范围与共同条件", "自治区人民政府和柑橘产区设区的市、县级人民政府", "", "制定政策措施", .duty⟩
theorem rule_869e5ca53212_10 (e : Evidence) :
    review check_869e5ca53212_10 e = outcome check_869e5ca53212_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_869e5ca53212_10.context = .yes ∧ e.party check_869e5ca53212_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_869e5ca53212_10.action = .yes ∧ qualification check_869e5ca53212_10 e = .yes :=
  review_iff check_869e5ca53212_10 e
example : tests check_869e5ca53212_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dda6841c6e
原文节选
第三十六条（节选）　森林火灾扑灭后，火灾发生地乡镇人民政府、街道办事处、村（居）民委员会以及森林、林木、林地的经营单位和个人应当协助火灾扑救队伍清理余火，
首项明确行为的履行义务
-/
def check_5b45c14116b7_36 : Rule :=
  ⟨"森林火灾扑灭后", "火灾发生地乡镇人民政府、街道办事处、村（居）民委员会以及森林、林木、林地的经营单位和个人", "", "协助火灾扑救队伍清理余火", .duty⟩
theorem rule_5b45c14116b7_36 (e : Evidence) :
    review check_5b45c14116b7_36 e = outcome check_5b45c14116b7_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_5b45c14116b7_36.context = .yes ∧ e.party check_5b45c14116b7_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5b45c14116b7_36.action = .yes ∧ qualification check_5b45c14116b7_36 e = .yes :=
  review_iff check_5b45c14116b7_36 e
example : tests check_5b45c14116b7_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb13c187e5ea6
原文节选
第十九条（节选）　沿海县级以上人民政府海洋行政主管部门应当会同环境保护、渔业、林业等行政主管部门，
首项明确行为的履行义务
-/
def check_14f0bb271a82_19 : Rule :=
  ⟨"本条适用范围与共同条件", "沿海县级以上人民政府海洋行政主管部门", "", "会同环境保护、渔业、林业等行政主管部门", .duty⟩
theorem rule_14f0bb271a82_19 (e : Evidence) :
    review check_14f0bb271a82_19 e = outcome check_14f0bb271a82_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_14f0bb271a82_19.context = .yes ∧ e.party check_14f0bb271a82_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_14f0bb271a82_19.action = .yes ∧ qualification check_14f0bb271a82_19 e = .yes :=
  review_iff check_14f0bb271a82_19 e
example : tests check_14f0bb271a82_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e75d022689
原文节选
第十五条（节选）　湿地保护规划应当根据湿地类型、保护范围、生态功能和水资源、野生生物资源状况等科学合理编制，
首项明确行为的履行义务
-/
def check_36065208b626_15 : Rule :=
  ⟨"本条适用范围与共同条件", "湿地保护规划", "", "根据湿地类型、保护范围、生态功能和水资源、野生生物资源状况等科学合理编制", .duty⟩
theorem rule_36065208b626_15 (e : Evidence) :
    review check_36065208b626_15 e = outcome check_36065208b626_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_36065208b626_15.context = .yes ∧ e.party check_36065208b626_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_36065208b626_15.action = .yes ∧ qualification check_36065208b626_15 e = .yes :=
  review_iff check_36065208b626_15 e
example : tests check_36065208b626_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca9d17d30351
原文节选
第五十二条（节选）　从事病媒生物预防控制的社会服务机构和个人应当依法提供符合质量安全要求、收费合理的病媒生物预防控制服务，
首项明确行为的履行义务
-/
def check_ffdad61ffdf1_52 : Rule :=
  ⟨"本条适用范围与共同条件", "从事病媒生物预防控制的社会服务机构和个人", "依法", "提供符合质量安全要求、收费合理的病媒生物预防控制服务", .duty⟩
theorem rule_ffdad61ffdf1_52 (e : Evidence) :
    review check_ffdad61ffdf1_52 e = outcome check_ffdad61ffdf1_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_ffdad61ffdf1_52.context = .yes ∧ e.party check_ffdad61ffdf1_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ffdad61ffdf1_52.action = .yes ∧ qualification check_ffdad61ffdf1_52 e = .yes :=
  review_iff check_ffdad61ffdf1_52 e
example : tests check_ffdad61ffdf1_52 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广西壮族自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b8119a4d93
原文节选
第三十二条（节选）　引进国外生物物种应当按照国家有关规定进行环境影响论证或者安全评估，
首项明确行为的履行义务
-/
def check_bb557d6e4999_32 : Rule :=
  ⟨"引进国外生物物种", "本分句依上下文确定的适用主体", "", "按照国家有关规定进行环境影响论证或者安全评估", .duty⟩
theorem rule_bb557d6e4999_32 (e : Evidence) :
    review check_bb557d6e4999_32 e = outcome check_bb557d6e4999_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_bb557d6e4999_32.context = .yes ∧ e.party check_bb557d6e4999_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bb557d6e4999_32.action = .yes ∧ qualification check_bb557d6e4999_32 e = .yes :=
  review_iff check_bb557d6e4999_32 e
example : tests check_bb557d6e4999_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5ad28a72cab
原文节选
第三十七条（节选）　勘查、开采矿产资源，应当妥善处理生产中的废水、废渣和废矿，
首项明确行为的履行义务
-/
def check_965f39e06827_37 : Rule :=
  ⟨"勘查、开采矿产资源，", "本分句依上下文确定的适用主体", "", "妥善处理生产中的废水、废渣和废矿", .duty⟩
theorem rule_965f39e06827_37 (e : Evidence) :
    review check_965f39e06827_37 e = outcome check_965f39e06827_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_965f39e06827_37.context = .yes ∧ e.party check_965f39e06827_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_965f39e06827_37.action = .yes ∧ qualification check_965f39e06827_37 e = .yes :=
  review_iff check_965f39e06827_37 e
example : tests check_965f39e06827_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854d12c1443
原文节选
第二十三条（节选）　机关、团体、企业事业单位和其他组织应当建立健全内部管理制度，
首项明确行为的履行义务
-/
def check_64d571494e35_23 : Rule :=
  ⟨"本条适用范围与共同条件", "机关、团体、企业事业单位和其他组织", "", "建立健全内部管理制度", .duty⟩
theorem rule_64d571494e35_23 (e : Evidence) :
    review check_64d571494e35_23 e = outcome check_64d571494e35_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_64d571494e35_23.context = .yes ∧ e.party check_64d571494e35_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_64d571494e35_23.action = .yes ∧ qualification check_64d571494e35_23 e = .yes :=
  review_iff check_64d571494e35_23 e
example : tests check_64d571494e35_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区禁止非医学需要鉴定胎儿性别和选择性别人工终止妊娠的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127debd031d89
原文节选
第十五条（节选）　医疗保健机构或者计划生育技术服务机构等机构使用超声诊断仪等具有鉴定胎儿性别功能设备的，应当建立健全相关管理制度，
首项明确行为的履行义务
-/
def check_ff5086ee6d4a_15 : Rule :=
  ⟨"医疗保健机构或者计划生育技术服务机构等机构使用超声诊断仪等具有鉴定胎儿性别功能设备的，", "本分句依上下文确定的适用主体", "", "建立健全相关管理制度", .duty⟩
theorem rule_ff5086ee6d4a_15 (e : Evidence) :
    review check_ff5086ee6d4a_15 e = outcome check_ff5086ee6d4a_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_ff5086ee6d4a_15.context = .yes ∧ e.party check_ff5086ee6d4a_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ff5086ee6d4a_15.action = .yes ∧ qualification check_ff5086ee6d4a_15 e = .yes :=
  review_iff check_ff5086ee6d4a_15 e
example : tests check_ff5086ee6d4a_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019023dfb7804030
原文节选
第二十五条（节选）　公安、发展改革、工业和信息化、司法行政、交通运输、农业农村、林业、商务、卫生健康、药品监督管理、市场监督管理、生态环境、应急管理、体育、邮政管理、海关等有关部门和单位，应当建立健全协作机制，
首项明确行为的履行义务
-/
def check_fc4f32a08667_25 : Rule :=
  ⟨"公安、发展改革、工业和信息化、司法行政、交通运输、农业农村、林业、商务、卫生健康、药品监督管理、市场监督管理、生态环境、应急管理、体育、邮政管理、海关等有关部门和单位，", "本分句依上下文确定的适用主体", "", "建立健全协作机制", .duty⟩
theorem rule_fc4f32a08667_25 (e : Evidence) :
    review check_fc4f32a08667_25 e = outcome check_fc4f32a08667_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc4f32a08667_25.context = .yes ∧ e.party check_fc4f32a08667_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc4f32a08667_25.action = .yes ∧ qualification check_fc4f32a08667_25 e = .yes :=
  review_iff check_fc4f32a08667_25 e
example : tests check_fc4f32a08667_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019023dfb7804030
原文节选
第二十九条（节选）　邮政、快递、物流、仓储等企业应当建立健全禁毒管理制度，
首项明确行为的履行义务
-/
def check_fc4f32a08667_29 : Rule :=
  ⟨"本条适用范围与共同条件", "邮政、快递、物流、仓储等企业", "", "建立健全禁毒管理制度", .duty⟩
theorem rule_fc4f32a08667_29 (e : Evidence) :
    review check_fc4f32a08667_29 e = outcome check_fc4f32a08667_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc4f32a08667_29.context = .yes ∧ e.party check_fc4f32a08667_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc4f32a08667_29.action = .yes ∧ qualification check_fc4f32a08667_29 e = .yes :=
  review_iff check_fc4f32a08667_29 e
example : tests check_fc4f32a08667_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019023dfb7804030
原文节选
第三十八条（节选）　海关、移民管理等机构应当依法加强对出入境人员、物品、货物及运输工具的检查，
首项明确行为的履行义务
-/
def check_fc4f32a08667_38 : Rule :=
  ⟨"本条适用范围与共同条件", "海关、移民管理等机构", "依法", "加强对出入境人员、物品、货物及运输工具的检查", .duty⟩
theorem rule_fc4f32a08667_38 (e : Evidence) :
    review check_fc4f32a08667_38 e = outcome check_fc4f32a08667_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc4f32a08667_38.context = .yes ∧ e.party check_fc4f32a08667_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc4f32a08667_38.action = .yes ∧ qualification check_fc4f32a08667_38 e = .yes :=
  review_iff check_fc4f32a08667_38 e
example : tests check_fc4f32a08667_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广西壮族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019023dfb7804030
原文节选
第四十八条（节选）　县级以上人民政府卫生健康主管部门应当会同公安、药品监督管理部门，
首项明确行为的履行义务
-/
def check_fc4f32a08667_48 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府卫生健康主管部门", "", "会同公安、药品监督管理部门", .duty⟩
theorem rule_fc4f32a08667_48 (e : Evidence) :
    review check_fc4f32a08667_48 e = outcome check_fc4f32a08667_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc4f32a08667_48.context = .yes ∧ e.party check_fc4f32a08667_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc4f32a08667_48.action = .yes ∧ qualification check_fc4f32a08667_48 e = .yes :=
  review_iff check_fc4f32a08667_48 e
example : tests check_fc4f32a08667_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第六十一条（节选）　自治区人民政府及其有关部门应当推动实施跨境跨区域科技创新合作项目，
首项明确行为的履行义务
-/
def check_54b7a84fb807_61 : Rule :=
  ⟨"本条适用范围与共同条件", "自治区人民政府及其有关部门", "", "推动实施跨境跨区域科技创新合作项目", .duty⟩
theorem rule_54b7a84fb807_61 (e : Evidence) :
    review check_54b7a84fb807_61 e = outcome check_54b7a84fb807_61.mode true ↔ e.sameEvent = true ∧
    e.applies check_54b7a84fb807_61.context = .yes ∧ e.party check_54b7a84fb807_61.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_54b7a84fb807_61.action = .yes ∧ qualification check_54b7a84fb807_61 e = .yes :=
  review_iff check_54b7a84fb807_61 e
example : tests check_54b7a84fb807_61 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第六十二条（节选）　县级以上人民政府及其有关部门应当推进高新技术产业招商和科技并购，
首项明确行为的履行义务
-/
def check_54b7a84fb807_62 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府及其有关部门", "", "推进高新技术产业招商和科技并购", .duty⟩
theorem rule_54b7a84fb807_62 (e : Evidence) :
    review check_54b7a84fb807_62 e = outcome check_54b7a84fb807_62.mode true ↔ e.sameEvent = true ∧
    e.applies check_54b7a84fb807_62.context = .yes ∧ e.party check_54b7a84fb807_62.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_54b7a84fb807_62.action = .yes ∧ qualification check_54b7a84fb807_62 e = .yes :=
  review_iff check_54b7a84fb807_62 e
example : tests check_54b7a84fb807_62 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第八十三条（节选）　县级以上人民政府应当完善科技攻关项目的立项、组织和管理方式，
首项明确行为的履行义务
-/
def check_54b7a84fb807_83 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府", "", "完善科技攻关项目的立项、组织和管理方式", .duty⟩
theorem rule_54b7a84fb807_83 (e : Evidence) :
    review check_54b7a84fb807_83 e = outcome check_54b7a84fb807_83.mode true ↔ e.sameEvent = true ∧
    e.applies check_54b7a84fb807_83.context = .yes ∧ e.party check_54b7a84fb807_83.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_54b7a84fb807_83.action = .yes ∧ qualification check_54b7a84fb807_83 e = .yes :=
  review_iff check_54b7a84fb807_83 e
example : tests check_54b7a84fb807_83 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0a3fead4a71
原文节选
第十九条（节选）　县级以上人民政府公安、卫生健康、司法行政和市场监督管理等部门应当相互配合，
首项明确行为的履行义务
-/
def check_6bd0c9510954_19 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府公安、卫生健康、司法行政和市场监督管理等部门", "", "相互配合", .duty⟩
theorem rule_6bd0c9510954_19 (e : Evidence) :
    review check_6bd0c9510954_19 e = outcome check_6bd0c9510954_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_6bd0c9510954_19.context = .yes ∧ e.party check_6bd0c9510954_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6bd0c9510954_19.action = .yes ∧ qualification check_6bd0c9510954_19 e = .yes :=
  review_iff check_6bd0c9510954_19 e
example : tests check_6bd0c9510954_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0a3fead4a71
原文节选
第二十六条（节选）　县级以上人民政府卫生健康、公安、司法行政部门以及医疗卫生机构、相关科研机构应当制定本部门或者单位的艾滋病职业暴露应急预案，
首项明确行为的履行义务
-/
def check_6bd0c9510954_26 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府卫生健康、公安、司法行政部门以及医疗卫生机构、相关科研机构", "", "制定本部门或者单位的艾滋病职业暴露应急预案", .duty⟩
theorem rule_6bd0c9510954_26 (e : Evidence) :
    review check_6bd0c9510954_26 e = outcome check_6bd0c9510954_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_6bd0c9510954_26.context = .yes ∧ e.party check_6bd0c9510954_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6bd0c9510954_26.action = .yes ∧ qualification check_6bd0c9510954_26 e = .yes :=
  review_iff check_6bd0c9510954_26 e
example : tests check_6bd0c9510954_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区边防治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cabf073f8
原文节选
第二十五条（节选）　年满十六周岁的出海生产作业渔民、船员，应当按照国家规定向船籍港或者船舶所在地公安派出所办理出海渔民、船员备案，
首项明确行为的履行义务
-/
def check_a3235f4120e7_25 : Rule :=
  ⟨"年满十六周岁的出海生产作业渔民、船员，", "本分句依上下文确定的适用主体", "", "按照国家规定向船籍港或者船舶所在地公安派出所办理出海渔民、船员备案", .duty⟩
theorem rule_a3235f4120e7_25 (e : Evidence) :
    review check_a3235f4120e7_25 e = outcome check_a3235f4120e7_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_a3235f4120e7_25.context = .yes ∧ e.party check_a3235f4120e7_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a3235f4120e7_25.action = .yes ∧ qualification check_a3235f4120e7_25 e = .yes :=
  review_iff check_a3235f4120e7_25 e
example : tests check_a3235f4120e7_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074ff47d38b1
原文节选
第二十八条（节选）　道路运输车辆综合性能检测机构应当按照国家有关检测技术标准对客运货运汽车进行检测，
首项明确行为的履行义务
-/
def check_80f6237fcd7d_28 : Rule :=
  ⟨"本条适用范围与共同条件", "道路运输车辆综合性能检测机构", "", "按照国家有关检测技术标准对客运货运汽车进行检测", .duty⟩
theorem rule_80f6237fcd7d_28 (e : Evidence) :
    review check_80f6237fcd7d_28 e = outcome check_80f6237fcd7d_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_80f6237fcd7d_28.context = .yes ∧ e.party check_80f6237fcd7d_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_80f6237fcd7d_28.action = .yes ∧ qualification check_80f6237fcd7d_28 e = .yes :=
  review_iff check_80f6237fcd7d_28 e
example : tests check_80f6237fcd7d_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb4b372ae1
原文节选
第四十五条（节选）　县级以上人民政府可以根据当地非物质文化遗产保护的实际需要安排专项经费，
首项明确行为的选择办理
-/
def check_f7666d3403b1_45 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府", "", "根据当地非物质文化遗产保护的实际需要安排专项经费", .choice⟩
theorem rule_f7666d3403b1_45 (e : Evidence) :
    review check_f7666d3403b1_45 e = outcome check_f7666d3403b1_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_f7666d3403b1_45.context = .yes ∧ e.party check_f7666d3403b1_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f7666d3403b1_45.action = .yes ∧ qualification check_f7666d3403b1_45 e = .yes :=
  review_iff check_f7666d3403b1_45 e
example : tests check_f7666d3403b1_45 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a8fef0970
原文节选
第十三条（节选）　用电检查人员在检查中发现用户有窃电行为或者窃电嫌疑的，有权制止和保护现场，
首项明确行为的行使权利
-/
def check_e38e2c5daf31_13 : Rule :=
  ⟨"用电检查人员在检查中发现用户有窃电行为或者窃电嫌疑的，", "本分句依上下文确定的适用主体", "", "制止和保护现场", .right⟩
theorem rule_e38e2c5daf31_13 (e : Evidence) :
    review check_e38e2c5daf31_13 e = outcome check_e38e2c5daf31_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_e38e2c5daf31_13.context = .yes ∧ e.party check_e38e2c5daf31_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e38e2c5daf31_13.action = .yes ∧ qualification check_e38e2c5daf31_13 e = .yes :=
  review_iff check_e38e2c5daf31_13 e
example : tests check_e38e2c5daf31_13 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《广西壮族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a17666aa50f60
原文节选
第三十六条（节选）　公安机关、人民检察院、人民法院、司法行政部门应当确定专门机构或者指定专门人员办理未成年人刑事案件或者开展涉及未成年人的社区矫正工作，
首项明确行为的履行义务
-/
def check_7fb4ee274020_36 : Rule :=
  ⟨"本条适用范围与共同条件", "公安机关、人民检察院、人民法院、司法行政部门", "", "确定专门机构或者指定专门人员办理未成年人刑事案件或者开展涉及未成年人的社区矫正工作", .duty⟩
theorem rule_7fb4ee274020_36 (e : Evidence) :
    review check_7fb4ee274020_36 e = outcome check_7fb4ee274020_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_7fb4ee274020_36.context = .yes ∧ e.party check_7fb4ee274020_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7fb4ee274020_36.action = .yes ∧ qualification check_7fb4ee274020_36 e = .yes :=
  review_iff check_7fb4ee274020_36 e
example : tests check_7fb4ee274020_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
