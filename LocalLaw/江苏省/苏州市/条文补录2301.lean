import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《苏州国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618cd8f4470312
原文节选
第三十七条（节选）　历史城区内应当适度规划和配套建设满足居民生活需求的停车设施，并采取错时停车、社会停车资源共享、级差式计时停车收费等措施，
并列行为核对
-/
def check_f0485f73fb01_37 : Rule := ⟨"历史城区内", "适度规划和配套建设满足居民生活需求的停车设施", .none, "采取错时停车、社会停车资源共享、级差式计时停车收费等措施"⟩
theorem rule_f0485f73fb01_37 (e : Evidence) :
    review check_f0485f73fb01_37 e = .met ↔ fulfilled check_f0485f73fb01_37 e :=
  met_iff check_f0485f73fb01_37 e
example : tests check_f0485f73fb01_37 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《苏州国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618cd8f4470312
原文节选
第三十八条（节选）　历史城区应当使用绿色环保公共客运汽车，并推广使用绿色环保水上游船。
并列行为核对
-/
def check_f0485f73fb01_38 : Rule := ⟨"历史城区", "使用绿色环保公共客运汽车", .none, "推广使用绿色环保水上游船"⟩
theorem rule_f0485f73fb01_38 (e : Evidence) :
    review check_f0485f73fb01_38 e = .met ↔ fulfilled check_f0485f73fb01_38 e :=
  met_iff check_f0485f73fb01_38 e
example : tests check_f0485f73fb01_38 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《苏州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc53651ce6eb0
原文节选
第三十七条（节选）　村民需要建房的，应当以户为单位向所在地村民委员会提出申请，并提供户籍资料、宅基地使用承诺书，
并列行为核对
-/
def check_c2dd2bc45fb5_37 : Rule := ⟨"村民需要建房的，", "以户为单位向所在地村民委员会提出申请", .none, "提供户籍资料、宅基地使用承诺书"⟩
theorem rule_c2dd2bc45fb5_37 (e : Evidence) :
    review check_c2dd2bc45fb5_37 e = .met ↔ fulfilled check_c2dd2bc45fb5_37 e :=
  met_iff check_c2dd2bc45fb5_37 e
example : tests check_c2dd2bc45fb5_37 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《苏州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a87150e287d
原文节选
第六十八条（节选）　物业管理区域内发生安全事故等突发事件时，物业服务人应当采取应急措施，及时向有关主管部门报告，并协助做好救助工作。
并列行为核对
-/
def check_fe2ad679a073_68 : Rule := ⟨"物业管理区域内发生安全事故等突发事件时，物业服务人", "采取应急措施，及时向有关主管部门报告", .none, "协助做好救助工作"⟩
theorem rule_fe2ad679a073_68 (e : Evidence) :
    review check_fe2ad679a073_68 e = .met ↔ fulfilled check_fe2ad679a073_68 e :=
  met_iff check_fe2ad679a073_68 e
example : tests check_fe2ad679a073_68 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《苏州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f020bb10f6b
原文节选
第十五条（节选）　公共汽车站点应当根据道路条件和便于出行、集散、换乘的需求合理设置，并符合道路交通安全要求。
并列行为核对
-/
def check_b348a4d7de94_15 : Rule := ⟨"公共汽车站点", "根据道路条件和便于出行、集散、换乘的需求合理设置", .none, "符合道路交通安全要求"⟩
theorem rule_b348a4d7de94_15 (e : Evidence) :
    review check_b348a4d7de94_15 e = .met ↔ fulfilled check_b348a4d7de94_15 e :=
  met_iff check_b348a4d7de94_15 e
example : tests check_b348a4d7de94_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《苏州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f020bb10f6b
原文节选
第二十九条（节选）　公共汽车站牌应当标明线路编号、首末班时间、高峰平峰段行车间隔时间、所在站点和沿途停靠站点的名称、开往方向、票价、实时公交信息查询二维码、交通服务热线等便民提示内容，并保持清晰、完好。
并列行为核对
-/
def check_b348a4d7de94_29 : Rule := ⟨"公共汽车站牌", "标明线路编号、首末班时间、高峰平峰段行车间隔时间、所在站点和沿途停靠站点的名称、开往方向、票价、实时公交信息查询二维码、交通服务热线等便民提示内容", .none, "保持清晰、完好"⟩
theorem rule_b348a4d7de94_29 (e : Evidence) :
    review check_b348a4d7de94_29 e = .met ↔ fulfilled check_b348a4d7de94_29 e :=
  met_iff check_b348a4d7de94_29 e
example : tests check_b348a4d7de94_29 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《苏州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584fc0e94141e
原文节选
第十三条（节选）　市、县级市（区）人民政府应当通过集中布局，建设公园绿地、防护绿地、广场用地，确保绿地率、绿化覆盖率、人均公园绿地面积高于国家和省有关规定，并定期开展监测评估。
并列时效核对
-/
def check_9df9532956e3_13 : Rule := ⟨"市、县级市（区）人民政府", "通过集中布局，建设公园绿地、防护绿地、广场用地，确保绿地率、绿化覆盖率、人均公园绿地面积高于国家和省有关规定", .timing "定期", "开展监测评估"⟩
theorem rule_9df9532956e3_13 (e : Evidence) :
    review check_9df9532956e3_13 e = .met ↔ fulfilled check_9df9532956e3_13 e :=
  met_iff check_9df9532956e3_13 e
example : tests check_9df9532956e3_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《苏州市基层法治建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bc331e64b75
原文节选
第十条（节选）　县级市、区人民政府及其有关部门，以及镇人民政府、街道办事处应当按照法定的权限和程序制定行政规范性文件，并明确行政规范性文件的有效期。
并列行为核对
-/
def check_e1b40d7d1d8a_10 : Rule := ⟨"县级市、区人民政府及其有关部门，以及镇人民政府、街道办事处", "按照法定的权限和程序制定行政规范性文件", .none, "明确行政规范性文件的有效期"⟩
theorem rule_e1b40d7d1d8a_10 (e : Evidence) :
    review check_e1b40d7d1d8a_10 e = .met ↔ fulfilled check_e1b40d7d1d8a_10 e :=
  met_iff check_e1b40d7d1d8a_10 e
example : tests check_e1b40d7d1d8a_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《苏州市太湖生态岛条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37c1e73c05e6
原文节选
第六条（节选）　新闻媒体应当采取多种形式开展太湖生态岛保护的宣传教育，并依法对违法行为进行舆论监督。
并列依据核对
-/
def check_a43f45a88a07_6 : Rule := ⟨"新闻媒体", "采取多种形式开展太湖生态岛保护的宣传教育", .legalBasis "依法", "对违法行为进行舆论监督"⟩
theorem rule_a43f45a88a07_6 (e : Evidence) :
    review check_a43f45a88a07_6 e = .met ↔ fulfilled check_a43f45a88a07_6 e :=
  met_iff check_a43f45a88a07_6 e
example : tests check_a43f45a88a07_6 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《苏州市太湖生态岛条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37c1e73c05e6
原文节选
第二十三条（节选）　市、吴中区人民政府及其有关部门应当积极争取中央和省级支持，并加大市、吴中区两级财政投入力度，
并列行为核对
-/
def check_a43f45a88a07_23 : Rule := ⟨"市、吴中区人民政府及其有关部门", "积极争取中央和省级支持", .none, "加大市、吴中区两级财政投入力度"⟩
theorem rule_a43f45a88a07_23 (e : Evidence) :
    review check_a43f45a88a07_23 e = .met ↔ fulfilled check_a43f45a88a07_23 e :=
  met_iff check_a43f45a88a07_23 e
example : tests check_a43f45a88a07_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《苏州市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0ca8d500150
原文节选
第三条（节选）　镇人民政府、街道办事处应当加强对本辖区内妇女权益保障工作的组织领导，并明确专职人员负责妇女权益保障工作。
并列行为核对
-/
def check_d1d6580b7926_3 : Rule := ⟨"镇人民政府、街道办事处", "加强对本辖区内妇女权益保障工作的组织领导", .none, "明确专职人员负责妇女权益保障工作"⟩
theorem rule_d1d6580b7926_3 (e : Evidence) :
    review check_d1d6580b7926_3 e = .met ↔ fulfilled check_d1d6580b7926_3 e :=
  met_iff check_d1d6580b7926_3 e
example : tests check_d1d6580b7926_3 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《苏州市实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283de2a97d60
原文节选
第十二条（节选）　历史文化名城、街区、村镇应当按照有关规定申报公布并编制保护规划。
并列行为核对
-/
def check_2e2051e25932_12 : Rule := ⟨"历史文化名城、街区、村镇", "按照有关规定申报公布", .none, "编制保护规划"⟩
theorem rule_2e2051e25932_12 (e : Evidence) :
    review check_2e2051e25932_12 e = .met ↔ fulfilled check_2e2051e25932_12 e :=
  met_iff check_2e2051e25932_12 e
example : tests check_2e2051e25932_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《苏州市实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283de2a97d60
原文节选
第十三条（节选）　根据本地区历史发展沿革及地下（含水下，下同）文物分布的状况，市、县级人民政府应当组织文物、规划等行政主管部门经过勘查核实后登记公布地下文物埋藏区，并划定保护范围、建设控制地带。
并列行为核对
-/
def check_2e2051e25932_13 : Rule := ⟨"根据本地区历史发展沿革及地下（含水下，下同）文物分布的状况，市、县级人民政府", "组织文物、规划等行政主管部门经过勘查核实后登记公布地下文物埋藏区", .none, "划定保护范围、建设控制地带"⟩
theorem rule_2e2051e25932_13 (e : Evidence) :
    review check_2e2051e25932_13 e = .met ↔ fulfilled check_2e2051e25932_13 e :=
  met_iff check_2e2051e25932_13 e
example : tests check_2e2051e25932_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《苏州市市民体育健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128873fb93eb0
原文节选
第十六条（节选）　公共体育场馆应当全年向市民开放，并公布开放时间。
并列行为核对
-/
def check_36d476ebea05_16 : Rule := ⟨"公共体育场馆", "全年向市民开放", .none, "公布开放时间"⟩
theorem rule_36d476ebea05_16 (e : Evidence) :
    review check_36d476ebea05_16 e = .met ↔ fulfilled check_36d476ebea05_16 e :=
  met_iff check_36d476ebea05_16 e
example : tests check_36d476ebea05_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《苏州市慈善促进条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072afef173c3f
原文节选
第三条（节选）　市、县级市（区）人民政府应当统筹、协调、督促和指导有关部门在各自职责范围内做好慈善事业的扶持发展和规范管理工作，将促进慈善事业发展列入本级国民经济和社会发展总体规划、相关专项计划和年度工作计划，制定促进慈善事业发展的政策和措施，并将促进慈善事业发展工作经费列入本级财政预算。
并列行为核对
-/
def check_e5161a844eab_3 : Rule := ⟨"市、县级市（区）人民政府", "统筹、协调、督促和指导有关部门在各自职责范围内做好慈善事业的扶持发展和规范管理工作，将促进慈善事业发展列入本级国民经济和社会发展总体规划、相关专项计划和年度工作计划，制定促进慈善事业发展的政策和措施", .none, "将促进慈善事业发展工作经费列入本级财政预算"⟩
theorem rule_e5161a844eab_3 (e : Evidence) :
    review check_e5161a844eab_3 e = .met ↔ fulfilled check_e5161a844eab_3 e :=
  met_iff check_e5161a844eab_3 e
example : tests check_e5161a844eab_3 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《苏州市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c657b30728
原文节选
第八条（节选）　城乡排水规划应当由排水行政主管部门会同有关部门统一组织编制，报同级人民政府批准后实施，并报上一级排水行政主管部门备案。
并列行为核对
-/
def check_6104692c48a8_8 : Rule := ⟨"城乡排水规划", "由排水行政主管部门会同有关部门统一组织编制，报同级人民政府批准后实施", .none, "报上一级排水行政主管部门备案"⟩
theorem rule_6104692c48a8_8 (e : Evidence) :
    review check_6104692c48a8_8 e = .met ↔ fulfilled check_6104692c48a8_8 e :=
  met_iff check_6104692c48a8_8 e
example : tests check_6104692c48a8_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《苏州市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f63d76114b
原文节选
第五十六条（节选）　重要数据处理者应当明确数据安全负责人和管理机构，定期对其数据处理活动开展风险评估，并向有关主管部门报送风险评估报告。
并列行为核对
-/
def check_d4fabcc0b2f3_56 : Rule := ⟨"重要数据处理者", "明确数据安全负责人和管理机构，定期对其数据处理活动开展风险评估", .none, "向有关主管部门报送风险评估报告"⟩
theorem rule_d4fabcc0b2f3_56 (e : Evidence) :
    review check_d4fabcc0b2f3_56 e = .met ↔ fulfilled check_d4fabcc0b2f3_56 e :=
  met_iff check_d4fabcc0b2f3_56 e
example : tests check_d4fabcc0b2f3_56 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《苏州市旅游条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfc281ab433b
原文节选
第三十七条（节选）　景区内具有危险性的区域和旅游项目，应当设置明显的警示标志，并采取必要的防护措施。
并列行为核对
-/
def check_9154d71e5356_37 : Rule := ⟨"景区内具有危险性的区域和旅游项目，", "设置明显的警示标志", .none, "采取必要的防护措施"⟩
theorem rule_9154d71e5356_37 (e : Evidence) :
    review check_9154d71e5356_37 e = .met ↔ fulfilled check_9154d71e5356_37 e :=
  met_iff check_9154d71e5356_37 e
example : tests check_9154d71e5356_37 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《苏州市昆曲保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5eab406ba
原文节选
第六条（节选）　市和有关县级市、区文化行政主管部门应当根据上级昆曲保护规划，结合本地实际，编制昆曲保护规划，并报本级人民政府批准后组织实施。
并列行为核对
-/
def check_32129975602c_6 : Rule := ⟨"市和有关县级市、区文化行政主管部门", "根据上级昆曲保护规划，结合本地实际，编制昆曲保护规划", .none, "报本级人民政府批准后组织实施"⟩
theorem rule_32129975602c_6 (e : Evidence) :
    review check_32129975602c_6 e = .met ↔ fulfilled check_32129975602c_6 e :=
  met_iff check_32129975602c_6 e
example : tests check_32129975602c_6 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《苏州市智能车联网发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6efdf11a0aef
原文节选
第四十一条（节选）　智能网联汽车所有人、管理人应当落实安全主体责任，对智能网联汽车、自动驾驶系统和其他涉及安全的设施设备进行定期检查维护，及时消除安全隐患，并按照国家有关规定对智能网联汽车进行安全技术检验。
并列行为核对
-/
def check_e722230d3549_41 : Rule := ⟨"智能网联汽车所有人、管理人", "落实安全主体责任，对智能网联汽车、自动驾驶系统和其他涉及安全的设施设备进行定期检查维护，及时消除安全隐患", .none, "按照国家有关规定对智能网联汽车进行安全技术检验"⟩
theorem rule_e722230d3549_41 (e : Evidence) :
    review check_e722230d3549_41 e = .met ↔ fulfilled check_e722230d3549_41 e :=
  met_iff check_e722230d3549_41 e
example : tests check_e722230d3549_41 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《苏州市档案条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c65f3dae05ff
原文节选
第八条（节选）　国家级、省级开发区管理机构应当建立档案馆，负责本单位的档案工作，并对所属单位的档案工作进行监督和指导。
并列行为核对
-/
def check_3bcc3d766935_8 : Rule := ⟨"国家级、省级开发区管理机构", "建立档案馆，负责本单位的档案工作", .none, "对所属单位的档案工作进行监督和指导"⟩
theorem rule_3bcc3d766935_8 (e : Evidence) :
    review check_3bcc3d766935_8 e = .met ↔ fulfilled check_3bcc3d766935_8 e :=
  met_iff check_3bcc3d766935_8 e
example : tests check_3bcc3d766935_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《苏州市档案条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c65f3dae05ff
原文节选
第二十三条（节选）　城乡规划区内工程项目的建设单位，应当向城市建设档案机构登记并接受其档案检查和验收，
并列行为核对
-/
def check_3bcc3d766935_23 : Rule := ⟨"城乡规划区内工程项目的建设单位，", "向城市建设档案机构登记", .none, "接受其档案检查和验收"⟩
theorem rule_3bcc3d766935_23 (e : Evidence) :
    review check_3bcc3d766935_23 e = .met ↔ fulfilled check_3bcc3d766935_23 e :=
  met_iff check_3bcc3d766935_23 e
example : tests check_3bcc3d766935_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《苏州市档案条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c65f3dae05ff
原文节选
第三十七条（节选）　市、县级市（区）人民政府应当在综合档案馆设置政府信息查阅中心，并配备相应的设施、设备，
并列行为核对
-/
def check_3bcc3d766935_37 : Rule := ⟨"市、县级市（区）人民政府", "在综合档案馆设置政府信息查阅中心", .none, "配备相应的设施、设备"⟩
theorem rule_3bcc3d766935_37 (e : Evidence) :
    review check_3bcc3d766935_37 e = .met ↔ fulfilled check_3bcc3d766935_37 e :=
  met_iff check_3bcc3d766935_37 e
example : tests check_3bcc3d766935_37 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《苏州市档案条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c65f3dae05ff
原文节选
第三十八条（节选）　各级各类档案馆对现有的馆藏档案应当进行数字化加工、转换，通过计算机网络公布开放档案目录和部分档案全文，并开展网上档案咨询服务。
并列行为核对
-/
def check_3bcc3d766935_38 : Rule := ⟨"各级各类档案馆对现有的馆藏档案", "进行数字化加工、转换，通过计算机网络公布开放档案目录和部分档案全文", .none, "开展网上档案咨询服务"⟩
theorem rule_3bcc3d766935_38 (e : Evidence) :
    review check_3bcc3d766935_38 e = .met ↔ fulfilled check_3bcc3d766935_38 e :=
  met_iff check_3bcc3d766935_38 e
example : tests check_3bcc3d766935_38 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《苏州市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834e46a74ef
原文节选
第十三条（节选）　机关、团体、企业、事业等单位应当配备相应的灭火救援装备和器材，并定期组织检验、维修，
并列时效核对
-/
def check_cc9c866624d6_13 : Rule := ⟨"机关、团体、企业、事业等单位", "配备相应的灭火救援装备和器材", .timing "定期", "组织检验、维修"⟩
theorem rule_cc9c866624d6_13 (e : Evidence) :
    review check_cc9c866624d6_13 e = .met ↔ fulfilled check_cc9c866624d6_13 e :=
  met_iff check_cc9c866624d6_13 e
example : tests check_cc9c866624d6_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《苏州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f186651205b6
原文节选
第三十二条（节选）　对列入国家强制回收目录的产品和包装物应当予以标注，并依法进行回收。
并列依据核对
-/
def check_bf401be61809_32 : Rule := ⟨"对列入国家强制回收目录的产品和包装物", "予以标注", .legalBasis "依法", "进行回收"⟩
theorem rule_bf401be61809_32 (e : Evidence) :
    review check_bf401be61809_32 e = .met ↔ fulfilled check_bf401be61809_32 e :=
  met_iff check_bf401be61809_32 e
example : tests check_bf401be61809_32 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《苏州市长江防洪工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a251c675b06c4
原文节选
第十条（节选）　防洪工程管理范围内土地的使用，应当依法办理相应手续，并符合行洪、输水等要求。
并列行为核对
-/
def check_0f3546ea7ea9_10 : Rule := ⟨"防洪工程管理范围内土地的使用，", "依法办理相应手续", .none, "符合行洪、输水等要求"⟩
theorem rule_0f3546ea7ea9_10 (e : Evidence) :
    review check_0f3546ea7ea9_10 e = .met ↔ fulfilled check_0f3546ea7ea9_10 e :=
  met_iff check_0f3546ea7ea9_10 e
example : tests check_0f3546ea7ea9_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
