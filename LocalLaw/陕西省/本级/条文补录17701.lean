import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《陕西省劳动监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847d0b106e1
原文节选
第十四条（节选）　劳动保障行政部门在同级工会中聘请的劳动法律监督员可以进入用人单位调查了解其遵守劳动保障法律、法规的情况，发现用人单位违反劳动保障法律、法规的行为，有权向劳动保障行政部门提出书面建议。
相邻行为分别核对可选行为与权利
-/
def check_f5b1dab6d0c9_14 : Rule :=
  ⟨⟨"劳动保障行政部门在同级工会中聘请的劳动法律监督员", .option, "进入用人单位调查了解其遵守劳动保障法律、法规的情况，发现用人单位违反劳动保障法律、法规的行为"⟩, ⟨"", .right, "向劳动保障行政部门提出书面建议"⟩⟩
theorem rule_f5b1dab6d0c9_14 (a b : Evidence) :
    review check_f5b1dab6d0c9_14 a b =
      (interpret check_f5b1dab6d0c9_14.first.mode .yes, interpret check_f5b1dab6d0c9_14.second.mode .yes) ↔
      (a.applies check_f5b1dab6d0c9_14.first = .yes ∧ a.occurrence check_f5b1dab6d0c9_14.first = .yes) ∧
      (b.applies check_f5b1dab6d0c9_14.second = .yes ∧ b.occurrence check_f5b1dab6d0c9_14.second = .yes) :=
  review_iff check_f5b1dab6d0c9_14 a b
example : tests check_f5b1dab6d0c9_14 =
    [.chosen, .notExercised, .unused, .exercised, .pending, .pending, .outside, .outside,
     .pending, .pending, .exercised, .chosen] := by rfl

/- 《陕西省劳动监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847d0b106e1
原文节选
第十五条（节选）　劳动监察员和劳动法律监督员必须忠于职守，公正执法，文明执法，不得泄露被检查单位的商业秘密，保守劳动监察秘密，为举报人保密。
相邻行为分别核对义务与禁止
-/
def check_f5b1dab6d0c9_15 : Rule :=
  ⟨⟨"劳动监察员和劳动法律监督员", .duty, "忠于职守，公正执法，文明执法"⟩, ⟨"", .ban, "泄露被检查单位的商业秘密，保守劳动监察秘密，为举报人保密"⟩⟩
theorem rule_f5b1dab6d0c9_15 (a b : Evidence) :
    review check_f5b1dab6d0c9_15 a b =
      (interpret check_f5b1dab6d0c9_15.first.mode .yes, interpret check_f5b1dab6d0c9_15.second.mode .yes) ↔
      (a.applies check_f5b1dab6d0c9_15.first = .yes ∧ a.occurrence check_f5b1dab6d0c9_15.first = .yes) ∧
      (b.applies check_f5b1dab6d0c9_15.second = .yes ∧ b.occurrence check_f5b1dab6d0c9_15.second = .yes) :=
  review_iff check_f5b1dab6d0c9_15 a b
example : tests check_f5b1dab6d0c9_15 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《陕西省国有土地使用权出让和转让办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837680176e8
原文节选
第十七条（节选）　出让合同的一方不按合同约定交付出让金或提供土地使用权的，另一方有权解除合同，并有权请求违约赔偿。
相邻行为分别核对权利与权利
-/
def check_550fe6edd2e0_17 : Rule :=
  ⟨⟨"出让合同的一方不按合同约定交付出让金或提供土地使用权的，另一方", .right, "解除合同"⟩, ⟨"并", .right, "请求违约赔偿"⟩⟩
theorem rule_550fe6edd2e0_17 (a b : Evidence) :
    review check_550fe6edd2e0_17 a b =
      (interpret check_550fe6edd2e0_17.first.mode .yes, interpret check_550fe6edd2e0_17.second.mode .yes) ↔
      (a.applies check_550fe6edd2e0_17.first = .yes ∧ a.occurrence check_550fe6edd2e0_17.first = .yes) ∧
      (b.applies check_550fe6edd2e0_17.second = .yes ∧ b.occurrence check_550fe6edd2e0_17.second = .yes) :=
  review_iff check_550fe6edd2e0_17 a b
example : tests check_550fe6edd2e0_17 =
    [.exercised, .notExercised, .notExercised, .exercised, .pending, .pending, .outside, .outside,
     .pending, .pending, .exercised, .exercised] := by rfl

/- 《陕西省国有土地使用权出让和转让办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837680176e8
原文节选
第三十一条（节选）　划拨土地使用权补交出让金，应当区别土地的不同用途，按宗地当时评估地价的一定比例收取，最低不得低于评估地价的百分之四十。
相邻行为分别核对义务与禁止
-/
def check_550fe6edd2e0_31 : Rule :=
  ⟨⟨"划拨土地使用权补交出让金，", .duty, "区别土地的不同用途，按宗地当时评估地价的一定比例收取"⟩, ⟨"最低", .ban, "低于评估地价的百分之四十"⟩⟩
theorem rule_550fe6edd2e0_31 (a b : Evidence) :
    review check_550fe6edd2e0_31 a b =
      (interpret check_550fe6edd2e0_31.first.mode .yes, interpret check_550fe6edd2e0_31.second.mode .yes) ↔
      (a.applies check_550fe6edd2e0_31.first = .yes ∧ a.occurrence check_550fe6edd2e0_31.first = .yes) ∧
      (b.applies check_550fe6edd2e0_31.second = .yes ∧ b.occurrence check_550fe6edd2e0_31.second = .yes) :=
  review_iff check_550fe6edd2e0_31 a b
example : tests check_550fe6edd2e0_31 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《陕西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c328488b812a4
原文节选
第四十六条（节选）　县级以上人民政府负有安全生产监督管理职责的部门应当结合实际建立健全安全生产专家队伍和服务机制，可以通过购买服务的方式，委托专家、安全生产服务机构等社会力量为安全生产提供技术支撑和咨询服务。
相邻行为分别核对义务与可选行为
-/
def check_a97f9804cb12_46 : Rule :=
  ⟨⟨"县级以上人民政府负有安全生产监督管理职责的部门", .duty, "结合实际建立健全安全生产专家队伍和服务机制"⟩, ⟨"", .option, "通过购买服务的方式，委托专家、安全生产服务机构等社会力量为安全生产提供技术支撑和咨询服务"⟩⟩
theorem rule_a97f9804cb12_46 (a b : Evidence) :
    review check_a97f9804cb12_46 a b =
      (interpret check_a97f9804cb12_46.first.mode .yes, interpret check_a97f9804cb12_46.second.mode .yes) ↔
      (a.applies check_a97f9804cb12_46.first = .yes ∧ a.occurrence check_a97f9804cb12_46.first = .yes) ∧
      (b.applies check_a97f9804cb12_46.second = .yes ∧ b.occurrence check_a97f9804cb12_46.second = .yes) :=
  review_iff check_a97f9804cb12_46 a b
example : tests check_a97f9804cb12_46 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《陕西省实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fa5e01d017fa6ccfe830636
原文节选
第五十七条（节选）　县级以上人民政府应当定期组织对中小企业促进工作情况的监督检查，对违反《中华人民共和国中小企业促进法》和本办法的行为，应当责令限期整改，约谈相关责任人，对直接负责的主管人员和其他直接责任人员依法给予处分。
相邻行为分别核对义务与义务
-/
def check_4bdb5d66fb2b_57 : Rule :=
  ⟨⟨"县级以上人民政府", .duty, "定期组织对中小企业促进工作情况的监督检查，对违反《中华人民共和国中小企业促进法》和本办法的行为"⟩, ⟨"", .duty, "责令限期整改，约谈相关责任人，对直接负责的主管人员和其他直接责任人员依法给予处分"⟩⟩
theorem rule_4bdb5d66fb2b_57 (a b : Evidence) :
    review check_4bdb5d66fb2b_57 a b =
      (interpret check_4bdb5d66fb2b_57.first.mode .yes, interpret check_4bdb5d66fb2b_57.second.mode .yes) ↔
      (a.applies check_4bdb5d66fb2b_57.first = .yes ∧ a.occurrence check_4bdb5d66fb2b_57.first = .yes) ∧
      (b.applies check_4bdb5d66fb2b_57.second = .yes ∧ b.occurrence check_4bdb5d66fb2b_57.second = .yes) :=
  review_iff check_4bdb5d66fb2b_57 a b
example : tests check_4bdb5d66fb2b_57 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《陕西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128346dd57480
原文节选
第十三条（节选）　代表在审议议案和报告时，有权发表审议意见，提出口头询问或者书面询问，有关国家机关负责人应当按照大会秘书处的通知列席会议，听取审议意见，回答询问。
相邻行为分别核对权利与义务
-/
def check_b2b4f1052571_13 : Rule :=
  ⟨⟨"代表在审议议案和报告时，", .right, "发表审议意见，提出口头询问或者书面询问"⟩, ⟨"有关国家机关负责人", .duty, "按照大会秘书处的通知列席会议，听取审议意见，回答询问"⟩⟩
theorem rule_b2b4f1052571_13 (a b : Evidence) :
    review check_b2b4f1052571_13 a b =
      (interpret check_b2b4f1052571_13.first.mode .yes, interpret check_b2b4f1052571_13.second.mode .yes) ↔
      (a.applies check_b2b4f1052571_13.first = .yes ∧ a.occurrence check_b2b4f1052571_13.first = .yes) ∧
      (b.applies check_b2b4f1052571_13.second = .yes ∧ b.occurrence check_b2b4f1052571_13.second = .yes) :=
  review_iff check_b2b4f1052571_13 a b
example : tests check_b2b4f1052571_13 =
    [.exercised, .absent, .notExercised, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .exercised] := by rfl

/- 《陕西省实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b266ce84b08b1
原文节选
第十三条（节选）　中小学校（含中等职业学校、特殊教育学校、专门学校）应当按照国家及本省规定聘任法治副校长，配备受过专业培养或者经过专门培训、能够胜任法治教育任务的教师，可以聘任校外法治辅导员，对未成年学生进行有针对性的预防犯罪教育，协助学校、公安机关、司法行政部门按照法律和相关规定对有不良行为、严重不良行为的未成年学生进行管理教育或者矫治教育。
相邻行为分别核对义务与可选行为
-/
def check_77f92a76a749_13 : Rule :=
  ⟨⟨"中小学校（含中等职业学校、特殊教育学校、专门学校）", .duty, "按照国家及本省规定聘任法治副校长，配备受过专业培养或者经过专门培训、能够胜任法治教育任务的教师"⟩, ⟨"", .option, "聘任校外法治辅导员，对未成年学生进行有针对性的预防犯罪教育，协助学校、公安机关、司法行政部门按照法律和相关规定对有不良行为、严重不良行为的未成年学生进行管理教育或者矫治教育"⟩⟩
theorem rule_77f92a76a749_13 (a b : Evidence) :
    review check_77f92a76a749_13 a b =
      (interpret check_77f92a76a749_13.first.mode .yes, interpret check_77f92a76a749_13.second.mode .yes) ↔
      (a.applies check_77f92a76a749_13.first = .yes ∧ a.occurrence check_77f92a76a749_13.first = .yes) ∧
      (b.applies check_77f92a76a749_13.second = .yes ∧ b.occurrence check_77f92a76a749_13.second = .yes) :=
  review_iff check_77f92a76a749_13 a b
example : tests check_77f92a76a749_13 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《陕西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9905390c99
原文节选
第二十一条（节选）　房屋所有权人出租的建筑物应当符合消防安全要求，房屋所有权人应当与使用人约定消防安全责任；
相邻行为分别核对义务与义务
-/
def check_a983eb2c3aed_21 : Rule :=
  ⟨⟨"房屋所有权人出租的建筑物", .duty, "符合消防安全要求"⟩, ⟨"房屋所有权人", .duty, "与使用人约定消防安全责任"⟩⟩
theorem rule_a983eb2c3aed_21 (a b : Evidence) :
    review check_a983eb2c3aed_21 a b =
      (interpret check_a983eb2c3aed_21.first.mode .yes, interpret check_a983eb2c3aed_21.second.mode .yes) ↔
      (a.applies check_a983eb2c3aed_21.first = .yes ∧ a.occurrence check_a983eb2c3aed_21.first = .yes) ∧
      (b.applies check_a983eb2c3aed_21.second = .yes ∧ b.occurrence check_a983eb2c3aed_21.second = .yes) :=
  review_iff check_a983eb2c3aed_21 a b
example : tests check_a983eb2c3aed_21 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《陕西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9905390c99
原文节选
第七十条（节选）　国家综合性消防救援队、专职消防队在执行火灾扑救、应急救援任务时，交通执勤人员应当保证消防车优先通行，必要时实行交通管制，可以使用封闭或者限制通行的道路、空场；
相邻行为分别核对义务与可选行为
-/
def check_a983eb2c3aed_70 : Rule :=
  ⟨⟨"国家综合性消防救援队、专职消防队在执行火灾扑救、应急救援任务时，交通执勤人员", .duty, "保证消防车优先通行，必要时实行交通管制"⟩, ⟨"", .option, "使用封闭或者限制通行的道路、空场"⟩⟩
theorem rule_a983eb2c3aed_70 (a b : Evidence) :
    review check_a983eb2c3aed_70 a b =
      (interpret check_a983eb2c3aed_70.first.mode .yes, interpret check_a983eb2c3aed_70.second.mode .yes) ↔
      (a.applies check_a983eb2c3aed_70.first = .yes ∧ a.occurrence check_a983eb2c3aed_70.first = .yes) ∧
      (b.applies check_a983eb2c3aed_70.second = .yes ∧ b.occurrence check_a983eb2c3aed_70.second = .yes) :=
  review_iff check_a983eb2c3aed_70 a b
example : tests check_a983eb2c3aed_70 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《陕西省渭河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd28c7c7a6e
原文节选
第七十五条（节选）　渭河生态区城市核心区段的二级管控区应当以生态保护修复治理为主，可以建设基础设施、体育健身设施；
相邻行为分别核对义务与可选行为
-/
def check_872bf1468634_75 : Rule :=
  ⟨⟨"渭河生态区城市核心区段的二级管控区", .duty, "以生态保护修复治理为主"⟩, ⟨"", .option, "建设基础设施、体育健身设施"⟩⟩
theorem rule_872bf1468634_75 (a b : Evidence) :
    review check_872bf1468634_75 a b =
      (interpret check_872bf1468634_75.first.mode .yes, interpret check_872bf1468634_75.second.mode .yes) ↔
      (a.applies check_872bf1468634_75.first = .yes ∧ a.occurrence check_872bf1468634_75.first = .yes) ∧
      (b.applies check_872bf1468634_75.second = .yes ∧ b.occurrence check_872bf1468634_75.second = .yes) :=
  review_iff check_872bf1468634_75 a b
example : tests check_872bf1468634_75 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《陕西省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017433fd38357ca1
原文节选
第五十二条（节选）　所在单位接到通知后应当立即为其调整工作岗位，但不得因此解除劳动关系，并对其病状及调整原因承担保密责任。
相邻行为分别核对义务与禁止
-/
def check_cd25b39cb4e5_52 : Rule :=
  ⟨⟨"所在单位接到通知后", .duty, "立即为其调整工作岗位"⟩, ⟨"但", .ban, "因此解除劳动关系，并对其病状及调整原因承担保密责任"⟩⟩
theorem rule_cd25b39cb4e5_52 (a b : Evidence) :
    review check_cd25b39cb4e5_52 a b =
      (interpret check_cd25b39cb4e5_52.first.mode .yes, interpret check_cd25b39cb4e5_52.second.mode .yes) ↔
      (a.applies check_cd25b39cb4e5_52.first = .yes ∧ a.occurrence check_cd25b39cb4e5_52.first = .yes) ∧
      (b.applies check_cd25b39cb4e5_52.second = .yes ∧ b.occurrence check_cd25b39cb4e5_52.second = .yes) :=
  review_iff check_cd25b39cb4e5_52 a b
example : tests check_cd25b39cb4e5_52 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
