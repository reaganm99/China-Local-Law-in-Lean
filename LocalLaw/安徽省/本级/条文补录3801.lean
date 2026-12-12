import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《安徽省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de6ba41d31
原文节选
第三条（节选）　专利工作应当遵循激励创造、推进运用、依法保护、科学管理的原则。
原则适用核对
-/
def check_f5980266d9bc_3 : Rule := ⟨"专利工作", none, .principle, "激励创造、推进运用、依法保护、科学管理的原则",
    "激励创造", ["推进运用", "依法保护", "科学管理"], none⟩
theorem rule_f5980266d9bc_3 (e : Evidence) :
    review check_f5980266d9bc_3 e = .unmet ↔ gap check_f5980266d9bc_3 e :=
  gap_iff check_f5980266d9bc_3 e
example : tests check_f5980266d9bc_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文节选
第三条（节选）　立法应当遵循《中华人民共和国立法法》规定的立法的指导思想和原则。
原则适用核对
-/
def check_f6f074ff7291_3 : Rule := ⟨"立法", none, .principle, "《中华人民共和国立法法》规定的立法的指导思想和原则",
    "《中华人民共和国立法法》规定的立法的指导思想和原则", [], none⟩
theorem rule_f6f074ff7291_3 (e : Evidence) :
    review check_f6f074ff7291_3 e = .unmet ↔ gap check_f6f074ff7291_3 e :=
  gap_iff check_f6f074ff7291_3 e
example : tests check_f6f074ff7291_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文节选
第八十七条（节选）　省人民代表大会有关专门委员会或者常务委员会工作委员会应当根据维护法制统一的原则和改革发展的需要，适时组织对法规进行清理；
办理依据核对
-/
def check_f6f074ff7291_87 : Rule := ⟨"省人民代表大会有关专门委员会或者常务委员会工作委员会", none, .basedOn, "维护法制统一的原则和改革发展的需要",
    "维护法制统一的原则和改革发展的需要", [], some "适时组织对法规进行清理"⟩
theorem rule_f6f074ff7291_87 (e : Evidence) :
    review check_f6f074ff7291_87 e = .unmet ↔ gap check_f6f074ff7291_87 e :=
  gap_iff check_f6f074ff7291_87 e
example : tests check_f6f074ff7291_87 =
    [.pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《安徽省价格条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941afdb9f67646
原文节选
第三条（节选）　经营者的价格行为，应当遵循合法、公平和诚实信用原则。
原则适用核对
-/
def check_a3d6ad48f021_3 : Rule := ⟨"经营者的价格行为，", none, .principle, "合法、公平和诚实信用原则",
    "合法、公平和诚实信用原则", [], none⟩
theorem rule_a3d6ad48f021_3 (e : Evidence) :
    review check_a3d6ad48f021_3 e = .unmet ↔ gap check_a3d6ad48f021_3 e :=
  gap_iff check_a3d6ad48f021_3 e
example : tests check_a3d6ad48f021_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《安徽省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df31ed1e0b
原文节选
第三十三条（节选）　企业实行企业事务公开应当遵循合法、及时、真实、有利于职工权益维护和企业发展的原则。
原则适用核对
-/
def check_a57eea822575_33 : Rule := ⟨"企业实行企业事务公开", none, .principle, "合法、及时、真实、有利于职工权益维护和企业发展的原则",
    "合法、及时、真实、有利于职工权益维护和企业发展的原则", [], none⟩
theorem rule_a57eea822575_33 (e : Evidence) :
    review check_a57eea822575_33 e = .unmet ↔ gap check_a57eea822575_33 e :=
  gap_iff check_a57eea822575_33 e
example : tests check_a57eea822575_33 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《安徽省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ececb3b0308ca
原文节选
第三条（节选）　在本省行政区域内从事与农业生态环境有关的生产、生活、经营、科研等活动的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_41386f0ad75b_3 : Rule := ⟨"在本省行政区域内从事与农业生态环境有关的生产、生活、经营、科研等活动的单位和个人，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_41386f0ad75b_3 (e : Evidence) :
    review check_41386f0ad75b_3 e = .unmet ↔ gap check_41386f0ad75b_3 e :=
  gap_iff check_41386f0ad75b_3 e
example : tests check_41386f0ad75b_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《安徽省农村能源建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846541d0574
原文节选
第三条（节选）　在本省行政区域内从事农村能源建设与管理的单位和个人必须遵守本条例。
遵守执行核对
-/
def check_4d620c48defe_3 : Rule := ⟨"在本省行政区域内从事农村能源建设与管理的单位和个人", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_4d620c48defe_3 (e : Evidence) :
    review check_4d620c48defe_3 e = .unmet ↔ gap check_4d620c48defe_3 e :=
  gap_iff check_4d620c48defe_3 e
example : tests check_4d620c48defe_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《安徽省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0cc232d24ea
原文节选
第三条（节选）　常务委员会行使监督职权，应当遵循《中华人民共和国各级人民代表大会常务委员会监督法》规定的监督工作的指导思想和原则。
原则适用核对
-/
def check_4c700194e7f5_3 : Rule := ⟨"常务委员会行使监督职权，", none, .principle, "《中华人民共和国各级人民代表大会常务委员会监督法》规定的监督工作的指导思想和原则",
    "《中华人民共和国各级人民代表大会常务委员会监督法》规定的监督工作的指导思想和原则", [], none⟩
theorem rule_4c700194e7f5_3 (e : Evidence) :
    review check_4c700194e7f5_3 e = .unmet ↔ gap check_4c700194e7f5_3 e :=
  gap_iff check_4c700194e7f5_3 e
example : tests check_4c700194e7f5_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《安徽省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831bdf905a6d1b
原文节选
第三十六条（节选）　非法金融活动防范与处置工作应当遵循防范为主、打早打小、综合治理、稳妥处置的原则。
原则适用核对
-/
def check_1397b993d278_36 : Rule := ⟨"非法金融活动防范与处置工作", none, .principle, "防范为主、打早打小、综合治理、稳妥处置的原则",
    "防范为主、打早打小、综合治理、稳妥处置的原则", [], none⟩
theorem rule_1397b993d278_36 (e : Evidence) :
    review check_1397b993d278_36 e = .unmet ↔ gap check_1397b993d278_36 e :=
  gap_iff check_1397b993d278_36 e
example : tests check_1397b993d278_36 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《安徽省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f5128ea21a7
原文节选
第十四条（节选）　民政、人力资源社会保障、自然资源、生态环境、住房城乡建设、交通运输、农业农村、卫生健康、退役军人事务、市场监督管理等有关部门和机构，应当按照各自职责依法开展纠纷化解工作。
依规办理核对
-/
def check_45e59abc919f_14 : Rule := ⟨"民政、人力资源社会保障、自然资源、生态环境、住房城乡建设、交通运输、农业农村、卫生健康、退役军人事务、市场监督管理等有关部门和机构，", none, .applyRule, "各自职责",
    "各自职责", [], some "依法开展纠纷化解工作"⟩
theorem rule_45e59abc919f_14 (e : Evidence) :
    review check_45e59abc919f_14 e = .unmet ↔ gap check_45e59abc919f_14 e :=
  gap_iff check_45e59abc919f_14 e
example : tests check_45e59abc919f_14 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《安徽省实施《中华人民共和国土壤污染防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fdc30f622b
原文节选
第三条（节选）　土壤污染防治应当坚持预防为主、保护优先、分类管理、风险管控、污染担责、公众参与的原则。
原则适用核对
-/
def check_f81f171ae96c_3 : Rule := ⟨"土壤污染防治", none, .principle, "预防为主、保护优先、分类管理、风险管控、污染担责、公众参与的原则",
    "预防为主、保护优先、分类管理、风险管控、污染担责、公众参与的原则", [], none⟩
theorem rule_f81f171ae96c_3 (e : Evidence) :
    review check_f81f171ae96c_3 e = .unmet ↔ gap check_f81f171ae96c_3 e :=
  gap_iff check_f81f171ae96c_3 e
example : tests check_f81f171ae96c_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《安徽省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d156c7c8d
原文节选
第二条（节选）　凡在本省境内从事矿山资源勘探、矿山设计、建设、开采和矿山安全监督、管理的单位和个人，必须遵守《矿山安全法》和本办法。
遵守执行核对
-/
def check_f641ea2e23fc_2 : Rule := ⟨"凡在本省境内从事矿山资源勘探、矿山设计、建设、开采和矿山安全监督、管理的单位和个人，", none, .observe, "《矿山安全法》和本办法",
    "《矿山安全法》和本办法", [], none⟩
theorem rule_f641ea2e23fc_2 (e : Evidence) :
    review check_f641ea2e23fc_2 e = .unmet ↔ gap check_f641ea2e23fc_2 e :=
  gap_iff check_f641ea2e23fc_2 e
example : tests check_f641ea2e23fc_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《安徽省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180745584350d6a
原文节选
第二条（节选）　在本省行政区域内从事防洪以及与防洪有关的活动，应当遵守《防洪法》和本办法。
遵守执行核对
-/
def check_e15fc4cfeab0_2 : Rule := ⟨"在本省行政区域内从事防洪以及与防洪有关的活动，", some "本省行政区域内", .observe, "《防洪法》和本办法",
    "《防洪法》和本办法", [], none⟩
theorem rule_e15fc4cfeab0_2 (e : Evidence) :
    review check_e15fc4cfeab0_2 e = .unmet ↔ gap check_e15fc4cfeab0_2 e :=
  gap_iff check_e15fc4cfeab0_2 e
example : tests check_e15fc4cfeab0_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《安徽省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadeb6a31728
原文节选
第三条（节选）　工会劳动法律监督工作应当遵循依法监督、客观公正、依靠群众、平等协商、密切合作的原则。
原则适用核对
-/
def check_eb2a0b9854ef_3 : Rule := ⟨"工会劳动法律监督工作", none, .principle, "依法监督、客观公正、依靠群众、平等协商、密切合作的原则",
    "依法监督、客观公正、依靠群众、平等协商、密切合作的原则", [], none⟩
theorem rule_eb2a0b9854ef_3 (e : Evidence) :
    review check_eb2a0b9854ef_3 e = .unmet ↔ gap check_eb2a0b9854ef_3 e :=
  gap_iff check_eb2a0b9854ef_3 e
example : tests check_eb2a0b9854ef_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《安徽省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eced22df4098e
原文节选
第九条（节选）　编制土地利用总体规划、城市规划和区域、流域的建设开发利用规划，以及农业、林业、能源、水利、交通、旅游等专业规划，应当符合气象灾害防御的要求。
符合要求核对
-/
def check_bbd810c42320_9 : Rule := ⟨"编制土地利用总体规划、城市规划和区域、流域的建设开发利用规划，以及农业、林业、能源、水利、交通、旅游等专业规划，", none, .matchRule, "气象灾害防御的要求",
    "气象灾害防御的要求", [], none⟩
theorem rule_bbd810c42320_9 (e : Evidence) :
    review check_bbd810c42320_9 e = .unmet ↔ gap check_bbd810c42320_9 e :=
  gap_iff check_bbd810c42320_9 e
example : tests check_bbd810c42320_9 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《安徽省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834a96f74b3
原文节选
第二条（节选）　经营者为消费者提供其生产、销售的商品或者提供服务，应当遵守本条例。
遵守执行核对
-/
def check_eb3019d1c5c5_2 : Rule := ⟨"经营者为消费者提供其生产、销售的商品或者提供服务，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_eb3019d1c5c5_2 (e : Evidence) :
    review check_eb3019d1c5c5_2 e = .unmet ↔ gap check_eb3019d1c5c5_2 e :=
  gap_iff check_eb3019d1c5c5_2 e
example : tests check_eb3019d1c5c5_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文节选
第三条（节选）　物业管理应当遵循党建引领、业主自治、专业服务与依法监管和指导相结合的原则。
原则适用核对
-/
def check_4e5abe519af4_3 : Rule := ⟨"物业管理", none, .principle, "党建引领、业主自治、专业服务与依法监管和指导相结合的原则",
    "党建引领、业主自治、专业服务与依法监管和指导相结合的原则", [], none⟩
theorem rule_4e5abe519af4_3 (e : Evidence) :
    review check_4e5abe519af4_3 e = .unmet ↔ gap check_4e5abe519af4_3 e :=
  gap_iff check_4e5abe519af4_3 e
example : tests check_4e5abe519af4_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《安徽省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941afe47786812
原文节选
第三条（节选）　环境保护应当坚持保护优先、预防为主、综合治理、公众参与、损害担责的原则。
原则适用核对
-/
def check_9818ce7a0287_3 : Rule := ⟨"环境保护", none, .principle, "保护优先、预防为主、综合治理、公众参与、损害担责的原则",
    "保护优先、预防为主、综合治理、公众参与、损害担责的原则", [], none⟩
theorem rule_9818ce7a0287_3 (e : Evidence) :
    review check_9818ce7a0287_3 e = .unmet ↔ gap check_9818ce7a0287_3 e :=
  gap_iff check_9818ce7a0287_3 e
example : tests check_9818ce7a0287_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《安徽省生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc60ac8b306b3
原文节选
第三条（节选）　生活垃圾分类管理应当遵循科学管理、绿色发展、党政推动、全民参与、因地制宜、城乡统筹的原则。
原则适用核对
-/
def check_10eb88f5813f_3 : Rule := ⟨"生活垃圾分类管理", none, .principle, "科学管理、绿色发展、党政推动、全民参与、因地制宜、城乡统筹的原则",
    "科学管理、绿色发展、党政推动、全民参与、因地制宜、城乡统筹的原则", [], none⟩
theorem rule_10eb88f5813f_3 (e : Evidence) :
    review check_10eb88f5813f_3 e = .unmet ↔ gap check_10eb88f5813f_3 e :=
  gap_iff check_10eb88f5813f_3 e
example : tests check_10eb88f5813f_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《安徽省矿产资源管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841bba4013c
原文节选
第二条（节选）　在本省行政区域内，勘查、开发矿产资源，必须遵守本办法。
遵守执行核对
-/
def check_a5e857bb1b65_2 : Rule := ⟨"在本省行政区域内，勘查、开发矿产资源，", some "本省行政区域内", .observe, "本办法",
    "本办法", [], none⟩
theorem rule_a5e857bb1b65_2 (e : Evidence) :
    review check_a5e857bb1b65_2 e = .unmet ↔ gap check_a5e857bb1b65_2 e :=
  gap_iff check_a5e857bb1b65_2 e
example : tests check_a5e857bb1b65_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《安徽省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba05a3de14a07
原文节选
第三十四条（节选）　道路运输载客汽车、危险货物运输车辆、重型载货汽车、半挂牵引车应当按照国家有关规定安装和使用具有信息采集、存储、交换、监控功能的设施。
依规办理核对
-/
def check_36842c2a0965_34 : Rule := ⟨"道路运输载客汽车、危险货物运输车辆、重型载货汽车、半挂牵引车", none, .applyRule, "国家有关规定",
    "国家有关规定", [], some "安装和使用具有信息采集、存储、交换、监控功能的设施"⟩
theorem rule_36842c2a0965_34 (e : Evidence) :
    review check_36842c2a0965_34 e = .unmet ↔ gap check_36842c2a0965_34 e :=
  gap_iff check_36842c2a0965_34 e
example : tests check_36842c2a0965_34 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《安徽省非煤矿山管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5ce3c069c
原文节选
第二十条（节选）　非煤矿山的开采回采率、选矿回收率和资源综合利用率应当符合审查通过的设计文件的要求。
符合要求核对
-/
def check_9a6a6185dab3_20 : Rule := ⟨"非煤矿山的开采回采率、选矿回收率和资源综合利用率", none, .matchRule, "审查通过的设计文件的要求",
    "审查通过的设计文件的要求", [], none⟩
theorem rule_9a6a6185dab3_20 (e : Evidence) :
    review check_9a6a6185dab3_20 e = .unmet ↔ gap check_9a6a6185dab3_20 e :=
  gap_iff check_9a6a6185dab3_20 e
example : tests check_9a6a6185dab3_20 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
