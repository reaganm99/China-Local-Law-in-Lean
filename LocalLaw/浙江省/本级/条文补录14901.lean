import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《浙江省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4b1171008a8
原文节选
第二十九条（节选）　事业单位可以按照国家和省有关规定，安排一定数量的岗位面向优秀辅警公开招聘。
明示主体的整句选择办理
-/
def check_27ae4f0e088d_29 : Rule :=
  ⟨"事业单位", "事业单位", "", "按照国家和省有关规定，安排一定数量的岗位面向优秀辅警公开招聘", .choice⟩
theorem rule_27ae4f0e088d_29 (e : Evidence) :
    review check_27ae4f0e088d_29 e = outcome check_27ae4f0e088d_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_27ae4f0e088d_29.context = .yes ∧ e.party check_27ae4f0e088d_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_27ae4f0e088d_29.action = .yes ∧ qualification check_27ae4f0e088d_29 e = .yes :=
  review_iff check_27ae4f0e088d_29 e
example : tests check_27ae4f0e088d_29 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《浙江省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06530e1081c3f
原文节选
第十七条（节选）　省生态环境主管部门应当会同省住房城乡建设、农业农村、卫生健康、交通运输、商务等主管部门，通过省固体废物治理系统公布并动态调整固体废物收集、贮存、运输、利用、处置单位名录，提供有关法律、法规、政策、标准查询服务和固体废物收集、贮存、运输、利用、处置供需信息发布服务，畅通固体废物利用、处置渠道。
明示主体的整句履行义务
-/
def check_309bb9be6370_17 : Rule :=
  ⟨"省生态环境主管部门", "省生态环境主管部门", "", "会同省住房城乡建设、农业农村、卫生健康、交通运输、商务等主管部门，通过省固体废物治理系统公布并动态调整固体废物收集、贮存、运输、利用、处置单位名录，提供有关法律、法规、政策、标准查询服务和固体废物收集、贮存、运输、利用、处置供需信息发布服务，畅通固体废物利用、处置渠道", .duty⟩
theorem rule_309bb9be6370_17 (e : Evidence) :
    review check_309bb9be6370_17 e = outcome check_309bb9be6370_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_309bb9be6370_17.context = .yes ∧ e.party check_309bb9be6370_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_309bb9be6370_17.action = .yes ∧ qualification check_309bb9be6370_17 e = .yes :=
  review_iff check_309bb9be6370_17 e
example : tests check_309bb9be6370_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06530e1081c3f
原文节选
第三十七条（节选）　环境卫生主管部门应当会同公安机关交通管理、交通运输等主管部门对建筑垃圾的运输时间、运输线路、核定载重、核定装卸点等实施监督管理。
明示主体的整句履行义务
-/
def check_309bb9be6370_37 : Rule :=
  ⟨"环境卫生主管部门", "环境卫生主管部门", "", "会同公安机关交通管理、交通运输等主管部门对建筑垃圾的运输时间、运输线路、核定载重、核定装卸点等实施监督管理", .duty⟩
theorem rule_309bb9be6370_37 (e : Evidence) :
    review check_309bb9be6370_37 e = outcome check_309bb9be6370_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_309bb9be6370_37.context = .yes ∧ e.party check_309bb9be6370_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_309bb9be6370_37.action = .yes ∧ qualification check_309bb9be6370_37 e = .yes :=
  review_iff check_309bb9be6370_37 e
example : tests check_309bb9be6370_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7bff33848
原文节选
第十二条（节选）　城乡规划组织编制机关应当将规划区地质灾害危险性评估报告及时向社会公布，并为建设单位或者个人查询提供服务。
明示主体的整句履行义务
-/
def check_ae19cd47572f_12 : Rule :=
  ⟨"城乡规划组织编制机关", "城乡规划组织编制机关", "", "将规划区地质灾害危险性评估报告及时向社会公布，并为建设单位或者个人查询提供服务", .duty⟩
theorem rule_ae19cd47572f_12 (e : Evidence) :
    review check_ae19cd47572f_12 e = outcome check_ae19cd47572f_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_ae19cd47572f_12.context = .yes ∧ e.party check_ae19cd47572f_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ae19cd47572f_12.action = .yes ∧ qualification check_ae19cd47572f_12 e = .yes :=
  review_iff check_ae19cd47572f_12 e
example : tests check_ae19cd47572f_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省实施《中华人民共和国反电信网络诈骗法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a14e6a3c845a1
原文节选
第三十二条（节选）　公安机关应当会同金融、电信、网信等部门，组织电信业务经营者、银行业金融机构、非银行支付机构、互联网服务提供者等建立健全预警劝阻系统，对预警发现的潜在被害人，根据情况及时采取相应劝阻措施。
明示主体的整句履行义务
-/
def check_45d0e196758b_32 : Rule :=
  ⟨"公安机关", "公安机关", "", "会同金融、电信、网信等部门，组织电信业务经营者、银行业金融机构、非银行支付机构、互联网服务提供者等建立健全预警劝阻系统，对预警发现的潜在被害人，根据情况及时采取相应劝阻措施", .duty⟩
theorem rule_45d0e196758b_32 (e : Evidence) :
    review check_45d0e196758b_32 e = outcome check_45d0e196758b_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_45d0e196758b_32.context = .yes ∧ e.party check_45d0e196758b_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_45d0e196758b_32.action = .yes ∧ qualification check_45d0e196758b_32 e = .yes :=
  review_iff check_45d0e196758b_32 e
example : tests check_45d0e196758b_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa
原文节选
第二十六条（节选）　公安机关交通管理部门应当为单位和个人查询驾驶安全信息提供便利。
明示主体的整句履行义务
-/
def check_8466f6c8c5a3_26 : Rule :=
  ⟨"公安机关交通管理部门", "公安机关交通管理部门", "", "为单位和个人查询驾驶安全信息提供便利", .duty⟩
theorem rule_8466f6c8c5a3_26 (e : Evidence) :
    review check_8466f6c8c5a3_26 e = outcome check_8466f6c8c5a3_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_8466f6c8c5a3_26.context = .yes ∧ e.party check_8466f6c8c5a3_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8466f6c8c5a3_26.action = .yes ∧ qualification check_8466f6c8c5a3_26 e = .yes :=
  review_iff check_8466f6c8c5a3_26 e
example : tests check_8466f6c8c5a3_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e01f72e9f0707
原文节选
第二十六条（节选）　承担妇幼保健工作的医疗卫生服务机构应当通过孕妇学校、家庭医生签约和妇幼健康管理服务等，开展公益性早期家庭教育指导。
明示主体的整句履行义务
-/
def check_454992841977_26 : Rule :=
  ⟨"承担妇幼保健工作的医疗卫生服务机构", "承担妇幼保健工作的医疗卫生服务机构", "", "通过孕妇学校、家庭医生签约和妇幼健康管理服务等，开展公益性早期家庭教育指导", .duty⟩
theorem rule_454992841977_26 (e : Evidence) :
    review check_454992841977_26 e = outcome check_454992841977_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_454992841977_26.context = .yes ∧ e.party check_454992841977_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_454992841977_26.action = .yes ∧ qualification check_454992841977_26 e = .yes :=
  review_iff check_454992841977_26 e
example : tests check_454992841977_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128002839416f
原文节选
第二十二条（节选）　县（市、区）公安部门应当对体格检查合格的应征公民外出期间的现实表现情况进行审查。
明示主体的整句履行义务
-/
def check_639556777e20_22 : Rule :=
  ⟨"县（市、区）公安部门", "县（市、区）公安部门", "", "对体格检查合格的应征公民外出期间的现实表现情况进行审查", .duty⟩
theorem rule_639556777e20_22 (e : Evidence) :
    review check_639556777e20_22 e = outcome check_639556777e20_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_639556777e20_22.context = .yes ∧ e.party check_639556777e20_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_639556777e20_22.action = .yes ∧ qualification check_639556777e20_22 e = .yes :=
  review_iff check_639556777e20_22 e
example : tests check_639556777e20_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d410eff2848
原文节选
第四十二条（节选）　档案主管部门应当对重大战略、重大工程、重大项目、重大活动、突发事件以及涉及区划调整、机构变动、国有资产产权变动的相关档案的管理，以及其他重要档案工作，进行重点检查。
明示主体的整句履行义务
-/
def check_d499ecdbddb1_42 : Rule :=
  ⟨"档案主管部门", "档案主管部门", "", "对重大战略、重大工程、重大项目、重大活动、突发事件以及涉及区划调整、机构变动、国有资产产权变动的相关档案的管理，以及其他重要档案工作，进行重点检查", .duty⟩
theorem rule_d499ecdbddb1_42 (e : Evidence) :
    review check_d499ecdbddb1_42 e = outcome check_d499ecdbddb1_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_d499ecdbddb1_42.context = .yes ∧ e.party check_d499ecdbddb1_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d499ecdbddb1_42.action = .yes ∧ qualification check_d499ecdbddb1_42 e = .yes :=
  review_iff check_d499ecdbddb1_42 e
example : tests check_d499ecdbddb1_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省森林管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3949137f78
原文节选
第二十八条（节选）　县级以上人民政府可以根据林业执法工作的需要，按有关规定程序报经批准后设立森林公安机构。
明示主体的整句选择办理
-/
def check_1c112990b7c6_28 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "根据林业执法工作的需要，按有关规定程序报经批准后设立森林公安机构", .choice⟩
theorem rule_1c112990b7c6_28 (e : Evidence) :
    review check_1c112990b7c6_28 e = outcome check_1c112990b7c6_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_1c112990b7c6_28.context = .yes ∧ e.party check_1c112990b7c6_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1c112990b7c6_28.action = .yes ∧ qualification check_1c112990b7c6_28 e = .yes :=
  review_iff check_1c112990b7c6_28 e
example : tests check_1c112990b7c6_28 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《浙江省流动人口居住登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a13721974
原文节选
第二十九条（节选）　公安、教育、民政、人力资源社会保障、住房城乡建设、卫生计生等部门应当依托全省统一的流动人口综合信息平台，按照各自职责和权限采集、使用流动人口信息。
明示主体的整句履行义务
-/
def check_cd41d87a21bb_29 : Rule :=
  ⟨"公安、教育、民政、人力资源社会保障、住房城乡建设、卫生计生等部门", "公安、教育、民政、人力资源社会保障、住房城乡建设、卫生计生等部门", "", "依托全省统一的流动人口综合信息平台，按照各自职责和权限采集、使用流动人口信息", .duty⟩
theorem rule_cd41d87a21bb_29 (e : Evidence) :
    review check_cd41d87a21bb_29 e = outcome check_cd41d87a21bb_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_cd41d87a21bb_29.context = .yes ∧ e.party check_cd41d87a21bb_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cd41d87a21bb_29.action = .yes ∧ qualification check_cd41d87a21bb_29 e = .yes :=
  review_iff check_cd41d87a21bb_29 e
example : tests check_cd41d87a21bb_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da39f31eb2ba8
原文节选
第八条（节选）　省消防救援机构应当根据国家有关规定，组织编制全省统一的消防安全标准化管理规范，报省人民政府批准后实施。
明示主体的整句履行义务
-/
def check_3c86310b273e_8 : Rule :=
  ⟨"省消防救援机构", "省消防救援机构", "", "根据国家有关规定，组织编制全省统一的消防安全标准化管理规范，报省人民政府批准后实施", .duty⟩
theorem rule_3c86310b273e_8 (e : Evidence) :
    review check_3c86310b273e_8 e = outcome check_3c86310b273e_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_3c86310b273e_8.context = .yes ∧ e.party check_3c86310b273e_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3c86310b273e_8.action = .yes ∧ qualification check_3c86310b273e_8 e = .yes :=
  review_iff check_3c86310b273e_8 e
example : tests check_3c86310b273e_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da39f31eb2ba8
原文节选
第五十七条（节选）　消防救援机构可以委托乡镇、街道符合法定条件的组织，对有关违反消防安全管理的行为依法实施行政处罚。
明示主体的整句选择办理
-/
def check_3c86310b273e_57 : Rule :=
  ⟨"消防救援机构", "消防救援机构", "", "委托乡镇、街道符合法定条件的组织，对有关违反消防安全管理的行为依法实施行政处罚", .choice⟩
theorem rule_3c86310b273e_57 (e : Evidence) :
    review check_3c86310b273e_57 e = outcome check_3c86310b273e_57.mode true ↔ e.sameEvent = true ∧
    e.applies check_3c86310b273e_57.context = .yes ∧ e.party check_3c86310b273e_57.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3c86310b273e_57.action = .yes ∧ qualification check_3c86310b273e_57 e = .yes :=
  review_iff check_3c86310b273e_57 e
example : tests check_3c86310b273e_57 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《浙江省石油天然气管道建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d989bba61e70
原文节选
第二十六条（节选）　接到报告的部门应当及时协调排除或者报请本级人民政府组织排除安全隐患。
明示主体的整句履行义务
-/
def check_2076f8be197a_26 : Rule :=
  ⟨"接到报告的部门", "接到报告的部门", "", "及时协调排除或者报请本级人民政府组织排除安全隐患", .duty⟩
theorem rule_2076f8be197a_26 (e : Evidence) :
    review check_2076f8be197a_26 e = outcome check_2076f8be197a_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_2076f8be197a_26.context = .yes ∧ e.party check_2076f8be197a_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2076f8be197a_26.action = .yes ∧ qualification check_2076f8be197a_26 e = .yes :=
  review_iff check_2076f8be197a_26 e
example : tests check_2076f8be197a_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省社会养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1c2c5d97b60
原文节选
第五十一条（节选）　卫生健康主管部门应当依法加强对养老机构内设医疗机构的监督管理。
明示主体的整句履行义务
-/
def check_cc537830a43c_51 : Rule :=
  ⟨"卫生健康主管部门", "卫生健康主管部门", "", "依法加强对养老机构内设医疗机构的监督管理", .duty⟩
theorem rule_cc537830a43c_51 (e : Evidence) :
    review check_cc537830a43c_51 e = outcome check_cc537830a43c_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_cc537830a43c_51.context = .yes ∧ e.party check_cc537830a43c_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cc537830a43c_51.action = .yes ∧ qualification check_cc537830a43c_51 e = .yes :=
  review_iff check_cc537830a43c_51 e
example : tests check_cc537830a43c_51 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8e08235473d
原文节选
第三十二条（节选）　公安、交通运输、民航、铁路、税务、海关、邮政管理等部门和单位应当按照国家相关规定，对红十字会接受境内外援助或者捐赠用于救灾救助和公益事业的款物，优先办理有关手续，符合条件的减免相关税费。
明示主体的整句履行义务
-/
def check_2f95ac4c9517_32 : Rule :=
  ⟨"公安、交通运输、民航、铁路、税务、海关、邮政管理等部门和单位", "公安、交通运输、民航、铁路、税务、海关、邮政管理等部门和单位", "", "按照国家相关规定，对红十字会接受境内外援助或者捐赠用于救灾救助和公益事业的款物，优先办理有关手续，符合条件的减免相关税费", .duty⟩
theorem rule_2f95ac4c9517_32 (e : Evidence) :
    review check_2f95ac4c9517_32 e = outcome check_2f95ac4c9517_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_2f95ac4c9517_32.context = .yes ∧ e.party check_2f95ac4c9517_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2f95ac4c9517_32.action = .yes ∧ qualification check_2f95ac4c9517_32 e = .yes :=
  review_iff check_2f95ac4c9517_32 e
example : tests check_2f95ac4c9517_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
