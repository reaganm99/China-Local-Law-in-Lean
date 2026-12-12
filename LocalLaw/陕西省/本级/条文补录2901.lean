import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《陕西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f26d4ae386585
原文节选
第十四条（节选）　乡镇人民代表大会审议议案和报告的时候，代表可以向乡镇人民政府提出询问。
可选程序对象核对
-/
def check_3a51a5bc3d4f_14 : Rule := ⟨"乡镇人民代表大会审议议案和报告的时候，代表", .permission, none, "乡镇人民政府", "提出", "询问"⟩
theorem rule_3a51a5bc3d4f_14 (e : Evidence) (c : Claim) :
    review check_3a51a5bc3d4f_14 e c = .matched ↔ matchesRule check_3a51a5bc3d4f_14 e c :=
  matches_iff check_3a51a5bc3d4f_14 e c
example : tests check_3a51a5bc3d4f_14 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《陕西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784a7c29756ba4
原文节选
第二十三条（节选）　列入会议议程的议案，提案人应当向会议提出关于议案的说明。
义务接收对象核对
-/
def check_39dd36ea59f5_23 : Rule := ⟨"列入会议议程的议案，提案人", .obligation, none, "会议", "提出", "关于议案的说明"⟩
theorem rule_39dd36ea59f5_23 (e : Evidence) (c : Claim) :
    review check_39dd36ea59f5_23 e c = .matched ↔ matchesRule check_39dd36ea59f5_23 e c :=
  matches_iff check_39dd36ea59f5_23 e c
example : tests check_39dd36ea59f5_23 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《陕西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784a7c29756ba4
原文节选
第三十条（节选）　省人民代表大会每年举行会议的时候，省人民政府应当向会议提出关于上一年度国民经济和社会发展计划执行情况与本年度计划草案的报告、计划草案，
义务接收对象核对
-/
def check_39dd36ea59f5_30 : Rule := ⟨"省人民代表大会每年举行会议的时候，省人民政府", .obligation, none, "会议", "提出", "关于上一年度国民经济和社会发展计划执行情况与本年度计划草案的报告、计划草案"⟩
theorem rule_39dd36ea59f5_30 (e : Evidence) (c : Claim) :
    review check_39dd36ea59f5_30 e c = .matched ↔ matchesRule check_39dd36ea59f5_30 e c :=
  matches_iff check_39dd36ea59f5_30 e c
example : tests check_39dd36ea59f5_30 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《陕西省保护公民举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c569ba0640
原文节选
第六条（节选）　接受举报的工作人员，应当向举报人说明举报受法律保护，
义务接收对象核对
-/
def check_b7a54b5d0b4a_6 : Rule := ⟨"接受举报的工作人员，", .obligation, none, "举报人", "说明", "举报受法律保护"⟩
theorem rule_b7a54b5d0b4a_6 (e : Evidence) (c : Claim) :
    review check_b7a54b5d0b4a_6 e c = .matched ↔ matchesRule check_b7a54b5d0b4a_6 e c :=
  matches_iff check_b7a54b5d0b4a_6 e c
example : tests check_b7a54b5d0b4a_6 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《陕西省医疗纠纷处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4fd0c4b63b0a
原文节选
第二十二条（节选）　发生医疗纠纷，当事人协商、调解不成的，可以依法向人民法院提起诉讼，
可选程序对象核对
-/
def check_de60116f8dbe_22 : Rule := ⟨"发生医疗纠纷，当事人协商、调解不成的，", .permission, some "依法", "人民法院", "提起", "诉讼"⟩
theorem rule_de60116f8dbe_22 (e : Evidence) (c : Claim) :
    review check_de60116f8dbe_22 e c = .matched ↔ matchesRule check_de60116f8dbe_22 e c :=
  matches_iff check_de60116f8dbe_22 e c
example : tests check_de60116f8dbe_22 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《陕西省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6aaf6530
原文节选
第五十四条（节选）　对固体废物污染环境损害社会公共利益的行为，法律规定的机关和组织可以依法向人民法院提起诉讼。
可选程序对象核对
-/
def check_6f3bf14badb0_54 : Rule := ⟨"对固体废物污染环境损害社会公共利益的行为，法律规定的机关和组织", .permission, some "依法", "人民法院", "提起", "诉讼"⟩
theorem rule_6f3bf14badb0_54 (e : Evidence) (c : Claim) :
    review check_6f3bf14badb0_54 e c = .matched ↔ matchesRule check_6f3bf14badb0_54 e c :=
  matches_iff check_6f3bf14badb0_54 e c
example : tests check_6f3bf14badb0_54 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文节选
第十一条（节选）　省人民代表大会主席团可以向省人民代表大会提出法规案，
可选程序对象核对
-/
def check_83bf6fcfef56_11 : Rule := ⟨"省人民代表大会主席团", .permission, none, "省人民代表大会", "提出", "法规案"⟩
theorem rule_83bf6fcfef56_11 (e : Evidence) (c : Claim) :
    review check_83bf6fcfef56_11 e c = .matched ↔ matchesRule check_83bf6fcfef56_11 e c :=
  matches_iff check_83bf6fcfef56_11 e c
example : tests check_83bf6fcfef56_11 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文节选
第二十三条（节选）　常务委员会主任会议可以向常务委员会提出法规案，
可选程序对象核对
-/
def check_83bf6fcfef56_23 : Rule := ⟨"常务委员会主任会议", .permission, none, "常务委员会", "提出", "法规案"⟩
theorem rule_83bf6fcfef56_23 (e : Evidence) (c : Claim) :
    review check_83bf6fcfef56_23 e c = .matched ↔ matchesRule check_83bf6fcfef56_23 e c :=
  matches_iff check_83bf6fcfef56_23 e c
example : tests check_83bf6fcfef56_23 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《陕西省城市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9cad273544
原文节选
第十八条（节选）　确需临时占用城市道路设立集贸市场的，设立单位应当向市政公用设施主管部门提出申请，
义务接收对象核对
-/
def check_791e915abcf8_18 : Rule := ⟨"确需临时占用城市道路设立集贸市场的，设立单位", .obligation, none, "市政公用设施主管部门", "提出", "申请"⟩
theorem rule_791e915abcf8_18 (e : Evidence) (c : Claim) :
    review check_791e915abcf8_18 e c = .matched ↔ matchesRule check_791e915abcf8_18 e c :=
  matches_iff check_791e915abcf8_18 e c
example : tests check_791e915abcf8_18 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《陕西省城市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9cad273544
原文节选
第二十九条（节选）　迁移、拆卸、改动城市道路照明设施或在设施上拉线接电、悬挂物品的，应当向城市市政公用设施主管部门提出申请，
义务接收对象核对
-/
def check_791e915abcf8_29 : Rule := ⟨"迁移、拆卸、改动城市道路照明设施或在设施上拉线接电、悬挂物品的，", .obligation, none, "城市市政公用设施主管部门", "提出", "申请"⟩
theorem rule_791e915abcf8_29 (e : Evidence) (c : Claim) :
    review check_791e915abcf8_29 e c = .matched ↔ matchesRule check_791e915abcf8_29 e c :=
  matches_iff check_791e915abcf8_29 e c
example : tests check_791e915abcf8_29 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《陕西省城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a537db8
原文节选
第二十九条（节选）　协议不成的，抵押权人可以向人民法院提起诉讼。
可选程序对象核对
-/
def check_08a127f5685d_29 : Rule := ⟨"协议不成的，抵押权人", .permission, none, "人民法院", "提起", "诉讼"⟩
theorem rule_08a127f5685d_29 (e : Evidence) (c : Claim) :
    review check_08a127f5685d_29 e c = .matched ↔ matchesRule check_08a127f5685d_29 e c :=
  matches_iff check_08a127f5685d_29 e c
example : tests check_08a127f5685d_29 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a105a8842346
原文节选
第四十六条（节选）　省、设区的市人民代表大会常务委员会组成人员五人以上联名，县级人民代表大会常务委员会组成人员三人以上联名，可以向常务委员会提出对本级人民政府及其部门和监察委员会、人民法院、人民检察院的质询案。
可选程序对象核对
-/
def check_221747cf4789_46 : Rule := ⟨"省、设区的市人民代表大会常务委员会组成人员五人以上联名，县级人民代表大会常务委员会组成人员三人以上联名，", .permission, none, "常务委员会", "提出", "对本级人民政府及其部门和监察委员会、人民法院、人民检察院的质询案"⟩
theorem rule_221747cf4789_46 (e : Evidence) (c : Claim) :
    review check_221747cf4789_46 e c = .matched ↔ matchesRule check_221747cf4789_46 e c :=
  matches_iff check_221747cf4789_46 e c
example : tests check_221747cf4789_46 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eb676a65a487c
原文节选
第九条（节选）　在国有水域、滩涂从事养殖的单位和个人应当向县级渔业行政主管部门提出申请，
义务接收对象核对
-/
def check_94e5dbdee1f6_9 : Rule := ⟨"在国有水域、滩涂从事养殖的单位和个人", .obligation, none, "县级渔业行政主管部门", "提出", "申请"⟩
theorem rule_94e5dbdee1f6_9 (e : Evidence) (c : Claim) :
    review check_94e5dbdee1f6_9 e c = .matched ↔ matchesRule check_94e5dbdee1f6_9 e c :=
  matches_iff check_94e5dbdee1f6_9 e c
example : tests check_94e5dbdee1f6_9 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《陕西省建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4f9bae2b2c35
原文节选
第九条（节选）　建筑的所有人、使用人，以及其他单位和个人，都可以向建筑所在地设区的市、县（市）负责建筑保护的部门提出重点保护建筑认定申请。
可选程序对象核对
-/
def check_08393770acca_9 : Rule := ⟨"建筑的所有人、使用人，以及其他单位和个人，都", .permission, none, "建筑所在地设区的市、县（市）负责建筑保护的部门", "提出", "重点保护建筑认定申请"⟩
theorem rule_08393770acca_9 (e : Evidence) (c : Claim) :
    review check_08393770acca_9 e c = .matched ↔ matchesRule check_08393770acca_9 e c :=
  matches_iff check_08393770acca_9 e c
example : tests check_08393770acca_9 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《陕西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb53d07f96
原文节选
第十二条（节选）　企业资质证书有效期届满，企业继续从事建筑施工活动的，应当向资质许可机关提出延续申请。
义务接收对象核对
-/
def check_7e62a9b07b49_12 : Rule := ⟨"企业资质证书有效期届满，企业继续从事建筑施工活动的，", .obligation, none, "资质许可机关", "提出", "延续申请"⟩
theorem rule_7e62a9b07b49_12 (e : Evidence) (c : Claim) :
    review check_7e62a9b07b49_12 e c = .matched ↔ matchesRule check_7e62a9b07b49_12 e c :=
  matches_iff check_7e62a9b07b49_12 e c
example : tests check_7e62a9b07b49_12 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《陕西省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f1d5efc0b77
原文节选
第十六条（节选）　县级以上气象主管机构应当向本级人民政府提出推广应用气候资源区划成果及保护和利用气候资源的建议。
义务接收对象核对
-/
def check_d97334135891_16 : Rule := ⟨"县级以上气象主管机构", .obligation, none, "本级人民政府", "提出", "推广应用气候资源区划成果及保护和利用气候资源的建议"⟩
theorem rule_d97334135891_16 (e : Evidence) (c : Claim) :
    review check_d97334135891_16 e c = .matched ↔ matchesRule check_d97334135891_16 e c :=
  matches_iff check_d97334135891_16 e c
example : tests check_d97334135891_16 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《陕西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fe9cfc54b7de2
原文节选
第四十五条（节选）　从事职业介绍、婚姻介绍、房屋租售、出境出国等中介服务的经营者，应当向消费者提供真实信息，
义务接收对象核对
-/
def check_79513a30ca8f_45 : Rule := ⟨"从事职业介绍、婚姻介绍、房屋租售、出境出国等中介服务的经营者，", .obligation, none, "消费者", "提供", "真实信息"⟩
theorem rule_79513a30ca8f_45 (e : Evidence) (c : Claim) :
    review check_79513a30ca8f_45 e c = .matched ↔ matchesRule check_79513a30ca8f_45 e c :=
  matches_iff check_79513a30ca8f_45 e c
example : tests check_79513a30ca8f_45 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《陕西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de59031d1c
原文节选
第十六条（节选）　公民、法人和其他组织认为某项非物质文化遗产体现中华民族优秀传统文化，具有历史、文学、艺术、科学价值的，可以向县级以上人民政府及其文化主管部门提出列入非物质文化遗产代表性项目名录的建议。
可选程序对象核对
-/
def check_cd97ca87bbe7_16 : Rule := ⟨"公民、法人和其他组织认为某项非物质文化遗产体现中华民族优秀传统文化，具有历史、文学、艺术、科学价值的，", .permission, none, "县级以上人民政府及其文化主管部门", "提出", "列入非物质文化遗产代表性项目名录的建议"⟩
theorem rule_cd97ca87bbe7_16 (e : Evidence) (c : Claim) :
    review check_cd97ca87bbe7_16 e c = .matched ↔ matchesRule check_cd97ca87bbe7_16 e c :=
  matches_iff check_cd97ca87bbe7_16 e c
example : tests check_cd97ca87bbe7_16 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
