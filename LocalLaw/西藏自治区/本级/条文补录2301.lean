import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《西藏自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a5d3c0942
原文节选
第十四条（节选）　提请自治区人大常委会审议的人事任免案，提请人应当以藏汉两种文字书面提出，并报送相关材料。
并列行为核对
-/
def check_6075cdd2f89f_14 : Rule := ⟨"提请自治区人大常委会审议的人事任免案，提请人", "以藏汉两种文字书面提出", .none, "报送相关材料"⟩
theorem rule_6075cdd2f89f_14 (e : Evidence) :
    review check_6075cdd2f89f_14 e = .met ↔ fulfilled check_6075cdd2f89f_14 e :=
  met_iff check_6075cdd2f89f_14 e
example : tests check_6075cdd2f89f_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a5d3c0942
原文节选
第二十五条（节选）　自治区人大常委会通过的国家机关工作人员职务任免，应当发文通知有关机关，并在自治区人大常委会公报和自治区主要新闻媒体上公布。
并列行为核对
-/
def check_6075cdd2f89f_25 : Rule := ⟨"自治区人大常委会通过的国家机关工作人员职务任免，", "发文通知有关机关", .none, "在自治区人大常委会公报和自治区主要新闻媒体上公布"⟩
theorem rule_6075cdd2f89f_25 (e : Evidence) :
    review check_6075cdd2f89f_25 e = .met ↔ fulfilled check_6075cdd2f89f_25 e :=
  met_iff check_6075cdd2f89f_25 e
example : tests check_6075cdd2f89f_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186160e172e60a8
原文节选
第四十五条（节选）　常务委员会会议通过的地方性法规、决议、决定、人事任免事项等，应当以国家通用语言文字在《西藏日报》、西藏人大网等媒体上公布，并在常务委员会公报上刊登，
并列行为核对
-/
def check_fa0928595963_45 : Rule := ⟨"常务委员会会议通过的地方性法规、决议、决定、人事任免事项等，", "以国家通用语言文字在《西藏日报》、西藏人大网等媒体上公布", .none, "在常务委员会公报上刊登"⟩
theorem rule_fa0928595963_45 (e : Evidence) :
    review check_fa0928595963_45 e = .met ↔ fulfilled check_fa0928595963_45 e :=
  met_iff check_fa0928595963_45 e
example : tests check_fa0928595963_45 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926f6956e834c1
原文节选
第三十六条（节选）　政务服务中心应当设立现场投诉举报窗口、信箱并公布举报电话，
并列行为核对
-/
def check_dcc6233eef38_36 : Rule := ⟨"政务服务中心", "设立现场投诉举报窗口、信箱", .none, "公布举报电话"⟩
theorem rule_dcc6233eef38_36 (e : Evidence) :
    review check_dcc6233eef38_36 e = .met ↔ fulfilled check_dcc6233eef38_36 e :=
  met_iff check_dcc6233eef38_36 e
example : tests check_dcc6233eef38_36 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e8a524be
原文节选
第二十七条（节选）　保修期和保修范围由合同约定，在保修期和保修范围内出现的质量问题，施工单位应当履行保修义务，并对造成的损失依法承担赔偿责任。
并列行为核对
-/
def check_e82a8b2dd0b1_27 : Rule := ⟨"保修期和保修范围由合同约定，在保修期和保修范围内出现的质量问题，施工单位", "履行保修义务", .none, "对造成的损失依法承担赔偿责任"⟩
theorem rule_e82a8b2dd0b1_27 (e : Evidence) :
    review check_e82a8b2dd0b1_27 e = .met ↔ fulfilled check_e82a8b2dd0b1_27 e :=
  met_iff check_e82a8b2dd0b1_27 e
example : tests check_e82a8b2dd0b1_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区冰川保护条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914981a0e210a9
原文节选
第十五条（节选）　保护名录应当定期更新，并向社会公布。
并列公开核对
-/
def check_3f3efb4dc3c9_15 : Rule := ⟨"保护名录", "定期更新", .audience "向社会", "公布"⟩
theorem rule_3f3efb4dc3c9_15 (e : Evidence) :
    review check_3f3efb4dc3c9_15 e = .met ↔ fulfilled check_3f3efb4dc3c9_15 e :=
  met_iff check_3f3efb4dc3c9_15 e
example : tests check_3f3efb4dc3c9_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《西藏自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850afc24ac00df
原文节选
第二十七条（节选）　从事动物诊疗活动的机构，应当具备法律规定的条件，取得县级以上人民政府农业农村主管部门核发的动物诊疗许可证，并在规定的诊疗活动范围内开展动物诊疗活动。
并列行为核对
-/
def check_9996afb87eda_27 : Rule := ⟨"从事动物诊疗活动的机构，", "具备法律规定的条件，取得县级以上人民政府农业农村主管部门核发的动物诊疗许可证", .none, "在规定的诊疗活动范围内开展动物诊疗活动"⟩
theorem rule_9996afb87eda_27 (e : Evidence) :
    review check_9996afb87eda_27 e = .met ↔ fulfilled check_9996afb87eda_27 e :=
  met_iff check_9996afb87eda_27 e
example : tests check_9996afb87eda_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f16a0239d15e1
原文节选
第二十九条（节选）　物业服务企业应当合理设置装饰装修垃圾临时堆放场所并负责日常管理工作；
并列行为核对
-/
def check_8ec04bb8721f_29 : Rule := ⟨"物业服务企业", "合理设置装饰装修垃圾临时堆放场所", .none, "负责日常管理工作"⟩
theorem rule_8ec04bb8721f_29 (e : Evidence) :
    review check_8ec04bb8721f_29 e = .met ↔ fulfilled check_8ec04bb8721f_29 e :=
  met_iff check_8ec04bb8721f_29 e
example : tests check_8ec04bb8721f_29 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139bb762923b3
原文节选
第十二条（节选）　依法实行排污许可管理的企业事业单位，应当取得排污许可证，并按照排污许可证的规定排放污染物。
并列行为核对
-/
def check_1c5e40ec8ca9_12 : Rule := ⟨"依法实行排污许可管理的企业事业单位，", "取得排污许可证", .none, "按照排污许可证的规定排放污染物"⟩
theorem rule_1c5e40ec8ca9_12 (e : Evidence) :
    review check_1c5e40ec8ca9_12 e = .met ↔ fulfilled check_1c5e40ec8ca9_12 e :=
  met_iff check_1c5e40ec8ca9_12 e
example : tests check_1c5e40ec8ca9_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca34fe4355989
原文节选
第五十五条（节选）　宗教团体、宗教院校、宗教活动场所对所占有、使用的文物应当登记入账，安排专人负责管理，建立账目清晰、账物相符、分类科学、编目详明、查用方便的文物保管档案，并报县级以上文物行政部门备案；
并列行为核对
-/
def check_72b689561d53_55 : Rule := ⟨"宗教团体、宗教院校、宗教活动场所对所占有、使用的文物", "登记入账，安排专人负责管理，建立账目清晰、账物相符、分类科学、编目详明、查用方便的文物保管档案", .none, "报县级以上文物行政部门备案"⟩
theorem rule_72b689561d53_55 (e : Evidence) :
    review check_72b689561d53_55 e = .met ↔ fulfilled check_72b689561d53_55 e :=
  met_iff check_72b689561d53_55 e
example : tests check_72b689561d53_55 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aba35b6220d4
原文节选
第九条（节选）　在组织实施应用类科技项目时，应当明确项目承担者的科技成果转化义务，加强知识产权管理，并将科技成果转化和知识产权创造、运用作为立项和验收的重要内容和依据。
并列行为核对
-/
def check_62a7c8aac3fc_9 : Rule := ⟨"在组织实施应用类科技项目时，", "明确项目承担者的科技成果转化义务，加强知识产权管理", .none, "将科技成果转化和知识产权创造、运用作为立项和验收的重要内容和依据"⟩
theorem rule_62a7c8aac3fc_9 (e : Evidence) :
    review check_62a7c8aac3fc_9 e = .met ↔ fulfilled check_62a7c8aac3fc_9 e :=
  met_iff check_62a7c8aac3fc_9 e
example : tests check_62a7c8aac3fc_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f1d06c8273519
原文节选
第二十四条（节选）　县级以上的各级人民代表大会有关专门委员会和常务委员会办事机构、工作机构，乡、民族乡、镇的人民代表大会主席团应当督促、检查代表建议、批评和意见的办理工作，建立健全办理工作评价机制，并向社会公开办理情况。
并列公开核对
-/
def check_0dd80e945d31_24 : Rule := ⟨"县级以上的各级人民代表大会有关专门委员会和常务委员会办事机构、工作机构，乡、民族乡、镇的人民代表大会主席团", "督促、检查代表建议、批评和意见的办理工作，建立健全办理工作评价机制", .audience "向社会", "公开办理情况"⟩
theorem rule_0dd80e945d31_24 (e : Evidence) :
    review check_0dd80e945d31_24 e = .met ↔ fulfilled check_0dd80e945d31_24 e :=
  met_iff check_0dd80e945d31_24 e
example : tests check_0dd80e945d31_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601960e555cf075b8
原文节选
第十条（节选）　章程应当由全体设立人参加的设立大会一致通过，并对农牧民专业合作社及其成员具有约束力。
并列行为核对
-/
def check_d65b11640eb8_10 : Rule := ⟨"章程", "由全体设立人参加的设立大会一致通过", .none, "对农牧民专业合作社及其成员具有约束力"⟩
theorem rule_d65b11640eb8_10 (e : Evidence) :
    review check_d65b11640eb8_10 e = .met ↔ fulfilled check_d65b11640eb8_10 e :=
  met_iff check_d65b11640eb8_10 e
example : tests check_d65b11640eb8_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca333184e53af
原文节选
第二十七条（节选）　人大常委会审查和批准本级预算调整方案、决算、国民经济和社会发展计划调整方案前，人大财政经济委员会应当进行初步审查，提出初步审查意见反馈政府及其有关部门研究，并向常委会提出审查报告。
并列行为核对
-/
def check_f88e84215aea_27 : Rule := ⟨"人大常委会审查和批准本级预算调整方案、决算、国民经济和社会发展计划调整方案前，人大财政经济委员会", "进行初步审查，提出初步审查意见反馈政府及其有关部门研究", .none, "向常委会提出审查报告"⟩
theorem rule_f88e84215aea_27 (e : Evidence) :
    review check_f88e84215aea_27 e = .met ↔ fulfilled check_f88e84215aea_27 e :=
  met_iff check_f88e84215aea_27 e
example : tests check_f88e84215aea_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f56fa535a3
原文节选
第十三条（节选）　从事档案咨询、整理、评估、鉴定、技术服务等中介服务的机构，应当依法注册登记，并向注册登记所在地县级以上人民政府档案行政部门备案。
并列行为核对
-/
def check_2baa97a9bbce_13 : Rule := ⟨"从事档案咨询、整理、评估、鉴定、技术服务等中介服务的机构，", "依法注册登记", .none, "向注册登记所在地县级以上人民政府档案行政部门备案"⟩
theorem rule_2baa97a9bbce_13 (e : Evidence) :
    review check_2baa97a9bbce_13 e = .met ↔ fulfilled check_2baa97a9bbce_13 e :=
  met_iff check_2baa97a9bbce_13 e
example : tests check_2baa97a9bbce_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019752e65b9a44d8
原文节选
第五十三条（节选）　文化、体育活动中心等公共场所，应当向残疾人免费开放，并提供方便。
并列行为核对
-/
def check_1dfd55235607_53 : Rule := ⟨"文化、体育活动中心等公共场所，", "向残疾人免费开放", .none, "提供方便"⟩
theorem rule_1dfd55235607_53 (e : Evidence) :
    review check_1dfd55235607_53 e = .met ↔ fulfilled check_1dfd55235607_53 e :=
  met_iff check_1dfd55235607_53 e
example : tests check_1dfd55235607_53 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139c1b5a7240f
原文节选
第二十五条（节选）　不能综合利用，确需废弃的，应当堆放在水土保持方案确定的专门存放地，并采取相应的防护措施保证不产生新的危害。
并列行为核对
-/
def check_e236ca883642_25 : Rule := ⟨"不能综合利用，确需废弃的，", "堆放在水土保持方案确定的专门存放地", .none, "采取相应的防护措施保证不产生新的危害"⟩
theorem rule_e236ca883642_25 (e : Evidence) :
    review check_e236ca883642_25 e = .met ↔ fulfilled check_e236ca883642_25 e :=
  met_iff check_e236ca883642_25 e
example : tests check_e236ca883642_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2702e13e0bd7
原文节选
第十六条（节选）　高危娱乐、极限运动等项目经营者，应当具备保障消费者人身、财产安全的技术条件、设施和必要的救护设施及救护人员，并制定应急措施和救护方案。
并列行为核对
-/
def check_eb986fca3ed3_16 : Rule := ⟨"高危娱乐、极限运动等项目经营者，", "具备保障消费者人身、财产安全的技术条件、设施和必要的救护设施及救护人员", .none, "制定应急措施和救护方案"⟩
theorem rule_eb986fca3ed3_16 (e : Evidence) :
    review check_eb986fca3ed3_16 e = .met ↔ fulfilled check_eb986fca3ed3_16 e :=
  met_iff check_eb986fca3ed3_16 e
example : tests check_eb986fca3ed3_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国畜牧法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f168ae3ad12a6
原文节选
第二十六条（节选）　自治区人民政府农业农村主管部门应当根据国家畜禽屠宰质量安全风险监测计划，结合本行政区域实际情况，制定自治区畜禽屠宰质量安全风险监测方案并组织实施，
并列行为核对
-/
def check_ba9b2324490a_26 : Rule := ⟨"自治区人民政府农业农村主管部门", "根据国家畜禽屠宰质量安全风险监测计划，结合本行政区域实际情况，制定自治区畜禽屠宰质量安全风险监测方案", .none, "组织实施"⟩
theorem rule_ba9b2324490a_26 (e : Evidence) :
    review check_ba9b2324490a_26 e = .met ↔ fulfilled check_ba9b2324490a_26 e :=
  met_iff check_ba9b2324490a_26 e
example : tests check_ba9b2324490a_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e985d7a15362
原文节选
第三十四条（节选）　矿山企业每年必须制定预防矿山事故的安全措施并组织实施，
并列行为核对
-/
def check_6dd67b2d6b66_34 : Rule := ⟨"矿山企业每年", "制定预防矿山事故的安全措施", .none, "组织实施"⟩
theorem rule_6dd67b2d6b66_34 (e : Evidence) :
    review check_6dd67b2d6b66_34 e = .met ↔ fulfilled check_6dd67b2d6b66_34 e :=
  met_iff check_6dd67b2d6b66_34 e
example : tests check_6dd67b2d6b66_34 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e985d7a15362
原文节选
第三十六条（节选）　矿山企业应必须按照国家规定的安全条件进行生产，并安排部分资金。
并列行为核对
-/
def check_6dd67b2d6b66_36 : Rule := ⟨"矿山企业应", "按照国家规定的安全条件进行生产", .none, "安排部分资金"⟩
theorem rule_6dd67b2d6b66_36 (e : Evidence) :
    review check_6dd67b2d6b66_36 e = .met ↔ fulfilled check_6dd67b2d6b66_36 e :=
  met_iff check_6dd67b2d6b66_36 e
example : tests check_6dd67b2d6b66_36 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0fdacba24d56
原文节选
第二十四条（节选）　接受投诉、举报的部门应当在职责范围内及时调查处理，并将调查处理结果反馈投诉人、举报人。
并列行为核对
-/
def check_6a78d5be8e88_24 : Rule := ⟨"接受投诉、举报的部门", "在职责范围内及时调查处理", .none, "将调查处理结果反馈投诉人、举报人"⟩
theorem rule_6a78d5be8e88_24 (e : Evidence) :
    review check_6a78d5be8e88_24 e = .met ↔ fulfilled check_6a78d5be8e88_24 e :=
  met_iff check_6a78d5be8e88_24 e
example : tests check_6a78d5be8e88_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ee5a91e18
原文节选
第二十二条（节选）　自治区人民政府负责管理地震工作的部门应当按照国家有关规定,在地震行业网和互联网上建立地震监测信息共享网站，实行信息共享，并依法向社会发布地震监测信息。
并列依据核对
-/
def check_c8a4fd7ea7a5_22 : Rule := ⟨"自治区人民政府负责管理地震工作的部门", "按照国家有关规定,在地震行业网和互联网上建立地震监测信息共享网站，实行信息共享", .legalBasis "依法", "向社会发布地震监测信息"⟩
theorem rule_c8a4fd7ea7a5_22 (e : Evidence) :
    review check_c8a4fd7ea7a5_22 e = .met ↔ fulfilled check_c8a4fd7ea7a5_22 e :=
  met_iff check_c8a4fd7ea7a5_22 e
example : tests check_c8a4fd7ea7a5_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ee5a91e18
原文节选
第四十条（节选）　从事地震安全性评价的单位应当按照国家有关标准和技术规范开展地震安全性评价，并对地震安全性评价工作和报告的质量负责。
并列行为核对
-/
def check_c8a4fd7ea7a5_40 : Rule := ⟨"从事地震安全性评价的单位", "按照国家有关标准和技术规范开展地震安全性评价", .none, "对地震安全性评价工作和报告的质量负责"⟩
theorem rule_c8a4fd7ea7a5_40 (e : Evidence) :
    review check_c8a4fd7ea7a5_40 e = .met ↔ fulfilled check_c8a4fd7ea7a5_40 e :=
  met_iff check_c8a4fd7ea7a5_40 e
example : tests check_c8a4fd7ea7a5_40 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ee5a91e18
原文节选
第四十五条（节选）　机关、团体、企业事业等单位，应当适时排查地震可能引发的次生灾害隐患，开展防震减灾知识宣传教育，组织开展各种形式的地震应急避险、救援演练，并配备应急包等必要的自救互救装备。
并列行为核对
-/
def check_c8a4fd7ea7a5_45 : Rule := ⟨"机关、团体、企业事业等单位，", "适时排查地震可能引发的次生灾害隐患，开展防震减灾知识宣传教育，组织开展各种形式的地震应急避险、救援演练", .none, "配备应急包等必要的自救互救装备"⟩
theorem rule_c8a4fd7ea7a5_45 (e : Evidence) :
    review check_c8a4fd7ea7a5_45 e = .met ↔ fulfilled check_c8a4fd7ea7a5_45 e :=
  met_iff check_c8a4fd7ea7a5_45 e
example : tests check_c8a4fd7ea7a5_45 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019afbeb461e56dd
原文节选
第八条（节选）　从事建筑活动的专业技术人员，应当依照国家法律法规取得相应的执业资格证书，并在其执业资格证书许可的范围内从事建筑活动。
并列行为核对
-/
def check_06ac4c5cfcec_8 : Rule := ⟨"从事建筑活动的专业技术人员，", "依照国家法律法规取得相应的执业资格证书", .none, "在其执业资格证书许可的范围内从事建筑活动"⟩
theorem rule_06ac4c5cfcec_8 (e : Evidence) :
    review check_06ac4c5cfcec_8 e = .met ↔ fulfilled check_06ac4c5cfcec_8 e :=
  met_iff check_06ac4c5cfcec_8 e
example : tests check_06ac4c5cfcec_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faf20e3bd5
原文节选
第三十条（节选）　志愿服务活动经费的来源及使用情况应当向社会公开，并接受政府有关部门、捐赠者、资助者、志愿者的监督。
并列行为核对
-/
def check_4981980315b6_30 : Rule := ⟨"志愿服务活动经费的来源及使用情况", "向社会公开", .none, "接受政府有关部门、捐赠者、资助者、志愿者的监督"⟩
theorem rule_4981980315b6_30 (e : Evidence) :
    review check_4981980315b6_30 e = .met ↔ fulfilled check_4981980315b6_30 e :=
  met_iff check_4981980315b6_30 e
example : tests check_4981980315b6_30 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16932ba812fa
原文节选
第十二条（节选）　新闻媒体应当开展文物保护法律法规和文物保护知识的宣传报道，并依法对危害文物安全、破坏文物的行为进行舆论监督。
并列依据核对
-/
def check_51bd77633b37_12 : Rule := ⟨"新闻媒体", "开展文物保护法律法规和文物保护知识的宣传报道", .legalBasis "依法", "对危害文物安全、破坏文物的行为进行舆论监督"⟩
theorem rule_51bd77633b37_12 (e : Evidence) :
    review check_51bd77633b37_12 e = .met ↔ fulfilled check_51bd77633b37_12 e :=
  met_iff check_51bd77633b37_12 e
example : tests check_51bd77633b37_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《西藏自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cdddc106e061a
原文节选
第五十三条（节选）　旅行社和旅游者应当租用取得道路运输经营许可证的车辆，并签订书面合同。
并列行为核对
-/
def check_88912db05c36_53 : Rule := ⟨"旅行社和旅游者", "租用取得道路运输经营许可证的车辆", .none, "签订书面合同"⟩
theorem rule_88912db05c36_53 (e : Evidence) :
    review check_88912db05c36_53 e = .met ↔ fulfilled check_88912db05c36_53 e :=
  met_iff check_88912db05c36_53 e
example : tests check_88912db05c36_53 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790724c1125d4b
原文节选
第十五条（节选）　转让无线电频率使用权的，受让人应当符合取得无线电频率使用许可的法定条件，并提交双方转让协议，
并列行为核对
-/
def check_0bb85db506d1_15 : Rule := ⟨"转让无线电频率使用权的，受让人", "符合取得无线电频率使用许可的法定条件", .none, "提交双方转让协议"⟩
theorem rule_0bb85db506d1_15 (e : Evidence) :
    review check_0bb85db506d1_15 e = .met ↔ fulfilled check_0bb85db506d1_15 e :=
  met_iff check_0bb85db506d1_15 e
example : tests check_0bb85db506d1_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区民用机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed80da2d3f
原文节选
第二十七条（节选）　在民用机场规划用地区域内建设的项目应当依法严格审批，并符合国家有关民用机场净空保护和飞行安全的技术规范要求。
并列行为核对
-/
def check_655d09f74285_27 : Rule := ⟨"在民用机场规划用地区域内建设的项目", "依法严格审批", .none, "符合国家有关民用机场净空保护和飞行安全的技术规范要求"⟩
theorem rule_655d09f74285_27 (e : Evidence) :
    review check_655d09f74285_27 e = .met ↔ fulfilled check_655d09f74285_27 e :=
  met_iff check_655d09f74285_27 e
example : tests check_655d09f74285_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区气候资源条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab74cb1017dd
原文节选
第四十二条（节选）　经国务院气象主管机构批准，在自治区行政区域内从事气候资源监测、评价、气候可行性论证等气候资源开发利用活动的境外组织和个人，应当向自治区气象主管机构备案，并接受监督管理。
并列行为核对
-/
def check_94a51d5fa0e1_42 : Rule := ⟨"经国务院气象主管机构批准，在自治区行政区域内从事气候资源监测、评价、气候可行性论证等气候资源开发利用活动的境外组织和个人，", "向自治区气象主管机构备案", .none, "接受监督管理"⟩
theorem rule_94a51d5fa0e1_42 (e : Evidence) :
    review check_94a51d5fa0e1_42 e = .met ↔ fulfilled check_94a51d5fa0e1_42 e :=
  met_iff check_94a51d5fa0e1_42 e
example : tests check_94a51d5fa0e1_42 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019752f133494531
原文节选
第九条（节选）　兴建水利工程应当依法办理规划、环境保护、土地利用、资源利用、安全生产、质量监督、开工建设等审批手续，并实行项目法人责任制、招标投标制、建筑工程监理制、合同管理制和工程质量终身负责制。
并列行为核对
-/
def check_f40b13485c62_9 : Rule := ⟨"兴建水利工程", "依法办理规划、环境保护、土地利用、资源利用、安全生产、质量监督、开工建设等审批手续", .none, "实行项目法人责任制、招标投标制、建筑工程监理制、合同管理制和工程质量终身负责制"⟩
theorem rule_f40b13485c62_9 (e : Evidence) :
    review check_f40b13485c62_9 e = .met ↔ fulfilled check_f40b13485c62_9 e :=
  met_iff check_f40b13485c62_9 e
example : tests check_f40b13485c62_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a7dc3a6162d
原文节选
第七条（节选）　委托行政机关对受委托组织实施行政处罚的行为应当负责监督，并对该行为的后果承担法律责任。
并列行为核对
-/
def check_a62c00e7ea04_7 : Rule := ⟨"委托行政机关对受委托组织实施行政处罚的行为", "负责监督", .none, "对该行为的后果承担法律责任"⟩
theorem rule_a62c00e7ea04_7 (e : Evidence) :
    review check_a62c00e7ea04_7 e = .met ↔ fulfilled check_a62c00e7ea04_7 e :=
  met_iff check_a62c00e7ea04_7 e
example : tests check_a62c00e7ea04_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752ef4b8d3a6c
原文节选
第五十六条（节选）　县级以上人民政府地质矿产主管部门依照法律、法规的规定，对探矿权人、采矿权人进行监督检查，探矿权人、采矿权人应当如实报告，并提供有关资料。
并列行为核对
-/
def check_94352a7cabee_56 : Rule := ⟨"县级以上人民政府地质矿产主管部门依照法律、法规的规定，对探矿权人、采矿权人进行监督检查，探矿权人、采矿权人", "如实报告", .none, "提供有关资料"⟩
theorem rule_94352a7cabee_56 (e : Evidence) :
    review check_94352a7cabee_56 e = .met ↔ fulfilled check_94352a7cabee_56 e :=
  met_iff check_94352a7cabee_56 e
example : tests check_94352a7cabee_56 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4c47255c0d
原文节选
第六十七条（节选）　提出法规案，应当同时提出使用国家通用语言文字和藏语言文字的法规草案文本及说明，并提供必要的资料。
并列行为核对
-/
def check_53969ad9ee78_67 : Rule := ⟨"提出法规案，", "同时提出使用国家通用语言文字和藏语言文字的法规草案文本及说明", .none, "提供必要的资料"⟩
theorem rule_53969ad9ee78_67 (e : Evidence) :
    review check_53969ad9ee78_67 e = .met ↔ fulfilled check_53969ad9ee78_67 e :=
  met_iff check_53969ad9ee78_67 e
example : tests check_53969ad9ee78_67 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区网络信息安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186c40c43dc02a1
原文节选
第二十条（节选）　接到举报的网络信息服务提供者，应当采取核查、删除、阻断等处置措施，保存有关记录，并向有关主管部门报告。
并列行为核对
-/
def check_40f5add89353_20 : Rule := ⟨"接到举报的网络信息服务提供者，", "采取核查、删除、阻断等处置措施，保存有关记录", .none, "向有关主管部门报告"⟩
theorem rule_40f5add89353_20 (e : Evidence) :
    review check_40f5add89353_20 e = .met ↔ fulfilled check_40f5add89353_20 e :=
  met_iff check_40f5add89353_20 e
example : tests check_40f5add89353_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区见义勇为人员表彰奖励和权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d483b7081
原文节选
第十四条（节选）　见义勇为专项资金和基金应当专款专用，并接受同级财政、审计部门、捐赠人和社会的监督，
并列行为核对
-/
def check_9964549933cd_14 : Rule := ⟨"见义勇为专项资金和基金", "专款专用", .none, "接受同级财政、审计部门、捐赠人和社会的监督"⟩
theorem rule_9964549933cd_14 (e : Evidence) :
    review check_9964549933cd_14 e = .met ↔ fulfilled check_9964549933cd_14 e :=
  met_iff check_9964549933cd_14 e
example : tests check_9964549933cd_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区邮电通信管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d5dd51c94
原文节选
第三十四条（节选）　因建设工程需要，必须拆迁邮电局(所)、信筒、邮亭、电话亭或邮电机线等设施时，建设单位应事先与邮电、市政等部门协商，并承担相应的费用。
并列行为核对
-/
def check_c351da1cef2c_34 : Rule := ⟨"因建设工程需要，", "拆迁邮电局(所)、信筒、邮亭、电话亭或邮电机线等设施时，建设单位应事先与邮电、市政等部门协商", .none, "承担相应的费用"⟩
theorem rule_c351da1cef2c_34 (e : Evidence) :
    review check_c351da1cef2c_34 e = .met ↔ fulfilled check_c351da1cef2c_34 e :=
  met_iff check_c351da1cef2c_34 e
example : tests check_c351da1cef2c_34 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
