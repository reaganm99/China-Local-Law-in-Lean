import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《南昌市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876abe03498
原文节选
第六条（节选）　常务委员会会议，一般应当在举行会议的10日前，将会议日期、会议议程草案通知常务委员会组成人员、会议列席人员，并在新闻媒体上公布。
并列行为核对
-/
def check_07f4f70e32f7_6 : Rule := ⟨"常务委员会会议，一般", "在举行会议的10日前，将会议日期、会议议程草案通知常务委员会组成人员、会议列席人员", .none, "在新闻媒体上公布"⟩
theorem rule_07f4f70e32f7_6 (e : Evidence) :
    review check_07f4f70e32f7_6 e = .met ↔ fulfilled check_07f4f70e32f7_6 e :=
  met_iff check_07f4f70e32f7_6 e
example : tests check_07f4f70e32f7_6 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《南昌市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876abe03498
原文节选
第十六条（节选）　列入常务委员会会议议程的议案，提议案人应当到会向常务委员会作说明，并提供相关资料。
并列行为核对
-/
def check_07f4f70e32f7_16 : Rule := ⟨"列入常务委员会会议议程的议案，提议案人", "到会向常务委员会作说明", .none, "提供相关资料"⟩
theorem rule_07f4f70e32f7_16 (e : Evidence) :
    review check_07f4f70e32f7_16 e = .met ↔ fulfilled check_07f4f70e32f7_16 e :=
  met_iff check_07f4f70e32f7_16 e
example : tests check_07f4f70e32f7_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《南昌市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876abe03498
原文节选
第二十六条（节选）　常务委员会有关办事机构应当将各方面对该项工作的意见汇总，交由市人民政府、市中级人民法院、市人民检察院研究并在报告中作出回应。
并列行为核对
-/
def check_07f4f70e32f7_26 : Rule := ⟨"常务委员会有关办事机构", "将各方面对该项工作的意见汇总，交由市人民政府、市中级人民法院、市人民检察院研究", .none, "在报告中作出回应"⟩
theorem rule_07f4f70e32f7_26 (e : Evidence) :
    review check_07f4f70e32f7_26 e = .met ↔ fulfilled check_07f4f70e32f7_26 e :=
  met_iff check_07f4f70e32f7_26 e
example : tests check_07f4f70e32f7_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《南昌市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128155b025615
原文节选
第十二条（节选）　管理中心每年应当按照国家和省人民政府规定的标准拟定住房公积金月缴存额的上、下限，报管委会批准，并向社会公布。
并列公开核对
-/
def check_f9e05c0efb2a_12 : Rule := ⟨"管理中心每年", "按照国家和省人民政府规定的标准拟定住房公积金月缴存额的上、下限，报管委会批准", .audience "向社会", "公布"⟩
theorem rule_f9e05c0efb2a_12 (e : Evidence) :
    review check_f9e05c0efb2a_12 e = .met ↔ fulfilled check_f9e05c0efb2a_12 e :=
  met_iff check_f9e05c0efb2a_12 e
example : tests check_f9e05c0efb2a_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《南昌市公园条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452f535d41104
原文节选
第二十条（节选）　在公园内举办展览、表演等活动，应当征得公园经营管理单位同意，并依法办理相关手续。
并列依据核对
-/
def check_448c2ac7e967_20 : Rule := ⟨"在公园内举办展览、表演等活动，", "征得公园经营管理单位同意", .legalBasis "依法", "办理相关手续"⟩
theorem rule_448c2ac7e967_20 (e : Evidence) :
    review check_448c2ac7e967_20 e = .met ↔ fulfilled check_448c2ac7e967_20 e :=
  met_iff check_448c2ac7e967_20 e
example : tests check_448c2ac7e967_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《南昌市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010162f61ace3125b8
原文节选
第二十二条（节选）　市、县（区）人民政府应当严格执行保护规划，统筹协调，加强对有关部门实施情况的监督检查，并定期进行评估。
并列时效核对
-/
def check_1b54e1fab548_22 : Rule := ⟨"市、县（区）人民政府", "严格执行保护规划，统筹协调，加强对有关部门实施情况的监督检查", .timing "定期", "进行评估"⟩
theorem rule_1b54e1fab548_22 (e : Evidence) :
    review check_1b54e1fab548_22 e = .met ↔ fulfilled check_1b54e1fab548_22 e :=
  met_iff check_1b54e1fab548_22 e
example : tests check_1b54e1fab548_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《南昌市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128752765330e
原文节选
第三十五条（节选）　市政维护、园林绿化、环境卫生等单位，其公益性用水使用城市公共供水的，应当向城市公共供水企业申请办理有关手续，并在城市公共供水企业指定点取水，
并列行为核对
-/
def check_76fc65901529_35 : Rule := ⟨"市政维护、园林绿化、环境卫生等单位，其公益性用水使用城市公共供水的，", "向城市公共供水企业申请办理有关手续", .none, "在城市公共供水企业指定点取水"⟩
theorem rule_76fc65901529_35 (e : Evidence) :
    review check_76fc65901529_35 e = .met ↔ fulfilled check_76fc65901529_35 e :=
  met_iff check_76fc65901529_35 e
example : tests check_76fc65901529_35 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《南昌市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019ddd6c78ee32ef
原文节选
第十九条（节选）　地下管线工程建设单位应当向施工单位提供工程范围内既有地下管线现状资料，并组织施工单位与既有地下管线单位签订保护协议，
并列行为核对
-/
def check_34d68d0bc6cb_19 : Rule := ⟨"地下管线工程建设单位", "向施工单位提供工程范围内既有地下管线现状资料", .none, "组织施工单位与既有地下管线单位签订保护协议"⟩
theorem rule_34d68d0bc6cb_19 (e : Evidence) :
    review check_34d68d0bc6cb_19 e = .met ↔ fulfilled check_34d68d0bc6cb_19 e :=
  met_iff check_34d68d0bc6cb_19 e
example : tests check_34d68d0bc6cb_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《南昌市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019ddd6c78ee32ef
原文节选
第二十三条（节选）　地下管线工程施工单位应当严格按照经批准的施工图进行施工，并在道路红线外预留管线接驳口，
并列行为核对
-/
def check_34d68d0bc6cb_23 : Rule := ⟨"地下管线工程施工单位", "严格按照经批准的施工图进行施工", .none, "在道路红线外预留管线接驳口"⟩
theorem rule_34d68d0bc6cb_23 (e : Evidence) :
    review check_34d68d0bc6cb_23 e = .met ↔ fulfilled check_34d68d0bc6cb_23 e :=
  met_iff check_34d68d0bc6cb_23 e
example : tests check_34d68d0bc6cb_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《南昌市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b8e932a2
原文节选
第八条（节选）　承担城市道路勘察、设计、施工、监理的单位，应当具有相应的资质等级，并在其资质等级许可的范围内承担工程。
并列行为核对
-/
def check_40c423ded152_8 : Rule := ⟨"承担城市道路勘察、设计、施工、监理的单位，", "具有相应的资质等级", .none, "在其资质等级许可的范围内承担工程"⟩
theorem rule_40c423ded152_8 (e : Evidence) :
    review check_40c423ded152_8 e = .met ↔ fulfilled check_40c423ded152_8 e :=
  met_iff check_40c423ded152_8 e
example : tests check_40c423ded152_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《南昌市实施《中华人民共和国集会游行示威法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286775d5262e
原文节选
第十九条（节选）　举行集会、游行、示威的负责人，必须负责维持集会、游行、示威的秩序，并严格防止其他人加入。
并列行为核对
-/
def check_372f3d8903c5_19 : Rule := ⟨"举行集会、游行、示威的负责人，", "负责维持集会、游行、示威的秩序", .none, "严格防止其他人加入"⟩
theorem rule_372f3d8903c5_19 (e : Evidence) :
    review check_372f3d8903c5_19 e = .met ↔ fulfilled check_372f3d8903c5_19 e :=
  met_iff check_372f3d8903c5_19 e
example : tests check_372f3d8903c5_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《南昌市工业园区环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452d2b9720e0d
原文节选
第十一条（节选）　工业园区规划实施过程中，工业园区管理机构每隔三年应当组织一次环境影响跟踪评价，并将评价结果报告审批机关，
并列行为核对
-/
def check_6c695ef1562d_11 : Rule := ⟨"工业园区规划实施过程中，工业园区管理机构每隔三年", "组织一次环境影响跟踪评价", .none, "将评价结果报告审批机关"⟩
theorem rule_6c695ef1562d_11 (e : Evidence) :
    review check_6c695ef1562d_11 e = .met ↔ fulfilled check_6c695ef1562d_11 e :=
  met_iff check_6c695ef1562d_11 e
example : tests check_6c695ef1562d_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《南昌市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287591d53377
原文节选
第十条（节选）　承担市政工程设施勘察、设计、施工、监理的单位，应当具有相应的资质等级，并执行国家和省、市规定的技术规范和标准。
并列行为核对
-/
def check_626236e74fa5_10 : Rule := ⟨"承担市政工程设施勘察、设计、施工、监理的单位，", "具有相应的资质等级", .none, "执行国家和省、市规定的技术规范和标准"⟩
theorem rule_626236e74fa5_10 (e : Evidence) :
    review check_626236e74fa5_10 e = .met ↔ fulfilled check_626236e74fa5_10 e :=
  met_iff check_626236e74fa5_10 e
example : tests check_626236e74fa5_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《南昌市建筑市场管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452fb47350e44
原文节选
第二十条（节选）　城市雕塑公共艺术项目的施工图设计文件应当报施工图审查机构审查，并报建设主管部门备案。
并列行为核对
-/
def check_dd59a274bea0_20 : Rule := ⟨"城市雕塑公共艺术项目的施工图设计文件", "报施工图审查机构审查", .none, "报建设主管部门备案"⟩
theorem rule_dd59a274bea0_20 (e : Evidence) :
    review check_dd59a274bea0_20 e = .met ↔ fulfilled check_dd59a274bea0_20 e :=
  met_iff check_dd59a274bea0_20 e
example : tests check_dd59a274bea0_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《南昌市建筑市场管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452fb47350e44
原文节选
第二十七条（节选）　市建设主管部门应当对建设工程勘察、设计、施工、监理、招标代理、造价咨询、施工图审查、质量检测等建筑市场主体的基本信息、从业人员信息、业绩信息、缴税信息、资质信息、行政许可信息、处罚信息、荣誉授予信息、社会责任信息等诚信信息进行归集、整理和公布，并向省建筑监管工作平台推送。
并列行为核对
-/
def check_dd59a274bea0_27 : Rule := ⟨"市建设主管部门", "对建设工程勘察、设计、施工、监理、招标代理、造价咨询、施工图审查、质量检测等建筑市场主体的基本信息、从业人员信息、业绩信息、缴税信息、资质信息、行政许可信息、处罚信息、荣誉授予信息、社会责任信息等诚信信息进行归集、整理和公布", .none, "向省建筑监管工作平台推送"⟩
theorem rule_dd59a274bea0_27 (e : Evidence) :
    review check_dd59a274bea0_27 e = .met ↔ fulfilled check_dd59a274bea0_27 e :=
  met_iff check_dd59a274bea0_27 e
example : tests check_dd59a274bea0_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《南昌市涉及国家安全事项建设项目管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817ebab588b
原文节选
第十七条（节选）　已经建成的三星级以上宾馆、饭店，经营者应当向市国家安全机关办理备案手续，按照市国家安全机关的要求建立维护国家安全责任制，并支持、配合国家安全机关开展工作。
并列行为核对
-/
def check_34ea27415a29_17 : Rule := ⟨"已经建成的三星级以上宾馆、饭店，经营者", "向市国家安全机关办理备案手续，按照市国家安全机关的要求建立维护国家安全责任制", .none, "支持、配合国家安全机关开展工作"⟩
theorem rule_34ea27415a29_17 (e : Evidence) :
    review check_34ea27415a29_17 e = .met ↔ fulfilled check_34ea27415a29_17 e :=
  met_iff check_34ea27415a29_17 e
example : tests check_34ea27415a29_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《南昌市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c4c154991779
原文节选
第三十二条（节选）　市爱卫会应当通过定期组织开展检查、随机抽查、社会监督等方式，对卫生创建情况和健康城市的建设、评价进行动态管理，并向社会公布。
并列公开核对
-/
def check_467c592e8ec3_32 : Rule := ⟨"市爱卫会", "通过定期组织开展检查、随机抽查、社会监督等方式，对卫生创建情况和健康城市的建设、评价进行动态管理", .audience "向社会", "公布"⟩
theorem rule_467c592e8ec3_32 (e : Evidence) :
    review check_467c592e8ec3_32 e = .met ↔ fulfilled check_467c592e8ec3_32 e :=
  met_iff check_467c592e8ec3_32 e
example : tests check_467c592e8ec3_32 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《南昌市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce864f71c3fa2
原文节选
第二十八条（节选）　车站、广场、公园、体育场馆、商场、医疗卫生机构、教育机构和会展会议中心等公共场所，其管理者应当设置电动自行车停放场所，并落实专人管理。
并列行为核对
-/
def check_fc47150c1b83_28 : Rule := ⟨"车站、广场、公园、体育场馆、商场、医疗卫生机构、教育机构和会展会议中心等公共场所，其管理者", "设置电动自行车停放场所", .none, "落实专人管理"⟩
theorem rule_fc47150c1b83_28 (e : Evidence) :
    review check_fc47150c1b83_28 e = .met ↔ fulfilled check_fc47150c1b83_28 e :=
  met_iff check_fc47150c1b83_28 e
example : tests check_fc47150c1b83_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《南昌市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817defc587c
原文节选
第二十二条（节选）　从事特种作业的人员必须经过专业培训，并取得特种作业资格。
并列行为核对
-/
def check_d4e08f31507b_22 : Rule := ⟨"从事特种作业的人员", "经过专业培训", .none, "取得特种作业资格"⟩
theorem rule_d4e08f31507b_22 (e : Evidence) :
    review check_d4e08f31507b_22 e = .met ↔ fulfilled check_d4e08f31507b_22 e :=
  met_iff check_d4e08f31507b_22 e
example : tests check_d4e08f31507b_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《南昌市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817ef815890
原文节选
第三十六条（节选）　在车站和车厢内拍摄影视剧、广告、宣传片等，应当征得轨道交通经营单位同意，并遵守相关法律、法规规定。
并列行为核对
-/
def check_28c96519ed73_36 : Rule := ⟨"在车站和车厢内拍摄影视剧、广告、宣传片等，", "征得轨道交通经营单位同意", .none, "遵守相关法律、法规规定"⟩
theorem rule_28c96519ed73_36 (e : Evidence) :
    review check_28c96519ed73_36 e = .met ↔ fulfilled check_28c96519ed73_36 e :=
  met_iff check_28c96519ed73_36 e
example : tests check_28c96519ed73_36 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
