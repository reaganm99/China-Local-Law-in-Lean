import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第十八条（节选）　在省人民代表大会闭会期间，常务委员会可以对省人民代表大会制定的地方性法规进行部分补充和修改，但不得同该法规的基本原则相抵触。
相邻行为分别核对可选行为与禁止
-/
def check_56ec4f7d4708_18 : Rule :=
  ⟨⟨"在省人民代表大会闭会期间，常务委员会", .option, "对省人民代表大会制定的地方性法规进行部分补充和修改"⟩, ⟨"但", .ban, "同该法规的基本原则相抵触"⟩⟩
theorem rule_56ec4f7d4708_18 (a b : Evidence) :
    review check_56ec4f7d4708_18 a b =
      (interpret check_56ec4f7d4708_18.first.mode .yes, interpret check_56ec4f7d4708_18.second.mode .yes) ↔
      (a.applies check_56ec4f7d4708_18.first = .yes ∧ a.occurrence check_56ec4f7d4708_18.first = .yes) ∧
      (b.applies check_56ec4f7d4708_18.second = .yes ∧ b.occurrence check_56ec4f7d4708_18.second = .yes) :=
  review_iff check_56ec4f7d4708_18 a b
example : tests check_56ec4f7d4708_18 =
    [.chosen, .notSeen, .unused, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .chosen] := by rfl

/- 《黑龙江省促进大数据发展应用条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3c5afd12775
原文节选
第二十二条（节选）　公共管理和服务机构应当依法依规使用共享数据，不得将其用于履行职责以外的其他任何用途，或者以任何形式提供给本部门和提供部门以外的自然人、法人和非法人组织，并加强使用全过程的安全管理。
相邻行为分别核对义务与禁止
-/
def check_c60da1b0126d_22 : Rule :=
  ⟨⟨"公共管理和服务机构", .duty, "依法依规使用共享数据"⟩, ⟨"", .ban, "将其用于履行职责以外的其他任何用途，或者以任何形式提供给本部门和提供部门以外的自然人、法人和非法人组织，并加强使用全过程的安全管理"⟩⟩
theorem rule_c60da1b0126d_22 (a b : Evidence) :
    review check_c60da1b0126d_22 a b =
      (interpret check_c60da1b0126d_22.first.mode .yes, interpret check_c60da1b0126d_22.second.mode .yes) ↔
      (a.applies check_c60da1b0126d_22.first = .yes ∧ a.occurrence check_c60da1b0126d_22.first = .yes) ∧
      (b.applies check_c60da1b0126d_22.second = .yes ∧ b.occurrence check_c60da1b0126d_22.second = .yes) :=
  review_iff check_c60da1b0126d_22 a b
example : tests check_c60da1b0126d_22 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《黑龙江省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec057117778aa
原文节选
第二十五条（节选）　工商行政管理部门可以向社会公布有严重不正当竞争行为的经营者及其违法事实，但是应当保守经营者的商业秘密。
相邻行为分别核对可选行为与义务
-/
def check_edfff2d48ad5_25 : Rule :=
  ⟨⟨"工商行政管理部门", .option, "向社会公布有严重不正当竞争行为的经营者及其违法事实"⟩, ⟨"但是", .duty, "保守经营者的商业秘密"⟩⟩
theorem rule_edfff2d48ad5_25 (a b : Evidence) :
    review check_edfff2d48ad5_25 a b =
      (interpret check_edfff2d48ad5_25.first.mode .yes, interpret check_edfff2d48ad5_25.second.mode .yes) ↔
      (a.applies check_edfff2d48ad5_25.first = .yes ∧ a.occurrence check_edfff2d48ad5_25.first = .yes) ∧
      (b.applies check_edfff2d48ad5_25.second = .yes ∧ b.occurrence check_edfff2d48ad5_25.second = .yes) :=
  review_iff check_edfff2d48ad5_25 a b
example : tests check_edfff2d48ad5_25 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《黑龙江省地方各级人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e871e340c4403
原文节选
第三十二条（节选）　县级以上的地方各级人民代表大会代表可以应邀列席本级人民代表大会常务委员会会议、本级人民代表大会各专门委员会会议，并可以应邀参加本级人民代表大会常务委员会、各专门委员会和常务委员会办事机构、工作机构组织的有关会议；
相邻行为分别核对可选行为与可选行为
-/
def check_84ad85b43a94_32 : Rule :=
  ⟨⟨"县级以上的地方各级人民代表大会代表", .option, "应邀列席本级人民代表大会常务委员会会议、本级人民代表大会各专门委员会会议"⟩, ⟨"并", .option, "应邀参加本级人民代表大会常务委员会、各专门委员会和常务委员会办事机构、工作机构组织的有关会议"⟩⟩
theorem rule_84ad85b43a94_32 (a b : Evidence) :
    review check_84ad85b43a94_32 a b =
      (interpret check_84ad85b43a94_32.first.mode .yes, interpret check_84ad85b43a94_32.second.mode .yes) ↔
      (a.applies check_84ad85b43a94_32.first = .yes ∧ a.occurrence check_84ad85b43a94_32.first = .yes) ∧
      (b.applies check_84ad85b43a94_32.second = .yes ∧ b.occurrence check_84ad85b43a94_32.second = .yes) :=
  review_iff check_84ad85b43a94_32 a b
example : tests check_84ad85b43a94_32 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《黑龙江省城市房地产开发管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a5e501c559d
原文节选
第十九条（节选）　开发企业在开发项目建设过程中，可以预售商品房，但应当向开发项目所在地住房和城乡建设主管部门办理预售登记，取得商品房预售许可证明，符合商品房预售条件。
相邻行为分别核对可选行为与义务
-/
def check_cd1a5c8936f2_19 : Rule :=
  ⟨⟨"开发企业在开发项目建设过程中，", .option, "预售商品房"⟩, ⟨"但", .duty, "向开发项目所在地住房和城乡建设主管部门办理预售登记，取得商品房预售许可证明，符合商品房预售条件"⟩⟩
theorem rule_cd1a5c8936f2_19 (a b : Evidence) :
    review check_cd1a5c8936f2_19 a b =
      (interpret check_cd1a5c8936f2_19.first.mode .yes, interpret check_cd1a5c8936f2_19.second.mode .yes) ↔
      (a.applies check_cd1a5c8936f2_19.first = .yes ∧ a.occurrence check_cd1a5c8936f2_19.first = .yes) ∧
      (b.applies check_cd1a5c8936f2_19.second = .yes ∧ b.occurrence check_cd1a5c8936f2_19.second = .yes) :=
  review_iff check_cd1a5c8936f2_19 a b
example : tests check_cd1a5c8936f2_19 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《黑龙江省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06dec9d7c7b
原文节选
第三十八条（节选）　劳动保障行政部门或者地方税务机关工作人员对与缴费有关的资料可以记录、录音、录像、照相和复制，但应当为缴费单位保守商业秘密。
相邻行为分别核对可选行为与义务
-/
def check_fe251720b6fc_38 : Rule :=
  ⟨⟨"劳动保障行政部门或者地方税务机关工作人员对与缴费有关的资料", .option, "记录、录音、录像、照相和复制"⟩, ⟨"但", .duty, "为缴费单位保守商业秘密"⟩⟩
theorem rule_fe251720b6fc_38 (a b : Evidence) :
    review check_fe251720b6fc_38 a b =
      (interpret check_fe251720b6fc_38.first.mode .yes, interpret check_fe251720b6fc_38.second.mode .yes) ↔
      (a.applies check_fe251720b6fc_38.first = .yes ∧ a.occurrence check_fe251720b6fc_38.first = .yes) ∧
      (b.applies check_fe251720b6fc_38.second = .yes ∧ b.occurrence check_fe251720b6fc_38.second = .yes) :=
  review_iff check_fe251720b6fc_38 a b
example : tests check_fe251720b6fc_38 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《黑龙江省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e90a41285c
原文节选
第二十八条（节选）　丧偶妇女有权自主处分本人所有的财产、继承的财产，任何人不得以任何理由干涉。
相邻行为分别核对权利与禁止
-/
def check_2e9ac0e0265f_28 : Rule :=
  ⟨⟨"丧偶妇女", .right, "自主处分本人所有的财产、继承的财产"⟩, ⟨"任何人", .ban, "以任何理由干涉"⟩⟩
theorem rule_2e9ac0e0265f_28 (a b : Evidence) :
    review check_2e9ac0e0265f_28 a b =
      (interpret check_2e9ac0e0265f_28.first.mode .yes, interpret check_2e9ac0e0265f_28.second.mode .yes) ↔
      (a.applies check_2e9ac0e0265f_28.first = .yes ∧ a.occurrence check_2e9ac0e0265f_28.first = .yes) ∧
      (b.applies check_2e9ac0e0265f_28.second = .yes ∧ b.occurrence check_2e9ac0e0265f_28.second = .yes) :=
  review_iff check_2e9ac0e0265f_28 a b
example : tests check_2e9ac0e0265f_28 =
    [.exercised, .notSeen, .notExercised, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .exercised] := by rfl

/- 《黑龙江省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ca5467c1a
原文节选
第二十五条（节选）　归侨、侨眷在其合法权益受到侵犯时，有权要求有关主管部门依法处理，或者依法向人民法院提起诉讼，任何组织或者个人不得压制或者阻挠。
相邻行为分别核对权利与禁止
-/
def check_4a7fc570db0b_25 : Rule :=
  ⟨⟨"归侨、侨眷在其合法权益受到侵犯时，", .right, "要求有关主管部门依法处理，或者依法向人民法院提起诉讼"⟩, ⟨"任何组织或者个人", .ban, "压制或者阻挠"⟩⟩
theorem rule_4a7fc570db0b_25 (a b : Evidence) :
    review check_4a7fc570db0b_25 a b =
      (interpret check_4a7fc570db0b_25.first.mode .yes, interpret check_4a7fc570db0b_25.second.mode .yes) ↔
      (a.applies check_4a7fc570db0b_25.first = .yes ∧ a.occurrence check_4a7fc570db0b_25.first = .yes) ∧
      (b.applies check_4a7fc570db0b_25.second = .yes ∧ b.occurrence check_4a7fc570db0b_25.second = .yes) :=
  review_iff check_4a7fc570db0b_25 a b
example : tests check_4a7fc570db0b_25 =
    [.exercised, .notSeen, .notExercised, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .exercised] := by rfl

/- 《黑龙江省实施《中华人民共和国种子法》条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168272a61800145
原文节选
第二十四条（节选）　种子使用者有权按照自己的意愿购买、使用种子，任何单位和个人不得非法干预。
相邻行为分别核对权利与禁止
-/
def check_9c206fe880b5_24 : Rule :=
  ⟨⟨"种子使用者", .right, "按照自己的意愿购买、使用种子"⟩, ⟨"任何单位和个人", .ban, "非法干预"⟩⟩
theorem rule_9c206fe880b5_24 (a b : Evidence) :
    review check_9c206fe880b5_24 a b =
      (interpret check_9c206fe880b5_24.first.mode .yes, interpret check_9c206fe880b5_24.second.mode .yes) ↔
      (a.applies check_9c206fe880b5_24.first = .yes ∧ a.occurrence check_9c206fe880b5_24.first = .yes) ∧
      (b.applies check_9c206fe880b5_24.second = .yes ∧ b.occurrence check_9c206fe880b5_24.second = .yes) :=
  review_iff check_9c206fe880b5_24 a b
example : tests check_9c206fe880b5_24 =
    [.exercised, .notSeen, .notExercised, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .exercised] := by rfl

/- 《黑龙江省审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284041927fc2
原文节选
第三十五条（节选）　审计机关发现被审计单位违反国家规定挪用、滥用或者非法使用贷款资金的，可以建议有关的国有金融机构采取保障贷款资金安全的相应措施，有关金融机构应当在接到审计建议书之日起30日内，将处理情况报给审计机关。
相邻行为分别核对可选行为与义务
-/
def check_b8b5bce993c6_35 : Rule :=
  ⟨⟨"审计机关发现被审计单位违反国家规定挪用、滥用或者非法使用贷款资金的，", .option, "建议有关的国有金融机构采取保障贷款资金安全的相应措施"⟩, ⟨"有关金融机构", .duty, "在接到审计建议书之日起30日内，将处理情况报给审计机关"⟩⟩
theorem rule_b8b5bce993c6_35 (a b : Evidence) :
    review check_b8b5bce993c6_35 a b =
      (interpret check_b8b5bce993c6_35.first.mode .yes, interpret check_b8b5bce993c6_35.second.mode .yes) ↔
      (a.applies check_b8b5bce993c6_35.first = .yes ∧ a.occurrence check_b8b5bce993c6_35.first = .yes) ∧
      (b.applies check_b8b5bce993c6_35.second = .yes ∧ b.occurrence check_b8b5bce993c6_35.second = .yes) :=
  review_iff check_b8b5bce993c6_35 a b
example : tests check_b8b5bce993c6_35 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《黑龙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839912f7907
原文节选
第十六条（节选）　父母或者其他监护人对违法犯罪的未成年子女或者被监护的未成年人不得拒绝履行监护职责和抚养义务，并应当配合有关部门和单位对其做好矫治、帮教工作。
相邻行为分别核对禁止与义务
-/
def check_8e306630cda0_16 : Rule :=
  ⟨⟨"父母或者其他监护人对违法犯罪的未成年子女或者被监护的未成年人", .ban, "拒绝履行监护职责和抚养义务"⟩, ⟨"并", .duty, "配合有关部门和单位对其做好矫治、帮教工作"⟩⟩
theorem rule_8e306630cda0_16 (a b : Evidence) :
    review check_8e306630cda0_16 a b =
      (interpret check_8e306630cda0_16.first.mode .yes, interpret check_8e306630cda0_16.second.mode .yes) ↔
      (a.applies check_8e306630cda0_16.first = .yes ∧ a.occurrence check_8e306630cda0_16.first = .yes) ∧
      (b.applies check_8e306630cda0_16.second = .yes ∧ b.occurrence check_8e306630cda0_16.second = .yes) :=
  review_iff check_8e306630cda0_16 a b
example : tests check_8e306630cda0_16 =
    [.breach, .absent, .notSeen, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .breach] := by rfl

/- 《黑龙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839912f7907
原文节选
第五十条（节选）　县级以上公安机关、人民检察院、人民法院办理未成年人犯罪案件时，可以对被指控犯罪的未成年人的性格特点、家庭情况、社会交往、成长经历以及实施被指控的犯罪前后的表现等情况进行社会调查，也可以委托有关组织进行社会调查，作为办理案件的参考。
相邻行为分别核对可选行为与可选行为
-/
def check_8e306630cda0_50 : Rule :=
  ⟨⟨"县级以上公安机关、人民检察院、人民法院办理未成年人犯罪案件时，", .option, "对被指控犯罪的未成年人的性格特点、家庭情况、社会交往、成长经历以及实施被指控的犯罪前后的表现等情况进行社会调查"⟩, ⟨"也", .option, "委托有关组织进行社会调查，作为办理案件的参考"⟩⟩
theorem rule_8e306630cda0_50 (a b : Evidence) :
    review check_8e306630cda0_50 a b =
      (interpret check_8e306630cda0_50.first.mode .yes, interpret check_8e306630cda0_50.second.mode .yes) ↔
      (a.applies check_8e306630cda0_50.first = .yes ∧ a.occurrence check_8e306630cda0_50.first = .yes) ∧
      (b.applies check_8e306630cda0_50.second = .yes ∧ b.occurrence check_8e306630cda0_50.second = .yes) :=
  review_iff check_8e306630cda0_50 a b
example : tests check_8e306630cda0_50 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《黑龙江省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf94aaf9569d
原文节选
第四十五条（节选）　县级以上教育、人力资源和社会保障行政部门应当组织或者委托社会中介组织对民办学校的办学条件、办学水平、财务状况等进行评估，对评估过程中发现的问题，应当督促民办学校限期整改。
相邻行为分别核对义务与义务
-/
def check_22f965fc617c_45 : Rule :=
  ⟨⟨"县级以上教育、人力资源和社会保障行政部门", .duty, "组织或者委托社会中介组织对民办学校的办学条件、办学水平、财务状况等进行评估，对评估过程中发现的问题"⟩, ⟨"", .duty, "督促民办学校限期整改"⟩⟩
theorem rule_22f965fc617c_45 (a b : Evidence) :
    review check_22f965fc617c_45 a b =
      (interpret check_22f965fc617c_45.first.mode .yes, interpret check_22f965fc617c_45.second.mode .yes) ↔
      (a.applies check_22f965fc617c_45.first = .yes ∧ a.occurrence check_22f965fc617c_45.first = .yes) ∧
      (b.applies check_22f965fc617c_45.second = .yes ∧ b.occurrence check_22f965fc617c_45.second = .yes) :=
  review_iff check_22f965fc617c_45 a b
example : tests check_22f965fc617c_45 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《黑龙江省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fada6a3bb7
原文节选
第五条（节选）　任何单位和个人不得非法阻碍依法进行的电信设施建设，不得破坏在建和已建的电信设施；
相邻行为分别核对禁止与禁止
-/
def check_dd381af9db56_5 : Rule :=
  ⟨⟨"任何单位和个人", .ban, "非法阻碍依法进行的电信设施建设"⟩, ⟨"", .ban, "破坏在建和已建的电信设施"⟩⟩
theorem rule_dd381af9db56_5 (a b : Evidence) :
    review check_dd381af9db56_5 a b =
      (interpret check_dd381af9db56_5.first.mode .yes, interpret check_dd381af9db56_5.second.mode .yes) ↔
      (a.applies check_dd381af9db56_5.first = .yes ∧ a.occurrence check_dd381af9db56_5.first = .yes) ∧
      (b.applies check_dd381af9db56_5.second = .yes ∧ b.occurrence check_dd381af9db56_5.second = .yes) :=
  review_iff check_dd381af9db56_5 a b
example : tests check_dd381af9db56_5 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《黑龙江省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f3ca6d312754
原文节选
第二十二条（节选）　公共信用工作机构、公共信用信息提供单位应当根据依法履行职责需求，按照公共信用信息目录规定的信息共享属性，共享公共信用信息，但不得用于履行职责以外的用途。
相邻行为分别核对义务与禁止
-/
def check_2d20dc786b57_22 : Rule :=
  ⟨⟨"公共信用工作机构、公共信用信息提供单位", .duty, "根据依法履行职责需求，按照公共信用信息目录规定的信息共享属性，共享公共信用信息"⟩, ⟨"但", .ban, "用于履行职责以外的用途"⟩⟩
theorem rule_2d20dc786b57_22 (a b : Evidence) :
    review check_2d20dc786b57_22 a b =
      (interpret check_2d20dc786b57_22.first.mode .yes, interpret check_2d20dc786b57_22.second.mode .yes) ↔
      (a.applies check_2d20dc786b57_22.first = .yes ∧ a.occurrence check_2d20dc786b57_22.first = .yes) ∧
      (b.applies check_2d20dc786b57_22.second = .yes ∧ b.occurrence check_2d20dc786b57_22.second = .yes) :=
  review_iff check_2d20dc786b57_22 a b
example : tests check_2d20dc786b57_22 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《黑龙江省社会矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6107709f
原文节选
第十五条（节选）　民事商事仲裁机构、劳动人事争议仲裁机构、农村土地承包仲裁机构应当依法履行职责，对受理的案件，应当引导当事人和解或者主动进行调解。
相邻行为分别核对义务与义务
-/
def check_982cf178c284_15 : Rule :=
  ⟨⟨"民事商事仲裁机构、劳动人事争议仲裁机构、农村土地承包仲裁机构", .duty, "依法履行职责，对受理的案件"⟩, ⟨"", .duty, "引导当事人和解或者主动进行调解"⟩⟩
theorem rule_982cf178c284_15 (a b : Evidence) :
    review check_982cf178c284_15 a b =
      (interpret check_982cf178c284_15.first.mode .yes, interpret check_982cf178c284_15.second.mode .yes) ↔
      (a.applies check_982cf178c284_15.first = .yes ∧ a.occurrence check_982cf178c284_15.first = .yes) ∧
      (b.applies check_982cf178c284_15.second = .yes ∧ b.occurrence check_982cf178c284_15.second = .yes) :=
  review_iff check_982cf178c284_15 a b
example : tests check_982cf178c284_15 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《黑龙江省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826a944693d
原文节选
第三十六条（节选）　强制隔离戒毒场所因不具备收治条件而拒收的，强制隔离戒毒决定机关应当将其转送到本条例第三十五条所列的具有收治条件的强制隔离戒毒场所，不得将其转为社区戒毒或者使其流向社会。
相邻行为分别核对义务与禁止
-/
def check_f2c9fc2b78f2_36 : Rule :=
  ⟨⟨"强制隔离戒毒场所因不具备收治条件而拒收的，强制隔离戒毒决定机关", .duty, "将其转送到本条例第三十五条所列的具有收治条件的强制隔离戒毒场所"⟩, ⟨"", .ban, "将其转为社区戒毒或者使其流向社会"⟩⟩
theorem rule_f2c9fc2b78f2_36 (a b : Evidence) :
    review check_f2c9fc2b78f2_36 a b =
      (interpret check_f2c9fc2b78f2_36.first.mode .yes, interpret check_f2c9fc2b78f2_36.second.mode .yes) ↔
      (a.applies check_f2c9fc2b78f2_36.first = .yes ∧ a.occurrence check_f2c9fc2b78f2_36.first = .yes) ∧
      (b.applies check_f2c9fc2b78f2_36.second = .yes ∧ b.occurrence check_f2c9fc2b78f2_36.second = .yes) :=
  review_iff check_f2c9fc2b78f2_36 a b
example : tests check_f2c9fc2b78f2_36 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《黑龙江省规范行政许可条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb636e2b00
原文节选
第五十七条（节选）　行政机关实施定期检验应当有法律、行政法规依据，并不得改变法定检验周期。
相邻行为分别核对义务与禁止
-/
def check_5c0b07f7e66c_57 : Rule :=
  ⟨⟨"行政机关实施定期检验", .duty, "有法律、行政法规依据"⟩, ⟨"并", .ban, "改变法定检验周期"⟩⟩
theorem rule_5c0b07f7e66c_57 (a b : Evidence) :
    review check_5c0b07f7e66c_57 a b =
      (interpret check_5c0b07f7e66c_57.first.mode .yes, interpret check_5c0b07f7e66c_57.second.mode .yes) ↔
      (a.applies check_5c0b07f7e66c_57.first = .yes ∧ a.occurrence check_5c0b07f7e66c_57.first = .yes) ∧
      (b.applies check_5c0b07f7e66c_57.second = .yes ∧ b.occurrence check_5c0b07f7e66c_57.second = .yes) :=
  review_iff check_5c0b07f7e66c_57 a b
example : tests check_5c0b07f7e66c_57 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《黑龙江省遗体和眼角膜捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2a21a3280
原文节选
第二十七条（节选）　市以上红十字会应当积极协调接受机构及相关部门为遗体和眼角膜捐献人集中营造纪念林或者建造纪念性建筑物、构筑物，在征得捐献人生前同意或者在其死亡后近亲属同意的前提下，可以将已经实施捐献人姓名镌刻于纪念性建筑物、构筑物上。
相邻行为分别核对义务与可选行为
-/
def check_2890d68474e8_27 : Rule :=
  ⟨⟨"市以上红十字会", .duty, "积极协调接受机构及相关部门为遗体和眼角膜捐献人集中营造纪念林或者建造纪念性建筑物、构筑物，在征得捐献人生前同意或者在其死亡后近亲属同意的前提下"⟩, ⟨"", .option, "将已经实施捐献人姓名镌刻于纪念性建筑物、构筑物上"⟩⟩
theorem rule_2890d68474e8_27 (a b : Evidence) :
    review check_2890d68474e8_27 a b =
      (interpret check_2890d68474e8_27.first.mode .yes, interpret check_2890d68474e8_27.second.mode .yes) ↔
      (a.applies check_2890d68474e8_27.first = .yes ∧ a.occurrence check_2890d68474e8_27.first = .yes) ∧
      (b.applies check_2890d68474e8_27.second = .yes ∧ b.occurrence check_2890d68474e8_27.second = .yes) :=
  review_iff check_2890d68474e8_27 a b
example : tests check_2890d68474e8_27 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文节选
第六十条（节选）　食用农产品生产者使用农药、肥料、兽药、饲料和饲料添加剂等农业投入品，应当符合法律、法规和其他有关规定，不得超过国家规定用量，并严格执行农业投入品使用安全间隔期或者休药期的规定。
相邻行为分别核对义务与禁止
-/
def check_0060519ef94d_60 : Rule :=
  ⟨⟨"食用农产品生产者使用农药、肥料、兽药、饲料和饲料添加剂等农业投入品，", .duty, "符合法律、法规和其他有关规定"⟩, ⟨"", .ban, "超过国家规定用量，并严格执行农业投入品使用安全间隔期或者休药期的规定"⟩⟩
theorem rule_0060519ef94d_60 (a b : Evidence) :
    review check_0060519ef94d_60 a b =
      (interpret check_0060519ef94d_60.first.mode .yes, interpret check_0060519ef94d_60.second.mode .yes) ↔
      (a.applies check_0060519ef94d_60.first = .yes ∧ a.occurrence check_0060519ef94d_60.first = .yes) ∧
      (b.applies check_0060519ef94d_60.second = .yes ∧ b.occurrence check_0060519ef94d_60.second = .yes) :=
  review_iff check_0060519ef94d_60 a b
example : tests check_0060519ef94d_60 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
