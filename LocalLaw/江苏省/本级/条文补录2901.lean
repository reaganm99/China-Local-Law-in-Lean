import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《江苏省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd7e7163ab9
原文节选
第十四条（节选）　乡镇人民代表大会举行会议时，主席团和乡镇人民政府可以向本级人民代表大会提出属于本级人民代表大会职权范围内的议案，
可选程序对象核对
-/
def check_b2708d2804de_14 : Rule := ⟨"乡镇人民代表大会举行会议时，主席团和乡镇人民政府", .permission, none, "本级人民代表大会", "提出", "属于本级人民代表大会职权范围内的议案"⟩
theorem rule_b2708d2804de_14 (e : Evidence) (c : Claim) :
    review check_b2708d2804de_14 e c = .matched ↔ matchesRule check_b2708d2804de_14 e c :=
  matches_iff check_b2708d2804de_14 e c
example : tests check_b2708d2804de_14 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《江苏省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd7e7163ab9
原文节选
第二十一条（节选）　在乡镇人民代表大会审议议案和报告时，代表可以向本级有关国家机关提出询问，
可选程序对象核对
-/
def check_b2708d2804de_21 : Rule := ⟨"在乡镇人民代表大会审议议案和报告时，代表", .permission, none, "本级有关国家机关", "提出", "询问"⟩
theorem rule_b2708d2804de_21 (e : Evidence) (c : Claim) :
    review check_b2708d2804de_21 e c = .matched ↔ matchesRule check_b2708d2804de_21 e c :=
  matches_iff check_b2708d2804de_21 e c
example : tests check_b2708d2804de_21 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《江苏省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f00564f886c92
原文节选
第二十八条（节选）　省人民代表大会举行会议的时候，主席团、省人民代表大会常务委员会、专门委员会、省人民政府，可以向省人民代表大会提出属于省人民代表大会职权范围内的议案，
可选程序对象核对
-/
def check_294b2a91c307_28 : Rule := ⟨"省人民代表大会举行会议的时候，主席团、省人民代表大会常务委员会、专门委员会、省人民政府，", .permission, none, "省人民代表大会", "提出", "属于省人民代表大会职权范围内的议案"⟩
theorem rule_294b2a91c307_28 (e : Evidence) (c : Claim) :
    review check_294b2a91c307_28 e c = .matched ↔ matchesRule check_294b2a91c307_28 e c :=
  matches_iff check_294b2a91c307_28 e c
example : tests check_294b2a91c307_28 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《江苏省信访条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76003ac82279
原文节选
第五十八条（节选）　国家机关信访工作机构对在信访工作中推诿、敷衍、拖延、弄虚作假造成严重后果的国家机关负责人及工作人员，应当向有关国家机关提出给予问责、处分的建议。
义务接收对象核对
-/
def check_b6b5b679d27a_58 : Rule := ⟨"国家机关信访工作机构对在信访工作中推诿、敷衍、拖延、弄虚作假造成严重后果的国家机关负责人及工作人员，", .obligation, none, "有关国家机关", "提出", "给予问责、处分的建议"⟩
theorem rule_b6b5b679d27a_58 (e : Evidence) (c : Claim) :
    review check_b6b5b679d27a_58 e c = .matched ↔ matchesRule check_b6b5b679d27a_58 e c :=
  matches_iff check_b6b5b679d27a_58 e c
example : tests check_b6b5b679d27a_58 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《江苏省制定和批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e
原文节选
第二十五条（节选）　主席团可以向省人民代表大会提出地方性法规案，
可选程序对象核对
-/
def check_b6c8d2f959a6_25 : Rule := ⟨"主席团", .permission, none, "省人民代表大会", "提出", "地方性法规案"⟩
theorem rule_b6c8d2f959a6_25 (e : Evidence) (c : Claim) :
    review check_b6c8d2f959a6_25 e c = .matched ↔ matchesRule check_b6c8d2f959a6_25 e c :=
  matches_iff check_b6c8d2f959a6_25 e c
example : tests check_b6c8d2f959a6_25 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《江苏省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edd716782e40
原文节选
第二十八条（节选）　在人民代表大会闭会期间，人大常委会组成人员、专门委员会组成人员、人民政府领导人员、监察委员会主任、人民法院院长、人民检察院检察长，可以向人大常委会提出辞职，
可选程序对象核对
-/
def check_b945cfbd49e3_28 : Rule := ⟨"在人民代表大会闭会期间，人大常委会组成人员、专门委员会组成人员、人民政府领导人员、监察委员会主任、人民法院院长、人民检察院检察长，", .permission, none, "人大常委会", "提出", "辞职"⟩
theorem rule_b945cfbd49e3_28 (e : Evidence) (c : Claim) :
    review check_b945cfbd49e3_28 e c = .matched ↔ matchesRule check_b945cfbd49e3_28 e c :=
  matches_iff check_b945cfbd49e3_28 e c
example : tests check_b945cfbd49e3_28 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《江苏省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edd716782e40
原文节选
第三十条（节选）　省长、市长、县长、区长、监察委员会主任、人民法院院长、人民检察院检察长可以分别向本级人大常委会提出撤销由本级人大常委会任命的本国家机关工作人员职务案。
可选程序对象核对
-/
def check_b945cfbd49e3_30 : Rule := ⟨"省长、市长、县长、区长、监察委员会主任、人民法院院长、人民检察院检察长", .permission, some "分别", "本级人大常委会", "提出", "撤销由本级人大常委会任命的本国家机关工作人员职务案"⟩
theorem rule_b945cfbd49e3_30 (e : Evidence) (c : Claim) :
    review check_b945cfbd49e3_30 e c = .matched ↔ matchesRule check_b945cfbd49e3_30 e c :=
  matches_iff check_b945cfbd49e3_30 e c
example : tests check_b945cfbd49e3_30 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《江苏省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194168c3da86639
原文节选
第三十八条（节选）　有关机关不同意修改、废止规范性文件，理由不成立的，备案审查工作机构应当向制定机关提出书面审查意见，
义务接收对象核对
-/
def check_9e5d8d8cfb92_38 : Rule := ⟨"有关机关不同意修改、废止规范性文件，理由不成立的，备案审查工作机构", .obligation, none, "制定机关", "提出", "书面审查意见"⟩
theorem rule_9e5d8d8cfb92_38 (e : Evidence) (c : Claim) :
    review check_9e5d8d8cfb92_38 e c = .matched ↔ matchesRule check_9e5d8d8cfb92_38 e c :=
  matches_iff check_9e5d8d8cfb92_38 e c
example : tests check_9e5d8d8cfb92_38 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《江苏省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb2cad515db
原文节选
第二十三条（节选）　公民、法人和其他组织可以向生态环境主管部门和其他负有大气环境保护监督管理职责的部门申请获取大气环境信息，
可选程序对象核对
-/
def check_30fd59594ff7_23 : Rule := ⟨"公民、法人和其他组织", .permission, none, "生态环境主管部门和其他负有大气环境保护监督管理职责的部门", "申请", "获取大气环境信息"⟩
theorem rule_30fd59594ff7_23 (e : Evidence) (c : Claim) :
    review check_30fd59594ff7_23 e c = .matched ↔ matchesRule check_30fd59594ff7_23 e c :=
  matches_iff check_30fd59594ff7_23 e c
example : tests check_30fd59594ff7_23 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《江苏省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f36ecf976597
原文节选
第十一条（节选）　各级妇女联合会以及工会女职工委员会等团体会员，可以向国家机关、群团组织、企业事业单位推荐女性领导人员和管理人员。
可选程序对象核对
-/
def check_d09616cdb5f5_11 : Rule := ⟨"各级妇女联合会以及工会女职工委员会等团体会员，", .permission, none, "国家机关、群团组织、企业事业单位", "推荐", "女性领导人员和管理人员"⟩
theorem rule_d09616cdb5f5_11 (e : Evidence) (c : Claim) :
    review check_d09616cdb5f5_11 e c = .matched ↔ matchesRule check_d09616cdb5f5_11 e c :=
  matches_iff check_d09616cdb5f5_11 e c
example : tests check_d09616cdb5f5_11 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《江苏省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3ca799d3ba4
原文节选
第十七条（节选）　就近补建确有困难的，必须向人防主管部门缴纳易地建设费，
义务接收对象核对
-/
def check_51d89eaec1fd_17 : Rule := ⟨"就近补建确有困难的，", .obligation, none, "人防主管部门", "缴纳", "易地建设费"⟩
theorem rule_51d89eaec1fd_17 (e : Evidence) (c : Claim) :
    review check_51d89eaec1fd_17 e c = .matched ↔ matchesRule check_51d89eaec1fd_17 e c :=
  matches_iff check_51d89eaec1fd_17 e c
example : tests check_51d89eaec1fd_17 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《江苏省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9d09c0a94
原文节选
第四十二条（节选）　工会也可以直接向人民法院提起诉讼。
可选程序对象核对
-/
def check_7c677d2a6b44_42 : Rule := ⟨"工会也", .permission, some "直接", "人民法院", "提起", "诉讼"⟩
theorem rule_7c677d2a6b44_42 (e : Evidence) (c : Claim) :
    review check_7c677d2a6b44_42 e c = .matched ↔ matchesRule check_7c677d2a6b44_42 e c :=
  matches_iff check_7c677d2a6b44_42 e c
example : tests check_7c677d2a6b44_42 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《江苏省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f005b55a117e9
原文节选
第四十二条（节选）　用人单位招用人员、人力资源服务机构从事人力资源服务活动，应当向劳动者提供平等的就业机会和公平的就业条件，
义务接收对象核对
-/
def check_496d2491ef89_42 : Rule := ⟨"用人单位招用人员、人力资源服务机构从事人力资源服务活动，", .obligation, none, "劳动者", "提供", "平等的就业机会和公平的就业条件"⟩
theorem rule_496d2491ef89_42 (e : Evidence) (c : Claim) :
    review check_496d2491ef89_42 e c = .matched ↔ matchesRule check_496d2491ef89_42 e c :=
  matches_iff check_496d2491ef89_42 e c
example : tests check_496d2491ef89_42 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《江苏省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c5a59f3305d7
原文节选
第十九条（节选）　从事广播电视节目播放、传送业务的机构应当向广播电视监测机构提供所播放、传送全部节目的完整信号，
义务接收对象核对
-/
def check_5d84512d94fc_19 : Rule := ⟨"从事广播电视节目播放、传送业务的机构", .obligation, none, "广播电视监测机构", "提供", "所播放、传送全部节目的完整信号"⟩
theorem rule_5d84512d94fc_19 (e : Evidence) (c : Claim) :
    review check_5d84512d94fc_19 e c = .matched ↔ matchesRule check_5d84512d94fc_19 e c :=
  matches_iff check_5d84512d94fc_19 e c
example : tests check_5d84512d94fc_19 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《江苏省收费公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9382e0a8e
原文节选
第十九条（节选）　收费公路的收费权在其收费期限内依法可以向国内金融机构申请质押贷款。
可选程序对象核对
-/
def check_1fe930c4113d_19 : Rule := ⟨"收费公路的收费权在其收费期限内依法", .permission, none, "国内金融机构", "申请", "质押贷款"⟩
theorem rule_1fe930c4113d_19 (e : Evidence) (c : Claim) :
    review check_1fe930c4113d_19 e c = .matched ↔ matchesRule check_1fe930c4113d_19 e c :=
  matches_iff check_1fe930c4113d_19 e c
example : tests check_1fe930c4113d_19 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《江苏省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c709b03b6d
原文节选
第十四条（节选）　城市规划区域内工程项目的建设单位，应当向所在地城市建设档案机构登记并接受其档案检查和验收，
义务接收对象核对
-/
def check_65364a9ef3d4_14 : Rule := ⟨"城市规划区域内工程项目的建设单位，", .obligation, none, "所在地城市建设档案机构", "登记", "并接受其档案检查和验收"⟩
theorem rule_65364a9ef3d4_14 (e : Evidence) (c : Claim) :
    review check_65364a9ef3d4_14 e c = .matched ↔ matchesRule check_65364a9ef3d4_14 e c :=
  matches_iff check_65364a9ef3d4_14 e c
example : tests check_65364a9ef3d4_14 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《江苏省水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7f46801885
原文节选
第三十四条（节选）　从事港口理货业务、船舶代理和水路旅客运输代理业务活动，应当依法向交通运输主管部门备案。
义务接收对象核对
-/
def check_cea0c0e1bcaa_34 : Rule := ⟨"从事港口理货业务、船舶代理和水路旅客运输代理业务活动，", .obligation, some "依法", "交通运输主管部门", "备案", ""⟩
theorem rule_cea0c0e1bcaa_34 (e : Evidence) (c : Claim) :
    review check_cea0c0e1bcaa_34 e c = .matched ↔ matchesRule check_cea0c0e1bcaa_34 e c :=
  matches_iff check_cea0c0e1bcaa_34 e c
example : tests check_cea0c0e1bcaa_34 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《江苏省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d160256f48a5
原文节选
第十四条（节选）　单位和个人使用海域应当向有审批权的地方人民政府的自然资源行政主管部门提出用海申请，
义务接收对象核对
-/
def check_4a1e892b9c1c_14 : Rule := ⟨"单位和个人使用海域", .obligation, none, "有审批权的地方人民政府的自然资源行政主管部门", "提出", "用海申请"⟩
theorem rule_4a1e892b9c1c_14 (e : Evidence) (c : Claim) :
    review check_4a1e892b9c1c_14 e c = .matched ↔ matchesRule check_4a1e892b9c1c_14 e c :=
  matches_iff check_4a1e892b9c1c_14 e c
example : tests check_4a1e892b9c1c_14 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《江苏省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c0026c0348
原文节选
第十一条（节选）　特种设备出租单位应当向特种设备承租单位提供出租的特种设备的使用登记证明、定期检验合格证明；
义务接收对象核对
-/
def check_0f7841316b79_11 : Rule := ⟨"特种设备出租单位", .obligation, none, "特种设备承租单位", "提供", "出租的特种设备的使用登记证明、定期检验合格证明"⟩
theorem rule_0f7841316b79_11 (e : Evidence) (c : Claim) :
    review check_0f7841316b79_11 e c = .matched ↔ matchesRule check_0f7841316b79_11 e c :=
  matches_iff check_0f7841316b79_11 e c
example : tests check_0f7841316b79_11 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《江苏省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c0026c0348
原文节选
第二十六条（节选）　电梯制造单位应当向电梯使用单位提供电梯备品备件，
义务接收对象核对
-/
def check_0f7841316b79_26 : Rule := ⟨"电梯制造单位", .obligation, none, "电梯使用单位", "提供", "电梯备品备件"⟩
theorem rule_0f7841316b79_26 (e : Evidence) (c : Claim) :
    review check_0f7841316b79_26 e c = .matched ↔ matchesRule check_0f7841316b79_26 e c :=
  matches_iff check_0f7841316b79_26 e c
example : tests check_0f7841316b79_26 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《江苏省财会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93ef10d00c72
原文节选
第二十一条（节选）　财政部门依法进行检查调查时，经部门负责人批准，可以向与被监督单位有经济业务往来的单位查询有关情况，
可选程序对象核对
-/
def check_4f7a9ca15ba2_21 : Rule := ⟨"财政部门依法进行检查调查时，经部门负责人批准，", .permission, none, "与被监督单位有经济业务往来的单位", "查询", "有关情况"⟩
theorem rule_4f7a9ca15ba2_21 (e : Evidence) (c : Claim) :
    review check_4f7a9ca15ba2_21 e c = .matched ↔ matchesRule check_4f7a9ca15ba2_21 e c :=
  matches_iff check_4f7a9ca15ba2_21 e c
example : tests check_4f7a9ca15ba2_21 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《江苏省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892517e48f1
原文节选
第十六条（节选）　观测到可能与地震有关的异常现象的单位和个人，可以向所在地县级以上地方人民政府负责管理地震工作的部门报告，
可选程序对象核对
-/
def check_63d1cbdae674_16 : Rule := ⟨"观测到可能与地震有关的异常现象的单位和个人，", .permission, none, "所在地县级以上地方人民政府负责管理地震工作的部门", "报告", ""⟩
theorem rule_63d1cbdae674_16 (e : Evidence) (c : Claim) :
    review check_63d1cbdae674_16 e c = .matched ↔ matchesRule check_63d1cbdae674_16 e c :=
  matches_iff check_63d1cbdae674_16 e c
example : tests check_63d1cbdae674_16 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
