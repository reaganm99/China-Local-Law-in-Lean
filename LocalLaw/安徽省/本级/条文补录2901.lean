import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《安徽省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ece76a34803cb
原文节选
第十三条（节选）　乡镇人民代表大会审议议案时，代表可以向乡镇人民政府提出询问，
可选程序对象核对
-/
def check_c2c6ff74b783_13 : Rule := ⟨"乡镇人民代表大会审议议案时，代表", .permission, none, "乡镇人民政府", "提出", "询问"⟩
theorem rule_c2c6ff74b783_13 (e : Evidence) (c : Claim) :
    review check_c2c6ff74b783_13 e c = .matched ↔ matchesRule check_c2c6ff74b783_13 e c :=
  matches_iff check_c2c6ff74b783_13 e c
example : tests check_c2c6ff74b783_13 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文节选
第七条（节选）　省人民代表大会主席团可以向省人民代表大会提出法规案，
可选程序对象核对
-/
def check_f6f074ff7291_7 : Rule := ⟨"省人民代表大会主席团", .permission, none, "省人民代表大会", "提出", "法规案"⟩
theorem rule_f6f074ff7291_7 (e : Evidence) (c : Claim) :
    review check_f6f074ff7291_7 e c = .matched ↔ matchesRule check_f6f074ff7291_7 e c :=
  matches_iff check_f6f074ff7291_7 e c
example : tests check_f6f074ff7291_7 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文节选
第六十条（节选）　省人民政府、省监察委员会、省高级人民法院、省人民检察院和省人民代表大会专门委员会、省人民代表大会常务委员会工作委员会以及设区的市的人民代表大会常务委员会，可以向省人民代表大会常务委员会提出法规解释的要求。
可选程序对象核对
-/
def check_f6f074ff7291_60 : Rule := ⟨"省人民政府、省监察委员会、省高级人民法院、省人民检察院和省人民代表大会专门委员会、省人民代表大会常务委员会工作委员会以及设区的市的人民代表大会常务委员会，", .permission, none, "省人民代表大会常务委员会", "提出", "法规解释的要求"⟩
theorem rule_f6f074ff7291_60 (e : Evidence) (c : Claim) :
    review check_f6f074ff7291_60 e c = .matched ↔ matchesRule check_f6f074ff7291_60 e c :=
  matches_iff check_f6f074ff7291_60 e c
example : tests check_f6f074ff7291_60 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《安徽省人民代表大会常务委员会关于省人民政府、省高级人民法院、省人民检察院工作人员任前审查和任后监督的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dce9ff1bb0
原文节选
第九条（节选）　任免工作机构初步审查后，应当向主任会议提出初步审查意见，
义务接收对象核对
-/
def check_696ac2433f5d_9 : Rule := ⟨"任免工作机构初步审查后，", .obligation, none, "主任会议", "提出", "初步审查意见"⟩
theorem rule_696ac2433f5d_9 (e : Evidence) (c : Claim) :
    review check_696ac2433f5d_9 e c = .matched ↔ matchesRule check_696ac2433f5d_9 e c :=
  matches_iff check_696ac2433f5d_9 e c
example : tests check_696ac2433f5d_9 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《安徽省人民代表大会常务委员会听取和审议专项工作报告及满意度测评办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df26841dfe
原文节选
第十四条（节选）　常委会组成人员五人以上书面联名、有关专门委员会和工作机构，可以向主任会议提出对专项工作报告进行满意度测评的建议，
可选程序对象核对
-/
def check_00c214b84e8b_14 : Rule := ⟨"常委会组成人员五人以上书面联名、有关专门委员会和工作机构，", .permission, none, "主任会议", "提出", "对专项工作报告进行满意度测评的建议"⟩
theorem rule_00c214b84e8b_14 (e : Evidence) (c : Claim) :
    review check_00c214b84e8b_14 e c = .matched ↔ matchesRule check_00c214b84e8b_14 e c :=
  matches_iff check_00c214b84e8b_14 e c
example : tests check_00c214b84e8b_14 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《安徽省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4a2bb8cb0959
原文节选
第三十六条（节选）　提案人应当向会议提出关于议案的说明。
义务接收对象核对
-/
def check_718df954bca4_36 : Rule := ⟨"提案人", .obligation, none, "会议", "提出", "关于议案的说明"⟩
theorem rule_718df954bca4_36 (e : Evidence) (c : Claim) :
    review check_718df954bca4_36 e c = .matched ↔ matchesRule check_718df954bca4_36 e c :=
  matches_iff check_718df954bca4_36 e c
example : tests check_718df954bca4_36 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《安徽省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4a2bb8cb0959
原文节选
第四十三条（节选）　报告工作的机关应当向会议提供相关资料。
义务接收对象核对
-/
def check_718df954bca4_43 : Rule := ⟨"报告工作的机关", .obligation, none, "会议", "提供", "相关资料"⟩
theorem rule_718df954bca4_43 (e : Evidence) (c : Claim) :
    review check_718df954bca4_43 e c = .matched ↔ matchesRule check_718df954bca4_43 e c :=
  matches_iff check_718df954bca4_43 e c
example : tests check_718df954bca4_43 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《安徽省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4a2bb8cb0959
原文节选
第六十三条（节选）　大会闭会期间可以向省人民代表大会常务委员会提出辞职，
可选程序对象核对
-/
def check_718df954bca4_63 : Rule := ⟨"大会闭会期间", .permission, none, "省人民代表大会常务委员会", "提出", "辞职"⟩
theorem rule_718df954bca4_63 (e : Evidence) (c : Claim) :
    review check_718df954bca4_63 e c = .matched ↔ matchesRule check_718df954bca4_63 e c :=
  matches_iff check_718df954bca4_63 e c
example : tests check_718df954bca4_63 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《安徽省保护和促进台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163aebf45fd6690
原文节选
第三十一条（节选）　当事人未在合同中订立仲裁条款，事后又未达成书面仲裁协议的，可以依法向人民法院提起诉讼。
可选程序对象核对
-/
def check_e4eaec802e44_31 : Rule := ⟨"当事人未在合同中订立仲裁条款，事后又未达成书面仲裁协议的，", .permission, some "依法", "人民法院", "提起", "诉讼"⟩
theorem rule_e4eaec802e44_31 (e : Evidence) (c : Claim) :
    review check_e4eaec802e44_31 e c = .matched ↔ matchesRule check_e4eaec802e44_31 e c :=
  matches_iff check_e4eaec802e44_31 e c
example : tests check_e4eaec802e44_31 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《安徽省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0cc232d24ea
原文节选
第二十二条（节选）　省、设区的市的人民代表大会常务委员会组成人员五人以上书面联名，县级人民代表大会常务委员会组成人员三人以上书面联名，可以向本级常务委员会提出审议的专项工作报告议题，
可选程序对象核对
-/
def check_4c700194e7f5_22 : Rule := ⟨"省、设区的市的人民代表大会常务委员会组成人员五人以上书面联名，县级人民代表大会常务委员会组成人员三人以上书面联名，", .permission, none, "本级常务委员会", "提出", "审议的专项工作报告议题"⟩
theorem rule_4c700194e7f5_22 (e : Evidence) (c : Claim) :
    review check_4c700194e7f5_22 e c = .matched ↔ matchesRule check_4c700194e7f5_22 e c :=
  matches_iff check_4c700194e7f5_22 e c
example : tests check_4c700194e7f5_22 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《安徽省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0cc232d24ea
原文节选
第五十一条（节选）　主任会议可以向常务委员会提出属于常务委员会职权范围内的撤职案，
可选程序对象核对
-/
def check_4c700194e7f5_51 : Rule := ⟨"主任会议", .permission, none, "常务委员会", "提出", "属于常务委员会职权范围内的撤职案"⟩
theorem rule_4c700194e7f5_51 (e : Evidence) (c : Claim) :
    review check_4c700194e7f5_51 e c = .matched ↔ matchesRule check_4c700194e7f5_51 e c :=
  matches_iff check_4c700194e7f5_51 e c
example : tests check_4c700194e7f5_51 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《安徽省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941af7c8a264df
原文节选
第十七条（节选）　移送时可以向有关机关提出研究处理的意见建议。
可选程序对象核对
-/
def check_b59bc37483d7_17 : Rule := ⟨"移送时", .permission, none, "有关机关", "提出", "研究处理的意见建议"⟩
theorem rule_b59bc37483d7_17 (e : Evidence) (c : Claim) :
    review check_b59bc37483d7_17 e c = .matched ↔ matchesRule check_b59bc37483d7_17 e c :=
  matches_iff check_b59bc37483d7_17 e c
example : tests check_b59bc37483d7_17 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《安徽省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d132d510d9
原文节选
第二十七条（节选）　协议不成的，抵押权人可以向仲裁机构申请仲裁或向人民法院提起诉讼。
可选程序对象核对
-/
def check_3134aba95732_27 : Rule := ⟨"协议不成的，抵押权人", .permission, none, "仲裁机构", "申请", "仲裁或向人民法院提起诉讼"⟩
theorem rule_3134aba95732_27 (e : Evidence) (c : Claim) :
    review check_3134aba95732_27 e c = .matched ↔ matchesRule check_3134aba95732_27 e c :=
  matches_iff check_3134aba95732_27 e c
example : tests check_3134aba95732_27 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c42895050e
原文节选
第四十四条（节选）　当事人可以向乡、镇、街道办事处仲裁委员会申请仲裁，
可选程序对象核对
-/
def check_f13257741bc5_44 : Rule := ⟨"当事人", .permission, none, "乡、镇、街道办事处仲裁委员会", "申请", "仲裁"⟩
theorem rule_f13257741bc5_44 (e : Evidence) (c : Claim) :
    review check_f13257741bc5_44 e c = .matched ↔ matchesRule check_f13257741bc5_44 e c :=
  matches_iff check_f13257741bc5_44 e c
example : tests check_f13257741bc5_44 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941af46d1c67d3
原文节选
第十二条（节选）　妇女联合会及其团体会员可以向国家机关、群团组织、企业事业单位推荐女干部。
可选程序对象核对
-/
def check_a8e4bc7c704c_12 : Rule := ⟨"妇女联合会及其团体会员", .permission, none, "国家机关、群团组织、企业事业单位", "推荐", "女干部"⟩
theorem rule_a8e4bc7c704c_12 (e : Evidence) (c : Claim) :
    review check_a8e4bc7c704c_12 e c = .matched ↔ matchesRule check_a8e4bc7c704c_12 e c :=
  matches_iff check_a8e4bc7c704c_12 e c
example : tests check_a8e4bc7c704c_12 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301681bab75060289
原文节选
第八条（节选）　慈善组织开展公开募捐，应当依法向其登记的民政部门申请取得公开募捐资格。
义务接收对象核对
-/
def check_60c3ae8f77e9_8 : Rule := ⟨"慈善组织开展公开募捐，", .obligation, some "依法", "其登记的民政部门", "申请", "取得公开募捐资格"⟩
theorem rule_60c3ae8f77e9_8 (e : Evidence) (c : Claim) :
    review check_60c3ae8f77e9_8 e c = .matched ↔ matchesRule check_60c3ae8f77e9_8 e c :=
  matches_iff check_60c3ae8f77e9_8 e c
example : tests check_60c3ae8f77e9_8 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180744e1e8d0d4c
原文节选
第八条（节选）　使用国家规划确定用于养殖业的国有水域、滩涂从事养殖生产的，使用者应当向县级以上地方人民政府渔业行政主管部门提出申请，
义务接收对象核对
-/
def check_8d566647e2ed_8 : Rule := ⟨"使用国家规划确定用于养殖业的国有水域、滩涂从事养殖生产的，使用者", .obligation, none, "县级以上地方人民政府渔业行政主管部门", "提出", "申请"⟩
theorem rule_8d566647e2ed_8 (e : Evidence) (c : Claim) :
    review check_8d566647e2ed_8 e c = .matched ↔ matchesRule check_8d566647e2ed_8 e c :=
  matches_iff check_8d566647e2ed_8 e c
example : tests check_8d566647e2ed_8 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d156c7c8d
原文节选
第十九条（节选）　矿井（场）闭坑时，矿山企业必须向其主管部门提出闭坑报告，
义务接收对象核对
-/
def check_f641ea2e23fc_19 : Rule := ⟨"矿井（场）闭坑时，矿山企业", .obligation, none, "其主管部门", "提出", "闭坑报告"⟩
theorem rule_f641ea2e23fc_19 (e : Evidence) (c : Claim) :
    review check_f641ea2e23fc_19 e c = .matched ↔ matchesRule check_f641ea2e23fc_19 e c :=
  matches_iff check_f641ea2e23fc_19 e c
example : tests check_f641ea2e23fc_19 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《安徽省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966160b0f942fa
原文节选
第二十一条（节选）　法律援助机构受理法律援助申请后，需要异地核查有关情况的，可以向核查事项所在地的法律援助机构请求协作。
可选程序对象核对
-/
def check_fedb2f4f837a_21 : Rule := ⟨"法律援助机构受理法律援助申请后，需要异地核查有关情况的，", .permission, none, "核查事项所在地的法律援助机构", "请求", "协作"⟩
theorem rule_fedb2f4f837a_21 (e : Evidence) (c : Claim) :
    review check_fedb2f4f837a_21 e c = .matched ↔ matchesRule check_fedb2f4f837a_21 e c :=
  matches_iff check_fedb2f4f837a_21 e c
example : tests check_fedb2f4f837a_21 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《安徽省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9e8e418d1
原文节选
第四十二条（节选）　供电企业的职工在电力设施和电能保护工作中滥用职权、以权谋私、勒索用户的，用户有权向电力行政主管部门投诉。
权利行使对象核对
-/
def check_d623e5a040e0_42 : Rule := ⟨"供电企业的职工在电力设施和电能保护工作中滥用职权、以权谋私、勒索用户的，用户", .right, none, "电力行政主管部门", "投诉", ""⟩
theorem rule_d623e5a040e0_42 (e : Evidence) (c : Claim) :
    review check_d623e5a040e0_42 e c = .matched ↔ matchesRule check_d623e5a040e0_42 e c :=
  matches_iff check_d623e5a040e0_42 e c
example : tests check_d623e5a040e0_42 .expresslyEntitled =
    [.matched, .notStated, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《安徽省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd5e981c26
原文节选
第二十一条（节选）　在有钉螺地带兴建大型建设项目时，建设单位应当向当地血防专业机构申请对施工环境进行环境卫生调查，
义务接收对象核对
-/
def check_8719fa7cbd7e_21 : Rule := ⟨"在有钉螺地带兴建大型建设项目时，建设单位", .obligation, none, "当地血防专业机构", "申请", "对施工环境进行环境卫生调查"⟩
theorem rule_8719fa7cbd7e_21 (e : Evidence) (c : Claim) :
    review check_8719fa7cbd7e_21 e c = .matched ↔ matchesRule check_8719fa7cbd7e_21 e c :=
  matches_iff check_8719fa7cbd7e_21 e c
example : tests check_8719fa7cbd7e_21 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《安徽省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701724fe9651426bb
原文节选
第七十二条（节选）　县级以上人民政府食品安全监督管理部门应当依法向社会公布食品生产经营者食品安全信用信息，
义务接收对象核对
-/
def check_fc44524b33ec_72 : Rule := ⟨"县级以上人民政府食品安全监督管理部门", .obligation, some "依法", "社会", "公布", "食品生产经营者食品安全信用信息"⟩
theorem rule_fc44524b33ec_72 (e : Evidence) (c : Claim) :
    review check_fc44524b33ec_72 e c = .matched ↔ matchesRule check_fc44524b33ec_72 e c :=
  matches_iff check_fc44524b33ec_72 e c
example : tests check_fc44524b33ec_72 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
