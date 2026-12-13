import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《吉林省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7536aac77706
原文节选
第六十一条（节选）　村务监督委员会主任一般由党员担任，可以由非村民委员会成员的村党组织班子成员兼任，村民委员会成员、村民代表中党员应当占一定比例。
同句分段核对可选行为与义务
-/
def check_445e192f3103_61 : Rule :=
  ⟨⟨"村务监督委员会主任一般由党员担任，", .option, "由非村民委员会成员的村党组织班子成员兼任"⟩, ⟨"村民委员会成员、村民代表中党员", .duty, "占一定比例"⟩⟩
theorem rule_445e192f3103_61 (a b : Evidence) :
    review check_445e192f3103_61 a b =
      (interpret check_445e192f3103_61.first.mode .yes, interpret check_445e192f3103_61.second.mode .yes) ↔
      (a.applies check_445e192f3103_61.first = .yes ∧ a.occurrence check_445e192f3103_61.first = .yes) ∧
      (b.applies check_445e192f3103_61.second = .yes ∧ b.occurrence check_445e192f3103_61.second = .yes) :=
  review_iff check_445e192f3103_61 a b
example : tests check_445e192f3103_61 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《吉林省农村集体经济组织承包合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2e96e21e4
原文节选
第二十二条（节选）　承包合同依法成立即具有法律约束力，当事人应当全面履行，任何单位和个人不得随意变更或者解除。
同句分段核对义务与禁止
-/
def check_4d9ebb1a4ac5_22 : Rule :=
  ⟨⟨"承包合同依法成立即具有法律约束力，当事人", .duty, "全面履行"⟩, ⟨"任何单位和个人", .ban, "随意变更或者解除"⟩⟩
theorem rule_4d9ebb1a4ac5_22 (a b : Evidence) :
    review check_4d9ebb1a4ac5_22 a b =
      (interpret check_4d9ebb1a4ac5_22.first.mode .yes, interpret check_4d9ebb1a4ac5_22.second.mode .yes) ↔
      (a.applies check_4d9ebb1a4ac5_22.first = .yes ∧ a.occurrence check_4d9ebb1a4ac5_22.first = .yes) ∧
      (b.applies check_4d9ebb1a4ac5_22.second = .yes ∧ b.occurrence check_4d9ebb1a4ac5_22.second = .yes) :=
  review_iff check_4d9ebb1a4ac5_22 a b
example : tests check_4d9ebb1a4ac5_22 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《吉林省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6de416dc1d3b
原文节选
第二十八条（节选）　农民专业合作社联合社接受的财政直接补助和他人捐赠，应当平均量化到成员社，其产生的收益可以由成员社按照章程进行分配。
同句分段核对义务与可选行为
-/
def check_9b3e29d2d188_28 : Rule :=
  ⟨⟨"农民专业合作社联合社接受的财政直接补助和他人捐赠，", .duty, "平均量化到成员社"⟩, ⟨"其产生的收益", .option, "由成员社按照章程进行分配"⟩⟩
theorem rule_9b3e29d2d188_28 (a b : Evidence) :
    review check_9b3e29d2d188_28 a b =
      (interpret check_9b3e29d2d188_28.first.mode .yes, interpret check_9b3e29d2d188_28.second.mode .yes) ↔
      (a.applies check_9b3e29d2d188_28.first = .yes ∧ a.occurrence check_9b3e29d2d188_28.first = .yes) ∧
      (b.applies check_9b3e29d2d188_28.second = .yes ∧ b.occurrence check_9b3e29d2d188_28.second = .yes) :=
  review_iff check_9b3e29d2d188_28 a b
example : tests check_9b3e29d2d188_28 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《吉林省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c8859c534c34
原文节选
第十九条（节选）　县级以上的人民政府、监察委员会、人民法院、人民检察院认为本级人大常委会接受备案的规范性文件存在本条例第二十四条所列情形之一的，可以书面提出审查要求；人大常委会认为上一级人大常委会接受备案的规范性文件存在本条例第二十四条所列情形之一的，可以向上一级人大常委会书面提出审查要求。
同句分段核对可选行为与可选行为
-/
def check_cb0b626188a9_19 : Rule :=
  ⟨⟨"县级以上的人民政府、监察委员会、人民法院、人民检察院认为本级人大常委会接受备案的规范性文件存在本条例第二十四条所列情形之一的，", .option, "书面提出审查要求"⟩, ⟨"人大常委会认为上一级人大常委会接受备案的规范性文件存在本条例第二十四条所列情形之一的，", .option, "向上一级人大常委会书面提出审查要求"⟩⟩
theorem rule_cb0b626188a9_19 (a b : Evidence) :
    review check_cb0b626188a9_19 a b =
      (interpret check_cb0b626188a9_19.first.mode .yes, interpret check_cb0b626188a9_19.second.mode .yes) ↔
      (a.applies check_cb0b626188a9_19.first = .yes ∧ a.occurrence check_cb0b626188a9_19.first = .yes) ∧
      (b.applies check_cb0b626188a9_19.second = .yes ∧ b.occurrence check_cb0b626188a9_19.second = .yes) :=
  review_iff check_cb0b626188a9_19 a b
example : tests check_cb0b626188a9_19 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《吉林省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de480e01bf5
原文节选
第四十八条（节选）　挖掘道路、施工产生的废弃物料应当随清随运，竣工后应当及时回填并恢复道路原状。
同句分段核对义务与义务
-/
def check_fc175734a1ee_48 : Rule :=
  ⟨⟨"挖掘道路、施工产生的废弃物料", .duty, "随清随运"⟩, ⟨"竣工后", .duty, "及时回填并恢复道路原状"⟩⟩
theorem rule_fc175734a1ee_48 (a b : Evidence) :
    review check_fc175734a1ee_48 a b =
      (interpret check_fc175734a1ee_48.first.mode .yes, interpret check_fc175734a1ee_48.second.mode .yes) ↔
      (a.applies check_fc175734a1ee_48.first = .yes ∧ a.occurrence check_fc175734a1ee_48.first = .yes) ∧
      (b.applies check_fc175734a1ee_48.second = .yes ∧ b.occurrence check_fc175734a1ee_48.second = .yes) :=
  review_iff check_fc175734a1ee_48 a b
example : tests check_fc175734a1ee_48 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《吉林省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d33ebd1274
原文节选
第十五条（节选）　常务委员会认为必要时，可以对专项工作报告作出决议，报告机关应当在决议规定的期限内，向常务委员会书面报告执行决议的情况。
同句分段核对可选行为与义务
-/
def check_8c311be551e7_15 : Rule :=
  ⟨⟨"常务委员会认为必要时，", .option, "对专项工作报告作出决议"⟩, ⟨"报告机关", .duty, "在决议规定的期限内，向常务委员会书面报告执行决议的情况"⟩⟩
theorem rule_8c311be551e7_15 (a b : Evidence) :
    review check_8c311be551e7_15 a b =
      (interpret check_8c311be551e7_15.first.mode .yes, interpret check_8c311be551e7_15.second.mode .yes) ↔
      (a.applies check_8c311be551e7_15.first = .yes ∧ a.occurrence check_8c311be551e7_15.first = .yes) ∧
      (b.applies check_8c311be551e7_15.second = .yes ∧ b.occurrence check_8c311be551e7_15.second = .yes) :=
  review_iff check_8c311be551e7_15 a b
example : tests check_8c311be551e7_15 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《吉林省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284817ce0729
原文节选
第二十二条（节选）　重型、中型载货汽车及其挂车、拖拉机及其挂车的车身或者车厢后部应当喷涂放大的牌号，字样应当端正并保持清晰。
同句分段核对义务与义务
-/
def check_cf489207f45e_22 : Rule :=
  ⟨⟨"重型、中型载货汽车及其挂车、拖拉机及其挂车的车身或者车厢后部", .duty, "喷涂放大的牌号"⟩, ⟨"字样", .duty, "端正并保持清晰"⟩⟩
theorem rule_cf489207f45e_22 (a b : Evidence) :
    review check_cf489207f45e_22 a b =
      (interpret check_cf489207f45e_22.first.mode .yes, interpret check_cf489207f45e_22.second.mode .yes) ↔
      (a.applies check_cf489207f45e_22.first = .yes ∧ a.occurrence check_cf489207f45e_22.first = .yes) ∧
      (b.applies check_cf489207f45e_22.second = .yes ∧ b.occurrence check_cf489207f45e_22.second = .yes) :=
  review_iff check_cf489207f45e_22 a b
example : tests check_cf489207f45e_22 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《吉林省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019174183dae617c
原文节选
第二十九条（节选）　设立慈善信托，应当有确定的信托财产，并且该信托财产必须是委托人合法所有的财产。
同句分段核对义务与义务
-/
def check_5fa4f7e55716_29 : Rule :=
  ⟨⟨"设立慈善信托，", .duty, "有确定的信托财产"⟩, ⟨"并且该信托财产", .duty, "是委托人合法所有的财产"⟩⟩
theorem rule_5fa4f7e55716_29 (a b : Evidence) :
    review check_5fa4f7e55716_29 a b =
      (interpret check_5fa4f7e55716_29.first.mode .yes, interpret check_5fa4f7e55716_29.second.mode .yes) ↔
      (a.applies check_5fa4f7e55716_29.first = .yes ∧ a.occurrence check_5fa4f7e55716_29.first = .yes) ∧
      (b.applies check_5fa4f7e55716_29.second = .yes ∧ b.occurrence check_5fa4f7e55716_29.second = .yes) :=
  review_iff check_5fa4f7e55716_29 a b
example : tests check_5fa4f7e55716_29 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《吉林省技术市场条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166bec2895a09be
原文节选
第三十四条（节选）　政府设立的研究开发机构、高等院校对其主要利用财政性资金取得的具有实用价值的技术成果，在完成后满两年没有以转让、许可或者入股等方式运用的，技术成果完成人有权要求依法受让该技术成果，研究开发机构、高等院校应当予以转让。
同句分段核对权利与义务
-/
def check_aa89eb196cb2_34 : Rule :=
  ⟨⟨"政府设立的研究开发机构、高等院校对其主要利用财政性资金取得的具有实用价值的技术成果，在完成后满两年没有以转让、许可或者入股等方式运用的，技术成果完成人", .right, "要求依法受让该技术成果"⟩, ⟨"研究开发机构、高等院校", .duty, "予以转让"⟩⟩
theorem rule_aa89eb196cb2_34 (a b : Evidence) :
    review check_aa89eb196cb2_34 a b =
      (interpret check_aa89eb196cb2_34.first.mode .yes, interpret check_aa89eb196cb2_34.second.mode .yes) ↔
      (a.applies check_aa89eb196cb2_34.first = .yes ∧ a.occurrence check_aa89eb196cb2_34.first = .yes) ∧
      (b.applies check_aa89eb196cb2_34.second = .yes ∧ b.occurrence check_aa89eb196cb2_34.second = .yes) :=
  review_iff check_aa89eb196cb2_34 a b
example : tests check_aa89eb196cb2_34 =
    [.exercised, .absent, .notExercised, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .exercised] := by rfl

/- 《吉林省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738d85273591c
原文节选
第十七条（节选）　妇女村民代表应当占村民代表会议组成人员的三分之一以上，多民族村民居住的村应当有人数较少的民族的代表。
同句分段核对义务与义务
-/
def check_7844bf58a150_17 : Rule :=
  ⟨⟨"妇女村民代表", .duty, "占村民代表会议组成人员的三分之一以上"⟩, ⟨"多民族村民居住的村", .duty, "有人数较少的民族的代表"⟩⟩
theorem rule_7844bf58a150_17 (a b : Evidence) :
    review check_7844bf58a150_17 a b =
      (interpret check_7844bf58a150_17.first.mode .yes, interpret check_7844bf58a150_17.second.mode .yes) ↔
      (a.applies check_7844bf58a150_17.first = .yes ∧ a.occurrence check_7844bf58a150_17.first = .yes) ∧
      (b.applies check_7844bf58a150_17.second = .yes ∧ b.occurrence check_7844bf58a150_17.second = .yes) :=
  review_iff check_7844bf58a150_17 a b
example : tests check_7844bf58a150_17 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《吉林省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f06ec50c05
原文节选
第十条（节选）　消费者有权拒绝经营者制定的不公平、不合理的交易条件，有权在平等交易条件下无歧视地进行交易。
同句分段核对权利与权利
-/
def check_e9cd50e8c94a_10 : Rule :=
  ⟨⟨"消费者", .right, "拒绝经营者制定的不公平、不合理的交易条件"⟩, ⟨"", .right, "在平等交易条件下无歧视地进行交易"⟩⟩
theorem rule_e9cd50e8c94a_10 (a b : Evidence) :
    review check_e9cd50e8c94a_10 a b =
      (interpret check_e9cd50e8c94a_10.first.mode .yes, interpret check_e9cd50e8c94a_10.second.mode .yes) ↔
      (a.applies check_e9cd50e8c94a_10.first = .yes ∧ a.occurrence check_e9cd50e8c94a_10.first = .yes) ∧
      (b.applies check_e9cd50e8c94a_10.second = .yes ∧ b.occurrence check_e9cd50e8c94a_10.second = .yes) :=
  review_iff check_e9cd50e8c94a_10 a b
example : tests check_e9cd50e8c94a_10 =
    [.exercised, .notExercised, .notExercised, .exercised, .pending, .pending, .outside, .outside,
     .pending, .pending, .exercised, .exercised] := by rfl

/- 《吉林省职业教育若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e528a2242c
原文节选
第九条（节选）　接受农业职业高中教育的新生，入学条件可以适当放宽；有条件的地方，初中毕业生凭毕业证书可以免试入学。
同句分段核对可选行为与可选行为
-/
def check_828c7e744b38_9 : Rule :=
  ⟨⟨"接受农业职业高中教育的新生，入学条件", .option, "适当放宽"⟩, ⟨"有条件的地方，初中毕业生凭毕业证书", .option, "免试入学"⟩⟩
theorem rule_828c7e744b38_9 (a b : Evidence) :
    review check_828c7e744b38_9 a b =
      (interpret check_828c7e744b38_9.first.mode .yes, interpret check_828c7e744b38_9.second.mode .yes) ↔
      (a.applies check_828c7e744b38_9.first = .yes ∧ a.occurrence check_828c7e744b38_9.first = .yes) ∧
      (b.applies check_828c7e744b38_9.second = .yes ∧ b.occurrence check_828c7e744b38_9.second = .yes) :=
  review_iff check_828c7e744b38_9 a b
example : tests check_828c7e744b38_9 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《吉林省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887af183f06
原文节选
第二十四条（节选）　县级以上人民政府住房和城乡建设主管部门应当有计划、分步骤地组织实施既有建筑节能改造，实施既有建筑节能改造应当符合建筑节能强制性标准。
同句分段核对义务与义务
-/
def check_208942c30fe6_24 : Rule :=
  ⟨⟨"县级以上人民政府住房和城乡建设主管部门", .duty, "有计划、分步骤地组织实施既有建筑节能改造"⟩, ⟨"实施既有建筑节能改造", .duty, "符合建筑节能强制性标准"⟩⟩
theorem rule_208942c30fe6_24 (a b : Evidence) :
    review check_208942c30fe6_24 a b =
      (interpret check_208942c30fe6_24.first.mode .yes, interpret check_208942c30fe6_24.second.mode .yes) ↔
      (a.applies check_208942c30fe6_24.first = .yes ∧ a.occurrence check_208942c30fe6_24.first = .yes) ∧
      (b.applies check_208942c30fe6_24.second = .yes ∧ b.occurrence check_208942c30fe6_24.second = .yes) :=
  review_iff check_208942c30fe6_24 a b
example : tests check_208942c30fe6_24 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《吉林省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de33b3e1bd1
原文节选
第八条（节选）　依法需要取得许可的，道路运输经营者从事道路运输经营应当取得道路运输经营许可证，投入运输的车辆应当取得营运证。
同句分段核对义务与义务
-/
def check_116a26f32e0c_8 : Rule :=
  ⟨⟨"依法需要取得许可的，道路运输经营者从事道路运输经营", .duty, "取得道路运输经营许可证"⟩, ⟨"投入运输的车辆", .duty, "取得营运证"⟩⟩
theorem rule_116a26f32e0c_8 (a b : Evidence) :
    review check_116a26f32e0c_8 a b =
      (interpret check_116a26f32e0c_8.first.mode .yes, interpret check_116a26f32e0c_8.second.mode .yes) ↔
      (a.applies check_116a26f32e0c_8.first = .yes ∧ a.occurrence check_116a26f32e0c_8.first = .yes) ∧
      (b.applies check_116a26f32e0c_8.second = .yes ∧ b.occurrence check_116a26f32e0c_8.second = .yes) :=
  review_iff check_116a26f32e0c_8 a b
example : tests check_116a26f32e0c_8 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《吉林省高句丽王城、王陵及贵族墓葬保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3757312a7
原文节选
第二十一条（节选）　王陵及贵族墓葬保护范围内不得种植危害文物安全的根系发达的植物，对已种植的应当限期清除。
同句分段核对禁止与义务
-/
def check_37f9f0266aea_21 : Rule :=
  ⟨⟨"王陵及贵族墓葬保护范围内", .ban, "种植危害文物安全的根系发达的植物"⟩, ⟨"对已种植的", .duty, "限期清除"⟩⟩
theorem rule_37f9f0266aea_21 (a b : Evidence) :
    review check_37f9f0266aea_21 a b =
      (interpret check_37f9f0266aea_21.first.mode .yes, interpret check_37f9f0266aea_21.second.mode .yes) ↔
      (a.applies check_37f9f0266aea_21.first = .yes ∧ a.occurrence check_37f9f0266aea_21.first = .yes) ∧
      (b.applies check_37f9f0266aea_21.second = .yes ∧ b.occurrence check_37f9f0266aea_21.second = .yes) :=
  review_iff check_37f9f0266aea_21 a b
example : tests check_37f9f0266aea_21 =
    [.breach, .absent, .notSeen, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .breach] := by rfl

end LocalLaw.Supplement
