import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《江西省专利促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4de32681496
原文节选
第三十一条（节选）　管理专利工作的部门处理专利侵权纠纷、负责专利执法的部门查处假冒专利行为，应当在国家规定的期限内完成。
在字限定与同案行为核对
-/
def check_a0df11f840b3_31 : Rule :=
  ⟨"管理专利工作的部门处理专利侵权纠纷、负责专利执法的部门查处假冒专利行为，", false, .setting, "国家规定的期限内", "完成", ""⟩
theorem rule_a0df11f840b3_31 (e : Evidence) :
    review check_a0df11f840b3_31 e = .matched ↔ confirmed check_a0df11f840b3_31 e :=
  matched_iff check_a0df11f840b3_31 e
example : tests check_a0df11f840b3_31 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《江西省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128127ccf530c
原文节选
第五十六条（节选）　各级人民政府应当对家庭经济困难的学生给予资助；
对字限定与同案行为核对
-/
def check_2df52d3c7884_56 : Rule :=
  ⟨"各级人民政府", false, .regarding, "家庭经济困难的学生", "给予", "资助"⟩
theorem rule_2df52d3c7884_56 (e : Evidence) :
    review check_2df52d3c7884_56 e = .matched ↔ confirmed check_2df52d3c7884_56 e :=
  matched_iff check_2df52d3c7884_56 e
example : tests check_2df52d3c7884_56 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《江西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018369ab06791091
原文节选
第十八条（节选）　乡镇人民代表大会主席、副主席，乡镇人民政府乡长、副乡长，镇长、副镇长，可以向乡镇人民代表大会提出辞职，
向字限定与同案行为核对
-/
def check_7056a9596333_18 : Rule :=
  ⟨"乡镇人民代表大会主席、副主席，乡镇人民政府乡长、副乡长，镇长、副镇长，", true, .toward, "乡镇人民代表大会", "提出", "辞职"⟩
theorem rule_7056a9596333_18 (e : Evidence) :
    review check_7056a9596333_18 e = .matched ↔ confirmed check_7056a9596333_18 e :=
  matched_iff check_7056a9596333_18 e
example : tests check_7056a9596333_18 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《江西省交通建设工程质量与安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc0d50ba33d6
原文节选
第三十四条（节选）　试验检测单位应当在试验检测等级证书核定的专业和项目参数范围内开展试验检测活动，
在字限定与同案行为核对
-/
def check_27bf1934bd0d_34 : Rule :=
  ⟨"试验检测单位", false, .setting, "试验检测等级证书核定的专业和项目参数范围内", "开展", "试验检测活动"⟩
theorem rule_27bf1934bd0d_34 (e : Evidence) :
    review check_27bf1934bd0d_34 e = .matched ↔ confirmed check_27bf1934bd0d_34 e :=
  matched_iff check_27bf1934bd0d_34 e
example : tests check_27bf1934bd0d_34 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《江西省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9950edf0872
原文节选
第二十二条（节选）　产品的监制者应当对被监制的产品质量负责，
对字限定与同案行为核对
-/
def check_4fa737f7272e_22 : Rule :=
  ⟨"产品的监制者", false, .regarding, "被监制的产品质量", "负责", ""⟩
theorem rule_4fa737f7272e_22 (e : Evidence) :
    review check_4fa737f7272e_22 e = .matched ↔ confirmed check_4fa737f7272e_22 e :=
  matched_iff check_4fa737f7272e_22 e
example : tests check_4fa737f7272e_22 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《江西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b3e951a97
原文节选
第九条（节选）　省人民代表大会常务委员会主任会议根据较多数代表团提出的意见，可以对主席团和秘书长名单草案、会议议程草案等提出个别调整意见，
对字限定与同案行为核对
-/
def check_c00bf9c04d49_9 : Rule :=
  ⟨"省人民代表大会常务委员会主任会议根据较多数代表团提出的意见，", true, .regarding, "主席团和秘书长名单草案、会议议程草案等", "提出", "个别调整意见"⟩
theorem rule_c00bf9c04d49_9 (e : Evidence) :
    review check_c00bf9c04d49_9 e = .matched ↔ confirmed check_c00bf9c04d49_9 e :=
  matched_iff check_c00bf9c04d49_9 e
example : tests check_c00bf9c04d49_9 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《江西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176647cb2026de8
原文节选
第二十七条（节选）　目录清单应当向社会公布，
向字限定与同案行为核对
-/
def check_abfeea60a4d5_27 : Rule :=
  ⟨"目录清单", false, .toward, "社会", "公布", ""⟩
theorem rule_abfeea60a4d5_27 (e : Evidence) :
    review check_abfeea60a4d5_27 e = .matched ↔ confirmed check_abfeea60a4d5_27 e :=
  matched_iff check_abfeea60a4d5_27 e
example : tests check_abfeea60a4d5_27 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《江西省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9d2a0330b09
原文节选
第三十九条（节选）　传统村落作为旅游景区的，景区经营者应当与村（居）民委员会订立合同，
与字限定与同案行为核对
-/
def check_ec49ceb88006_39 : Rule :=
  ⟨"传统村落作为旅游景区的，景区经营者", false, .withParty, "村（居）民委员会", "订立", "合同"⟩
theorem rule_ec49ceb88006_39 (e : Evidence) :
    review check_ec49ceb88006_39 e = .matched ↔ confirmed check_ec49ceb88006_39 e :=
  matched_iff check_ec49ceb88006_39 e
example : tests check_ec49ceb88006_39 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《江西省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9d2a0330b09
原文节选
第四十三条（节选）　乡（镇）人民政府应当对传统村落保护工作进行日常巡查，
对字限定与同案行为核对
-/
def check_ec49ceb88006_43 : Rule :=
  ⟨"乡（镇）人民政府", false, .regarding, "传统村落保护工作", "进行", "日常巡查"⟩
theorem rule_ec49ceb88006_43 (e : Evidence) :
    review check_ec49ceb88006_43 e = .matched ↔ confirmed check_ec49ceb88006_43 e :=
  matched_iff check_ec49ceb88006_43 e
example : tests check_ec49ceb88006_43 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《江西省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a2491808ca
原文节选
第三十四条（节选）　金融机构应当为农民专业合作社提供相应的银行、保险专业知识服务。
为字限定与同案行为核对
-/
def check_b3e0c991adfe_34 : Rule :=
  ⟨"金融机构", false, .forParty, "农民专业合作社", "提供", "相应的银行、保险专业知识服务"⟩
theorem rule_b3e0c991adfe_34 (e : Evidence) :
    review check_b3e0c991adfe_34 e = .matched ↔ confirmed check_b3e0c991adfe_34 e :=
  matched_iff check_b3e0c991adfe_34 e
example : tests check_b3e0c991adfe_34 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《江西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072bfd0753c9b
原文节选
第二十五条（节选）　工程监理单位应当将扬尘污染防治纳入工程监理细则，
将字限定与同案行为核对
-/
def check_22c0a992b1de_25 : Rule :=
  ⟨"工程监理单位", false, .object, "扬尘污染防治", "纳入", "工程监理细则"⟩
theorem rule_22c0a992b1de_25 (e : Evidence) :
    review check_22c0a992b1de_25 e = .matched ↔ confirmed check_22c0a992b1de_25 e :=
  matched_iff check_22c0a992b1de_25 e
example : tests check_22c0a992b1de_25 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《江西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d75d0f0a8b
原文节选
第三十条（节选）　承包方之间为方便耕种或者各自需要，可以对属于同一集体经济组织的土地的土地承包经营权进行互换，
对字限定与同案行为核对
-/
def check_e091b4510f99_30 : Rule :=
  ⟨"承包方之间为方便耕种或者各自需要，", true, .regarding, "属于同一集体经济组织的土地的土地承包经营权", "进行", "互换"⟩
theorem rule_e091b4510f99_30 (e : Evidence) :
    review check_e091b4510f99_30 e = .matched ↔ confirmed check_e091b4510f99_30 e :=
  matched_iff check_e091b4510f99_30 e
example : tests check_e091b4510f99_30 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《江西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738836e20dff
原文节选
第三十八条（节选）　执法检查可以与立法后评估结合开展。
与字限定与同案行为核对
-/
def check_269aa5382a83_38 : Rule :=
  ⟨"执法检查", true, .withParty, "立法后评估", "结合", "开展"⟩
theorem rule_269aa5382a83_38 (e : Evidence) :
    review check_269aa5382a83_38 e = .matched ↔ confirmed check_269aa5382a83_38 e :=
  matched_iff check_269aa5382a83_38 e
example : tests check_269aa5382a83_38 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《江西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c599e2ac3
原文节选
第二十八条（节选）　工会应当对职工进行爱国主义、集体主义、社会主义和民主与法制、职业道德教育；
对字限定与同案行为核对
-/
def check_3d0fd4af6e80_28 : Rule :=
  ⟨"工会", false, .regarding, "职工", "进行", "爱国主义、集体主义、社会主义和民主与法制、职业道德教育"⟩
theorem rule_3d0fd4af6e80_28 (e : Evidence) :
    review check_3d0fd4af6e80_28 e = .matched ↔ confirmed check_3d0fd4af6e80_28 e :=
  matched_iff check_3d0fd4af6e80_28 e
example : tests check_3d0fd4af6e80_28 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《江西省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac946c00cd2
原文节选
第四十一条（节选）　修理、加工业经营者应当在修理、加工前告知消费者所需要的零部件、材料、期限、费用等真实情况；
在字限定与同案行为核对
-/
def check_35382b1984c0_41 : Rule :=
  ⟨"修理、加工业经营者", false, .setting, "修理、加工前", "告知", "消费者所需要的零部件、材料、期限、费用等真实情况"⟩
theorem rule_35382b1984c0_41 (e : Evidence) :
    review check_35382b1984c0_41 e = .matched ↔ confirmed check_35382b1984c0_41 e :=
  matched_iff check_35382b1984c0_41 e
example : tests check_35382b1984c0_41 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《江西省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac946c00cd2
原文节选
第四十二条（节选）　快递物流经营者在提供服务前应当与消费者订立合同，
与字限定与同案行为核对
-/
def check_35382b1984c0_42 : Rule :=
  ⟨"快递物流经营者在提供服务前", false, .withParty, "消费者", "订立", "合同"⟩
theorem rule_35382b1984c0_42 (e : Evidence) :
    review check_35382b1984c0_42 e = .matched ↔ confirmed check_35382b1984c0_42 e :=
  matched_iff check_35382b1984c0_42 e
example : tests check_35382b1984c0_42 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《江西省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287028d32e47
原文节选
第十三条（节选）　红十字会应当与教育部门密切配合，
与字限定与同案行为核对
-/
def check_161d08e058a3_13 : Rule :=
  ⟨"红十字会", false, .withParty, "教育部门密切", "配合", ""⟩
theorem rule_161d08e058a3_13 (e : Evidence) :
    review check_161d08e058a3_13 e = .matched ↔ confirmed check_161d08e058a3_13 e :=
  matched_iff check_161d08e058a3_13 e
example : tests check_161d08e058a3_13 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《江西省审计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f12a02d78d0
原文节选
第二十二条（节选）　审计机关可以对公众资金使用单位与公众资金直接有关的财务收支进行审计，
对字限定与同案行为核对
-/
def check_b27ad4300a79_22 : Rule :=
  ⟨"审计机关", true, .regarding, "公众资金使用单位与公众资金直接有关的财务收支", "进行", "审计"⟩
theorem rule_b27ad4300a79_22 (e : Evidence) :
    review check_b27ad4300a79_22 e = .matched ↔ confirmed check_b27ad4300a79_22 e :=
  matched_iff check_b27ad4300a79_22 e
example : tests check_b27ad4300a79_22 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《江西省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920aa554fa0c91
原文节选
第七条（节选）　机关、团体、企业事业单位、村（居）民委员会和其他组织应当为家庭教育提供支持。
为字限定与同案行为核对
-/
def check_54b4d3be4eb1_7 : Rule :=
  ⟨"机关、团体、企业事业单位、村（居）民委员会和其他组织", false, .forParty, "家庭教育", "提供", "支持"⟩
theorem rule_54b4d3be4eb1_7 (e : Evidence) :
    review check_54b4d3be4eb1_7 e = .matched ↔ confirmed check_54b4d3be4eb1_7 e :=
  matched_iff check_54b4d3be4eb1_7 e
example : tests check_54b4d3be4eb1_7 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《江西省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920aa554fa0c91
原文节选
第三十六条（节选）　妇女之家、儿童之家、妇女儿童活动中心、青少年活动中心、青少年宫、公共图书馆、科技馆、家风家教馆等，应当为家庭教育提供支持，
为字限定与同案行为核对
-/
def check_54b4d3be4eb1_36 : Rule :=
  ⟨"妇女之家、儿童之家、妇女儿童活动中心、青少年活动中心、青少年宫、公共图书馆、科技馆、家风家教馆等，", false, .forParty, "家庭教育", "提供", "支持"⟩
theorem rule_54b4d3be4eb1_36 (e : Evidence) :
    review check_54b4d3be4eb1_36 e = .matched ↔ confirmed check_54b4d3be4eb1_36 e :=
  matched_iff check_54b4d3be4eb1_36 e
example : tests check_54b4d3be4eb1_36 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《江西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac8c62b249d
原文节选
第十六条（节选）　县级以上人民政府应当为失业人员自主创业在经营场地方面提供方便，
为字限定与同案行为核对
-/
def check_57e3d3b5b0ff_16 : Rule :=
  ⟨"县级以上人民政府", false, .forParty, "失业人员自主创业在经营场地方面", "提供", "方便"⟩
theorem rule_57e3d3b5b0ff_16 (e : Evidence) :
    review check_57e3d3b5b0ff_16 e = .matched ↔ confirmed check_57e3d3b5b0ff_16 e :=
  matched_iff check_57e3d3b5b0ff_16 e
example : tests check_57e3d3b5b0ff_16 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《江西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d996344f07c4
原文节选
第三十七条（节选）　在村民会议或者村民代表会议闭会期间，可以向村民委员会提交书面辞呈，
向字限定与同案行为核对
-/
def check_996a48c15d98_37 : Rule :=
  ⟨"在村民会议或者村民代表会议闭会期间，", true, .toward, "村民委员会", "提交", "书面辞呈"⟩
theorem rule_996a48c15d98_37 (e : Evidence) :
    review check_996a48c15d98_37 e = .matched ↔ confirmed check_996a48c15d98_37 e :=
  matched_iff check_996a48c15d98_37 e
example : tests check_996a48c15d98_37 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《江西省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128678b672642
原文节选
第二十六条（节选）　县级人民政府建设主管部门或者其委托的乡（镇）人民政府应当对村镇建设工程施工质量和施工安全进行监督检查。
对字限定与同案行为核对
-/
def check_c1bc5351dba3_26 : Rule :=
  ⟨"县级人民政府建设主管部门或者其委托的乡（镇）人民政府", false, .regarding, "村镇建设工程施工质量和施工安全", "进行", "监督检查"⟩
theorem rule_c1bc5351dba3_26 (e : Evidence) :
    review check_c1bc5351dba3_26 e = .matched ↔ confirmed check_c1bc5351dba3_26 e :=
  matched_iff check_c1bc5351dba3_26 e
example : tests check_c1bc5351dba3_26 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《江西省林产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d99b640108b1
原文节选
第三十六条（节选）　林产品生产者应当对其生产的林产品质量安全负责，
对字限定与同案行为核对
-/
def check_cf7acbb8e847_36 : Rule :=
  ⟨"林产品生产者", false, .regarding, "其生产的林产品质量安全", "负责", ""⟩
theorem rule_cf7acbb8e847_36 (e : Evidence) :
    review check_cf7acbb8e847_36 e = .matched ↔ confirmed check_cf7acbb8e847_36 e :=
  matched_iff check_cf7acbb8e847_36 e
example : tests check_cf7acbb8e847_36 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《江西省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191e53d5046491c
原文节选
第三十一条（节选）　武夷山国家公园所在地县级人民政府及有关部门应当与武夷山国家公园管理机构加强执法协同，
与字限定与同案行为核对
-/
def check_48e7f3ed55fa_31 : Rule :=
  ⟨"武夷山国家公园所在地县级人民政府及有关部门", false, .withParty, "武夷山国家公园管理机构", "加强", "执法协同"⟩
theorem rule_48e7f3ed55fa_31 (e : Evidence) :
    review check_48e7f3ed55fa_31 e = .matched ↔ confirmed check_48e7f3ed55fa_31 e :=
  matched_iff check_48e7f3ed55fa_31 e
example : tests check_48e7f3ed55fa_31 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《江西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad7799d24ce
原文节选
第三十三条（节选）　确需向河道排污的排污口的设置或者改建、扩建，排污单位应当向生态环境主管部门申报。
向字限定与同案行为核对
-/
def check_228549236539_33 : Rule :=
  ⟨"确需向河道排污的排污口的设置或者改建、扩建，排污单位", false, .toward, "生态环境主管部门", "申报", ""⟩
theorem rule_228549236539_33 (e : Evidence) :
    review check_228549236539_33 e = .matched ↔ confirmed check_228549236539_33 e :=
  matched_iff check_228549236539_33 e
example : tests check_228549236539_33 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《江西省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a1a8934f455c
原文节选
第三十八条（节选）　卫生健康、住房和城乡建设等行业主管部门应当对本行业、本领域有关单位和个人落实爱国卫生工作情况进行监督检查，
对字限定与同案行为核对
-/
def check_980be898e706_38 : Rule :=
  ⟨"卫生健康、住房和城乡建设等行业主管部门", false, .regarding, "本行业、本领域有关单位和个人落实爱国卫生工作情况", "进行", "监督检查"⟩
theorem rule_980be898e706_38 (e : Evidence) :
    review check_980be898e706_38 e = .matched ↔ confirmed check_980be898e706_38 e :=
  matched_iff check_980be898e706_38 e
example : tests check_980be898e706_38 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《江西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4daf9611464
原文节选
第三十六条（节选）　物业服务企业承接物业时，应当对物业共用部位、共用设施设备进行查验并记录，
对字限定与同案行为核对
-/
def check_6f620ce6e5e2_36 : Rule :=
  ⟨"物业服务企业承接物业时，", false, .regarding, "物业共用部位、共用设施设备", "进行", "查验并记录"⟩
theorem rule_6f620ce6e5e2_36 (e : Evidence) :
    review check_6f620ce6e5e2_36 e = .matched ↔ confirmed check_6f620ce6e5e2_36 e :=
  matched_iff check_6f620ce6e5e2_36 e
example : tests check_6f620ce6e5e2_36 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《江西省立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f19f7e73062
原文节选
第六十二条（节选）　省人民代表大会常务委员会对报请批准的地方性法规，应当对其合法性进行审查，
对字限定与同案行为核对
-/
def check_797d3d25c0f4_62 : Rule :=
  ⟨"省人民代表大会常务委员会对报请批准的地方性法规，", false, .regarding, "其合法性", "进行", "审查"⟩
theorem rule_797d3d25c0f4_62 (e : Evidence) :
    review check_797d3d25c0f4_62 e = .matched ↔ confirmed check_797d3d25c0f4_62 e :=
  matched_iff check_797d3d25c0f4_62 e
example : tests check_797d3d25c0f4_62 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《江西省立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f19f7e73062
原文节选
第七十六条（节选）　有关单位应当为基层立法联系点运行提供必要保障。
为字限定与同案行为核对
-/
def check_797d3d25c0f4_76 : Rule :=
  ⟨"有关单位", false, .forParty, "基层立法联系点运行", "提供", "必要保障"⟩
theorem rule_797d3d25c0f4_76 (e : Evidence) :
    review check_797d3d25c0f4_76 e = .matched ↔ confirmed check_797d3d25c0f4_76 e :=
  matched_iff check_797d3d25c0f4_76 e
example : tests check_797d3d25c0f4_76 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《江西省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c164f42b3
原文节选
第十四条（节选）　从事旅游客运的车辆，应当在乘员限额内设置导游座位。
在字限定与同案行为核对
-/
def check_27675f8628bd_14 : Rule :=
  ⟨"从事旅游客运的车辆，", false, .setting, "乘员限额内", "设置", "导游座位"⟩
theorem rule_27675f8628bd_14 (e : Evidence) :
    review check_27675f8628bd_14 e = .matched ↔ confirmed check_27675f8628bd_14 e :=
  matched_iff check_27675f8628bd_14 e
example : tests check_27675f8628bd_14 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《江西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad84c1224e2
原文节选
第十四条（节选）　因城乡建设需要，征收邮政场所、拆迁邮筒（箱）时，应当与当地邮政企业协商，
与字限定与同案行为核对
-/
def check_16f0dc247c9c_14 : Rule :=
  ⟨"因城乡建设需要，征收邮政场所、拆迁邮筒（箱）时，", false, .withParty, "当地邮政企业", "协商", ""⟩
theorem rule_16f0dc247c9c_14 (e : Evidence) :
    review check_16f0dc247c9c_14 e = .matched ↔ confirmed check_16f0dc247c9c_14 e :=
  matched_iff check_16f0dc247c9c_14 e
example : tests check_16f0dc247c9c_14 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《江西省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018369a7cffb1c68
原文节选
第二十六条（节选）　经双方协商一致变更或者解除集体合同的，企业应当在七日内报告有管辖权的人力资源和社会保障主管部门，
在字限定与同案行为核对
-/
def check_a9f5c93d8fb4_26 : Rule :=
  ⟨"经双方协商一致变更或者解除集体合同的，企业", false, .setting, "七日内", "报告", "有管辖权的人力资源和社会保障主管部门"⟩
theorem rule_a9f5c93d8fb4_26 (e : Evidence) :
    review check_a9f5c93d8fb4_26 e = .matched ↔ confirmed check_a9f5c93d8fb4_26 e :=
  matched_iff check_a9f5c93d8fb4_26 e
example : tests check_a9f5c93d8fb4_26 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《江西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faa0003b71
原文节选
第四十八条（节选）　县级以上人民政府应当将非物质文化遗产保护、保存所需经费列入本级财政预算，
将字限定与同案行为核对
-/
def check_116bace29055_48 : Rule :=
  ⟨"县级以上人民政府", false, .object, "非物质文化遗产保护、保存所需经费", "列入", "本级财政预算"⟩
theorem rule_116bace29055_48 (e : Evidence) :
    review check_116bace29055_48 e = .matched ↔ confirmed check_116bace29055_48 e :=
  matched_iff check_116bace29055_48 e
example : tests check_116bace29055_48 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《江西省食品小作坊小餐饮小食杂店小摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0f63d03aec
原文节选
第三十六条（节选）　市场监督管理部门及其派出机构、乡镇人民政府、街道办事处应当对食品小作坊、小餐饮、小食杂店和食品小摊贩生产经营者进行宣传教育，
对字限定与同案行为核对
-/
def check_b335a1bc4d0c_36 : Rule :=
  ⟨"市场监督管理部门及其派出机构、乡镇人民政府、街道办事处", false, .regarding, "食品小作坊、小餐饮、小食杂店和食品小摊贩生产经营者", "进行", "宣传教育"⟩
theorem rule_b335a1bc4d0c_36 (e : Evidence) :
    review check_b335a1bc4d0c_36 e = .matched ↔ confirmed check_b335a1bc4d0c_36 e :=
  matched_iff check_b335a1bc4d0c_36 e
example : tests check_b335a1bc4d0c_36 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
