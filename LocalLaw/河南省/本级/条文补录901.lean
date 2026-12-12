import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《河南省《中华人民共和国集会游行示威法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837464776c6
原文节选
第三十二条（节选）　扰乱、冲击或者以其他方法破坏依法举行的集会、游行、示威的，公安机关可以处以警告或者十五日以下拘留；
条件许可行为
-/
def check_8fdd60fcc0de_32 : Rule := ⟨.may, some "扰乱、冲击或者以其他方法破坏依法举行的集会、游行、示威的", some "公安机关", "处以警告或者十五日以下拘留"⟩
theorem rule_8fdd60fcc0de_32 (x : Request) :
    basis check_8fdd60fcc0de_32 x = .allowed ↔ established check_8fdd60fcc0de_32 x :=
  basis_iff check_8fdd60fcc0de_32 x
example : tests check_8fdd60fcc0de_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省《中华人民共和国集会游行示威法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837464776c6
原文节选
第三十五条（节选）　公民在本人居住地以外的城市发动、组织当地公民的集会、游行、示威的，公安机关有权予以拘留或者强行遣回原地。
条件权利行使
-/
def check_8fdd60fcc0de_35 : Rule := ⟨.right, some "公民在本人居住地以外的城市发动、组织当地公民的集会、游行、示威的", some "公安机关", "予以拘留或者强行遣回原地"⟩
theorem rule_8fdd60fcc0de_35 (x : Request) :
    basis check_8fdd60fcc0de_35 x = .entitled ↔ established check_8fdd60fcc0de_35 x :=
  basis_iff check_8fdd60fcc0de_35 x
example : tests check_8fdd60fcc0de_35 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省专利促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192acdd9e576c8f
原文节选
第三十二条（节选）　专利权人或者利害关系人认为参展项目侵犯其专利权的，可以向展会主办方、承办方投诉。
条件许可行为
-/
def check_7c9c807c1a6a_32 : Rule := ⟨.may, some "专利权人或者利害关系人认为参展项目侵犯其专利权的", none, "向展会主办方、承办方投诉"⟩
theorem rule_7c9c807c1a6a_32 (x : Request) :
    basis check_7c9c807c1a6a_32 x = .allowed ↔ established check_7c9c807c1a6a_32 x :=
  basis_iff check_7c9c807c1a6a_32 x
example : tests check_7c9c807c1a6a_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省专利促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192acdd9e576c8f
原文节选
第三十五条（节选）　当事人可以通过人民调解、行政调解、司法调解等方式化解专利纠纷。
主体许可行为
-/
def check_7c9c807c1a6a_35 : Rule := ⟨.may, none, some "当事人", "通过人民调解、行政调解、司法调解等方式化解专利纠纷"⟩
theorem rule_7c9c807c1a6a_35 (x : Request) :
    basis check_7c9c807c1a6a_35 x = .allowed ↔ established check_7c9c807c1a6a_35 x :=
  basis_iff check_7c9c807c1a6a_35 x
example : tests check_7c9c807c1a6a_35 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818e9ee8dd666b
原文节选
第三十九条（节选）　中医学徒出师后，可以按照国家有关规定通过考试取得中医医师资格或者通过考核取得中医（专长）医师资格。
条件许可行为
-/
def check_43f39eac41b4_39 : Rule := ⟨.may, some "中医学徒出师后", none, "按照国家有关规定通过考试取得中医医师资格或者通过考核取得中医（专长）医师资格"⟩
theorem rule_43f39eac41b4_39 (x : Request) :
    basis check_43f39eac41b4_39 x = .allowed ↔ established check_43f39eac41b4_39 x :=
  basis_iff check_43f39eac41b4_39 x
example : tests check_43f39eac41b4_39 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省中小微企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03d2736a4fc7
原文节选
第九条（节选）　设区的市、县（市、区）人民政府可以根据实际情况设立中小企业发展基金或者参与设立省中小企业发展子基金。
主体许可行为
-/
def check_5c94361fb9ef_9 : Rule := ⟨.may, none, some "设区的市、县（市、区）人民政府", "根据实际情况设立中小企业发展基金或者参与设立省中小企业发展子基金"⟩
theorem rule_5c94361fb9ef_9 (x : Request) :
    basis check_5c94361fb9ef_9 x = .allowed ↔ established check_5c94361fb9ef_9 x :=
  basis_iff check_5c94361fb9ef_9 x
example : tests check_5c94361fb9ef_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省中小微企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03d2736a4fc7
原文节选
第十八条（节选）　县级以上人民政府可以安排资金用于中小微企业贷款保证保险和信用保险的风险补偿等。
主体许可行为
-/
def check_5c94361fb9ef_18 : Rule := ⟨.may, none, some "县级以上人民政府", "安排资金用于中小微企业贷款保证保险和信用保险的风险补偿等"⟩
theorem rule_5c94361fb9ef_18 (x : Request) :
    basis check_5c94361fb9ef_18 x = .allowed ↔ established check_5c94361fb9ef_18 x :=
  basis_iff check_5c94361fb9ef_18 x
example : tests check_5c94361fb9ef_18 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省中小微企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03d2736a4fc7
原文节选
第三十一条（节选）　对中小微企业参加符合本省分类补助标准展会的，可以按照规定对参展费用给予一定支持。
条件许可行为
-/
def check_5c94361fb9ef_31 : Rule := ⟨.may, some "对中小微企业参加符合本省分类补助标准展会的", none, "按照规定对参展费用给予一定支持"⟩
theorem rule_5c94361fb9ef_31 (x : Request) :
    basis check_5c94361fb9ef_31 x = .allowed ↔ established check_5c94361fb9ef_31 x :=
  basis_iff check_5c94361fb9ef_31 x
example : tests check_5c94361fb9ef_31 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8788fa973e3
原文节选
第六十三条（节选）　县级以上人民政府可以采取保费补贴等措施支持农业保险发展。
主体许可行为
-/
def check_5f8b6588fa94_63 : Rule := ⟨.may, none, some "县级以上人民政府", "采取保费补贴等措施支持农业保险发展"⟩
theorem rule_5f8b6588fa94_63 (x : Request) :
    basis check_5f8b6588fa94_63 x = .allowed ↔ established check_5f8b6588fa94_63 x :=
  basis_iff check_5f8b6588fa94_63 x
example : tests check_5f8b6588fa94_63 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省云台山景区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040e2766e531a
原文节选
第六条（节选）　任何单位和个人有权制止、检举破坏云台山景区的行为。
主体权利行使
-/
def check_9d14d090eaf7_6 : Rule := ⟨.right, none, some "任何单位和个人", "制止、检举破坏云台山景区的行为"⟩
theorem rule_9d14d090eaf7_6 (x : Request) :
    basis check_9d14d090eaf7_6 x = .entitled ↔ established check_9d14d090eaf7_6 x :=
  basis_iff check_9d14d090eaf7_6 x
example : tests check_9d14d090eaf7_6 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01847ad060c233cb
原文节选
第十六条（节选）　个人求职者发现人力资源服务机构、网络运营者违反法律、法规规定或者双方约定处理其个人信息的，有权要求删除；
条件权利行使
-/
def check_60274f72c4ac_16 : Rule := ⟨.right, some "个人求职者发现人力资源服务机构、网络运营者违反法律、法规规定或者双方约定处理其个人信息的", none, "要求删除"⟩
theorem rule_60274f72c4ac_16 (x : Request) :
    basis check_60274f72c4ac_16 x = .entitled ↔ established check_60274f72c4ac_16 x :=
  basis_iff check_60274f72c4ac_16 x
example : tests check_60274f72c4ac_16 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04f4bb115693
原文节选
第八条（节选）　省人民代表大会可以设立法制委员会、财政经济委员会、教育科学文化卫生委员会、农业与农村委员会、监察和司法委员会、民族侨务外事委员会、环境与资源保护委员会、社会建设委员会和其他需要设立的专门委员会。
主体许可行为
-/
def check_5030e1fb82bc_8 : Rule := ⟨.may, none, some "省人民代表大会", "设立法制委员会、财政经济委员会、教育科学文化卫生委员会、农业与农村委员会、监察和司法委员会、民族侨务外事委员会、环境与资源保护委员会、社会建设委员会和其他需要设立的专门委员会"⟩
theorem rule_5030e1fb82bc_8 (x : Request) :
    basis check_5030e1fb82bc_8 x = .allowed ↔ established check_5030e1fb82bc_8 x :=
  basis_iff check_5030e1fb82bc_8 x
example : tests check_5030e1fb82bc_8 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04f4bb115693
原文节选
第十三条（节选）　主任委员因故不能主持工作时，可以委托一名副主任委员临时主持工作。
条件许可行为
-/
def check_5030e1fb82bc_13 : Rule := ⟨.may, some "主任委员因故不能主持工作时", none, "委托一名副主任委员临时主持工作"⟩
theorem rule_5030e1fb82bc_13 (x : Request) :
    basis check_5030e1fb82bc_13 x = .allowed ↔ established check_5030e1fb82bc_13 x :=
  basis_iff check_5030e1fb82bc_13 x
example : tests check_5030e1fb82bc_13 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省人民代表大会代表建议、批评和意见办理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ed230723b
原文节选
第十二条（节选）　代表可以对承办单位的确定提出建议。
主体许可行为
-/
def check_399f28a2a29b_12 : Rule := ⟨.may, none, some "代表", "对承办单位的确定提出建议"⟩
theorem rule_399f28a2a29b_12 (x : Request) :
    basis check_399f28a2a29b_12 x = .allowed ↔ established check_399f28a2a29b_12 x :=
  basis_iff check_399f28a2a29b_12 x
example : tests check_399f28a2a29b_12 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省人民代表大会代表建议、批评和意见办理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ed230723b
原文节选
第二十六条（节选）　代表可以随时了解其所提建议、批评和意见的办理情况。
主体许可行为
-/
def check_399f28a2a29b_26 : Rule := ⟨.may, none, some "代表", "随时了解其所提建议、批评和意见的办理情况"⟩
theorem rule_399f28a2a29b_26 (x : Request) :
    basis check_399f28a2a29b_26 x = .allowed ↔ established check_399f28a2a29b_26 x :=
  basis_iff check_399f28a2a29b_26 x
example : tests check_399f28a2a29b_26 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省人民代表大会常务委员会联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0eb47838b2
原文节选
第五条（节选）　省辖市、县（市、区）人大常委会召开会议时，可以邀请当地的省人大代表列席；
条件许可行为
-/
def check_8d91c0076f87_5 : Rule := ⟨.may, some "省辖市、县（市、区）人大常委会召开会议时", none, "邀请当地的省人大代表列席"⟩
theorem rule_8d91c0076f87_5 (x : Request) :
    basis check_8d91c0076f87_5 x = .allowed ↔ established check_8d91c0076f87_5 x :=
  basis_iff check_8d91c0076f87_5 x
example : tests check_8d91c0076f87_5 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1c6903b80905
原文节选
第七条（节选）　有特殊需要时，可以临时召集会议。
条件许可行为
-/
def check_eeb93629a5ec_7 : Rule := ⟨.may, some "有特殊需要时", none, "临时召集会议"⟩
theorem rule_eeb93629a5ec_7 (x : Request) :
    basis check_eeb93629a5ec_7 x = .allowed ↔ established check_eeb93629a5ec_7 x :=
  basis_iff check_eeb93629a5ec_7 x
example : tests check_eeb93629a5ec_7 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1c6903b80905
原文节选
第十二条（节选）　省人大常委会举行会议时，可以邀请本省选出的全国人民代表大会代表、省人民代表大会代表列席会议。
条件许可行为
-/
def check_eeb93629a5ec_12 : Rule := ⟨.may, some "省人大常委会举行会议时", none, "邀请本省选出的全国人民代表大会代表、省人民代表大会代表列席会议"⟩
theorem rule_eeb93629a5ec_12 (x : Request) :
    basis check_eeb93629a5ec_12 x = .allowed ↔ established check_eeb93629a5ec_12 x :=
  basis_iff check_eeb93629a5ec_12 x
example : tests check_eeb93629a5ec_12 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1c6903b80905
原文节选
第十五条（节选）　省人大常委会举行会议时，可以根据需要召开新闻发布会。
条件许可行为
-/
def check_eeb93629a5ec_15 : Rule := ⟨.may, some "省人大常委会举行会议时", none, "根据需要召开新闻发布会"⟩
theorem rule_eeb93629a5ec_15 (x : Request) :
    basis check_eeb93629a5ec_15 x = .allowed ↔ established check_eeb93629a5ec_15 x :=
  basis_iff check_eeb93629a5ec_15 x
example : tests check_eeb93629a5ec_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc478328b48dc
原文节选
第六十四条（节选）　调查委员会可以聘请有关的专业人员参加调查工作。
主体许可行为
-/
def check_f58f26040028_64 : Rule := ⟨.may, none, some "调查委员会", "聘请有关的专业人员参加调查工作"⟩
theorem rule_f58f26040028_64 (x : Request) :
    basis check_f58f26040028_64 x = .allowed ↔ established check_f58f26040028_64 x :=
  basis_iff check_f58f26040028_64 x
example : tests check_f58f26040028_64 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c76a011eee
原文节选
第二十七条（节选）　当事人对行政处罚不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_36cc2c82e290_27 : Rule := ⟨.may, some "当事人对行政处罚不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_36cc2c82e290_27 (x : Request) :
    basis check_36cc2c82e290_27 x = .allowed ↔ established check_36cc2c82e290_27 x :=
  basis_iff check_36cc2c82e290_27 x
example : tests check_36cc2c82e290_27 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec05092bb6
原文节选
第四十二条（节选）　对仲裁裁决不服的，可以依法向人民法院提起诉讼。
条件许可行为
-/
def check_1cd99d1303c2_42 : Rule := ⟨.may, some "对仲裁裁决不服的", none, "依法向人民法院提起诉讼"⟩
theorem rule_1cd99d1303c2_42 (x : Request) :
    basis check_1cd99d1303c2_42 x = .allowed ↔ established check_1cd99d1303c2_42 x :=
  basis_iff check_1cd99d1303c2_42 x
example : tests check_1cd99d1303c2_42 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e05f1ab0e20
原文节选
第二十九条（节选）　经营主体因自然灾害、事故灾难、公共卫生事件、社会安全事件等原因造成经营困难的，可以自主决定在一定期限内歇业。
条件许可行为
-/
def check_691b26ad3739_29 : Rule := ⟨.may, some "经营主体因自然灾害、事故灾难、公共卫生事件、社会安全事件等原因造成经营困难的", none, "自主决定在一定期限内歇业"⟩
theorem rule_691b26ad3739_29 (x : Request) :
    basis check_691b26ad3739_29 x = .allowed ↔ established check_691b26ad3739_29 x :=
  basis_iff check_691b26ad3739_29 x
example : tests check_691b26ad3739_29 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df1e481df4
原文节选
第四条（节选）　职工有权向有关部门检举、揭发、控告挪用住房公积金及住房公积金增值收益的行为。
主体权利行使
-/
def check_df76a975640b_4 : Rule := ⟨.right, none, some "职工", "向有关部门检举、揭发、控告挪用住房公积金及住房公积金增值收益的行为"⟩
theorem rule_df76a975640b_4 (x : Request) :
    basis check_df76a975640b_4 x = .entitled ↔ established check_df76a975640b_4 x :=
  basis_iff check_df76a975640b_4 x
example : tests check_df76a975640b_4 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd83276b549b5
原文节选
第三十二条（节选）　新开办的独立核算的科技、咨询、信息、技术服务业的企业或者经营单位可以按照国家规定享受税收优惠政策。
主体许可行为
-/
def check_42ea0b1b1720_32 : Rule := ⟨.may, none, some "新开办的独立核算的科技、咨询、信息、技术服务业的企业或者经营单位", "按照国家规定享受税收优惠政策"⟩
theorem rule_42ea0b1b1720_32 (x : Request) :
    basis check_42ea0b1b1720_32 x = .allowed ↔ established check_42ea0b1b1720_32 x :=
  basis_iff check_42ea0b1b1720_32 x
example : tests check_42ea0b1b1720_32 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd83276b549b5
原文节选
第三十六条（节选）　离岗后在本省内从事科技成果转化的，可以按照有关规定保留人事关系。
条件许可行为
-/
def check_42ea0b1b1720_36 : Rule := ⟨.may, some "离岗后在本省内从事科技成果转化的", none, "按照有关规定保留人事关系"⟩
theorem rule_42ea0b1b1720_36 (x : Request) :
    basis check_42ea0b1b1720_36 x = .allowed ↔ established check_42ea0b1b1720_36 x :=
  basis_iff check_42ea0b1b1720_36 x
example : tests check_42ea0b1b1720_36 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd83276b549b5
原文节选
第四十四条（节选）　其他担任领导职务的科研人员可以获得现金、股份或者出资比例等奖励和报酬。
主体许可行为
-/
def check_42ea0b1b1720_44 : Rule := ⟨.may, none, some "其他担任领导职务的科研人员", "获得现金、股份或者出资比例等奖励和报酬"⟩
theorem rule_42ea0b1b1720_44 (x : Request) :
    basis check_42ea0b1b1720_44 x = .allowed ↔ established check_42ea0b1b1720_44 x :=
  basis_iff check_42ea0b1b1720_44 x
example : tests check_42ea0b1b1720_44 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd83276b549b5
原文节选
第四十五条（节选）　企业、事业单位可以与参加科技成果转化的有关人员签订在职期间或者退（离）休、离职后一定期限内保守本单位技术秘密的协议；
主体许可行为
-/
def check_42ea0b1b1720_45 : Rule := ⟨.may, none, some "企业、事业单位", "与参加科技成果转化的有关人员签订在职期间或者退（离）休、离职后一定期限内保守本单位技术秘密的协议"⟩
theorem rule_42ea0b1b1720_45 (x : Request) :
    basis check_42ea0b1b1720_45 x = .allowed ↔ established check_42ea0b1b1720_45 x :=
  basis_iff check_42ea0b1b1720_45 x
example : tests check_42ea0b1b1720_45 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省促进高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d883b11777
原文节选
第四十六条（节选）　当年不足抵扣的，可以在以后纳税年度结转抵扣。
条件许可行为
-/
def check_5e5278600723_46 : Rule := ⟨.may, some "当年不足抵扣的", none, "在以后纳税年度结转抵扣"⟩
theorem rule_5e5278600723_46 (x : Request) :
    basis check_5e5278600723_46 x = .allowed ↔ established check_5e5278600723_46 x :=
  basis_iff check_5e5278600723_46 x
example : tests check_5e5278600723_46 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省公共场所治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cbbea7c32
原文节选
第二十条（节选）　被处罚人和被处罚单位对公安机关的行政处罚或者申请人对不许可事项的决定不服的，可以依照有关法律、法规的规定申请复议、提起诉讼。
条件许可行为
-/
def check_3cac3d42e318_20 : Rule := ⟨.may, some "被处罚人和被处罚单位对公安机关的行政处罚或者申请人对不许可事项的决定不服的", none, "依照有关法律、法规的规定申请复议、提起诉讼"⟩
theorem rule_3cac3d42e318_20 (x : Request) :
    basis check_3cac3d42e318_20 x = .allowed ↔ established check_3cac3d42e318_20 x :=
  basis_iff check_3cac3d42e318_20 x
example : tests check_3cac3d42e318_20 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182ee60df8f0071
原文节选
第十三条（节选）　符合国家和本省规定要求的，可以使用农村集体建设用地建设养老服务设施。
条件许可行为
-/
def check_6c7ad6bbc85f_13 : Rule := ⟨.may, some "符合国家和本省规定要求的", none, "使用农村集体建设用地建设养老服务设施"⟩
theorem rule_6c7ad6bbc85f_13 (x : Request) :
    basis check_6c7ad6bbc85f_13 x = .allowed ↔ established check_6c7ad6bbc85f_13 x :=
  basis_iff check_6c7ad6bbc85f_13 x
example : tests check_6c7ad6bbc85f_13 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182ee60df8f0071
原文节选
第六十一条（节选）　县级以上人民政府有关部门可以依托养老服务机构、职业院校和具有资格的培训机构等建立养老服务实训基地。
主体许可行为
-/
def check_6c7ad6bbc85f_61 : Rule := ⟨.may, none, some "县级以上人民政府有关部门", "依托养老服务机构、职业院校和具有资格的培训机构等建立养老服务实训基地"⟩
theorem rule_6c7ad6bbc85f_61 (x : Request) :
    basis check_6c7ad6bbc85f_61 x = .allowed ↔ established check_6c7ad6bbc85f_61 x :=
  basis_iff check_6c7ad6bbc85f_61 x
example : tests check_6c7ad6bbc85f_61 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef818ff756c6
原文节选
第二十三条（节选）　农民专业合作社成员超过一百五十人的，可以按照章程设立成员代表大会。
条件许可行为
-/
def check_7d6005b5c16f_23 : Rule := ⟨.may, some "农民专业合作社成员超过一百五十人的", none, "按照章程设立成员代表大会"⟩
theorem rule_7d6005b5c16f_23 (x : Request) :
    basis check_7d6005b5c16f_23 x = .allowed ↔ established check_7d6005b5c16f_23 x :=
  basis_iff check_7d6005b5c16f_23 x
example : tests check_7d6005b5c16f_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840a4e10026
原文节选
第二十六条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_693524add130_26 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_693524add130_26 (x : Request) :
    basis check_693524add130_26 x = .allowed ↔ established check_693524add130_26 x :=
  basis_iff check_693524add130_26 x
example : tests check_693524add130_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c5dbea1ecc
原文节选
第二十六条（节选）　上级监督检查部门可以委托下级监督检查部门调查有关案情。
主体许可行为
-/
def check_3f887d66067d_26 : Rule := ⟨.may, none, some "上级监督检查部门", "委托下级监督检查部门调查有关案情"⟩
theorem rule_3f887d66067d_26 (x : Request) :
    basis check_3f887d66067d_26 x = .allowed ↔ established check_3f887d66067d_26 x :=
  basis_iff check_3f887d66067d_26 x
example : tests check_3f887d66067d_26 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c5dbea1ecc
原文节选
第四十条（节选）　当事人对行政处罚不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_3f887d66067d_40 : Rule := ⟨.may, some "当事人对行政处罚不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_3f887d66067d_40 (x : Request) :
    basis check_3f887d66067d_40 x = .allowed ↔ established check_3f887d66067d_40 x :=
  basis_iff check_3f887d66067d_40 x
example : tests check_3f887d66067d_40 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182ee735dcd00a5
原文节选
第三十九条（节选）　被申请人拒不履行或者违反人身安全保护令的，申请人可以向公安机关报案或者申请人民法院强制执行。
条件许可行为
-/
def check_88c8522c2377_39 : Rule := ⟨.may, some "被申请人拒不履行或者违反人身安全保护令的", some "申请人", "向公安机关报案或者申请人民法院强制执行"⟩
theorem rule_88c8522c2377_39 (x : Request) :
    basis check_88c8522c2377_39 x = .allowed ↔ established check_88c8522c2377_39 x :=
  basis_iff check_88c8522c2377_39 x
example : tests check_88c8522c2377_39 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省发展民营科技企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e34f47db2
原文节选
第十六条（节选）　民营科技企业可以依法在境外投资或者设立分支机构、销售网点。
主体许可行为
-/
def check_dbcb42a5546b_16 : Rule := ⟨.may, none, some "民营科技企业", "依法在境外投资或者设立分支机构、销售网点"⟩
theorem rule_dbcb42a5546b_16 (x : Request) :
    basis check_dbcb42a5546b_16 x = .allowed ↔ established check_dbcb42a5546b_16 x :=
  basis_iff check_dbcb42a5546b_16 x
example : tests check_dbcb42a5546b_16 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省发展民营科技企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e34f47db2
原文节选
第二十四条（节选）　民营科技企业有权拒绝不符合国家和本省规定的各种摊派、收费、罚款和集资。
主体权利行使
-/
def check_dbcb42a5546b_24 : Rule := ⟨.right, none, some "民营科技企业", "拒绝不符合国家和本省规定的各种摊派、收费、罚款和集资"⟩
theorem rule_dbcb42a5546b_24 (x : Request) :
    basis check_dbcb42a5546b_24 x = .entitled ↔ established check_dbcb42a5546b_24 x :=
  basis_iff check_dbcb42a5546b_24 x
example : tests check_dbcb42a5546b_24 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb3a6b0b8d
原文节选
第十六条（节选）　省司法鉴定工作委员会可以聘请有关专家组建若干司法鉴定专家委员会。
主体许可行为
-/
def check_d3a4547c00b5_16 : Rule := ⟨.may, none, some "省司法鉴定工作委员会", "聘请有关专家组建若干司法鉴定专家委员会"⟩
theorem rule_d3a4547c00b5_16 (x : Request) :
    basis check_d3a4547c00b5_16 x = .allowed ↔ established check_d3a4547c00b5_16 x :=
  basis_iff check_d3a4547c00b5_16 x
example : tests check_d3a4547c00b5_16 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb3a6b0b8d
原文节选
第二十三条（节选）　未作规定的，公民、法人和其他组织可以委托司法鉴定机构进行鉴定。
条件许可行为
-/
def check_d3a4547c00b5_23 : Rule := ⟨.may, some "未作规定的", some "公民、法人和其他组织", "委托司法鉴定机构进行鉴定"⟩
theorem rule_d3a4547c00b5_23 (x : Request) :
    basis check_d3a4547c00b5_23 x = .allowed ↔ established check_d3a4547c00b5_23 x :=
  basis_iff check_d3a4547c00b5_23 x
example : tests check_d3a4547c00b5_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f03c823564b08
原文节选
第七条（节选）　任何单位和个人有权对违反土地管理法律、法规的行为进行检举、控告。
主体权利行使
-/
def check_da4667a964d0_7 : Rule := ⟨.right, none, some "任何单位和个人", "对违反土地管理法律、法规的行为进行检举、控告"⟩
theorem rule_da4667a964d0_7 (x : Request) :
    basis check_da4667a964d0_7 x = .entitled ↔ established check_da4667a964d0_7 x :=
  basis_iff check_da4667a964d0_7 x
example : tests check_da4667a964d0_7 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f03c823564b08
原文节选
第十条（节选）　对拒不停止违法行为继续占地施工的，有权依法予以制止；
条件权利行使
-/
def check_da4667a964d0_10 : Rule := ⟨.right, some "对拒不停止违法行为继续占地施工的", none, "依法予以制止"⟩
theorem rule_da4667a964d0_10 (x : Request) :
    basis check_da4667a964d0_10 x = .entitled ↔ established check_da4667a964d0_10 x :=
  basis_iff check_da4667a964d0_10 x
example : tests check_da4667a964d0_10 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第六十三条（节选）　省人民代表大会及其常务委员会可以建立区域协同立法工作机制。
主体许可行为
-/
def check_8f72b9c1c125_63 : Rule := ⟨.may, none, some "省人民代表大会及其常务委员会", "建立区域协同立法工作机制"⟩
theorem rule_8f72b9c1c125_63 (x : Request) :
    basis check_8f72b9c1c125_63 x = .allowed ↔ established check_8f72b9c1c125_63 x :=
  basis_iff check_8f72b9c1c125_63 x
example : tests check_8f72b9c1c125_63 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第六十四条（节选）　省人民代表大会有关专门委员会、常务委员会工作机构可以组织对有关地方性法规或者地方性法规中有关规定进行立法后评估。
主体许可行为
-/
def check_8f72b9c1c125_64 : Rule := ⟨.may, none, some "省人民代表大会有关专门委员会、常务委员会工作机构", "组织对有关地方性法规或者地方性法规中有关规定进行立法后评估"⟩
theorem rule_8f72b9c1c125_64 (x : Request) :
    basis check_8f72b9c1c125_64 x = .allowed ↔ established check_8f72b9c1c125_64 x :=
  basis_iff check_8f72b9c1c125_64 x
example : tests check_8f72b9c1c125_64 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第七十四条（节选）　报请机关进行修改后，可以依照程序重新报批。
条件许可行为
-/
def check_8f72b9c1c125_74 : Rule := ⟨.may, some "报请机关进行修改后", none, "依照程序重新报批"⟩
theorem rule_8f72b9c1c125_74 (x : Request) :
    basis check_8f72b9c1c125_74 x = .allowed ↔ established check_8f72b9c1c125_74 x :=
  basis_iff check_8f72b9c1c125_74 x
example : tests check_8f72b9c1c125_74 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第八十条（节选）　省人民政府和省人民代表大会各专门委员会可以向省人民代表大会常务委员会提出地方性法规解释要求或者提出相关法规案。
主体许可行为
-/
def check_8f72b9c1c125_80 : Rule := ⟨.may, none, some "省人民政府和省人民代表大会各专门委员会", "向省人民代表大会常务委员会提出地方性法规解释要求或者提出相关法规案"⟩
theorem rule_8f72b9c1c125_80 (x : Request) :
    basis check_8f72b9c1c125_80 x = .allowed ↔ established check_8f72b9c1c125_80 x :=
  basis_iff check_8f72b9c1c125_80 x
example : tests check_8f72b9c1c125_80 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0d29aa0e8d
原文节选
第三十条（节选）　对地质灾害的治理责任认定结果有异议的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_c9dd69faef50_30 : Rule := ⟨.may, some "对地质灾害的治理责任认定结果有异议的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_c9dd69faef50_30 (x : Request) :
    basis check_c9dd69faef50_30 x = .allowed ↔ established check_c9dd69faef50_30 x :=
  basis_iff check_c9dd69faef50_30 x
example : tests check_c9dd69faef50_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省城镇国有土地使用权出让和转让管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c7ed6c4f32
原文节选
第五十三条（节选）　当事人对行政行为不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_169e13b00238_53 : Rule := ⟨.may, some "当事人对行政行为不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_169e13b00238_53 (x : Request) :
    basis check_169e13b00238_53 x = .allowed ↔ established check_169e13b00238_53 x :=
  basis_iff check_169e13b00238_53 x
example : tests check_169e13b00238_53 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省基本医疗卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5b386f711a3
原文节选
第六十条（节选）　医疗水平高、技术能力强、人事管理完善、具有自主评审意愿的三级医院和省级疾病预防控制机构可以试点开展高级职称自主评审。
主体许可行为
-/
def check_d03b0556b916_60 : Rule := ⟨.may, none, some "医疗水平高、技术能力强、人事管理完善、具有自主评审意愿的三级医院和省级疾病预防控制机构", "试点开展高级职称自主评审"⟩
theorem rule_d03b0556b916_60 (x : Request) :
    basis check_d03b0556b916_60 x = .allowed ↔ established check_d03b0556b916_60 x :=
  basis_iff check_d03b0556b916_60 x
example : tests check_d03b0556b916_60 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944e3471db145f
原文节选
第四十二条（节选）　省人民政府可以根据国家规定建立无雇工的个体经济组织、灵活就业人员、新就业形态劳动者参加失业保险制度。
主体许可行为
-/
def check_7cb307de9bd4_42 : Rule := ⟨.may, none, some "省人民政府", "根据国家规定建立无雇工的个体经济组织、灵活就业人员、新就业形态劳动者参加失业保险制度"⟩
theorem rule_7cb307de9bd4_42 (x : Request) :
    basis check_7cb307de9bd4_42 x = .allowed ↔ established check_7cb307de9bd4_42 x :=
  basis_iff check_7cb307de9bd4_42 x
example : tests check_7cb307de9bd4_42 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4a49ce1e9a
原文节选
第五十一条（节选）　县级以上人民政府有关部门可以组织对宗教团体、宗教院校和宗教活动场所进行财务、资产检查和审计。
主体许可行为
-/
def check_8ac7202f8442_51 : Rule := ⟨.may, none, some "县级以上人民政府有关部门", "组织对宗教团体、宗教院校和宗教活动场所进行财务、资产检查和审计"⟩
theorem rule_8ac7202f8442_51 (x : Request) :
    basis check_8ac7202f8442_51 x = .allowed ↔ established check_8ac7202f8442_51 x :=
  basis_iff check_8ac7202f8442_51 x
example : tests check_8ac7202f8442_51 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省实施《中华人民共和国乡镇企业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8b65317a1
原文节选
第十三条（节选）　乡镇企业承担支援农业义务确有困难的，可以申请减免。
条件许可行为
-/
def check_40d2b33f9872_13 : Rule := ⟨.may, some "乡镇企业承担支援农业义务确有困难的", none, "申请减免"⟩
theorem rule_40d2b33f9872_13 (x : Request) :
    basis check_40d2b33f9872_13 x = .allowed ↔ established check_40d2b33f9872_13 x :=
  basis_iff check_40d2b33f9872_13 x
example : tests check_40d2b33f9872_13 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bf93abd00e6
原文节选
第三十三条（节选）　当事人对具体行政行为不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_d12e171e09d9_33 : Rule := ⟨.may, some "当事人对具体行政行为不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_d12e171e09d9_33 (x : Request) :
    basis check_d12e171e09d9_33 x = .allowed ↔ established check_d12e171e09d9_33 x :=
  basis_iff check_d12e171e09d9_33 x
example : tests check_d12e171e09d9_33 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040edd7ac55ec
原文节选
第十三条（节选）　不符合要求的，可以经修改后重新提出或者改作代表建议、批评和意见提出。
条件许可行为
-/
def check_f1c7849e8b92_13 : Rule := ⟨.may, some "不符合要求的", none, "经修改后重新提出或者改作代表建议、批评和意见提出"⟩
theorem rule_f1c7849e8b92_13 (x : Request) :
    basis check_f1c7849e8b92_13 x = .allowed ↔ established check_f1c7849e8b92_13 x :=
  basis_iff check_f1c7849e8b92_13 x
example : tests check_f1c7849e8b92_13 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040edd7ac55ec
原文节选
第十五条（节选）　表示反对的，可以另选他人。
条件许可行为
-/
def check_f1c7849e8b92_15 : Rule := ⟨.may, some "表示反对的", none, "另选他人"⟩
theorem rule_f1c7849e8b92_15 (x : Request) :
    basis check_f1c7849e8b92_15 x = .allowed ↔ established check_f1c7849e8b92_15 x :=
  basis_iff check_f1c7849e8b92_15 x
example : tests check_f1c7849e8b92_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040edd7ac55ec
原文节选
第十七条（节选）　县级以上的地方各级人民代表大会代表有权依照法律规定的程序提出对本级人民政府及其所属各部门、监察委员会、人民法院、人民检察院的质询案。
主体权利行使
-/
def check_f1c7849e8b92_17 : Rule := ⟨.right, none, some "县级以上的地方各级人民代表大会代表", "依照法律规定的程序提出对本级人民政府及其所属各部门、监察委员会、人民法院、人民检察院的质询案"⟩
theorem rule_f1c7849e8b92_17 (x : Request) :
    basis check_f1c7849e8b92_17 x = .entitled ↔ established check_f1c7849e8b92_17 x :=
  basis_iff check_f1c7849e8b92_17 x
example : tests check_f1c7849e8b92_17 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040edd7ac55ec
原文节选
第十八条（节选）　乡、民族乡、镇的人民代表大会代表有权依照法律规定的程序提出对本级人民代表大会主席、副主席和人民政府领导人员的罢免案。
主体权利行使
-/
def check_f1c7849e8b92_18 : Rule := ⟨.right, none, some "乡、民族乡、镇的人民代表大会代表", "依照法律规定的程序提出对本级人民代表大会主席、副主席和人民政府领导人员的罢免案"⟩
theorem rule_f1c7849e8b92_18 (x : Request) :
    basis check_f1c7849e8b92_18 x = .entitled ↔ established check_f1c7849e8b92_18 x :=
  basis_iff check_f1c7849e8b92_18 x
example : tests check_f1c7849e8b92_18 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040edd7ac55ec
原文节选
第十九条（节选）　县级以上的地方各级人民代表大会代表有权依法提议组织关于特定问题的调查委员会。
主体权利行使
-/
def check_f1c7849e8b92_19 : Rule := ⟨.right, none, some "县级以上的地方各级人民代表大会代表", "依法提议组织关于特定问题的调查委员会"⟩
theorem rule_f1c7849e8b92_19 (x : Request) :
    basis check_f1c7849e8b92_19 x = .entitled ↔ established check_f1c7849e8b92_19 x :=
  basis_iff check_f1c7849e8b92_19 x
example : tests check_f1c7849e8b92_19 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040edd7ac55ec
原文节选
第二十条（节选）　代表有权向本级人民代表大会提出对各方面工作的建议、批评和意见。
主体权利行使
-/
def check_f1c7849e8b92_20 : Rule := ⟨.right, none, some "代表", "向本级人民代表大会提出对各方面工作的建议、批评和意见"⟩
theorem rule_f1c7849e8b92_20 (x : Request) :
    basis check_f1c7849e8b92_20 x = .entitled ↔ established check_f1c7849e8b92_20 x :=
  basis_iff check_f1c7849e8b92_20 x
example : tests check_f1c7849e8b92_20 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040edd7ac55ec
原文节选
第二十二条（节选）　代表可以通过多种方式听取、反映原选区选民或者原选举单位的意见和要求。
主体许可行为
-/
def check_f1c7849e8b92_22 : Rule := ⟨.may, none, some "代表", "通过多种方式听取、反映原选区选民或者原选举单位的意见和要求"⟩
theorem rule_f1c7849e8b92_22 (x : Request) :
    basis check_f1c7849e8b92_22 x = .allowed ↔ established check_f1c7849e8b92_22 x :=
  basis_iff check_f1c7849e8b92_22 x
example : tests check_f1c7849e8b92_22 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040edd7ac55ec
原文节选
第二十六条（节选）　代表可以持代表证就地进行视察。
主体许可行为
-/
def check_f1c7849e8b92_26 : Rule := ⟨.may, none, some "代表", "持代表证就地进行视察"⟩
theorem rule_f1c7849e8b92_26 (x : Request) :
    basis check_f1c7849e8b92_26 x = .allowed ↔ established check_f1c7849e8b92_26 x :=
  basis_iff check_f1c7849e8b92_26 x
example : tests check_f1c7849e8b92_26 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040edd7ac55ec
原文节选
第二十九条（节选）　县级人民代表大会代表可以列席原选区所在的乡、民族乡、镇的人民代表大会会议。
主体许可行为
-/
def check_f1c7849e8b92_29 : Rule := ⟨.may, none, some "县级人民代表大会代表", "列席原选区所在的乡、民族乡、镇的人民代表大会会议"⟩
theorem rule_f1c7849e8b92_29 (x : Request) :
    basis check_f1c7849e8b92_29 x = .allowed ↔ established check_f1c7849e8b92_29 x :=
  basis_iff check_f1c7849e8b92_29 x
example : tests check_f1c7849e8b92_29 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040edd7ac55ec
原文节选
第三十条（节选）　代表在本级人民代表大会闭会期间，有权向本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团提出对各方面工作的建议、批评和意见。
条件权利行使
-/
def check_f1c7849e8b92_30 : Rule := ⟨.right, some "代表在本级人民代表大会闭会期间", none, "向本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团提出对各方面工作的建议、批评和意见"⟩
theorem rule_f1c7849e8b92_30 (x : Request) :
    basis check_f1c7849e8b92_30 x = .entitled ↔ established check_f1c7849e8b92_30 x :=
  basis_iff check_f1c7849e8b92_30 x
example : tests check_f1c7849e8b92_30 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040edd7ac55ec
原文节选
第五十二条（节选）　选民或者选举单位有权依法罢免自己选出的代表。
主体权利行使
-/
def check_f1c7849e8b92_52 : Rule := ⟨.right, none, some "选民或者选举单位", "依法罢免自己选出的代表"⟩
theorem rule_f1c7849e8b92_52 (x : Request) :
    basis check_f1c7849e8b92_52 x = .entitled ↔ established check_f1c7849e8b92_52 x :=
  basis_iff check_f1c7849e8b92_52 x
example : tests check_f1c7849e8b92_52 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca71998200ff0
原文节选
第三十四条（节选）　各政党、各人民团体可以联合或者单独推荐代表候选人。
主体许可行为
-/
def check_e172c3ca7463_34 : Rule := ⟨.may, none, some "各政党、各人民团体", "联合或者单独推荐代表候选人"⟩
theorem rule_e172c3ca7463_34 (x : Request) :
    basis check_e172c3ca7463_34 x = .allowed ↔ established check_e172c3ca7463_34 x :=
  basis_iff check_e172c3ca7463_34 x
example : tests check_e172c3ca7463_34 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca71998200ff0
原文节选
第四十三条（节选）　选民居住比较集中的，可以召开选举大会；
条件许可行为
-/
def check_e172c3ca7463_43 : Rule := ⟨.may, some "选民居住比较集中的", none, "召开选举大会"⟩
theorem rule_e172c3ca7463_43 (x : Request) :
    basis check_e172c3ca7463_43 x = .allowed ↔ established check_e172c3ca7463_43 x :=
  basis_iff check_e172c3ca7463_43 x
example : tests check_e172c3ca7463_43 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca71998200ff0
原文节选
第四十八条（节选）　选民如果是文盲或者因残疾不能画写选票时，可以委托他信任的人代为画写。
条件许可行为
-/
def check_e172c3ca7463_48 : Rule := ⟨.may, some "选民如果是文盲或者因残疾不能画写选票时", none, "委托他信任的人代为画写"⟩
theorem rule_e172c3ca7463_48 (x : Request) :
    basis check_e172c3ca7463_48 x = .allowed ↔ established check_e172c3ca7463_48 x :=
  basis_iff check_e172c3ca7463_48 x
example : tests check_e172c3ca7463_48 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283913c5788b
原文节选
第十八条（节选）　台湾同胞投资者因商务活动需要出境前往其他国家的，可以向公安机关申请办理中华人民共和国公民护照。
条件许可行为
-/
def check_2ff30bc3e53e_18 : Rule := ⟨.may, some "台湾同胞投资者因商务活动需要出境前往其他国家的", none, "向公安机关申请办理中华人民共和国公民护照"⟩
theorem rule_2ff30bc3e53e_18 (x : Request) :
    basis check_2ff30bc3e53e_18 x = .allowed ↔ established check_2ff30bc3e53e_18 x :=
  basis_iff check_2ff30bc3e53e_18 x
example : tests check_2ff30bc3e53e_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eecff867741d
原文节选
第十五条（节选）　人民政府、监察委员会、人民法院和人民检察院可以向本级人民代表大会常务委员会要求报告专项工作。
主体许可行为
-/
def check_139da42093eb_15 : Rule := ⟨.may, none, some "人民政府、监察委员会、人民法院和人民检察院", "向本级人民代表大会常务委员会要求报告专项工作"⟩
theorem rule_139da42093eb_15 (x : Request) :
    basis check_139da42093eb_15 x = .allowed ↔ established check_139da42093eb_15 x :=
  basis_iff check_139da42093eb_15 x
example : tests check_139da42093eb_15 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eecff867741d
原文节选
第四十三条（节选）　执法检查前，本级人民代表大会有关专门委员会或者常务委员会有关工作机构可以对重点问题开展专题调查研究。
条件许可行为
-/
def check_139da42093eb_43 : Rule := ⟨.may, some "执法检查前", some "本级人民代表大会有关专门委员会或者常务委员会有关工作机构", "对重点问题开展专题调查研究"⟩
theorem rule_139da42093eb_43 (x : Request) :
    basis check_139da42093eb_43 x = .allowed ↔ established check_139da42093eb_43 x :=
  basis_iff check_139da42093eb_43 x
example : tests check_139da42093eb_43 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eecff867741d
原文节选
第五十二条（节选）　常务委员会听取和审议执法检查报告时，可以安排参加过相关执法检查的代表列席常务委员会会议。
条件许可行为
-/
def check_139da42093eb_52 : Rule := ⟨.may, some "常务委员会听取和审议执法检查报告时", none, "安排参加过相关执法检查的代表列席常务委员会会议"⟩
theorem rule_139da42093eb_52 (x : Request) :
    basis check_139da42093eb_52 x = .allowed ↔ established check_139da42093eb_52 x :=
  basis_iff check_139da42093eb_52 x
example : tests check_139da42093eb_52 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eecff867741d
原文节选
第六十六条（节选）　调查委员会可以聘请有关专家参加调查工作。
主体许可行为
-/
def check_139da42093eb_66 : Rule := ⟨.may, none, some "调查委员会", "聘请有关专家参加调查工作"⟩
theorem rule_139da42093eb_66 (x : Request) :
    basis check_139da42093eb_66 x = .allowed ↔ established check_139da42093eb_66 x :=
  basis_iff check_139da42093eb_66 x
example : tests check_139da42093eb_66 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eecff867741d
原文节选
第六十九条（节选）　县级以上人民代表大会常务委员会在本级人民代表大会闭会期间，可以决定撤销本级人民政府个别副省长、副市长、副县长、副区长的职务；
条件许可行为
-/
def check_139da42093eb_69 : Rule := ⟨.may, some "县级以上人民代表大会常务委员会在本级人民代表大会闭会期间", none, "决定撤销本级人民政府个别副省长、副市长、副县长、副区长的职务"⟩
theorem rule_139da42093eb_69 (x : Request) :
    basis check_139da42093eb_69 x = .allowed ↔ established check_139da42093eb_69 x :=
  basis_iff check_139da42093eb_69 x
example : tests check_139da42093eb_69 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3f57671398e
原文节选
第五十七条（节选）　进城落户的农村村民可以依法自愿有偿退出宅基地。
主体许可行为
-/
def check_c587b7d92cc5_57 : Rule := ⟨.may, none, some "进城落户的农村村民", "依法自愿有偿退出宅基地"⟩
theorem rule_c587b7d92cc5_57 (x : Request) :
    basis check_c587b7d92cc5_57 x = .allowed ↔ established check_c587b7d92cc5_57 x :=
  basis_iff check_c587b7d92cc5_57 x
example : tests check_c587b7d92cc5_57 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9acf72914
原文节选
第十九条（节选）　城乡规划主管部门可以依据城乡规划中的有关专项规划实施规划许可。
主体许可行为
-/
def check_dfa23be1148e_19 : Rule := ⟨.may, none, some "城乡规划主管部门", "依据城乡规划中的有关专项规划实施规划许可"⟩
theorem rule_dfa23be1148e_19 (x : Request) :
    basis check_dfa23be1148e_19 x = .allowed ↔ established check_dfa23be1148e_19 x :=
  basis_iff check_dfa23be1148e_19 x
example : tests check_dfa23be1148e_19 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9acf72914
原文节选
第二十三条（节选）　城市、县人民政府城乡规划主管部门或者镇人民政府可以依据控制性详细规划组织编制主要街区、重要景观地带、主要出入口、主干道两侧和大型公共服务设施、重要交通设施、园林绿地、广场周边等重要地块的修建性详细规划。
主体许可行为
-/
def check_dfa23be1148e_23 : Rule := ⟨.may, none, some "城市、县人民政府城乡规划主管部门或者镇人民政府", "依据控制性详细规划组织编制主要街区、重要景观地带、主要出入口、主干道两侧和大型公共服务设施、重要交通设施、园林绿地、广场周边等重要地块的修建性详细规划"⟩
theorem rule_dfa23be1148e_23 (x : Request) :
    basis check_dfa23be1148e_23 x = .allowed ↔ established check_dfa23be1148e_23 x :=
  basis_iff check_dfa23be1148e_23 x
example : tests check_dfa23be1148e_23 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128508f17104c
原文节选
第三十四条（节选）　县级以上人民政府可以根据本地实际设立综合性或者专题性博物馆。
主体许可行为
-/
def check_25ba3f7da0ea_34 : Rule := ⟨.may, none, some "县级以上人民政府", "根据本地实际设立综合性或者专题性博物馆"⟩
theorem rule_25ba3f7da0ea_34 (x : Request) :
    basis check_25ba3f7da0ea_34 x = .allowed ↔ established check_25ba3f7da0ea_34 x :=
  basis_iff check_25ba3f7da0ea_34 x
example : tests check_25ba3f7da0ea_34 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040f988c7031e
原文节选
第二十七条（节选）　选民本人不能填写的，可以委托他人代写。
条件许可行为
-/
def check_d0c5150030bb_27 : Rule := ⟨.may, some "选民本人不能填写的", none, "委托他人代写"⟩
theorem rule_d0c5150030bb_27 (x : Request) :
    basis check_d0c5150030bb_27 x = .allowed ↔ established check_d0c5150030bb_27 x :=
  basis_iff check_d0c5150030bb_27 x
example : tests check_d0c5150030bb_27 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040f988c7031e
原文节选
第四十条（节选）　村民代表可以连选连任。
主体许可行为
-/
def check_d0c5150030bb_40 : Rule := ⟨.may, none, some "村民代表", "连选连任"⟩
theorem rule_d0c5150030bb_40 (x : Request) :
    basis check_d0c5150030bb_40 x = .allowed ↔ established check_d0c5150030bb_40 x :=
  basis_iff check_d0c5150030bb_40 x
example : tests check_d0c5150030bb_40 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dd640a52ae
原文节选
第八条（节选）　当事人对人民政府作出的确权决定不服的，可以在接到确权决定之日起一个月内向人民法院提起行政诉讼。
条件许可行为
-/
def check_e22dfacb51db_8 : Rule := ⟨.may, some "当事人对人民政府作出的确权决定不服的", none, "在接到确权决定之日起一个月内向人民法院提起行政诉讼"⟩
theorem rule_e22dfacb51db_8 (x : Request) :
    basis check_e22dfacb51db_8 x = .allowed ↔ established check_e22dfacb51db_8 x :=
  basis_iff check_e22dfacb51db_8 x
example : tests check_e22dfacb51db_8 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c580384ef0
原文节选
第二十四条（节选）　劳动行政主管部门可以对由矿山企业主管部门颁发矿长资格证书的矿长进行抽查、考核。
主体许可行为
-/
def check_6ecc53321c72_24 : Rule := ⟨.may, none, some "劳动行政主管部门", "对由矿山企业主管部门颁发矿长资格证书的矿长进行抽查、考核"⟩
theorem rule_6ecc53321c72_24 (x : Request) :
    basis check_6ecc53321c72_24 x = .allowed ↔ established check_6ecc53321c72_24 x :=
  basis_iff check_6ecc53321c72_24 x
example : tests check_6ecc53321c72_24 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c580384ef0
原文节选
第三十五条（节选）　有关部门依照本办法颁发证件时，可以收取工本费。
条件许可行为
-/
def check_6ecc53321c72_35 : Rule := ⟨.may, some "有关部门依照本办法颁发证件时", none, "收取工本费"⟩
theorem rule_6ecc53321c72_35 (x : Request) :
    basis check_6ecc53321c72_35 x = .allowed ↔ established check_6ecc53321c72_35 x :=
  basis_iff check_6ecc53321c72_35 x
example : tests check_6ecc53321c72_35 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c580384ef0
原文节选
第四十八条（节选）　当事人对行政处罚不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_6ecc53321c72_48 : Rule := ⟨.may, some "当事人对行政处罚不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_6ecc53321c72_48 (x : Request) :
    basis check_6ecc53321c72_48 x = .allowed ↔ established check_6ecc53321c72_48 x :=
  basis_iff check_6ecc53321c72_48 x
example : tests check_6ecc53321c72_48 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845978904d6
原文节选
第二条（节选）　全省性行业组织可以建立行业红十字会。
主体许可行为
-/
def check_43d84fba478b_2 : Rule := ⟨.may, none, some "全省性行业组织", "建立行业红十字会"⟩
theorem rule_43d84fba478b_2 (x : Request) :
    basis check_43d84fba478b_2 x = .allowed ↔ established check_43d84fba478b_2 x :=
  basis_iff check_43d84fba478b_2 x
example : tests check_43d84fba478b_2 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040debfcc7efe
原文节选
第十四条（节选）　省野生动物主管部门可以根据需要设立野生动物保护基金。
主体许可行为
-/
def check_e509b97f3bfb_14 : Rule := ⟨.may, none, some "省野生动物主管部门", "根据需要设立野生动物保护基金"⟩
theorem rule_e509b97f3bfb_14 (x : Request) :
    basis check_e509b97f3bfb_14 x = .allowed ↔ established check_e509b97f3bfb_14 x :=
  basis_iff check_e509b97f3bfb_14 x
example : tests check_e509b97f3bfb_14 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省实施《中华人民共和国黄河保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dfd8d852e6
原文节选
第六十三条（节选）　省人民政府可以制定严于黄河流域水环境质量标准的地方水环境质量标准。
主体许可行为
-/
def check_4cc19201a494_63 : Rule := ⟨.may, none, some "省人民政府", "制定严于黄河流域水环境质量标准的地方水环境质量标准"⟩
theorem rule_4cc19201a494_63 (x : Request) :
    basis check_4cc19201a494_63 x = .allowed ↔ established check_4cc19201a494_63 x :=
  basis_iff check_4cc19201a494_63 x
example : tests check_4cc19201a494_63 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ace302a7004c
原文节选
第十七条（节选）　不足二百人的，可以设专职或者兼职工会主席。
条件许可行为
-/
def check_7ed7c9915be5_17 : Rule := ⟨.may, some "不足二百人的", none, "设专职或者兼职工会主席"⟩
theorem rule_7ed7c9915be5_17 (x : Request) :
    basis check_7ed7c9915be5_17 x = .allowed ↔ established check_7ed7c9915be5_17 x :=
  basis_iff check_7ed7c9915be5_17 x
example : tests check_7ed7c9915be5_17 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fd57680354
原文节选
第三十条（节选）　对劳动能力复查鉴定结论不服的，可以向省劳动能力鉴定委员会申请再次鉴定。
条件许可行为
-/
def check_8c347c7af640_30 : Rule := ⟨.may, some "对劳动能力复查鉴定结论不服的", none, "向省劳动能力鉴定委员会申请再次鉴定"⟩
theorem rule_8c347c7af640_30 (x : Request) :
    basis check_8c347c7af640_30 x = .allowed ↔ established check_8c347c7af640_30 x :=
  basis_iff check_8c347c7af640_30 x
example : tests check_8c347c7af640_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fd57680354
原文节选
第四十一条（节选）　生活有困难的，可以预支一次性工亡补助金的百分之五十。
条件许可行为
-/
def check_8c347c7af640_41 : Rule := ⟨.may, some "生活有困难的", none, "预支一次性工亡补助金的百分之五十"⟩
theorem rule_8c347c7af640_41 (x : Request) :
    basis check_8c347c7af640_41 x = .allowed ↔ established check_8c347c7af640_41 x :=
  basis_iff check_8c347c7af640_41 x
example : tests check_8c347c7af640_41 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834f46674ff
原文节选
第十条（节选）　省辖市教育行政部门可以申请开办教育电视台。
主体许可行为
-/
def check_ea0cb3dc4372_10 : Rule := ⟨.may, none, some "省辖市教育行政部门", "申请开办教育电视台"⟩
theorem rule_ea0cb3dc4372_10 (x : Request) :
    basis check_ea0cb3dc4372_10 x = .allowed ↔ established check_ea0cb3dc4372_10 x :=
  basis_iff check_ea0cb3dc4372_10 x
example : tests check_ea0cb3dc4372_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b67e5c3b0247c
原文节选
第十五条（节选）　具备勘察、设计或者施工资质的单位自行投资建设工程的，可以在其资质许可范围内承担相应的工作。
条件许可行为
-/
def check_7e283fb819b8_15 : Rule := ⟨.may, some "具备勘察、设计或者施工资质的单位自行投资建设工程的", none, "在其资质许可范围内承担相应的工作"⟩
theorem rule_7e283fb819b8_15 (x : Request) :
    basis check_7e283fb819b8_15 x = .allowed ↔ established check_7e283fb819b8_15 x :=
  basis_iff check_7e283fb819b8_15 x
example : tests check_7e283fb819b8_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b67e5c3b0247c
原文节选
第十七条（节选）　两个以上承包单位可以组成联合体承包工程。
主体许可行为
-/
def check_7e283fb819b8_17 : Rule := ⟨.may, none, some "两个以上承包单位", "组成联合体承包工程"⟩
theorem rule_7e283fb819b8_17 (x : Request) :
    basis check_7e283fb819b8_17 x = .allowed ↔ established check_7e283fb819b8_17 x :=
  basis_iff check_7e283fb819b8_17 x
example : tests check_7e283fb819b8_17 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b67e5c3b0247c
原文节选
第五十一条（节选）　县级以上人民政府住房和城乡建设主管部门和其他有关部门对建筑市场活动开展监督管理时，可以采取函询、约谈、通报、风险警示等措施。
条件许可行为
-/
def check_7e283fb819b8_51 : Rule := ⟨.may, some "县级以上人民政府住房和城乡建设主管部门和其他有关部门对建筑市场活动开展监督管理时", none, "采取函询、约谈、通报、风险警示等措施"⟩
theorem rule_7e283fb819b8_51 (x : Request) :
    basis check_7e283fb819b8_51 x = .allowed ↔ established check_7e283fb819b8_51 x :=
  basis_iff check_7e283fb819b8_51 x
example : tests check_7e283fb819b8_51 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283924d5789d
原文节选
第四十二条（节选）　因建设工程质量保修责任发生纠纷的，当事人可以依据仲裁协议申请仲裁或者直接向人民法院起诉。
条件许可行为
-/
def check_904001405ac8_42 : Rule := ⟨.may, some "因建设工程质量保修责任发生纠纷的", some "当事人", "依据仲裁协议申请仲裁或者直接向人民法院起诉"⟩
theorem rule_904001405ac8_42 (x : Request) :
    basis check_904001405ac8_42 x = .allowed ↔ established check_904001405ac8_42 x :=
  basis_iff check_904001405ac8_42 x
example : tests check_904001405ac8_42 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0129bc37e2
原文节选
第十九条（节选）　应征公民为普通高等学校的全日制在校生、应届毕业生的，可以在入学前户籍所在地或者学校所在地应征。
条件许可行为
-/
def check_84b20201eed3_19 : Rule := ⟨.may, some "应征公民为普通高等学校的全日制在校生、应届毕业生的", none, "在入学前户籍所在地或者学校所在地应征"⟩
theorem rule_84b20201eed3_19 (x : Request) :
    basis check_84b20201eed3_19 x = .allowed ↔ established check_84b20201eed3_19 x :=
  basis_iff check_84b20201eed3_19 x
example : tests check_84b20201eed3_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0129bc37e2
原文节选
第三十一条（节选）　具备任军士条件的，可以直接招收为军士。
条件许可行为
-/
def check_84b20201eed3_31 : Rule := ⟨.may, some "具备任军士条件的", none, "直接招收为军士"⟩
theorem rule_84b20201eed3_31 (x : Request) :
    basis check_84b20201eed3_31 x = .allowed ↔ established check_84b20201eed3_31 x :=
  basis_iff check_84b20201eed3_31 x
example : tests check_84b20201eed3_31 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016870396b2015db
原文节选
第十二条（节选）　志愿服务组织可以依法采取社会团体、社会服务机构、基金会等组织形式。
主体许可行为
-/
def check_e57ef731a3a7_12 : Rule := ⟨.may, none, some "志愿服务组织", "依法采取社会团体、社会服务机构、基金会等组织形式"⟩
theorem rule_e57ef731a3a7_12 (x : Request) :
    basis check_e57ef731a3a7_12 x = .allowed ↔ established check_e57ef731a3a7_12 x :=
  basis_iff check_e57ef731a3a7_12 x
example : tests check_e57ef731a3a7_12 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016870396b2015db
原文节选
第三十六条（节选）　高等学校、中等职业学校可以将学生参与志愿服务活动纳入实践学分管理。
主体许可行为
-/
def check_e57ef731a3a7_36 : Rule := ⟨.may, none, some "高等学校、中等职业学校", "将学生参与志愿服务活动纳入实践学分管理"⟩
theorem rule_e57ef731a3a7_36 (x : Request) :
    basis check_e57ef731a3a7_36 x = .allowed ↔ established check_e57ef731a3a7_36 x :=
  basis_iff check_e57ef731a3a7_36 x
example : tests check_e57ef731a3a7_36 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e592d7dd4
原文节选
第二十四条（节选）　完成技术成果的个人有权取得合法报酬。
主体权利行使
-/
def check_d08c58887238_24 : Rule := ⟨.right, none, some "完成技术成果的个人", "取得合法报酬"⟩
theorem rule_d08c58887238_24 (x : Request) :
    basis check_d08c58887238_24 x = .entitled ↔ established check_d08c58887238_24 x :=
  basis_iff check_d08c58887238_24 x
example : tests check_d08c58887238_24 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省政府投资建设项目审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d36a51129b
原文节选
第四十二条（节选）　被审计单位对审计决定有异议的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_53c7c4463d2e_42 : Rule := ⟨.may, some "被审计单位对审计决定有异议的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_53c7c4463d2e_42 (x : Request) :
    basis check_53c7c4463d2e_42 x = .allowed ↔ established check_53c7c4463d2e_42 x :=
  basis_iff check_53c7c4463d2e_42 x
example : tests check_53c7c4463d2e_42 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebf8e32baa
原文节选
第二十八条（节选）　不出具规定票据的，缴款义务人有权拒绝缴款。
条件权利行使
-/
def check_f9862573d194_28 : Rule := ⟨.right, some "不出具规定票据的", some "缴款义务人", "拒绝缴款"⟩
theorem rule_f9862573d194_28 (x : Request) :
    basis check_f9862573d194_28 x = .entitled ↔ established check_f9862573d194_28 x :=
  basis_iff check_f9862573d194_28 x
example : tests check_f9862573d194_28 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebf8e32baa
原文节选
第三十八条（节选）　任何单位和个人有权举报政府非税收入管理中的违法违规行为。
主体权利行使
-/
def check_f9862573d194_38 : Rule := ⟨.right, none, some "任何单位和个人", "举报政府非税收入管理中的违法违规行为"⟩
theorem rule_f9862573d194_38 (x : Request) :
    basis check_f9862573d194_38 x = .entitled ↔ established check_f9862573d194_38 x :=
  basis_iff check_f9862573d194_38 x
example : tests check_f9862573d194_38 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e324537f74
原文节选
第四十二条（节选）　情节严重、影响恶劣的，可以依法予以曝光。
条件许可行为
-/
def check_ac54bbdeaf28_42 : Rule := ⟨.may, some "情节严重、影响恶劣的", none, "依法予以曝光"⟩
theorem rule_ac54bbdeaf28_42 (x : Request) :
    basis check_ac54bbdeaf28_42 x = .allowed ↔ established check_ac54bbdeaf28_42 x :=
  basis_iff check_ac54bbdeaf28_42 x
example : tests check_ac54bbdeaf28_42 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省新乡潞简王墓保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df6d3a1e4c
原文节选
第五条（节选）　公民、法人和其他组织有权对破坏潞简王墓的行为进行检举和控告。
主体权利行使
-/
def check_380f58847a3a_5 : Rule := ⟨.right, none, some "公民、法人和其他组织", "对破坏潞简王墓的行为进行检举和控告"⟩
theorem rule_380f58847a3a_5 (x : Request) :
    basis check_380f58847a3a_5 x = .entitled ↔ established check_380f58847a3a_5 x :=
  basis_iff check_380f58847a3a_5 x
example : tests check_380f58847a3a_5 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc3d289d1e05
原文节选
第十条（节选）　旅游经营者可以依法发起成立旅游行业组织。
主体许可行为
-/
def check_3a12a0ee0679_10 : Rule := ⟨.may, none, some "旅游经营者", "依法发起成立旅游行业组织"⟩
theorem rule_3a12a0ee0679_10 (x : Request) :
    basis check_3a12a0ee0679_10 x = .allowed ↔ established check_3a12a0ee0679_10 x :=
  basis_iff check_3a12a0ee0679_10 x
example : tests check_3a12a0ee0679_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc3d289d1e05
原文节选
第三十七条（节选）　旅游企业可以参与政府采购和服务外包。
主体许可行为
-/
def check_3a12a0ee0679_37 : Rule := ⟨.may, none, some "旅游企业", "参与政府采购和服务外包"⟩
theorem rule_3a12a0ee0679_37 (x : Request) :
    basis check_3a12a0ee0679_37 x = .allowed ↔ established check_3a12a0ee0679_37 x :=
  basis_iff check_3a12a0ee0679_37 x
example : tests check_3a12a0ee0679_37 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省暂住人口管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c64c5c1ed7
原文节选
第二十五条（节选）　当事人对行政处罚不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_97a24fc89460_25 : Rule := ⟨.may, some "当事人对行政处罚不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_97a24fc89460_25 (x : Request) :
    basis check_97a24fc89460_25 x = .allowed ↔ established check_97a24fc89460_25 x :=
  basis_iff check_97a24fc89460_25 x
example : tests check_97a24fc89460_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902a53450f5263
原文节选
第五十一条（节选）　涉及公共利益的，人民检察院有权提起公益诉讼。
条件权利行使
-/
def check_fdb00678f43a_51 : Rule := ⟨.right, some "涉及公共利益的", some "人民检察院", "提起公益诉讼"⟩
theorem rule_fdb00678f43a_51 (x : Request) :
    basis check_fdb00678f43a_51 x = .entitled ↔ established check_fdb00678f43a_51 x :=
  basis_iff check_fdb00678f43a_51 x
example : tests check_fdb00678f43a_51 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902a53450f5263
原文节选
第五十四条（节选）　被建议单位在规定期限内无正当理由不整改或者整改不到位的，公安机关、人民检察院、人民法院和司法行政部门可以通报被建议单位的上级机关、行政主管部门或者行业自律组织等。
条件许可行为
-/
def check_fdb00678f43a_54 : Rule := ⟨.may, some "被建议单位在规定期限内无正当理由不整改或者整改不到位的", some "公安机关、人民检察院、人民法院和司法行政部门", "通报被建议单位的上级机关、行政主管部门或者行业自律组织等"⟩
theorem rule_fdb00678f43a_54 (x : Request) :
    basis check_fdb00678f43a_54 x = .allowed ↔ established check_fdb00678f43a_54 x :=
  basis_iff check_fdb00678f43a_54 x
example : tests check_fdb00678f43a_54 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省林地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040de085b468f
原文节选
第四十一条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_d27e3fa95473_41 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_d27e3fa95473_41 (x : Request) :
    basis check_d27e3fa95473_41 x = .allowed ↔ established check_d27e3fa95473_41 x :=
  basis_iff check_d27e3fa95473_41 x
example : tests check_d27e3fa95473_41 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4fd7b617fb3
原文节选
第十二条（节选）　省地方标准不能满足需求时，设区的市人民政府标准化行政主管部门可以制定市地方标准。
条件许可行为
-/
def check_e1751eec006a_12 : Rule := ⟨.may, some "省地方标准不能满足需求时", some "设区的市人民政府标准化行政主管部门", "制定市地方标准"⟩
theorem rule_e1751eec006a_12 (x : Request) :
    basis check_e1751eec006a_12 x = .allowed ↔ established check_e1751eec006a_12 x :=
  basis_iff check_e1751eec006a_12 x
example : tests check_e1751eec006a_12 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4fd7b617fb3
原文节选
第十四条（节选）　社会团体、企业事业组织及公民可以向省、设区的市人民政府标准化行政主管部门或者有关行政主管部门提出地方标准立项建议。
主体许可行为
-/
def check_e1751eec006a_14 : Rule := ⟨.may, none, some "社会团体、企业事业组织及公民", "向省、设区的市人民政府标准化行政主管部门或者有关行政主管部门提出地方标准立项建议"⟩
theorem rule_e1751eec006a_14 (x : Request) :
    basis check_e1751eec006a_14 x = .allowed ↔ established check_e1751eec006a_14 x :=
  basis_iff check_e1751eec006a_14 x
example : tests check_e1751eec006a_14 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4fd7b617fb3
原文节选
第二十条（节选）　企业可以根据生产经营活动需要自行制定企业标准。
主体许可行为
-/
def check_e1751eec006a_20 : Rule := ⟨.may, none, some "企业", "根据生产经营活动需要自行制定企业标准"⟩
theorem rule_e1751eec006a_20 (x : Request) :
    basis check_e1751eec006a_20 x = .allowed ↔ established check_e1751eec006a_20 x :=
  basis_iff check_e1751eec006a_20 x
example : tests check_e1751eec006a_20 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dd98e366cc3
原文节选
第三十七条（节选）　当事人对行政处罚不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_e2026acef7d8_37 : Rule := ⟨.may, some "当事人对行政处罚不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_e2026acef7d8_37 (x : Request) :
    basis check_e2026acef7d8_37 x = .allowed ↔ established check_e2026acef7d8_37 x :=
  basis_iff check_e2026acef7d8_37 x
example : tests check_e2026acef7d8_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d0da67c85
原文节选
第二十三条（节选）　当事人对行政处罚决定不服的，可以依法申请复议或者提起行政诉讼。
条件许可行为
-/
def check_94404d7f15c9_23 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请复议或者提起行政诉讼"⟩
theorem rule_94404d7f15c9_23 (x : Request) :
    basis check_94404d7f15c9_23 x = .allowed ↔ established check_94404d7f15c9_23 x :=
  basis_iff check_94404d7f15c9_23 x
example : tests check_94404d7f15c9_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc2f6e7ea8
原文节选
第二十四条（节选）　排放水污染物的企业事业单位和其他生产经营者造成严重水环境污染、水生态破坏的，生态环境主管部门或者其他负有水生态环境保护监督管理职责的部门可以依法对有关设施、设备和物品采取查封、扣押措施。
条件许可行为
-/
def check_59572cad7cb7_24 : Rule := ⟨.may, some "排放水污染物的企业事业单位和其他生产经营者造成严重水环境污染、水生态破坏的", some "生态环境主管部门或者其他负有水生态环境保护监督管理职责的部门", "依法对有关设施、设备和物品采取查封、扣押措施"⟩
theorem rule_59572cad7cb7_24 (x : Request) :
    basis check_59572cad7cb7_24 x = .allowed ↔ established check_59572cad7cb7_24 x :=
  basis_iff check_59572cad7cb7_24 x
example : tests check_59572cad7cb7_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b67e8821b2408
原文节选
第十二条（节选）　烟叶种植者对烟叶收购站点确定的烟叶等级有异议的，可以向烟叶等级复核组申请复核。
条件许可行为
-/
def check_c80d7d012819_12 : Rule := ⟨.may, some "烟叶种植者对烟叶收购站点确定的烟叶等级有异议的", none, "向烟叶等级复核组申请复核"⟩
theorem rule_c80d7d012819_12 (x : Request) :
    basis check_c80d7d012819_12 x = .allowed ↔ established check_c80d7d012819_12 x :=
  basis_iff check_c80d7d012819_12 x
example : tests check_c80d7d012819_12 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省煤炭条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847c7a406d9
原文节选
第三十条（节选）　煤矿职工有权对煤矿企业安全生产工作中存在的问题提出批评、检举和控告；
主体权利行使
-/
def check_8ea8d7d183af_30 : Rule := ⟨.right, none, some "煤矿职工", "对煤矿企业安全生产工作中存在的问题提出批评、检举和控告"⟩
theorem rule_8ea8d7d183af_30 (x : Request) :
    basis check_8ea8d7d183af_30 x = .entitled ↔ established check_8ea8d7d183af_30 x :=
  basis_iff check_8ea8d7d183af_30 x
example : tests check_8ea8d7d183af_30 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194024608a42082
原文节选
第三十三条（节选）　用户对燃气计量装置准确度有异议的，可以向法定计量检定机构申请检定。
条件许可行为
-/
def check_1132a22bf4fd_33 : Rule := ⟨.may, some "用户对燃气计量装置准确度有异议的", none, "向法定计量检定机构申请检定"⟩
theorem rule_1132a22bf4fd_33 (x : Request) :
    basis check_1132a22bf4fd_33 x = .allowed ↔ established check_1132a22bf4fd_33 x :=
  basis_iff check_1132a22bf4fd_33 x
example : tests check_1132a22bf4fd_33 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bdd366c0031
原文节选
第二十四条（节选）　规定的行政执法部门未依法处理的，县级以上爱国卫生运动委员会有权督促该部门依法处理。
条件权利行使
-/
def check_7c426a115fcb_24 : Rule := ⟨.right, some "规定的行政执法部门未依法处理的", some "县级以上爱国卫生运动委员会", "督促该部门依法处理"⟩
theorem rule_7c426a115fcb_24 (x : Request) :
    basis check_7c426a115fcb_24 x = .entitled ↔ established check_7c426a115fcb_24 x :=
  basis_iff check_7c426a115fcb_24 x
example : tests check_7c426a115fcb_24 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bdd366c0031
原文节选
第二十七条（节选）　当事人逾期不申请复议、不起诉又不履行处罚决定的，作出处罚决定的机关可以申请人民法院强制执行。
条件许可行为
-/
def check_7c426a115fcb_27 : Rule := ⟨.may, some "当事人逾期不申请复议、不起诉又不履行处罚决定的", some "作出处罚决定的机关", "申请人民法院强制执行"⟩
theorem rule_7c426a115fcb_27 (x : Request) :
    basis check_7c426a115fcb_27 x = .allowed ↔ established check_7c426a115fcb_27 x :=
  basis_iff check_7c426a115fcb_27 x
example : tests check_7c426a115fcb_27 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文节选
第九十二条（节选）　逾期仍不交纳的，物业服务企业可以依法向人民法院提起诉讼。
条件许可行为
-/
def check_f97e84ca3def_92 : Rule := ⟨.may, some "逾期仍不交纳的", some "物业服务企业", "依法向人民法院提起诉讼"⟩
theorem rule_f97e84ca3def_92 (x : Request) :
    basis check_f97e84ca3def_92 x = .allowed ↔ established check_f97e84ca3def_92 x :=
  basis_iff check_f97e84ca3def_92 x
example : tests check_f97e84ca3def_92 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省盐业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c5ad8c1ec5
原文节选
第十五条（节选）　盐业行政主管部门可以在本辖区内的重点用盐单位、车站、码头及各类农、工、贸市场等货物集散地进行盐产品监督检查。
主体许可行为
-/
def check_8dffd0848354_15 : Rule := ⟨.may, none, some "盐业行政主管部门", "在本辖区内的重点用盐单位、车站、码头及各类农、工、贸市场等货物集散地进行盐产品监督检查"⟩
theorem rule_8dffd0848354_15 (x : Request) :
    basis check_8dffd0848354_15 x = .allowed ↔ established check_8dffd0848354_15 x :=
  basis_iff check_8dffd0848354_15 x
example : tests check_8dffd0848354_15 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180506950253cae
原文节选
第三十一条（节选）　公证机构可以在矛盾纠纷化解过程中为当事人提供法律咨询、文书公证、调查取证和第三方调解等服务。
主体许可行为
-/
def check_2b4ffb3c0643_31 : Rule := ⟨.may, none, some "公证机构", "在矛盾纠纷化解过程中为当事人提供法律咨询、文书公证、调查取证和第三方调解等服务"⟩
theorem rule_2b4ffb3c0643_31 (x : Request) :
    basis check_2b4ffb3c0643_31 x = .allowed ↔ established check_2b4ffb3c0643_31 x :=
  basis_iff check_2b4ffb3c0643_31 x
example : tests check_2b4ffb3c0643_31 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c89826c17b46
原文节选
第二十二条（节选）　市场信用信息提供单位可以根据与有关单位签订的协议共享社会信用信息。
主体许可行为
-/
def check_d26d6050f7b1_22 : Rule := ⟨.may, none, some "市场信用信息提供单位", "根据与有关单位签订的协议共享社会信用信息"⟩
theorem rule_d26d6050f7b1_22 (x : Request) :
    basis check_d26d6050f7b1_22 x = .allowed ↔ established check_d26d6050f7b1_22 x :=
  basis_iff check_d26d6050f7b1_22 x
example : tests check_d26d6050f7b1_22 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省禁止赌博条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f03c51c414ab0
原文节选
第二十一条（节选）　当事人对行政处罚不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_0c0869e07a9b_21 : Rule := ⟨.may, some "当事人对行政处罚不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_0c0869e07a9b_21 (x : Request) :
    basis check_0c0869e07a9b_21 x = .allowed ↔ established check_0c0869e07a9b_21 x :=
  basis_iff check_0c0869e07a9b_21 x
example : tests check_0c0869e07a9b_21 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d66f20c27
原文节选
第三十七条（节选）　科学技术研究开发机构可以依法开展技术出口和产品出口业务。
主体许可行为
-/
def check_5f8c0b41b568_37 : Rule := ⟨.may, none, some "科学技术研究开发机构", "依法开展技术出口和产品出口业务"⟩
theorem rule_5f8c0b41b568_37 (x : Request) :
    basis check_5f8c0b41b568_37 x = .allowed ↔ established check_5f8c0b41b568_37 x :=
  basis_iff check_5f8c0b41b568_37 x
example : tests check_5f8c0b41b568_37 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d66f20c27
原文节选
第三十九条（节选）　省外、境外组织和个人可以在省内依法独立建立或者与省内科学技术研究开发机构合作建立科研院所、试验室、试验基地和其他研究开发机构。
主体许可行为
-/
def check_5f8c0b41b568_39 : Rule := ⟨.may, none, some "省外、境外组织和个人", "在省内依法独立建立或者与省内科学技术研究开发机构合作建立科研院所、试验室、试验基地和其他研究开发机构"⟩
theorem rule_5f8c0b41b568_39 (x : Request) :
    basis check_5f8c0b41b568_39 x = .allowed ↔ established check_5f8c0b41b568_39 x :=
  basis_iff check_5f8c0b41b568_39 x
example : tests check_5f8c0b41b568_39 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975dddc9ae02da
原文节选
第十条（节选）　任何单位和个人有权检举统计工作中的违法行为。
主体权利行使
-/
def check_13b32714f667_10 : Rule := ⟨.right, none, some "任何单位和个人", "检举统计工作中的违法行为"⟩
theorem rule_13b32714f667_10 (x : Request) :
    basis check_13b32714f667_10 x = .entitled ↔ established check_13b32714f667_10 x :=
  basis_iff check_13b32714f667_10 x
example : tests check_13b32714f667_10 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省网络安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594676d0f2a7d
原文节选
第四十五条（节选）　县级以上网信部门发现网络存在较大安全风险或者发生网络安全事件的，可以依法约谈相关网络运营者、网络数据处理者、个人信息处理者的法定代表人或者主要负责人。
条件许可行为
-/
def check_01a0511e2fc0_45 : Rule := ⟨.may, some "县级以上网信部门发现网络存在较大安全风险或者发生网络安全事件的", none, "依法约谈相关网络运营者、网络数据处理者、个人信息处理者的法定代表人或者主要负责人"⟩
theorem rule_01a0511e2fc0_45 (x : Request) :
    basis check_01a0511e2fc0_45 x = .allowed ↔ established check_01a0511e2fc0_45 x :=
  basis_iff check_01a0511e2fc0_45 x
example : tests check_01a0511e2fc0_45 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975dc5a4e9016c
原文节选
第二十条（节选）　有关企业可以按照规定享受补贴。
主体许可行为
-/
def check_c0c90a627d25_20 : Rule := ⟨.may, none, some "有关企业", "按照规定享受补贴"⟩
theorem rule_c0c90a627d25_20 (x : Request) :
    basis check_c0c90a627d25_20 x = .allowed ↔ established check_c0c90a627d25_20 x :=
  basis_iff check_c0c90a627d25_20 x
example : tests check_c0c90a627d25_20 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d0a177c81
原文节选
第二十条（节选）　有害作业单位对监测结果有异议时，可以向上一级卫生行政部门申请复核。
条件许可行为
-/
def check_4b98b7353f48_20 : Rule := ⟨.may, some "有害作业单位对监测结果有异议时", none, "向上一级卫生行政部门申请复核"⟩
theorem rule_4b98b7353f48_20 (x : Request) :
    basis check_4b98b7353f48_20 x = .allowed ↔ established check_4b98b7353f48_20 x :=
  basis_iff check_4b98b7353f48_20 x
example : tests check_4b98b7353f48_20 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d0a177c81
原文节选
第三十四条（节选）　当事人对行政处罚决定不服的，可以依法申请复议或提起诉讼。
条件许可行为
-/
def check_4b98b7353f48_34 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请复议或提起诉讼"⟩
theorem rule_4b98b7353f48_34 (x : Request) :
    basis check_4b98b7353f48_34 x = .allowed ↔ established check_4b98b7353f48_34 x :=
  basis_iff check_4b98b7353f48_34 x
example : tests check_4b98b7353f48_34 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fe4cb7368
原文节选
第十九条（节选）　省辖市以上人民政府发展改革部门发现节能目标完成进度滞后的，可以约谈下级人民政府发展改革部门主要负责人；
条件许可行为
-/
def check_2c3736ee30c7_19 : Rule := ⟨.may, some "省辖市以上人民政府发展改革部门发现节能目标完成进度滞后的", none, "约谈下级人民政府发展改革部门主要负责人"⟩
theorem rule_2c3736ee30c7_19 (x : Request) :
    basis check_2c3736ee30c7_19 x = .allowed ↔ established check_2c3736ee30c7_19 x :=
  basis_iff check_2c3736ee30c7_19 x
example : tests check_2c3736ee30c7_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fe4cb7368
原文节选
第四十条（节选）　签订节能自愿协议的用能单位按照协议约定超额完成下达的节能目标的，县级以上人民政府可以按照超额完成的节能量给予奖励。
条件许可行为
-/
def check_2c3736ee30c7_40 : Rule := ⟨.may, some "签订节能自愿协议的用能单位按照协议约定超额完成下达的节能目标的", some "县级以上人民政府", "按照超额完成的节能量给予奖励"⟩
theorem rule_2c3736ee30c7_40 (x : Request) :
    basis check_2c3736ee30c7_40 x = .allowed ↔ established check_2c3736ee30c7_40 x :=
  basis_iff check_2c3736ee30c7_40 x
example : tests check_2c3736ee30c7_40 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282afcfb6df2
原文节选
第二十一条（节选）　省人民政府可以根据社会经济发展状况适度调高特别奖金数额。
主体许可行为
-/
def check_2ddc3bb664dd_21 : Rule := ⟨.may, none, some "省人民政府", "根据社会经济发展状况适度调高特别奖金数额"⟩
theorem rule_2ddc3bb664dd_21 (x : Request) :
    basis check_2ddc3bb664dd_21 x = .allowed ↔ established check_2ddc3bb664dd_21 x :=
  basis_iff check_2ddc3bb664dd_21 x
example : tests check_2ddc3bb664dd_21 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282afcfb6df2
原文节选
第二十六条（节选）　符合规定条件的，可以向民政部门申请相应的专项救助和临时救助。
条件许可行为
-/
def check_2ddc3bb664dd_26 : Rule := ⟨.may, some "符合规定条件的", none, "向民政部门申请相应的专项救助和临时救助"⟩
theorem rule_2ddc3bb664dd_26 (x : Request) :
    basis check_2ddc3bb664dd_26 x = .allowed ↔ established check_2ddc3bb664dd_26 x :=
  basis_iff check_2ddc3bb664dd_26 x
example : tests check_2ddc3bb664dd_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d7f717cfb
原文节选
第二十七条（节选）　县级以上计量行政主管部门可以根据需要设置计量检定机构或者授权其他计量检定机构执行强制检定和其他检定、校准、测试任务。
主体许可行为
-/
def check_12406aee531a_27 : Rule := ⟨.may, none, some "县级以上计量行政主管部门", "根据需要设置计量检定机构或者授权其他计量检定机构执行强制检定和其他检定、校准、测试任务"⟩
theorem rule_12406aee531a_27 (x : Request) :
    basis check_12406aee531a_27 x = .allowed ↔ established check_12406aee531a_27 x :=
  basis_iff check_12406aee531a_27 x
example : tests check_12406aee531a_27 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南省进城务工人员权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4e0e529330d2
原文节选
第五条（节选）　务工人员有权依法参加和组织工会。
主体权利行使
-/
def check_22cf6d0080c0_5 : Rule := ⟨.right, none, some "务工人员", "依法参加和组织工会"⟩
theorem rule_22cf6d0080c0_5 (x : Request) :
    basis check_22cf6d0080c0_5 x = .entitled ↔ established check_22cf6d0080c0_5 x :=
  basis_iff check_22cf6d0080c0_5 x
example : tests check_22cf6d0080c0_5 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
