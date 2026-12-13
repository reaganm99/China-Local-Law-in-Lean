import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《福建省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804621985335d5
原文节选
第七条（节选）　市场主体应当遵守法律法规，恪守社会公德和商业道德，诚实守信、公平竞争，履行安全生产、质量保障、劳动者权益保护、消费者权益保护、生态环境保护等方面的法定义务，在国际经贸活动中遵循国际通行规则。
明示主体的整句履行义务
-/
def check_4cd3ec951b68_7 : Rule :=
  ⟨"市场主体", "市场主体", "", "遵守法律法规，恪守社会公德和商业道德，诚实守信、公平竞争，履行安全生产、质量保障、劳动者权益保护、消费者权益保护、生态环境保护等方面的法定义务，在国际经贸活动中遵循国际通行规则", .duty⟩
theorem rule_4cd3ec951b68_7 (e : Evidence) :
    review check_4cd3ec951b68_7 e = outcome check_4cd3ec951b68_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_4cd3ec951b68_7.context = .yes ∧ e.party check_4cd3ec951b68_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4cd3ec951b68_7.action = .yes ∧ qualification check_4cd3ec951b68_7 e = .yes :=
  review_iff check_4cd3ec951b68_7 e
example : tests check_4cd3ec951b68_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827ae4d6a72
原文节选
第三十八条（节选）　历史文化街区、名镇、名村和传统村落所在地乡（镇）人民政府、街道办事处应当根据需要建立专（兼）职、志愿消防队。
明示主体的整句履行义务
-/
def check_87beb5c038b7_38 : Rule :=
  ⟨"历史文化街区、名镇、名村和传统村落所在地乡（镇）人民政府、街道办事处", "历史文化街区、名镇、名村和传统村落所在地乡（镇）人民政府、街道办事处", "", "根据需要建立专（兼）职、志愿消防队", .duty⟩
theorem rule_87beb5c038b7_38 (e : Evidence) :
    review check_87beb5c038b7_38 e = outcome check_87beb5c038b7_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_87beb5c038b7_38.context = .yes ∧ e.party check_87beb5c038b7_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_87beb5c038b7_38.action = .yes ∧ qualification check_87beb5c038b7_38 e = .yes :=
  review_iff check_87beb5c038b7_38 e
example : tests check_87beb5c038b7_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828aac46b77
原文节选
第十二条（节选）　公安机关应当会同司法行政部门在符合条件的公安派出所设立驻所人民调解室，在必要时邀请人民调解员参与治安调解工作。
明示主体的整句履行义务
-/
def check_9f21feb486e4_12 : Rule :=
  ⟨"公安机关", "公安机关", "", "会同司法行政部门在符合条件的公安派出所设立驻所人民调解室，在必要时邀请人民调解员参与治安调解工作", .duty⟩
theorem rule_9f21feb486e4_12 (e : Evidence) :
    review check_9f21feb486e4_12 e = outcome check_9f21feb486e4_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_9f21feb486e4_12.context = .yes ∧ e.party check_9f21feb486e4_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9f21feb486e4_12.action = .yes ∧ qualification check_9f21feb486e4_12 e = .yes :=
  review_iff check_9f21feb486e4_12 e
example : tests check_9f21feb486e4_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db44ca8c932b6
原文节选
第二十七条（节选）　县级以上地方人民政府公安、交通、自然资源、住房和城乡建设行政部门以及乡（镇）人民政府应当根据各自职责在学校门前道路设置规范的交通警示标志，施划交通标线，根据需要设置交通信号灯、减速带、过街天桥、地下通道等设施。
明示主体的整句履行义务
-/
def check_b5496b09eb24_27 : Rule :=
  ⟨"县级以上地方人民政府公安、交通、自然资源、住房和城乡建设行政部门以及乡（镇）人民政府", "县级以上地方人民政府公安、交通、自然资源、住房和城乡建设行政部门以及乡（镇）人民政府", "", "根据各自职责在学校门前道路设置规范的交通警示标志，施划交通标线，根据需要设置交通信号灯、减速带、过街天桥、地下通道等设施", .duty⟩
theorem rule_b5496b09eb24_27 (e : Evidence) :
    review check_b5496b09eb24_27 e = outcome check_b5496b09eb24_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_b5496b09eb24_27.context = .yes ∧ e.party check_b5496b09eb24_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b5496b09eb24_27.action = .yes ∧ qualification check_b5496b09eb24_27 e = .yes :=
  review_iff check_b5496b09eb24_27 e
example : tests check_b5496b09eb24_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b917d37ab
原文节选
第二十条（节选）　公安、建设和交通部门应当依照国家有关规定在学校、幼儿园、医院、养老院门前道路设置规范的交通警示标志，施划人行横道或者设置过街天桥、地下通道，根据需要设置交通信号、减速带等设施。
明示主体的整句履行义务
-/
def check_cfc84faa2a5f_20 : Rule :=
  ⟨"公安、建设和交通部门", "公安、建设和交通部门", "", "依照国家有关规定在学校、幼儿园、医院、养老院门前道路设置规范的交通警示标志，施划人行横道或者设置过街天桥、地下通道，根据需要设置交通信号、减速带等设施", .duty⟩
theorem rule_cfc84faa2a5f_20 (e : Evidence) :
    review check_cfc84faa2a5f_20 e = outcome check_cfc84faa2a5f_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_cfc84faa2a5f_20.context = .yes ∧ e.party check_cfc84faa2a5f_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cfc84faa2a5f_20.action = .yes ∧ qualification check_cfc84faa2a5f_20 e = .yes :=
  review_iff check_cfc84faa2a5f_20 e
example : tests check_cfc84faa2a5f_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286160db207c
原文节选
第十六条（节选）　县（市、区）公安机关应当对体格检查合格的外出应征公民外出期间的现实表现情况进行审查。
明示主体的整句履行义务
-/
def check_39a786f2b6fd_16 : Rule :=
  ⟨"县（市、区）公安机关", "县（市、区）公安机关", "", "对体格检查合格的外出应征公民外出期间的现实表现情况进行审查", .duty⟩
theorem rule_39a786f2b6fd_16 (e : Evidence) :
    review check_39a786f2b6fd_16 e = outcome check_39a786f2b6fd_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_39a786f2b6fd_16.context = .yes ∧ e.party check_39a786f2b6fd_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_39a786f2b6fd_16.action = .yes ∧ qualification check_39a786f2b6fd_16 e = .yes :=
  review_iff check_39a786f2b6fd_16 e
example : tests check_39a786f2b6fd_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b360e06ff11c2
原文节选
第二十二条（节选）　县级以上地方人民政府应当采取措施，推动政府性融资担保机构完善尽职免责机制，对妥善履行授信审批和担保审核职责的相关工作人员，按照规定免除全部或者部分责任。
明示主体的整句履行义务
-/
def check_7598e0f34fdd_22 : Rule :=
  ⟨"县级以上地方人民政府", "县级以上地方人民政府", "", "采取措施，推动政府性融资担保机构完善尽职免责机制，对妥善履行授信审批和担保审核职责的相关工作人员，按照规定免除全部或者部分责任", .duty⟩
theorem rule_7598e0f34fdd_22 (e : Evidence) :
    review check_7598e0f34fdd_22 e = outcome check_7598e0f34fdd_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_7598e0f34fdd_22.context = .yes ∧ e.party check_7598e0f34fdd_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7598e0f34fdd_22.action = .yes ∧ qualification check_7598e0f34fdd_22 e = .yes :=
  review_iff check_7598e0f34fdd_22 e
example : tests check_7598e0f34fdd_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c1d7086af2
原文节选
第三十九条（节选）　县级人民政府可以根据实际情况，组织协调水利、公安、国土资源、交通运输等有关部门和海事管理机构综合管理本行政区域内河道采砂活动，加强采砂运砂船舶、车辆的规范管理，维护正常开采秩序。
明示主体的整句选择办理
-/
def check_798fa7fb70fa_39 : Rule :=
  ⟨"县级人民政府", "县级人民政府", "", "根据实际情况，组织协调水利、公安、国土资源、交通运输等有关部门和海事管理机构综合管理本行政区域内河道采砂活动，加强采砂运砂船舶、车辆的规范管理，维护正常开采秩序", .choice⟩
theorem rule_798fa7fb70fa_39 (e : Evidence) :
    review check_798fa7fb70fa_39 e = outcome check_798fa7fb70fa_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_798fa7fb70fa_39.context = .yes ∧ e.party check_798fa7fb70fa_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_798fa7fb70fa_39.action = .yes ∧ qualification check_798fa7fb70fa_39 e = .yes :=
  review_iff check_798fa7fb70fa_39 e
example : tests check_798fa7fb70fa_39 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《福建省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529ed3c1b2b55
原文节选
第十七条（节选）　气象、海洋与渔业、生态环境、水利、自然资源、地震等部门应当按照各自职责进行监测分析，根据有关规定发布预警信息，并及时向海上搜救中心提供可能造成海上险情的信息。
明示主体的整句履行义务
-/
def check_f310a655a25c_17 : Rule :=
  ⟨"气象、海洋与渔业、生态环境、水利、自然资源、地震等部门", "气象、海洋与渔业、生态环境、水利、自然资源、地震等部门", "", "按照各自职责进行监测分析，根据有关规定发布预警信息，并及时向海上搜救中心提供可能造成海上险情的信息", .duty⟩
theorem rule_f310a655a25c_17 (e : Evidence) :
    review check_f310a655a25c_17 e = outcome check_f310a655a25c_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_f310a655a25c_17.context = .yes ∧ e.party check_f310a655a25c_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f310a655a25c_17.action = .yes ∧ qualification check_f310a655a25c_17 e = .yes :=
  review_iff check_f310a655a25c_17 e
example : tests check_f310a655a25c_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省海岸治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05a1a30e6df4
原文节选
第七条（节选）　任何单位和个人应当支持公安机关开展海岸治安管理工作，对违反海岸治安管理的行为予以制止或者举报。
明示主体的整句履行义务
-/
def check_2a297d8fe7c6_7 : Rule :=
  ⟨"任何单位和个人", "任何单位和个人", "", "支持公安机关开展海岸治安管理工作，对违反海岸治安管理的行为予以制止或者举报", .duty⟩
theorem rule_2a297d8fe7c6_7 (e : Evidence) :
    review check_2a297d8fe7c6_7 e = outcome check_2a297d8fe7c6_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_2a297d8fe7c6_7.context = .yes ∧ e.party check_2a297d8fe7c6_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2a297d8fe7c6_7.action = .yes ∧ qualification check_2a297d8fe7c6_7 e = .yes :=
  review_iff check_2a297d8fe7c6_7 e
example : tests check_2a297d8fe7c6_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd0b283c4b9b
原文节选
第二十四条（节选）　施工单位应当对建设工程使用的消防产品和有防火性能要求的建筑构件、建筑材料和装修、装饰材料以及设备的质量进行现场核查，按照规定进行抽检，并做好记录。
明示主体的整句履行义务
-/
def check_ef8e53219b83_24 : Rule :=
  ⟨"施工单位", "施工单位", "", "对建设工程使用的消防产品和有防火性能要求的建筑构件、建筑材料和装修、装饰材料以及设备的质量进行现场核查，按照规定进行抽检，并做好记录", .duty⟩
theorem rule_ef8e53219b83_24 (e : Evidence) :
    review check_ef8e53219b83_24 e = outcome check_ef8e53219b83_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_ef8e53219b83_24.context = .yes ∧ e.party check_ef8e53219b83_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ef8e53219b83_24.action = .yes ∧ qualification check_ef8e53219b83_24 e = .yes :=
  review_iff check_ef8e53219b83_24 e
example : tests check_ef8e53219b83_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd0b283c4b9b
原文节选
第四十四条（节选）　单位专职消防队的组建单位应当按照规定为队员办理各项社会保险，提供相应的薪酬福利待遇。
明示主体的整句履行义务
-/
def check_ef8e53219b83_44 : Rule :=
  ⟨"单位专职消防队的组建单位", "单位专职消防队的组建单位", "", "按照规定为队员办理各项社会保险，提供相应的薪酬福利待遇", .duty⟩
theorem rule_ef8e53219b83_44 (e : Evidence) :
    review check_ef8e53219b83_44 e = outcome check_ef8e53219b83_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_ef8e53219b83_44.context = .yes ∧ e.party check_ef8e53219b83_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ef8e53219b83_44.action = .yes ∧ qualification check_ef8e53219b83_44 e = .yes :=
  review_iff check_ef8e53219b83_44 e
example : tests check_ef8e53219b83_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd0b283c4b9b
原文节选
第五十六条（节选）　消防救援机构可以委托符合法定条件的组织，对有关违反消防安全管理的行为依法实施行政处罚。
明示主体的整句选择办理
-/
def check_ef8e53219b83_56 : Rule :=
  ⟨"消防救援机构", "消防救援机构", "", "委托符合法定条件的组织，对有关违反消防安全管理的行为依法实施行政处罚", .choice⟩
theorem rule_ef8e53219b83_56 (e : Evidence) :
    review check_ef8e53219b83_56 e = outcome check_ef8e53219b83_56.mode true ↔ e.sameEvent = true ∧
    e.applies check_ef8e53219b83_56.context = .yes ∧ e.party check_ef8e53219b83_56.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ef8e53219b83_56.action = .yes ∧ qualification check_ef8e53219b83_56 e = .yes :=
  review_iff check_ef8e53219b83_56 e
example : tests check_ef8e53219b83_56 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《福建省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a219067b70d82
原文节选
第四十二条（节选）　物业服务企业、业主委员会应当配合公安机关共同做好物业服务区域的社会治安工作。
明示主体的整句履行义务
-/
def check_52156570acf2_42 : Rule :=
  ⟨"物业服务企业、业主委员会", "物业服务企业、业主委员会", "", "配合公安机关共同做好物业服务区域的社会治安工作", .duty⟩
theorem rule_52156570acf2_42 (e : Evidence) :
    review check_52156570acf2_42 e = outcome check_52156570acf2_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_52156570acf2_42.context = .yes ∧ e.party check_52156570acf2_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_52156570acf2_42.action = .yes ∧ qualification check_52156570acf2_42 e = .yes :=
  review_iff check_52156570acf2_42 e
example : tests check_52156570acf2_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省特种行业和公共场所治安管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1c3fa0410ed6
原文节选
第十七条（节选）　特种行业、公共场所依法建立的行业协会应当加强行业自律，协助公安机关做好特种行业、公共场所的治安管理工作。
明示主体的整句履行义务
-/
def check_c4cdc9040c4a_17 : Rule :=
  ⟨"特种行业、公共场所依法建立的行业协会", "特种行业、公共场所依法建立的行业协会", "", "加强行业自律，协助公安机关做好特种行业、公共场所的治安管理工作", .duty⟩
theorem rule_c4cdc9040c4a_17 (e : Evidence) :
    review check_c4cdc9040c4a_17 e = outcome check_c4cdc9040c4a_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_c4cdc9040c4a_17.context = .yes ∧ e.party check_c4cdc9040c4a_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c4cdc9040c4a_17.action = .yes ∧ qualification check_c4cdc9040c4a_17 e = .yes :=
  review_iff check_c4cdc9040c4a_17 e
example : tests check_c4cdc9040c4a_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04272295553e9
原文节选
第四十二条（节选）　信用主体有权通过信用信息共享平台查询自身信用信息或者信用报告，了解信用报告载明的信息来源和变动理由。
明示主体的整句行使权利
-/
def check_57dff31da651_42 : Rule :=
  ⟨"信用主体", "信用主体", "", "通过信用信息共享平台查询自身信用信息或者信用报告，了解信用报告载明的信息来源和变动理由", .right⟩
theorem rule_57dff31da651_42 (e : Evidence) :
    review check_57dff31da651_42 e = outcome check_57dff31da651_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_57dff31da651_42.context = .yes ∧ e.party check_57dff31da651_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_57dff31da651_42.action = .yes ∧ qualification check_57dff31da651_42 e = .yes :=
  review_iff check_57dff31da651_42 e
example : tests check_57dff31da651_42 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《福建省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427f6044548f
原文节选
第二十条（节选）　公安机关、人民检察院、人民法院、司法行政部门以及社会工作服务机构应当积极开展社会调查、心理辅导、判后回访等司法延伸服务，有效预防未成年人重新犯罪。
明示主体的整句履行义务
-/
def check_9e5c80193a1b_20 : Rule :=
  ⟨"公安机关、人民检察院、人民法院、司法行政部门以及社会工作服务机构", "公安机关、人民检察院、人民法院、司法行政部门以及社会工作服务机构", "", "积极开展社会调查、心理辅导、判后回访等司法延伸服务，有效预防未成年人重新犯罪", .duty⟩
theorem rule_9e5c80193a1b_20 (e : Evidence) :
    review check_9e5c80193a1b_20 e = outcome check_9e5c80193a1b_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_9e5c80193a1b_20.context = .yes ∧ e.party check_9e5c80193a1b_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9e5c80193a1b_20.action = .yes ∧ qualification check_9e5c80193a1b_20 e = .yes :=
  review_iff check_9e5c80193a1b_20 e
example : tests check_9e5c80193a1b_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
