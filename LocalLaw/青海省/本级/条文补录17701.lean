import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《青海省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87d3e7c61656
原文节选
第六十八条（节选）　省人民代表大会闭会期间，常务委员会可以根据国家有关规定和本省实际需要，对省人民代表大会制定的地方性法规进行部分补充和修改，但是不得同该地方性法规的基本原则相抵触。
相邻行为分别核对可选行为与禁止
-/
def check_e847b4816944_68 : Rule :=
  ⟨⟨"省人民代表大会闭会期间，常务委员会", .option, "根据国家有关规定和本省实际需要，对省人民代表大会制定的地方性法规进行部分补充和修改"⟩, ⟨"但是", .ban, "同该地方性法规的基本原则相抵触"⟩⟩
theorem rule_e847b4816944_68 (a b : Evidence) :
    review check_e847b4816944_68 a b =
      (interpret check_e847b4816944_68.first.mode .yes, interpret check_e847b4816944_68.second.mode .yes) ↔
      (a.applies check_e847b4816944_68.first = .yes ∧ a.occurrence check_e847b4816944_68.first = .yes) ∧
      (b.applies check_e847b4816944_68.second = .yes ∧ b.occurrence check_e847b4816944_68.second = .yes) :=
  review_iff check_e847b4816944_68 a b
example : tests check_e847b4816944_68 =
    [.chosen, .notSeen, .unused, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .chosen] := by rfl

/- 《青海省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926f5dbbc170a4
原文节选
第二十八条（节选）　常务委员会会议审议撤职案，罢免本省选出的个别全国人民代表大会代表的职务案，撤销不适当的决议、决定和命令案的时候，被撤职的人员、被罢免的代表，被撤销不适当的决议、决定和命令的机关负责人，可以到会申诉意见，也可以呈报书面申诉意见。
相邻行为分别核对可选行为与可选行为
-/
def check_e2000a668a9f_28 : Rule :=
  ⟨⟨"常务委员会会议审议撤职案，罢免本省选出的个别全国人民代表大会代表的职务案，撤销不适当的决议、决定和命令案的时候，被撤职的人员、被罢免的代表，被撤销不适当的决议、决定和命令的机关负责人，", .option, "到会申诉意见"⟩, ⟨"也", .option, "呈报书面申诉意见"⟩⟩
theorem rule_e2000a668a9f_28 (a b : Evidence) :
    review check_e2000a668a9f_28 a b =
      (interpret check_e2000a668a9f_28.first.mode .yes, interpret check_e2000a668a9f_28.second.mode .yes) ↔
      (a.applies check_e2000a668a9f_28.first = .yes ∧ a.occurrence check_e2000a668a9f_28.first = .yes) ∧
      (b.applies check_e2000a668a9f_28.second = .yes ∧ b.occurrence check_e2000a668a9f_28.second = .yes) :=
  review_iff check_e2000a668a9f_28 a b
example : tests check_e2000a668a9f_28 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《青海省人民调解工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe01143f19
原文节选
第二十七条（节选）　人民调解委员会调解纠纷，应当密切注意纠纷动向，对矛盾有可能激化的纠纷，应当进行缓解疏导并及时报告有关部门采取必要的措施，防止不良后果发生。
相邻行为分别核对义务与义务
-/
def check_b40bb51e2733_27 : Rule :=
  ⟨⟨"人民调解委员会调解纠纷，", .duty, "密切注意纠纷动向，对矛盾有可能激化的纠纷"⟩, ⟨"", .duty, "进行缓解疏导并及时报告有关部门采取必要的措施，防止不良后果发生"⟩⟩
theorem rule_b40bb51e2733_27 (a b : Evidence) :
    review check_b40bb51e2733_27 a b =
      (interpret check_b40bb51e2733_27.first.mode .yes, interpret check_b40bb51e2733_27.second.mode .yes) ↔
      (a.applies check_b40bb51e2733_27.first = .yes ∧ a.occurrence check_b40bb51e2733_27.first = .yes) ∧
      (b.applies check_b40bb51e2733_27.second = .yes ∧ b.occurrence check_b40bb51e2733_27.second = .yes) :=
  review_iff check_b40bb51e2733_27 a b
example : tests check_b40bb51e2733_27 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《青海省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863e6a922e3
原文节选
第二十六条（节选）　拖拉机可以在允许其通行的道路上从事货运，但不得用于载人。
相邻行为分别核对可选行为与禁止
-/
def check_1da674b2f354_26 : Rule :=
  ⟨⟨"拖拉机", .option, "在允许其通行的道路上从事货运"⟩, ⟨"但", .ban, "用于载人"⟩⟩
theorem rule_1da674b2f354_26 (a b : Evidence) :
    review check_1da674b2f354_26 a b =
      (interpret check_1da674b2f354_26.first.mode .yes, interpret check_1da674b2f354_26.second.mode .yes) ↔
      (a.applies check_1da674b2f354_26.first = .yes ∧ a.occurrence check_1da674b2f354_26.first = .yes) ∧
      (b.applies check_1da674b2f354_26.second = .yes ∧ b.occurrence check_1da674b2f354_26.second = .yes) :=
  review_iff check_1da674b2f354_26 a b
example : tests check_1da674b2f354_26 =
    [.chosen, .notSeen, .unused, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .chosen] := by rfl

/- 《青海省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741063653960fa
原文节选
第十三条（节选）　人力资源社会保障部门可以根据用人单位遵守劳动保障法律、法规和规章的情况，对突出问题组织专项检查，必要时可以联合有关部门共同检查。
相邻行为分别核对可选行为与可选行为
-/
def check_8f6298c8bfef_13 : Rule :=
  ⟨⟨"人力资源社会保障部门", .option, "根据用人单位遵守劳动保障法律、法规和规章的情况，对突出问题组织专项检查"⟩, ⟨"必要时", .option, "联合有关部门共同检查"⟩⟩
theorem rule_8f6298c8bfef_13 (a b : Evidence) :
    review check_8f6298c8bfef_13 a b =
      (interpret check_8f6298c8bfef_13.first.mode .yes, interpret check_8f6298c8bfef_13.second.mode .yes) ↔
      (a.applies check_8f6298c8bfef_13.first = .yes ∧ a.occurrence check_8f6298c8bfef_13.first = .yes) ∧
      (b.applies check_8f6298c8bfef_13.second = .yes ∧ b.occurrence check_8f6298c8bfef_13.second = .yes) :=
  review_iff check_8f6298c8bfef_13 a b
example : tests check_8f6298c8bfef_13 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《青海省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3644560203
原文节选
第十六条（节选）　省宗教团体可以根据本宗教的需要，按照规定选派和接收宗教留学人员，其他任何组织或者个人不得选派和接收宗教留学人员。
相邻行为分别核对可选行为与禁止
-/
def check_f3c20823b84a_16 : Rule :=
  ⟨⟨"省宗教团体", .option, "根据本宗教的需要，按照规定选派和接收宗教留学人员"⟩, ⟨"其他任何组织或者个人", .ban, "选派和接收宗教留学人员"⟩⟩
theorem rule_f3c20823b84a_16 (a b : Evidence) :
    review check_f3c20823b84a_16 a b =
      (interpret check_f3c20823b84a_16.first.mode .yes, interpret check_f3c20823b84a_16.second.mode .yes) ↔
      (a.applies check_f3c20823b84a_16.first = .yes ∧ a.occurrence check_f3c20823b84a_16.first = .yes) ∧
      (b.applies check_f3c20823b84a_16.second = .yes ∧ b.occurrence check_f3c20823b84a_16.second = .yes) :=
  review_iff check_f3c20823b84a_16 a b
example : tests check_f3c20823b84a_16 =
    [.chosen, .notSeen, .unused, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .chosen] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475c5b417567
原文节选
第三十一条（节选）　县级以上的各级人民代表大会代表可以应邀列席本级人民代表大会常务委员会会议、本级人民代表大会各专门委员会会议，并可以应邀参加本级人民代表大会常务委员会、各专门委员会和常务委员会办事机构、工作机构组织的有关会议；
相邻行为分别核对可选行为与可选行为
-/
def check_934efe060df5_31 : Rule :=
  ⟨⟨"县级以上的各级人民代表大会代表", .option, "应邀列席本级人民代表大会常务委员会会议、本级人民代表大会各专门委员会会议"⟩, ⟨"并", .option, "应邀参加本级人民代表大会常务委员会、各专门委员会和常务委员会办事机构、工作机构组织的有关会议"⟩⟩
theorem rule_934efe060df5_31 (a b : Evidence) :
    review check_934efe060df5_31 a b =
      (interpret check_934efe060df5_31.first.mode .yes, interpret check_934efe060df5_31.second.mode .yes) ↔
      (a.applies check_934efe060df5_31.first = .yes ∧ a.occurrence check_934efe060df5_31.first = .yes) ∧
      (b.applies check_934efe060df5_31.second = .yes ∧ b.occurrence check_934efe060df5_31.second = .yes) :=
  review_iff check_934efe060df5_31 a b
example : tests check_934efe060df5_31 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《青海省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f8f671ebd
原文节选
第三十九条（节选）　违反本办法规定，对妇女实施性骚扰，构成违反治安管理行为的，受害人可以提请公安机关对违法行为人依法给予处罚，也可以依法向人民法院提起民事诉讼。
相邻行为分别核对可选行为与可选行为
-/
def check_dfad5a081c20_39 : Rule :=
  ⟨⟨"违反本办法规定，对妇女实施性骚扰，构成违反治安管理行为的，受害人", .option, "提请公安机关对违法行为人依法给予处罚"⟩, ⟨"也", .option, "依法向人民法院提起民事诉讼"⟩⟩
theorem rule_dfad5a081c20_39 (a b : Evidence) :
    review check_dfad5a081c20_39 a b =
      (interpret check_dfad5a081c20_39.first.mode .yes, interpret check_dfad5a081c20_39.second.mode .yes) ↔
      (a.applies check_dfad5a081c20_39.first = .yes ∧ a.occurrence check_dfad5a081c20_39.first = .yes) ∧
      (b.applies check_dfad5a081c20_39.second = .yes ∧ b.occurrence check_dfad5a081c20_39.second = .yes) :=
  review_iff check_dfad5a081c20_39 a b
example : tests check_dfad5a081c20_39 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《青海省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bd91ed316572e
原文节选
第五十三条（节选）　物业服务企业可以将物业管理区域内的专项服务业务委托给专业性服务企业，但不得将该区域内的全部物业服务一并委托给其他单位或者个人。
相邻行为分别核对可选行为与禁止
-/
def check_e5747f0801cf_53 : Rule :=
  ⟨⟨"物业服务企业", .option, "将物业管理区域内的专项服务业务委托给专业性服务企业"⟩, ⟨"但", .ban, "将该区域内的全部物业服务一并委托给其他单位或者个人"⟩⟩
theorem rule_e5747f0801cf_53 (a b : Evidence) :
    review check_e5747f0801cf_53 a b =
      (interpret check_e5747f0801cf_53.first.mode .yes, interpret check_e5747f0801cf_53.second.mode .yes) ↔
      (a.applies check_e5747f0801cf_53.first = .yes ∧ a.occurrence check_e5747f0801cf_53.first = .yes) ∧
      (b.applies check_e5747f0801cf_53.second = .yes ∧ b.occurrence check_e5747f0801cf_53.second = .yes) :=
  review_iff check_e5747f0801cf_53 a b
example : tests check_e5747f0801cf_53 =
    [.chosen, .notSeen, .unused, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .chosen] := by rfl

/- 《青海省统计条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a2a62d1a4cdf
原文节选
第十三条（节选）　统计机构和统计人员对在统计工作中知悉的国家秘密、工作秘密、商业秘密、个人隐私和个人信息，应当予以保密，不得泄露或者向他人非法提供。
相邻行为分别核对义务与禁止
-/
def check_2cfdc4feda78_13 : Rule :=
  ⟨⟨"统计机构和统计人员对在统计工作中知悉的国家秘密、工作秘密、商业秘密、个人隐私和个人信息，", .duty, "予以保密"⟩, ⟨"", .ban, "泄露或者向他人非法提供"⟩⟩
theorem rule_2cfdc4feda78_13 (a b : Evidence) :
    review check_2cfdc4feda78_13 a b =
      (interpret check_2cfdc4feda78_13.first.mode .yes, interpret check_2cfdc4feda78_13.second.mode .yes) ↔
      (a.applies check_2cfdc4feda78_13.first = .yes ∧ a.occurrence check_2cfdc4feda78_13.first = .yes) ∧
      (b.applies check_2cfdc4feda78_13.second = .yes ∧ b.occurrence check_2cfdc4feda78_13.second = .yes) :=
  review_iff check_2cfdc4feda78_13 a b
example : tests check_2cfdc4feda78_13 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《青海省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6c393700f
原文节选
第十六条（节选）　客运班车应当在车辆明显位置悬挂或者张贴由运管机构统一制发的客运线路标志牌和里程票价表，并按照许可的线路、班次、站点运行，载客不得超过核定人数。
相邻行为分别核对义务与禁止
-/
def check_2b44766a6920_16 : Rule :=
  ⟨⟨"客运班车", .duty, "在车辆明显位置悬挂或者张贴由运管机构统一制发的客运线路标志牌和里程票价表，并按照许可的线路、班次、站点运行"⟩, ⟨"载客", .ban, "超过核定人数"⟩⟩
theorem rule_2b44766a6920_16 (a b : Evidence) :
    review check_2b44766a6920_16 a b =
      (interpret check_2b44766a6920_16.first.mode .yes, interpret check_2b44766a6920_16.second.mode .yes) ↔
      (a.applies check_2b44766a6920_16.first = .yes ∧ a.occurrence check_2b44766a6920_16.first = .yes) ∧
      (b.applies check_2b44766a6920_16.second = .yes ∧ b.occurrence check_2b44766a6920_16.second = .yes) :=
  review_iff check_2b44766a6920_16 a b
example : tests check_2b44766a6920_16 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《青海省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6c393700f
原文节选
第五十三条（节选）　运管机构工作人员在公路路口和经省人民政府批准的检查站，对道路运输经营者的资质证件、经营行为进行监督检查时，不得双向拦截车辆，不得将与道路运输无关的内容作为路检路查项目。
相邻行为分别核对禁止与禁止
-/
def check_2b44766a6920_53 : Rule :=
  ⟨⟨"运管机构工作人员在公路路口和经省人民政府批准的检查站，对道路运输经营者的资质证件、经营行为进行监督检查时，", .ban, "双向拦截车辆"⟩, ⟨"", .ban, "将与道路运输无关的内容作为路检路查项目"⟩⟩
theorem rule_2b44766a6920_53 (a b : Evidence) :
    review check_2b44766a6920_53 a b =
      (interpret check_2b44766a6920_53.first.mode .yes, interpret check_2b44766a6920_53.second.mode .yes) ↔
      (a.applies check_2b44766a6920_53.first = .yes ∧ a.occurrence check_2b44766a6920_53.first = .yes) ∧
      (b.applies check_2b44766a6920_53.second = .yes ∧ b.occurrence check_2b44766a6920_53.second = .yes) :=
  review_iff check_2b44766a6920_53 a b
example : tests check_2b44766a6920_53 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《青海省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410ae72026385
原文节选
第四十条（节选）　地震灾害发生后，地震发生地的各级人民政府应当按照地震应急预案，开展抗震救灾工作，将地震震情和灾情等信息及时报上一级人民政府，并同时向省抗震救灾指挥机构报告，不得迟报、谎报、瞒报。
相邻行为分别核对义务与禁止
-/
def check_53400582515a_40 : Rule :=
  ⟨⟨"地震灾害发生后，地震发生地的各级人民政府", .duty, "按照地震应急预案，开展抗震救灾工作，将地震震情和灾情等信息及时报上一级人民政府，并同时向省抗震救灾指挥机构报告"⟩, ⟨"", .ban, "迟报、谎报、瞒报"⟩⟩
theorem rule_53400582515a_40 (a b : Evidence) :
    review check_53400582515a_40 a b =
      (interpret check_53400582515a_40.first.mode .yes, interpret check_53400582515a_40.second.mode .yes) ↔
      (a.applies check_53400582515a_40.first = .yes ∧ a.occurrence check_53400582515a_40.first = .yes) ∧
      (b.applies check_53400582515a_40.second = .yes ∧ b.occurrence check_53400582515a_40.second = .yes) :=
  review_iff check_53400582515a_40 a b
example : tests check_53400582515a_40 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
