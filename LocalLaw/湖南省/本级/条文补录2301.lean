import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《湖南省乡村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f923e610b
原文节选
第八条（节选）　乡村公路建设应当切实保护耕地、节约用地，充分利用现有道路及设施进行改建和扩建，并按照国家和省规定的技术标准和基本建设程序进行。
并列行为核对
-/
def check_d40ee9839b61_8 : Rule := ⟨"乡村公路建设", "切实保护耕地、节约用地，充分利用现有道路及设施进行改建和扩建", .none, "按照国家和省规定的技术标准和基本建设程序进行"⟩
theorem rule_d40ee9839b61_8 (e : Evidence) :
    review check_d40ee9839b61_8 e = .met ↔ fulfilled check_d40ee9839b61_8 e :=
  met_iff check_d40ee9839b61_8 e
example : tests check_d40ee9839b61_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖南省乡镇财政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817d2f5586e
原文节选
第十八条（节选）　乡镇人民政府财政机构应当监督资金使用并反馈项目建设情况。
并列行为核对
-/
def check_a3165bd450e6_18 : Rule := ⟨"乡镇人民政府财政机构", "监督资金使用", .none, "反馈项目建设情况"⟩
theorem rule_a3165bd450e6_18 (e : Evidence) :
    review check_a3165bd450e6_18 e = .met ↔ fulfilled check_a3165bd450e6_18 e :=
  met_iff check_a3165bd450e6_18 e
example : tests check_a3165bd450e6_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖南省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a4bfed8a17f1
原文节选
第九条（节选）　县级以上人民政府设立的公共人力资源服务机构，应当为求职者免费提供公共就业服务，并按照国家规定做好流动人员人事档案管理等工作。
并列行为核对
-/
def check_06004adb6b71_9 : Rule := ⟨"县级以上人民政府设立的公共人力资源服务机构，", "为求职者免费提供公共就业服务", .none, "按照国家规定做好流动人员人事档案管理等工作"⟩
theorem rule_06004adb6b71_9 (e : Evidence) :
    review check_06004adb6b71_9 e = .met ↔ fulfilled check_06004adb6b71_9 e :=
  met_iff check_06004adb6b71_9 e
example : tests check_06004adb6b71_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019401d102b70af3
原文节选
第二十八条（节选）　县级以上人民政府有关部门应当依法编制并公布可容缺受理的政务服务事项清单，
并列行为核对
-/
def check_383ee5cc2574_28 : Rule := ⟨"县级以上人民政府有关部门", "依法编制", .none, "公布可容缺受理的政务服务事项清单"⟩
theorem rule_383ee5cc2574_28 (e : Evidence) :
    review check_383ee5cc2574_28 e = .met ↔ fulfilled check_383ee5cc2574_28 e :=
  met_iff check_383ee5cc2574_28 e
example : tests check_383ee5cc2574_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖南省体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877065f34f3
原文节选
第七条（节选）　体育经营者应当亮照经营，并按照物价管理部门核定的收费项目和标准，
并列行为核对
-/
def check_673dbdadd69f_7 : Rule := ⟨"体育经营者", "亮照经营", .none, "按照物价管理部门核定的收费项目和标准"⟩
theorem rule_673dbdadd69f_7 (e : Evidence) :
    review check_673dbdadd69f_7 e = .met ↔ fulfilled check_673dbdadd69f_7 e :=
  met_iff check_673dbdadd69f_7 e
example : tests check_673dbdadd69f_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖南省体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877065f34f3
原文节选
第九条（节选）　举办体育竞赛、体育表演经营活动，应当公布体育竞赛、体育表演的时间、地点、项目和参加比赛、演出的团队，并按照有关部门核定的数额出售门票。
并列行为核对
-/
def check_673dbdadd69f_9 : Rule := ⟨"举办体育竞赛、体育表演经营活动，", "公布体育竞赛、体育表演的时间、地点、项目和参加比赛、演出的团队", .none, "按照有关部门核定的数额出售门票"⟩
theorem rule_673dbdadd69f_9 (e : Evidence) :
    review check_673dbdadd69f_9 e = .met ↔ fulfilled check_673dbdadd69f_9 e :=
  met_iff check_673dbdadd69f_9 e
example : tests check_673dbdadd69f_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖南省农村可再生能源条例》
https://flk.npc.gov.cn/detail?id=ff8081817bbfc9f2017bc00f75b40088
原文节选
第二十三条（节选）　从事大中型农村可再生能源工程设计、施工的单位，应当按照有关法律、行政法规的规定取得相应资质证书，并接受人民政府主管农村能源工作部门的监督管理。
并列行为核对
-/
def check_3c4cde2b26c8_23 : Rule := ⟨"从事大中型农村可再生能源工程设计、施工的单位，", "按照有关法律、行政法规的规定取得相应资质证书", .none, "接受人民政府主管农村能源工作部门的监督管理"⟩
theorem rule_3c4cde2b26c8_23 (e : Evidence) :
    review check_3c4cde2b26c8_23 e = .met ↔ fulfilled check_3c4cde2b26c8_23 e :=
  met_iff check_3c4cde2b26c8_23 e
example : tests check_3c4cde2b26c8_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖南省募捐条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2640fa73acf
原文节选
第十一条（节选）　捐赠人放弃接受捐赠专用收据的，募捐人应当做好记录，并将开具的捐赠专用收据存档备案。
并列行为核对
-/
def check_34028403cd11_11 : Rule := ⟨"捐赠人放弃接受捐赠专用收据的，募捐人", "做好记录", .none, "将开具的捐赠专用收据存档备案"⟩
theorem rule_34028403cd11_11 (e : Evidence) :
    review check_34028403cd11_11 e = .met ↔ fulfilled check_34028403cd11_11 e :=
  met_iff check_34028403cd11_11 e
example : tests check_34028403cd11_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖南省募捐条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2640fa73acf
原文节选
第十九条（节选）　募捐人应当告知受益人关于募捐财产的使用要求，并对使用情况进行监督。
并列行为核对
-/
def check_34028403cd11_19 : Rule := ⟨"募捐人", "告知受益人关于募捐财产的使用要求", .none, "对使用情况进行监督"⟩
theorem rule_34028403cd11_19 (e : Evidence) :
    review check_34028403cd11_19 e = .met ↔ fulfilled check_34028403cd11_19 e :=
  met_iff check_34028403cd11_19 e
example : tests check_34028403cd11_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖南省土地开发整理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769363e08a234f
原文节选
第十二条（节选）　自然资源行政部门批准立项后，土地开发整理机构应当根据立项批复和有关技术规程，委托具有资质的测绘单位进行测量，并委托具有资质的设计单位编制项目设计与预算。
并列行为核对
-/
def check_1cfac0445d67_12 : Rule := ⟨"自然资源行政部门批准立项后，土地开发整理机构", "根据立项批复和有关技术规程，委托具有资质的测绘单位进行测量", .none, "委托具有资质的设计单位编制项目设计与预算"⟩
theorem rule_1cfac0445d67_12 (e : Evidence) :
    review check_1cfac0445d67_12 e = .met ↔ fulfilled check_1cfac0445d67_12 e :=
  met_iff check_1cfac0445d67_12 e
example : tests check_1cfac0445d67_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖南省土地开发整理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769363e08a234f
原文节选
第十五条（节选）　项目实施方案应当在项目所在地进行公告，并报批准立项的自然资源行政部门备案。
并列行为核对
-/
def check_1cfac0445d67_15 : Rule := ⟨"项目实施方案", "在项目所在地进行公告", .none, "报批准立项的自然资源行政部门备案"⟩
theorem rule_1cfac0445d67_15 (e : Evidence) :
    review check_1cfac0445d67_15 e = .met ↔ fulfilled check_1cfac0445d67_15 e :=
  met_iff check_1cfac0445d67_15 e
example : tests check_1cfac0445d67_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68e7a80949f3
原文节选
第四十三条（节选）　常务委员会审查报请批准的地方性法规和自治条例、单行条例，报请批准机关应当向常务委员会全体会议作该法规的说明，并安排有关负责人听取审查意见，
并列行为核对
-/
def check_fc8a9b27dd84_43 : Rule := ⟨"常务委员会审查报请批准的地方性法规和自治条例、单行条例，报请批准机关", "向常务委员会全体会议作该法规的说明", .none, "安排有关负责人听取审查意见"⟩
theorem rule_fc8a9b27dd84_43 (e : Evidence) :
    review check_fc8a9b27dd84_43 e = .met ↔ fulfilled check_fc8a9b27dd84_43 e :=
  met_iff check_fc8a9b27dd84_43 e
example : tests check_fc8a9b27dd84_43 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖南省城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84eecb3930cd
原文节选
第三十八条（节选）　设区的市、县（市、区）人民政府应当划定城市河流、湖泊、水塘等公共水域范围，明确责任单位和责任人，并向社会公告。
并列公开核对
-/
def check_c80f74b9c063_38 : Rule := ⟨"设区的市、县（市、区）人民政府", "划定城市河流、湖泊、水塘等公共水域范围，明确责任单位和责任人", .audience "向社会", "公告"⟩
theorem rule_c80f74b9c063_38 (e : Evidence) :
    review check_c80f74b9c063_38 e = .met ↔ fulfilled check_c80f74b9c063_38 e :=
  met_iff check_c80f74b9c063_38 e
example : tests check_c80f74b9c063_38 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05bf559e459cb
原文节选
第二十四条（节选）　施工便道应当进行硬化并做到无明显积尘。
并列行为核对
-/
def check_f247cf0f2efd_24 : Rule := ⟨"施工便道", "进行硬化", .none, "做到无明显积尘"⟩
theorem rule_f247cf0f2efd_24 (e : Evidence) :
    review check_f247cf0f2efd_24 e = .met ↔ fulfilled check_f247cf0f2efd_24 e :=
  met_iff check_f247cf0f2efd_24 e
example : tests check_f247cf0f2efd_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05bf559e459cb
原文节选
第三十四条（节选）　县级以上人民政府生态环境主管部门和其他负有大气环境保护监督管理职责的主管部门，应当加强对排污单位排放大气污染物情况的监督检查，将监督检查结果作为环境信用管理、排污许可管理、建设项目环保审批等环境管理的重要依据，并向社会公布。
并列公开核对
-/
def check_f247cf0f2efd_34 : Rule := ⟨"县级以上人民政府生态环境主管部门和其他负有大气环境保护监督管理职责的主管部门，", "加强对排污单位排放大气污染物情况的监督检查，将监督检查结果作为环境信用管理、排污许可管理、建设项目环保审批等环境管理的重要依据", .audience "向社会", "公布"⟩
theorem rule_f247cf0f2efd_34 (e : Evidence) :
    review check_f247cf0f2efd_34 e = .met ↔ fulfilled check_f247cf0f2efd_34 e :=
  met_iff check_f247cf0f2efd_34 e
example : tests check_f247cf0f2efd_34 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017669f867927148
原文节选
第四十条（节选）　宗教团体、宗教院校、宗教活动场所所属的不可移动文物以及其收藏、代管、使用的可移动文物，应当按照文物保护有关法律法规执行，并接受文物保护部门的指导、监督。
并列行为核对
-/
def check_39a4b2aab65b_40 : Rule := ⟨"宗教团体、宗教院校、宗教活动场所所属的不可移动文物以及其收藏、代管、使用的可移动文物，", "按照文物保护有关法律法规执行", .none, "接受文物保护部门的指导、监督"⟩
theorem rule_39a4b2aab65b_40 (e : Evidence) :
    review check_39a4b2aab65b_40 e = .met ↔ fulfilled check_39a4b2aab65b_40 e :=
  met_iff check_39a4b2aab65b_40 e
example : tests check_39a4b2aab65b_40 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国中医药法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401766a51c0cb7234
原文节选
第二十八条（节选）　省、设区的市、自治州人民政府医疗服务价格主管部门应当按照价格管理权限，根据中医医疗服务的特点，合理确定中医医疗服务的收费项目和标准，并实行动态调整。
并列行为核对
-/
def check_74c4c22163d5_28 : Rule := ⟨"省、设区的市、自治州人民政府医疗服务价格主管部门", "按照价格管理权限，根据中医医疗服务的特点，合理确定中医医疗服务的收费项目和标准", .none, "实行动态调整"⟩
theorem rule_74c4c22163d5_28 (e : Evidence) :
    review check_74c4c22163d5_28 e = .met ↔ fulfilled check_74c4c22163d5_28 e :=
  met_iff check_74c4c22163d5_28 e
example : tests check_74c4c22163d5_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b19ff0513ec8
原文节选
第二十三条（节选）　车辆通行收费站应当在站区醒目处公布收费批准机关、主管部门、收费单位、收费标准、收费年限、收费用途、监督电话和监督信箱，并依法接受监督。
并列依据核对
-/
def check_34628f8b2e6d_23 : Rule := ⟨"车辆通行收费站", "在站区醒目处公布收费批准机关、主管部门、收费单位、收费标准、收费年限、收费用途、监督电话和监督信箱", .legalBasis "依法", "接受监督"⟩
theorem rule_34628f8b2e6d_23 (e : Evidence) :
    review check_34628f8b2e6d_23 e = .met ↔ fulfilled check_34628f8b2e6d_23 e :=
  met_iff check_34628f8b2e6d_23 e
example : tests check_34628f8b2e6d_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80189069e0b574545
原文节选
第十一条（节选）　农民专业合作社成员资格终止的，农民专业合作社应当按照章程规定的方式和期限，退还该成员账户内记载的出资额和公积金份额，并按照法律规定返还该成员资格终止前的可分配盈余。
并列行为核对
-/
def check_f303f6afd141_11 : Rule := ⟨"农民专业合作社成员资格终止的，农民专业合作社", "按照章程规定的方式和期限，退还该成员账户内记载的出资额和公积金份额", .none, "按照法律规定返还该成员资格终止前的可分配盈余"⟩
theorem rule_f303f6afd141_11 (e : Evidence) :
    review check_f303f6afd141_11 e = .met ↔ fulfilled check_f303f6afd141_11 e :=
  met_iff check_f303f6afd141_11 e
example : tests check_f303f6afd141_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181987f0d790198823f768a0c3f
原文节选
第五条（节选）　在本省各级人民代表大会的代表中，应当保证有适当数量的妇女代表，并按照国家和省有关规定，
并列行为核对
-/
def check_e1ec24e0b964_5 : Rule := ⟨"在本省各级人民代表大会的代表中，", "保证有适当数量的妇女代表", .none, "按照国家和省有关规定"⟩
theorem rule_e1ec24e0b964_5 (e : Evidence) :
    review check_e1ec24e0b964_5 e = .met ↔ fulfilled check_e1ec24e0b964_5 e :=
  met_iff check_e1ec24e0b964_5 e
example : tests check_e1ec24e0b964_5 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08c03017bc2e5e4f700c3
原文节选
第三十四条（节选）　企业应当采取多种形式对职工进行职业技能培训和继续教育培训，并按照国家规定提取职工教育经费，
并列行为核对
-/
def check_af64e3cfc67c_34 : Rule := ⟨"企业", "采取多种形式对职工进行职业技能培训和继续教育培训", .none, "按照国家规定提取职工教育经费"⟩
theorem rule_af64e3cfc67c_34 (e : Evidence) :
    review check_af64e3cfc67c_34 e = .met ↔ fulfilled check_af64e3cfc67c_34 e :=
  met_iff check_af64e3cfc67c_34 e
example : tests check_af64e3cfc67c_34 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国旅游法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b682ae4a4471
原文节选
第二十二条（节选）　经营高空、高速、水上、潜水、探险等高风险旅游项目应当按照国家有关规定取得经营许可，并建立安全管理、风险防范与应急处置制度，
并列行为核对
-/
def check_bfc04408d493_22 : Rule := ⟨"经营高空、高速、水上、潜水、探险等高风险旅游项目", "按照国家有关规定取得经营许可", .none, "建立安全管理、风险防范与应急处置制度"⟩
theorem rule_bfc04408d493_22 (e : Evidence) :
    review check_bfc04408d493_22 e = .met ↔ fulfilled check_bfc04408d493_22 e :=
  met_iff check_bfc04408d493_22 e
example : tests check_bfc04408d493_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018906a2f75b4585
原文节选
第十三条（节选）　建设水工程，应当进行科学论证，并符合流域综合规划。
并列行为核对
-/
def check_85db4955626b_13 : Rule := ⟨"建设水工程，", "进行科学论证", .none, "符合流域综合规划"⟩
theorem rule_85db4955626b_13 (e : Evidence) :
    review check_85db4955626b_13 e = .met ↔ fulfilled check_85db4955626b_13 e :=
  met_iff check_85db4955626b_13 e
example : tests check_85db4955626b_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018906a2f75b4585
原文节选
第二十五条（节选）　使用水工程供应的水，用水单位和个人应当向供水单位申请用水计划，并按规定缴纳水费。
并列行为核对
-/
def check_85db4955626b_25 : Rule := ⟨"使用水工程供应的水，用水单位和个人", "向供水单位申请用水计划", .none, "按规定缴纳水费"⟩
theorem rule_85db4955626b_25 (e : Evidence) :
    review check_85db4955626b_25 e = .met ↔ fulfilled check_85db4955626b_25 e :=
  met_iff check_85db4955626b_25 e
example : tests check_85db4955626b_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2640fad4a86
原文节选
第三十三条（节选）　客运汽车、城市公交车、城市轨道客运列车、出租车、轮渡、客轮等公共交通工具和学校、幼儿园专门用于接送学生、幼儿的车辆应当配备灭火和逃生、救生器材，并保持完好有效。
并列行为核对
-/
def check_043552042f00_33 : Rule := ⟨"客运汽车、城市公交车、城市轨道客运列车、出租车、轮渡、客轮等公共交通工具和学校、幼儿园专门用于接送学生、幼儿的车辆", "配备灭火和逃生、救生器材", .none, "保持完好有效"⟩
theorem rule_043552042f00_33 (e : Evidence) :
    review check_043552042f00_33 e = .met ↔ fulfilled check_043552042f00_33 e :=
  met_iff check_043552042f00_33 e
example : tests check_043552042f00_33 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国港口法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f264125d3ae4
原文节选
第三十一条（节选）　港口危险货物装卸和储存场所，应当设置专用作业区域，与其他作业区域留有符合规定的间隔距离，并设置明显的警示标志。
并列行为核对
-/
def check_45418695b22d_31 : Rule := ⟨"港口危险货物装卸和储存场所，", "设置专用作业区域，与其他作业区域留有符合规定的间隔距离", .none, "设置明显的警示标志"⟩
theorem rule_45418695b22d_31 (e : Evidence) :
    review check_45418695b22d_31 e = .met ↔ fulfilled check_45418695b22d_31 e :=
  met_iff check_45418695b22d_31 e
example : tests check_45418695b22d_31 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176938f6b721774
原文节选
第四条（节选）　县级以上人民政府是突发事件应对工作的行政领导机关，应当科学编制本行政区域突发事件应急体系建设规划，并将其纳入国民经济和社会发展规划，
并列行为核对
-/
def check_29affa43c86a_4 : Rule := ⟨"县级以上人民政府是突发事件应对工作的行政领导机关，", "科学编制本行政区域突发事件应急体系建设规划", .none, "将其纳入国民经济和社会发展规划"⟩
theorem rule_29affa43c86a_4 (e : Evidence) :
    review check_29affa43c86a_4 e = .met ↔ fulfilled check_29affa43c86a_4 e :=
  met_iff check_29affa43c86a_4 e
example : tests check_29affa43c86a_4 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bbfc866017bc02d337d0484
原文节选
第二十二条（节选）　巡查人员发现堤坝滑坡、翻砂、鼓水、管涌等险情，必须立即上报，并采取紧急措施控制险情。
并列行为核对
-/
def check_ec2268f15ef2_22 : Rule := ⟨"巡查人员发现堤坝滑坡、翻砂、鼓水、管涌等险情，", "立即上报", .none, "采取紧急措施控制险情"⟩
theorem rule_ec2268f15ef2_22 (e : Evidence) :
    review check_ec2268f15ef2_22 e = .met ↔ fulfilled check_ec2268f15ef2_22 e :=
  met_iff check_ec2268f15ef2_22 e
example : tests check_ec2268f15ef2_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖南省崀山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693742bcd23df
原文节选
第十五条（节选）　对崀山风景名胜区内的古建筑、古墓葬、历史遗迹等保护对象应当登记造册，建立档案，设置标牌，并采取保护措施。
并列行为核对
-/
def check_a7a7aa1d3ac1_15 : Rule := ⟨"对崀山风景名胜区内的古建筑、古墓葬、历史遗迹等保护对象", "登记造册，建立档案，设置标牌", .none, "采取保护措施"⟩
theorem rule_a7a7aa1d3ac1_15 (e : Evidence) :
    review check_a7a7aa1d3ac1_15 e = .met ↔ fulfilled check_a7a7aa1d3ac1_15 e :=
  met_iff check_a7a7aa1d3ac1_15 e
example : tests check_a7a7aa1d3ac1_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖南省崀山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693742bcd23df
原文节选
第二十二条（节选）　崀山风景名胜区内的建设项目，在规划选址阶段应当进行环境影响评价和地质环境影响评价，并制定水土保持方案。
并列行为核对
-/
def check_a7a7aa1d3ac1_22 : Rule := ⟨"崀山风景名胜区内的建设项目，在规划选址阶段", "进行环境影响评价和地质环境影响评价", .none, "制定水土保持方案"⟩
theorem rule_a7a7aa1d3ac1_22 (e : Evidence) :
    review check_a7a7aa1d3ac1_22 e = .met ↔ fulfilled check_a7a7aa1d3ac1_22 e :=
  met_iff check_a7a7aa1d3ac1_22 e
example : tests check_a7a7aa1d3ac1_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖南省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128816b993aa7
原文节选
第三十八条（节选）　设计文件中所选用的材料、构配件和设备，应当注明其规格、型号、性能等技术指标，并符合国家规定的质量标准。
并列行为核对
-/
def check_3a45e4edce13_38 : Rule := ⟨"设计文件中所选用的材料、构配件和设备，", "注明其规格、型号、性能等技术指标", .none, "符合国家规定的质量标准"⟩
theorem rule_3a45e4edce13_38 (e : Evidence) :
    review check_3a45e4edce13_38 e = .met ↔ fulfilled check_3a45e4edce13_38 e :=
  met_iff check_3a45e4edce13_38 e
example : tests check_3a45e4edce13_38 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖南省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307b3f7403
原文节选
第十九条（节选）　检验检测单位按照法律法规和有关技术标准进行检验检测，出具的检验检测数据和结论必须真实、可靠，并对检验检测结论负责；
并列行为核对
-/
def check_c7d028f60503_19 : Rule := ⟨"检验检测单位按照法律法规和有关技术标准进行检验检测，出具的检验检测数据和结论", "真实、可靠", .none, "对检验检测结论负责"⟩
theorem rule_c7d028f60503_19 (e : Evidence) :
    review check_c7d028f60503_19 e = .met ↔ fulfilled check_c7d028f60503_19 e :=
  met_iff check_c7d028f60503_19 e
example : tests check_c7d028f60503_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖南省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307b3f7403
原文节选
第二十九条（节选）　出租施工设备、机具和周转材料的单位，应当根据国家和省有关规定，对拟出租的施工设备、机具和周转材料，建立使用、维护、保养和报废制度，并接受县级以上人民政府建设行政主管部门的监督。
并列行为核对
-/
def check_c7d028f60503_29 : Rule := ⟨"出租施工设备、机具和周转材料的单位，", "根据国家和省有关规定，对拟出租的施工设备、机具和周转材料，建立使用、维护、保养和报废制度", .none, "接受县级以上人民政府建设行政主管部门的监督"⟩
theorem rule_c7d028f60503_29 (e : Evidence) :
    review check_c7d028f60503_29 e = .met ↔ fulfilled check_c7d028f60503_29 e :=
  met_iff check_c7d028f60503_29 e
example : tests check_c7d028f60503_29 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖南省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307b3f7403
原文节选
第三十二条（节选）　县级以上人民政府建设行政主管部门和交通、水利等行政主管部门，应当履行监督管理职责，建立健全建设工程质量和安全生产监督管理制度，加强对执行有关法律法规和强制性标准情况的监督检查，并将建设工程安全施工措施备案资料的主要内容抄送同级安全生产监督管理部门。
并列行为核对
-/
def check_c7d028f60503_32 : Rule := ⟨"县级以上人民政府建设行政主管部门和交通、水利等行政主管部门，", "履行监督管理职责，建立健全建设工程质量和安全生产监督管理制度，加强对执行有关法律法规和强制性标准情况的监督检查", .none, "将建设工程安全施工措施备案资料的主要内容抄送同级安全生产监督管理部门"⟩
theorem rule_c7d028f60503_32 (e : Evidence) :
    review check_c7d028f60503_32 e = .met ↔ fulfilled check_c7d028f60503_32 e :=
  met_iff check_c7d028f60503_32 e
example : tests check_c7d028f60503_32 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287629c63413
原文节选
第二十四条（节选）　对新兵名单中的人员有举报的，县（市、区）人民政府征兵办公室应当组织调查核实，并作出处理。
并列行为核对
-/
def check_aee67845f267_24 : Rule := ⟨"对新兵名单中的人员有举报的，县（市、区）人民政府征兵办公室", "组织调查核实", .none, "作出处理"⟩
theorem rule_aee67845f267_24 (e : Evidence) :
    review check_aee67845f267_24 e = .met ↔ fulfilled check_aee67845f267_24 e :=
  met_iff check_aee67845f267_24 e
example : tests check_aee67845f267_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128172c3457c4
原文节选
第九条（节选）　志愿服务活动组织者招募志愿者，应当公布志愿服务有关的真实、准确、完整的信息，并明确告知在志愿服务过程中可能出现的风险。
并列行为核对
-/
def check_5f2c037b88ce_9 : Rule := ⟨"志愿服务活动组织者招募志愿者，", "公布志愿服务有关的真实、准确、完整的信息", .none, "明确告知在志愿服务过程中可能出现的风险"⟩
theorem rule_5f2c037b88ce_9 (e : Evidence) :
    review check_5f2c037b88ce_9 e = .met ↔ fulfilled check_5f2c037b88ce_9 e :=
  met_iff check_5f2c037b88ce_9 e
example : tests check_5f2c037b88ce_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖南省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176937d14391691
原文节选
第二十六条（节选）　在森林公园内采集标本、拍摄影视作品、举办大型活动、设置张贴大型商业广告，应当经森林公园管理组织同意，经有关部门批准并报当地人民政府林业主管部门备案。
并列行为核对
-/
def check_38973eedc423_26 : Rule := ⟨"在森林公园内采集标本、拍摄影视作品、举办大型活动、设置张贴大型商业广告，", "经森林公园管理组织同意，经有关部门批准", .none, "报当地人民政府林业主管部门备案"⟩
theorem rule_38973eedc423_26 (e : Evidence) :
    review check_38973eedc423_26 e = .met ↔ fulfilled check_38973eedc423_26 e :=
  met_iff check_38973eedc423_26 e
example : tests check_38973eedc423_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖南省植物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176939d11351844
原文节选
第二十三条（节选）　跨农业生态区组织推广植物保护新技术、新产品，应当经省人民政府农业农村主管部门组织示范，并通过专家论证。
并列行为核对
-/
def check_3b05063f65c1_23 : Rule := ⟨"跨农业生态区组织推广植物保护新技术、新产品，", "经省人民政府农业农村主管部门组织示范", .none, "通过专家论证"⟩
theorem rule_3b05063f65c1_23 (e : Evidence) :
    review check_3b05063f65c1_23 e = .met ↔ fulfilled check_3b05063f65c1_23 e :=
  met_iff check_3b05063f65c1_23 e
example : tests check_3b05063f65c1_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖南省民族自治地方科学技术进步若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612884d9483cda
原文节选
第五条（节选）　省人民政府和辖有民族自治地方的市人民政府及其所属有关部门，应当优先安排民族自治地方的科技新产品开发和科技成果推广项目，并安排相应的经费；
并列行为核对
-/
def check_704c6151e89b_5 : Rule := ⟨"省人民政府和辖有民族自治地方的市人民政府及其所属有关部门，", "优先安排民族自治地方的科技新产品开发和科技成果推广项目", .none, "安排相应的经费"⟩
theorem rule_704c6151e89b_5 (e : Evidence) :
    review check_704c6151e89b_5 e = .met ↔ fulfilled check_704c6151e89b_5 e :=
  met_iff check_704c6151e89b_5 e
example : tests check_704c6151e89b_5 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖南省洞庭湖区水利管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069fe5fd44f1
原文节选
第二十八条（节选）　在血吸虫病疫区修建水工程，建设单位应当将灭螺工程设施纳入工程建设计划并统一组织实施。
并列行为核对
-/
def check_ef5783cf724e_28 : Rule := ⟨"在血吸虫病疫区修建水工程，建设单位", "将灭螺工程设施纳入工程建设计划", .none, "统一组织实施"⟩
theorem rule_ef5783cf724e_28 (e : Evidence) :
    review check_ef5783cf724e_28 e = .met ↔ fulfilled check_ef5783cf724e_28 e :=
  met_iff check_ef5783cf724e_28 e
example : tests check_ef5783cf724e_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b17d0631ac
原文节选
第十七条（节选）　应当在交易场所的显著位置公布投诉电话和地址，并督促经营者合法经营。
并列行为核对
-/
def check_9719d3949c56_17 : Rule := ⟨"", "在交易场所的显著位置公布投诉电话和地址", .none, "督促经营者合法经营"⟩
theorem rule_9719d3949c56_17 (e : Evidence) :
    review check_9719d3949c56_17 e = .met ↔ fulfilled check_9719d3949c56_17 e :=
  met_iff check_9719d3949c56_17 e
example : tests check_9719d3949c56_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖南省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477feb0b3711
原文节选
第十八条（节选）　持有捕捞许可证的单位和个人，应当按捕捞许可证核准的项目进行作业，并定期到原发证机关办理签证手续。
并列时效核对
-/
def check_120c656d809b_18 : Rule := ⟨"持有捕捞许可证的单位和个人，", "按捕捞许可证核准的项目进行作业", .timing "定期", "到原发证机关办理签证手续"⟩
theorem rule_120c656d809b_18 (e : Evidence) :
    review check_120c656d809b_18 e = .met ↔ fulfilled check_120c656d809b_18 e :=
  met_iff check_120c656d809b_18 e
example : tests check_120c656d809b_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省湘江保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812f8dc537f
原文节选
第十条（节选）　对湘江流域县级以上人民政府及其有关部门的湘江保护工作情况进行年度考核，考核情况应当纳入湘江流域各级人民政府绩效评估和各级人民政府主要负责人考核评价的重要内容，并向社会公布。
并列公开核对
-/
def check_e44140fc931c_10 : Rule := ⟨"对湘江流域县级以上人民政府及其有关部门的湘江保护工作情况进行年度考核，考核情况", "纳入湘江流域各级人民政府绩效评估和各级人民政府主要负责人考核评价的重要内容", .audience "向社会", "公布"⟩
theorem rule_e44140fc931c_10 (e : Evidence) :
    review check_e44140fc931c_10 e = .met ↔ fulfilled check_e44140fc931c_10 e :=
  met_iff check_e44140fc931c_10 e
example : tests check_e44140fc931c_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省湘江保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812f8dc537f
原文节选
第三十三条（节选）　新建、改建、扩建建设项目，建设单位应当组织进行建设项目环境影响评价，并将环境影响评价文件依法报环境保护行政主管部门审批。
并列行为核对
-/
def check_e44140fc931c_33 : Rule := ⟨"新建、改建、扩建建设项目，建设单位", "组织进行建设项目环境影响评价", .none, "将环境影响评价文件依法报环境保护行政主管部门审批"⟩
theorem rule_e44140fc931c_33 (e : Evidence) :
    review check_e44140fc931c_33 e = .met ↔ fulfilled check_e44140fc931c_33 e :=
  met_iff check_e44140fc931c_33 e
example : tests check_e44140fc931c_33 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019adcc92921161f
原文节选
第八条（节选）　省、县（市、区）人民政府林业主管部门应当根据湿地保护需要和湿地资源变化情况，按照原批准程序，及时调整省级重要湿地、一般湿地名录，并向社会公布。
并列公开核对
-/
def check_9e7caa90ef8e_8 : Rule := ⟨"省、县（市、区）人民政府林业主管部门", "根据湿地保护需要和湿地资源变化情况，按照原批准程序，及时调整省级重要湿地、一般湿地名录", .audience "向社会", "公布"⟩
theorem rule_9e7caa90ef8e_8 (e : Evidence) :
    review check_9e7caa90ef8e_8 e = .met ↔ fulfilled check_9e7caa90ef8e_8 e :=
  met_iff check_9e7caa90ef8e_8 e
example : tests check_9e7caa90ef8e_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cbe1dc275e38
原文节选
第十一条（节选）　设区的市、自治州和县（市、区）人民政府应当根据上一级人民政府下达的重点污染物排放总量控制指标，制定本行政区域重点污染物排放总量控制实施方案，并将重点污染物排放总量控制指标分解落实到重点排污单位。
并列行为核对
-/
def check_42e9a6b7bb1e_11 : Rule := ⟨"设区的市、自治州和县（市、区）人民政府", "根据上一级人民政府下达的重点污染物排放总量控制指标，制定本行政区域重点污染物排放总量控制实施方案", .none, "将重点污染物排放总量控制指标分解落实到重点排污单位"⟩
theorem rule_42e9a6b7bb1e_11 (e : Evidence) :
    review check_42e9a6b7bb1e_11 e = .met ↔ fulfilled check_42e9a6b7bb1e_11 e :=
  met_iff check_42e9a6b7bb1e_11 e
example : tests check_42e9a6b7bb1e_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖南省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cbe1dc275e38
原文节选
第十三条（节选）　排污单位应当按照排污许可证的要求设置排污口，并在排污口设置标志牌；
并列行为核对
-/
def check_42e9a6b7bb1e_13 : Rule := ⟨"排污单位", "按照排污许可证的要求设置排污口", .none, "在排污口设置标志牌"⟩
theorem rule_42e9a6b7bb1e_13 (e : Evidence) :
    review check_42e9a6b7bb1e_13 e = .met ↔ fulfilled check_42e9a6b7bb1e_13 e :=
  met_iff check_42e9a6b7bb1e_13 e
example : tests check_42e9a6b7bb1e_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖南省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288df6304452
原文节选
第十六条（节选）　在架空电力线路跨越航道的区段，电力行政主管部门应当设立保护标志，并标明电力线路下穿越物体的限制高度；
并列行为核对
-/
def check_bde946273f03_16 : Rule := ⟨"在架空电力线路跨越航道的区段，电力行政主管部门", "设立保护标志", .none, "标明电力线路下穿越物体的限制高度"⟩
theorem rule_bde946273f03_16 (e : Evidence) :
    review check_bde946273f03_16 e = .met ↔ fulfilled check_bde946273f03_16 e :=
  met_iff check_bde946273f03_16 e
example : tests check_bde946273f03_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b197d5ea308b
原文节选
第三十条（节选）　在勘查作业和采矿活动开始前，探矿权人应当将勘查许可证复印件报勘查作业区、矿区所在地的县级人民政府地质矿产主管部门备案，并接受其监督管理。
并列行为核对
-/
def check_f909db27834b_30 : Rule := ⟨"在勘查作业和采矿活动开始前，探矿权人", "将勘查许可证复印件报勘查作业区、矿区所在地的县级人民政府地质矿产主管部门备案", .none, "接受其监督管理"⟩
theorem rule_f909db27834b_30 (e : Evidence) :
    review check_f909db27834b_30 e = .met ↔ fulfilled check_f909db27834b_30 e :=
  met_iff check_f909db27834b_30 e
example : tests check_f909db27834b_30 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖南省红色资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b58619e010f73
原文节选
第二十九条（节选）　广播、电视、报刊、网站等媒体应当坚持正确舆论导向，通过新闻报道、开设专栏、发布公益广告等方式传承利用红色资源，并创新传播方式，
并列行为核对
-/
def check_01b09441d620_29 : Rule := ⟨"广播、电视、报刊、网站等媒体", "坚持正确舆论导向，通过新闻报道、开设专栏、发布公益广告等方式传承利用红色资源", .none, "创新传播方式"⟩
theorem rule_01b09441d620_29 (e : Evidence) :
    review check_01b09441d620_29 e = .met ↔ fulfilled check_01b09441d620_29 e :=
  met_iff check_01b09441d620_29 e
example : tests check_01b09441d620_29 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖南省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2db3b63c2954
原文节选
第十四条（节选）　施工单位应当根据施工图设计文件和绿色建筑标准，将绿色建筑技术措施、绿色建材和绿色施工等内容纳入施工方案，并组织实施；
并列行为核对
-/
def check_373c4c22b665_14 : Rule := ⟨"施工单位", "根据施工图设计文件和绿色建筑标准，将绿色建筑技术措施、绿色建材和绿色施工等内容纳入施工方案", .none, "组织实施"⟩
theorem rule_373c4c22b665_14 (e : Evidence) :
    review check_373c4c22b665_14 e = .met ↔ fulfilled check_373c4c22b665_14 e :=
  met_iff check_373c4c22b665_14 e
example : tests check_373c4c22b665_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖南省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b295d5c43
原文节选
第三条（节选）　有血防任务的地区（以下简称血防区）县级以上人民政府应当制定血防规划并纳入国民经济与社会发展规划，
并列行为核对
-/
def check_1d70a33be870_3 : Rule := ⟨"有血防任务的地区（以下简称血防区）县级以上人民政府", "制定血防规划", .none, "纳入国民经济与社会发展规划"⟩
theorem rule_1d70a33be870_3 (e : Evidence) :
    review check_1d70a33be870_3 e = .met ↔ fulfilled check_1d70a33be870_3 e :=
  met_iff check_1d70a33be870_3 e
example : tests check_1d70a33be870_3 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖南省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b295d5c43
原文节选
第二十条（节选）　在有钉螺地带兴建水利、交通、旅游、能源等建设项目，建设单位应当事先提请设区的市级以上血吸虫病预防控制机构对施工环境进行卫生调查，根据设区的市级以上血吸虫病预防控制机构的意见，采取血吸虫病防治措施，并接受当地血吸虫病预防控制机构的监测。
并列行为核对
-/
def check_1d70a33be870_20 : Rule := ⟨"在有钉螺地带兴建水利、交通、旅游、能源等建设项目，建设单位", "事先提请设区的市级以上血吸虫病预防控制机构对施工环境进行卫生调查，根据设区的市级以上血吸虫病预防控制机构的意见，采取血吸虫病防治措施", .none, "接受当地血吸虫病预防控制机构的监测"⟩
theorem rule_1d70a33be870_20 (e : Evidence) :
    review check_1d70a33be870_20 e = .met ↔ fulfilled check_1d70a33be870_20 e :=
  met_iff check_1d70a33be870_20 e
example : tests check_1d70a33be870_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖南省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05c0a9eb25aed
原文节选
第十八条（节选）　行政执法监督机构开展行政执法监督，应当依据有关法律、法规，并充分听取有关方面意见；
并列行为核对
-/
def check_2212b37bff8f_18 : Rule := ⟨"行政执法监督机构开展行政执法监督，", "依据有关法律、法规", .none, "充分听取有关方面意见"⟩
theorem rule_2212b37bff8f_18 (e : Evidence) :
    review check_2212b37bff8f_18 e = .met ↔ fulfilled check_2212b37bff8f_18 e :=
  met_iff check_2212b37bff8f_18 e
example : tests check_2212b37bff8f_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖南省通用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04626a66a2102
原文节选
第二十九条（节选）　从事通用航空飞行活动的单位、个人，应当依法取得相应资质，并遵守空域管理、飞行管理等相关法律、法规和国家有关规定，
并列行为核对
-/
def check_32d2c9be3bea_29 : Rule := ⟨"从事通用航空飞行活动的单位、个人，", "依法取得相应资质", .none, "遵守空域管理、飞行管理等相关法律、法规和国家有关规定"⟩
theorem rule_32d2c9be3bea_29 (e : Evidence) :
    review check_32d2c9be3bea_29 e = .met ↔ fulfilled check_32d2c9be3bea_29 e :=
  met_iff check_32d2c9be3bea_29 e
example : tests check_32d2c9be3bea_29 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128898014405d
原文节选
第十一条（节选）　新建居民小区、居民楼，建设单位应当按照国家规定的标准将邮政信报箱群建设纳入建筑设计范围，并在地面首层设置信报箱群，
并列行为核对
-/
def check_02f218506635_11 : Rule := ⟨"新建居民小区、居民楼，建设单位", "按照国家规定的标准将邮政信报箱群建设纳入建筑设计范围", .none, "在地面首层设置信报箱群"⟩
theorem rule_02f218506635_11 (e : Evidence) :
    review check_02f218506635_11 e = .met ↔ fulfilled check_02f218506635_11 e :=
  met_iff check_02f218506635_11 e
example : tests check_02f218506635_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖南省长株潭城市群区域规划条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1b8daf53fb2
原文节选
第八条（节选）　省人民政府自然资源、住房和城乡建设、工业和信息化、交通运输、生态环境、水利、林业、文化和旅游等行政主管部门应当按照职责分工，根据长株潭城市群区域规划编制长株潭城市群区域各类专项规划，并负责实施和监督管理的有关工作。
并列行为核对
-/
def check_e14b7212c4f1_8 : Rule := ⟨"省人民政府自然资源、住房和城乡建设、工业和信息化、交通运输、生态环境、水利、林业、文化和旅游等行政主管部门", "按照职责分工，根据长株潭城市群区域规划编制长株潭城市群区域各类专项规划", .none, "负责实施和监督管理的有关工作"⟩
theorem rule_e14b7212c4f1_8 (e : Evidence) :
    review check_e14b7212c4f1_8 e = .met ↔ fulfilled check_e14b7212c4f1_8 e :=
  met_iff check_e14b7212c4f1_8 e
example : tests check_e14b7212c4f1_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖南省雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84ec580e309c
原文节选
第六条（节选）　省、设区的市、自治州气象主管机构应当根据本行政区域内雷击发生的频次，划分雷击风险等级区域，并向社会公布；
并列公开核对
-/
def check_b42ffe59787e_6 : Rule := ⟨"省、设区的市、自治州气象主管机构", "根据本行政区域内雷击发生的频次，划分雷击风险等级区域", .audience "向社会", "公布"⟩
theorem rule_b42ffe59787e_6 (e : Evidence) :
    review check_b42ffe59787e_6 e = .met ↔ fulfilled check_b42ffe59787e_6 e :=
  met_iff check_b42ffe59787e_6 e
example : tests check_b42ffe59787e_6 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省韶山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176937fc41716c1
原文节选
第三十三条（节选）　在韶山风景名胜区内举办纪念、展览等活动，应当经韶山市人民政府审核，并依法办理有关手续。
并列依据核对
-/
def check_0810c7e216df_33 : Rule := ⟨"在韶山风景名胜区内举办纪念、展览等活动，", "经韶山市人民政府审核", .legalBasis "依法", "办理有关手续"⟩
theorem rule_0810c7e216df_33 (e : Evidence) :
    review check_0810c7e216df_33 e = .met ↔ fulfilled check_0810c7e216df_33 e :=
  met_iff check_0810c7e216df_33 e
example : tests check_0810c7e216df_33 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176936dfe001600
原文节选
第三十九条（节选）　经营者应当依法从事经营活动，并缴纳风景名胜资源有偿使用费。
并列行为核对
-/
def check_5c502569772d_39 : Rule := ⟨"经营者", "依法从事经营活动", .none, "缴纳风景名胜资源有偿使用费"⟩
theorem rule_5c502569772d_39 (e : Evidence) :
    review check_5c502569772d_39 e = .met ↔ fulfilled check_5c502569772d_39 e :=
  met_iff check_5c502569772d_39 e
example : tests check_5c502569772d_39 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖南省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05732d8527ee9
原文节选
第十四条（节选）　划定饮用水水源保护区，应当进行充分论证，并公开征求所在地有关单位和村（居）民代表的意见。
并列行为核对
-/
def check_f37370784f9c_14 : Rule := ⟨"划定饮用水水源保护区，", "进行充分论证", .none, "公开征求所在地有关单位和村（居）民代表的意见"⟩
theorem rule_f37370784f9c_14 (e : Evidence) :
    review check_f37370784f9c_14 e = .met ↔ fulfilled check_f37370784f9c_14 e :=
  met_iff check_f37370784f9c_14 e
example : tests check_f37370784f9c_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
