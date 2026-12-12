import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《内蒙古自治区专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b50bf9bf977e4
原文节选
第二十六条（节选）　专利权人或者利害关系人在专利权被侵犯时，可以通过自行协商、申请调解、申请行政裁决、申请仲裁或者向人民法院提起诉讼等方式维护合法权益。
条件许可行为
-/
def check_732d5ae21aba_26 : Rule := ⟨.may, some "专利权人或者利害关系人在专利权被侵犯时", none, "通过自行协商、申请调解、申请行政裁决、申请仲裁或者向人民法院提起诉讼等方式维护合法权益"⟩
theorem rule_732d5ae21aba_26 (x : Request) :
    basis check_732d5ae21aba_26 x = .allowed ↔ established check_732d5ae21aba_26 x :=
  basis_iff check_732d5ae21aba_26 x
example : tests check_732d5ae21aba_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee9df1a4b7ce2
原文节选
第十二条（节选）　盟行政公署、设区的市和旗县级人民政府可以设立中小企业发展基金。
主体许可行为
-/
def check_f5d37619ae8b_12 : Rule := ⟨.may, none, some "盟行政公署、设区的市和旗县级人民政府", "设立中小企业发展基金"⟩
theorem rule_f5d37619ae8b_12 (x : Request) :
    basis check_f5d37619ae8b_12 x = .allowed ↔ established check_f5d37619ae8b_12 x :=
  basis_iff check_f5d37619ae8b_12 x
example : tests check_f5d37619ae8b_12 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee9df1a4b7ce2
原文节选
第五十条（节选）　中小企业有权要求拖欠方支付拖欠款并要求对拖欠造成的损失进行赔偿。
主体权利行使
-/
def check_f5d37619ae8b_50 : Rule := ⟨.right, none, some "中小企业", "要求拖欠方支付拖欠款并要求对拖欠造成的损失进行赔偿"⟩
theorem rule_f5d37619ae8b_50 (x : Request) :
    basis check_f5d37619ae8b_50 x = .entitled ↔ established check_f5d37619ae8b_50 x :=
  basis_iff check_f5d37619ae8b_50 x
example : tests check_f5d37619ae8b_50 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a9bd1a514b0
原文节选
第二十二条（节选）　跨行政区域实施重大自然灾害防御、重大活动保障、重大突发事件应急保障等人工影响天气作业时，自治区气象主管机构可以根据需要集中调配人工影响天气作业设备。
条件许可行为
-/
def check_7472505594c4_22 : Rule := ⟨.may, some "跨行政区域实施重大自然灾害防御、重大活动保障、重大突发事件应急保障等人工影响天气作业时", some "自治区气象主管机构", "根据需要集中调配人工影响天气作业设备"⟩
theorem rule_7472505594c4_22 (x : Request) :
    basis check_7472505594c4_22 x = .allowed ↔ established check_7472505594c4_22 x :=
  basis_iff check_7472505594c4_22 x
example : tests check_7472505594c4_22 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae35a4a623b2
原文节选
第五十一条（节选）　旗县级以上人民政府可以结合本地实际制定相应的人才奖励政策。
主体许可行为
-/
def check_1ae0a7d47f2d_51 : Rule := ⟨.may, none, some "旗县级以上人民政府", "结合本地实际制定相应的人才奖励政策"⟩
theorem rule_1ae0a7d47f2d_51 (x : Request) :
    basis check_1ae0a7d47f2d_51 x = .allowed ↔ established check_1ae0a7d47f2d_51 x :=
  basis_iff check_1ae0a7d47f2d_51 x
example : tests check_1ae0a7d47f2d_51 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae35a4a623b2
原文节选
第六十条（节选）　旗县级以上人民政府相关部门可以按照规定通过政府购买服务方式为高层次人才提供便利服务。
主体许可行为
-/
def check_1ae0a7d47f2d_60 : Rule := ⟨.may, none, some "旗县级以上人民政府相关部门", "按照规定通过政府购买服务方式为高层次人才提供便利服务"⟩
theorem rule_1ae0a7d47f2d_60 (x : Request) :
    basis check_1ae0a7d47f2d_60 x = .allowed ↔ established check_1ae0a7d47f2d_60 x :=
  basis_iff check_1ae0a7d47f2d_60 x
example : tests check_1ae0a7d47f2d_60 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区人民代表大会代表视察办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e056b0cbb
原文节选
第十一条（节选）　代表在集中视察或者专题视察时，可以提出约见本级或者下级国家机关和有关单位负责人。
条件许可行为
-/
def check_353ec9772371_11 : Rule := ⟨.may, some "代表在集中视察或者专题视察时", none, "提出约见本级或者下级国家机关和有关单位负责人"⟩
theorem rule_353ec9772371_11 (x : Request) :
    basis check_353ec9772371_11 x = .allowed ↔ established check_353ec9772371_11 x :=
  basis_iff check_353ec9772371_11 x
example : tests check_353ec9772371_11 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f0f209a70ef
原文节选
第十三条（节选）　对不符合议案基本要求的，大会秘书处或者常务委员会代表工作委员会可以建议提案人进行修改、完善或者改作代表建议、批评和意见提出。
条件许可行为
-/
def check_6e1a6b7767d7_13 : Rule := ⟨.may, some "对不符合议案基本要求的", some "大会秘书处或者常务委员会代表工作委员会", "建议提案人进行修改、完善或者改作代表建议、批评和意见提出"⟩
theorem rule_6e1a6b7767d7_13 (x : Request) :
    basis check_6e1a6b7767d7_13 x = .allowed ↔ established check_6e1a6b7767d7_13 x :=
  basis_iff check_6e1a6b7767d7_13 x
example : tests check_6e1a6b7767d7_13 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f0f209a70ef
原文节选
第三十四条（节选）　开展执法检查等监督工作时，可以邀请提出相关议案的代表参加。
条件许可行为
-/
def check_6e1a6b7767d7_34 : Rule := ⟨.may, some "开展执法检查等监督工作时", none, "邀请提出相关议案的代表参加"⟩
theorem rule_6e1a6b7767d7_34 (x : Request) :
    basis check_6e1a6b7767d7_34 x = .allowed ↔ established check_6e1a6b7767d7_34 x :=
  basis_iff check_6e1a6b7767d7_34 x
example : tests check_6e1a6b7767d7_34 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7
原文节选
第八十一条（节选）　自治区人民代表大会专门委员会、常务委员会工作机构可以组织对有关地方性法规或者地方性法规中有关规定进行立法后评估。
主体许可行为
-/
def check_da16ed88b4cb_81 : Rule := ⟨.may, none, some "自治区人民代表大会专门委员会、常务委员会工作机构", "组织对有关地方性法规或者地方性法规中有关规定进行立法后评估"⟩
theorem rule_da16ed88b4cb_81 (x : Request) :
    basis check_da16ed88b4cb_81 x = .allowed ↔ established check_da16ed88b4cb_81 x :=
  basis_iff check_da16ed88b4cb_81 x
example : tests check_da16ed88b4cb_81 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会任免工作办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a299c090710d2
原文节选
第三十条（节选）　任免其他人员可以合并表决。
主体许可行为
-/
def check_297a9f0ac344_30 : Rule := ⟨.may, none, some "任免其他人员", "合并表决"⟩
theorem rule_297a9f0ac344_30 (x : Request) :
    basis check_297a9f0ac344_30 x = .allowed ↔ established check_297a9f0ac344_30 x :=
  basis_iff check_297a9f0ac344_30 x
example : tests check_297a9f0ac344_30 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a1fa41530b
原文节选
第三十五条（节选）　提质询案的常务委员会组成人员半数以上对受质询机关的答复仍有意见时，可以要求受质询机关再作答复。
条件许可行为
-/
def check_b034799a37f9_35 : Rule := ⟨.may, some "提质询案的常务委员会组成人员半数以上对受质询机关的答复仍有意见时", none, "要求受质询机关再作答复"⟩
theorem rule_b034799a37f9_35 (x : Request) :
    basis check_b034799a37f9_35 x = .allowed ↔ established check_b034799a37f9_35 x :=
  basis_iff check_b034799a37f9_35 x
example : tests check_b034799a37f9_35 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a1fa41530b
原文节选
第三十七条（节选）　经会议主持人许可的，可以适当延长发言时间。
条件许可行为
-/
def check_b034799a37f9_37 : Rule := ⟨.may, some "经会议主持人许可的", none, "适当延长发言时间"⟩
theorem rule_b034799a37f9_37 (x : Request) :
    basis check_b034799a37f9_37 x = .allowed ↔ established check_b034799a37f9_37 x :=
  basis_iff check_b034799a37f9_37 x
example : tests check_b034799a37f9_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会询问和质询的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e362e52267
原文节选
第八条（节选）　常务委员会组成人员对询问答复不满意的，可以要求受询问机关进一步答复。
条件许可行为
-/
def check_84ac6b8d23b8_8 : Rule := ⟨.may, some "常务委员会组成人员对询问答复不满意的", none, "要求受询问机关进一步答复"⟩
theorem rule_84ac6b8d23b8_8 (x : Request) :
    basis check_84ac6b8d23b8_8 x = .allowed ↔ established check_84ac6b8d23b8_8 x :=
  basis_iff check_84ac6b8d23b8_8 x
example : tests check_84ac6b8d23b8_8 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会询问和质询的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e362e52267
原文节选
第十条（节选）　常务委员会组成人员和列席会议的自治区人大代表可以提出询问。
主体许可行为
-/
def check_84ac6b8d23b8_10 : Rule := ⟨.may, none, some "常务委员会组成人员和列席会议的自治区人大代表", "提出询问"⟩
theorem rule_84ac6b8d23b8_10 (x : Request) :
    basis check_84ac6b8d23b8_10 x = .allowed ↔ established check_84ac6b8d23b8_10 x :=
  basis_iff check_84ac6b8d23b8_10 x
example : tests check_84ac6b8d23b8_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814ca07ace62c1
原文节选
第六十八条（节选）　调查委员会可以聘请有关专家参加调查工作。
主体许可行为
-/
def check_f3c0ede61e6b_68 : Rule := ⟨.may, none, some "调查委员会", "聘请有关专家参加调查工作"⟩
theorem rule_f3c0ede61e6b_68 (x : Request) :
    basis check_f3c0ede61e6b_68 x = .allowed ↔ established check_f3c0ede61e6b_68 x :=
  basis_iff check_f3c0ede61e6b_68 x
example : tests check_f3c0ede61e6b_68 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01641c6bb8da7357
原文节选
第八条（节选）　任何单位和个人有权对侵害企业国有资产和国家出资企业合法权益的行为进行检举和控告。
主体权利行使
-/
def check_f2e590ff8ada_8 : Rule := ⟨.right, none, some "任何单位和个人", "对侵害企业国有资产和国家出资企业合法权益的行为进行检举和控告"⟩
theorem rule_f2e590ff8ada_8 (x : Request) :
    basis check_f2e590ff8ada_8 x = .entitled ↔ established check_f2e590ff8ada_8 x :=
  basis_iff check_f2e590ff8ada_8 x
example : tests check_f2e590ff8ada_8 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad94578a1d80
原文节选
第四条（节选）　企业职工可以通过网络或者信息化渠道参与民主管理。
主体许可行为
-/
def check_29dc5e47fe27_4 : Rule := ⟨.may, none, some "企业职工", "通过网络或者信息化渠道参与民主管理"⟩
theorem rule_29dc5e47fe27_4 (x : Request) :
    basis check_29dc5e47fe27_4 x = .allowed ↔ established check_29dc5e47fe27_4 x :=
  basis_iff check_29dc5e47fe27_4 x
example : tests check_29dc5e47fe27_4 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad94578a1d80
原文节选
第九条（节选）　企业可以根据职工人数确定召开职工代表大会或者职工大会。
主体许可行为
-/
def check_29dc5e47fe27_9 : Rule := ⟨.may, none, some "企业", "根据职工人数确定召开职工代表大会或者职工大会"⟩
theorem rule_29dc5e47fe27_9 (x : Request) :
    basis check_29dc5e47fe27_9 x = .allowed ↔ established check_29dc5e47fe27_9 x :=
  basis_iff check_29dc5e47fe27_9 x
example : tests check_29dc5e47fe27_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ef07720d1284
原文节选
第二十九条（节选）　区外、境外单位和个人携带科技成果在自治区实施转化的，可以享受自治区科技成果转化的优惠政策。
条件许可行为
-/
def check_f430d07044b0_29 : Rule := ⟨.may, some "区外、境外单位和个人携带科技成果在自治区实施转化的", none, "享受自治区科技成果转化的优惠政策"⟩
theorem rule_f430d07044b0_29 (x : Request) :
    basis check_f430d07044b0_29 x = .allowed ↔ established check_f430d07044b0_29 x :=
  basis_iff check_f430d07044b0_29 x
example : tests check_f430d07044b0_29 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区保障农民工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cb844a3495e
原文节选
第四十二条（节选）　对行政部门、相关行业主管部门和其他有关部门不依法履职的，人民检察院可以依法督促纠正。
条件许可行为
-/
def check_fc13c1e6f29c_42 : Rule := ⟨.may, some "对行政部门、相关行业主管部门和其他有关部门不依法履职的", some "人民检察院", "依法督促纠正"⟩
theorem rule_fc13c1e6f29c_42 (x : Request) :
    basis check_fc13c1e6f29c_42 x = .allowed ↔ established check_fc13c1e6f29c_42 x :=
  basis_iff check_fc13c1e6f29c_42 x
example : tests check_fc13c1e6f29c_42 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区公共信用信息管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b76fc4fed1e28
原文节选
第十八条（节选）　国家机关、法律法规授权的具有管理公共事务职能的组织在依法履行职责过程中使用公共信用信息的，可以以政务信息共享的方式获取。
条件许可行为
-/
def check_d3c87271b1e8_18 : Rule := ⟨.may, some "国家机关、法律法规授权的具有管理公共事务职能的组织在依法履行职责过程中使用公共信用信息的", none, "以政务信息共享的方式获取"⟩
theorem rule_d3c87271b1e8_18 (x : Request) :
    basis check_d3c87271b1e8_18 x = .allowed ↔ established check_d3c87271b1e8_18 x :=
  basis_iff check_d3c87271b1e8_18 x
example : tests check_d3c87271b1e8_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360c3e382e43
原文节选
第三十二条（节选）　辅警因预防和制止犯罪行为、抢险救灾、保护国家财产和人民生命财产安全、处置突发事件致残的，可以参照因公致残人民警察享受抚恤待遇；
条件许可行为
-/
def check_44d81e1be872_32 : Rule := ⟨.may, some "辅警因预防和制止犯罪行为、抢险救灾、保护国家财产和人民生命财产安全、处置突发事件致残的", none, "参照因公致残人民警察享受抚恤待遇"⟩
theorem rule_44d81e1be872_32 (x : Request) :
    basis check_44d81e1be872_32 x = .allowed ↔ established check_44d81e1be872_32 x :=
  basis_iff check_44d81e1be872_32 x
example : tests check_44d81e1be872_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f16bb54755f
原文节选
第四十四条（节选）　交通运输主管部门在调查处理时，可以要求责任人将其机动车停放在指定地点；
条件许可行为
-/
def check_4efbf2d4673e_44 : Rule := ⟨.may, some "交通运输主管部门在调查处理时", none, "要求责任人将其机动车停放在指定地点"⟩
theorem rule_4efbf2d4673e_44 (x : Request) :
    basis check_4efbf2d4673e_44 x = .allowed ↔ established check_4efbf2d4673e_44 x :=
  basis_iff check_4efbf2d4673e_44 x
example : tests check_4efbf2d4673e_44 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9433ccb53223
原文节选
第五十八条（节选）　养老机构投保责任保险的，可以获得相应的补贴。
条件许可行为
-/
def check_91f81fe3da07_58 : Rule := ⟨.may, some "养老机构投保责任保险的", none, "获得相应的补贴"⟩
theorem rule_91f81fe3da07_58 (x : Request) :
    basis check_91f81fe3da07_58 x = .allowed ↔ established check_91f81fe3da07_58 x :=
  basis_iff check_91f81fe3da07_58 x
example : tests check_91f81fe3da07_58 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cc1059c499b
原文节选
第二十九条（节选）　经认证合格的，可以在包装上使用认证标识。
条件许可行为
-/
def check_f5708e579131_29 : Rule := ⟨.may, some "经认证合格的", none, "在包装上使用认证标识"⟩
theorem rule_f5708e579131_29 (x : Request) :
    basis check_f5708e579131_29 x = .allowed ↔ established check_f5708e579131_29 x :=
  basis_iff check_f5708e579131_29 x
example : tests check_f5708e579131_29 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6d81807aa
原文节选
第二十五条（节选）　用人单位逾期不履行劳动保障行政部门依法作出的责令支付劳动者工资报酬、经济补偿金、赔偿金或者征缴社会保险费等行政处理决定的，劳动保障行政部门可以依法申请人民法院强制执行。
条件许可行为
-/
def check_84d842b52e57_25 : Rule := ⟨.may, some "用人单位逾期不履行劳动保障行政部门依法作出的责令支付劳动者工资报酬、经济补偿金、赔偿金或者征缴社会保险费等行政处理决定的", some "劳动保障行政部门", "依法申请人民法院强制执行"⟩
theorem rule_84d842b52e57_25 (x : Request) :
    basis check_84d842b52e57_25 x = .allowed ↔ established check_84d842b52e57_25 x :=
  basis_iff check_84d842b52e57_25 x
example : tests check_84d842b52e57_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bb159e07038e
原文节选
第三十条（节选）　当事人遭受家庭暴力或者面临家庭暴力现实危险的，可以依法向人民法院申请人身安全保护令。
条件许可行为
-/
def check_ac0b4c0a419e_30 : Rule := ⟨.may, some "当事人遭受家庭暴力或者面临家庭暴力现实危险的", none, "依法向人民法院申请人身安全保护令"⟩
theorem rule_ac0b4c0a419e_30 (x : Request) :
    basis check_ac0b4c0a419e_30 x = .allowed ↔ established check_ac0b4c0a419e_30 x :=
  basis_iff check_ac0b4c0a419e_30 x
example : tests check_ac0b4c0a419e_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019544cc789d02cf
原文节选
第四十九条（节选）　司法鉴定利害关系人发现司法鉴定机构、司法鉴定人有违法违规行为的，有权向自治区人民政府司法行政部门、司法鉴定协会和盟行政公署、设区的市人民政府司法行政部门、司法鉴定协会举报。
条件权利行使
-/
def check_0db48b5bed72_49 : Rule := ⟨.right, some "司法鉴定利害关系人发现司法鉴定机构、司法鉴定人有违法违规行为的", none, "向自治区人民政府司法行政部门、司法鉴定协会和盟行政公署、设区的市人民政府司法行政部门、司法鉴定协会举报"⟩
theorem rule_0db48b5bed72_49 (x : Request) :
    basis check_0db48b5bed72_49 x = .entitled ↔ established check_0db48b5bed72_49 x :=
  basis_iff check_0db48b5bed72_49 x
example : tests check_0db48b5bed72_49 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019544cc789d02cf
原文节选
第五十六条（节选）　其所在的司法鉴定机构承担赔偿责任后，可以依法向有过错行为的司法鉴定人追偿。
条件许可行为
-/
def check_0db48b5bed72_56 : Rule := ⟨.may, some "其所在的司法鉴定机构承担赔偿责任后", none, "依法向有过错行为的司法鉴定人追偿"⟩
theorem rule_0db48b5bed72_56 (x : Request) :
    basis check_0db48b5bed72_56 x = .allowed ↔ established check_0db48b5bed72_56 x :=
  basis_iff check_0db48b5bed72_56 x
example : tests check_0db48b5bed72_56 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区各级人民代表大会常务委员会执法检查的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1919e112e
原文节选
第二十一条（节选）　常务委员会可以委托本级人民代表大会有关专门委员会或者常务委员会有关工作机构组织跟踪检查。
主体许可行为
-/
def check_1c0ce60d7837_21 : Rule := ⟨.may, none, some "常务委员会", "委托本级人民代表大会有关专门委员会或者常务委员会有关工作机构组织跟踪检查"⟩
theorem rule_1c0ce60d7837_21 (x : Request) :
    basis check_1c0ce60d7837_21 x = .allowed ↔ established check_1c0ce60d7837_21 x :=
  basis_iff check_1c0ce60d7837_21 x
example : tests check_1c0ce60d7837_21 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190912c3b6302ae
原文节选
第四十条（节选）　旗县级以上人民代表大会常务委员会对规范性文件的主动审查工作结束后，备案审查工作机构可以通过备案审查信息平台向制定机关反馈审查结果。
条件许可行为
-/
def check_db7642a8880c_40 : Rule := ⟨.may, some "旗县级以上人民代表大会常务委员会对规范性文件的主动审查工作结束后", some "备案审查工作机构", "通过备案审查信息平台向制定机关反馈审查结果"⟩
theorem rule_db7642a8880c_40 (x : Request) :
    basis check_db7642a8880c_40 x = .allowed ↔ established check_db7642a8880c_40 x :=
  basis_iff check_db7642a8880c_40 x
example : tests check_db7642a8880c_40 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a299addfc73ef
原文节选
第六条（节选）　旅居国外的中华人民共和国公民在旗县级以下人民代表大会代表选举期间在国内的，可以参加原籍地或者出国前居住地的选举。
条件许可行为
-/
def check_7af522fa468a_6 : Rule := ⟨.may, some "旅居国外的中华人民共和国公民在旗县级以下人民代表大会代表选举期间在国内的", none, "参加原籍地或者出国前居住地的选举"⟩
theorem rule_7af522fa468a_6 (x : Request) :
    basis check_7af522fa468a_6 x = .allowed ↔ established check_7af522fa468a_6 x :=
  basis_iff check_7af522fa468a_6 x
example : tests check_7af522fa468a_6 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a299addfc73ef
原文节选
第四十二条（节选）　选民如果是文盲或者因残疾不能写选票的，可以委托他信任的人代写。
条件许可行为
-/
def check_7af522fa468a_42 : Rule := ⟨.may, some "选民如果是文盲或者因残疾不能写选票的", none, "委托他信任的人代写"⟩
theorem rule_7af522fa468a_42 (x : Request) :
    basis check_7af522fa468a_42 x = .allowed ↔ established check_7af522fa468a_42 x :=
  basis_iff check_7af522fa468a_42 x
example : tests check_7af522fa468a_42 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee9fce2e6d
原文节选
第五条（节选）　房屋征收部门可以依法委托房屋征收实施单位承担房屋征收与补偿的具体工作。
主体许可行为
-/
def check_ffa789dfe62e_5 : Rule := ⟨.may, none, some "房屋征收部门", "依法委托房屋征收实施单位承担房屋征收与补偿的具体工作"⟩
theorem rule_ffa789dfe62e_5 (x : Request) :
    basis check_ffa789dfe62e_5 x = .allowed ↔ established check_ffa789dfe62e_5 x :=
  basis_iff check_ffa789dfe62e_5 x
example : tests check_ffa789dfe62e_5 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee9fce2e6d
原文节选
第二十六条（节选）　被征收人有异议的，可以委托房地产价格评估机构对被征收房屋的价值进行评估。
条件许可行为
-/
def check_ffa789dfe62e_26 : Rule := ⟨.may, some "被征收人有异议的", none, "委托房地产价格评估机构对被征收房屋的价值进行评估"⟩
theorem rule_ffa789dfe62e_26 (x : Request) :
    basis check_ffa789dfe62e_26 x = .allowed ↔ established check_ffa789dfe62e_26 x :=
  basis_iff check_ffa789dfe62e_26 x
example : tests check_ffa789dfe62e_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b531d4f42022f
原文节选
第二十条（节选）　自治区人民政府地方金融监督管理部门、地方金融工作机构可以根据监督管理需要委托律师事务所、会计师事务所等第三方机构开展专项审计、评估等工作。
主体许可行为
-/
def check_a9879d8c88d0_20 : Rule := ⟨.may, none, some "自治区人民政府地方金融监督管理部门、地方金融工作机构", "根据监督管理需要委托律师事务所、会计师事务所等第三方机构开展专项审计、评估等工作"⟩
theorem rule_a9879d8c88d0_20 (x : Request) :
    basis check_a9879d8c88d0_20 x = .allowed ↔ established check_a9879d8c88d0_20 x :=
  basis_iff check_a9879d8c88d0_20 x
example : tests check_a9879d8c88d0_20 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9438a354323e
原文节选
第二十九条（节选）　生活垃圾收集、运输单位发现交付的生活垃圾不符合分类要求的，有权要求生活垃圾分类投放管理责任人改正；
条件权利行使
-/
def check_e14b1fca1121_29 : Rule := ⟨.right, some "生活垃圾收集、运输单位发现交付的生活垃圾不符合分类要求的", none, "要求生活垃圾分类投放管理责任人改正"⟩
theorem rule_e14b1fca1121_29 (x : Request) :
    basis check_e14b1fca1121_29 x = .entitled ↔ established check_e14b1fca1121_29 x :=
  basis_iff check_e14b1fca1121_29 x
example : tests check_e14b1fca1121_29 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed9d99dc02c6
原文节选
第十九条（节选）　城市、旗县人民政府城乡规划主管部门和镇人民政府可以组织编制重要地块的修建性详细规划、城市设计；
主体许可行为
-/
def check_cb61adabdd67_19 : Rule := ⟨.may, none, some "城市、旗县人民政府城乡规划主管部门和镇人民政府", "组织编制重要地块的修建性详细规划、城市设计"⟩
theorem rule_cb61adabdd67_19 (x : Request) :
    basis check_cb61adabdd67_19 x = .allowed ↔ established check_cb61adabdd67_19 x :=
  basis_iff check_cb61adabdd67_19 x
example : tests check_cb61adabdd67_19 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed9d99dc02c6
原文节选
第二十五条（节选）　任何单位和个人可以依法查询经批准公布的城乡规划。
主体许可行为
-/
def check_cb61adabdd67_25 : Rule := ⟨.may, none, some "任何单位和个人", "依法查询经批准公布的城乡规划"⟩
theorem rule_cb61adabdd67_25 (x : Request) :
    basis check_cb61adabdd67_25 x = .allowed ↔ established check_cb61adabdd67_25 x :=
  basis_iff check_cb61adabdd67_25 x
example : tests check_cb61adabdd67_25 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420b402a3231
原文节选
第十五条（节选）　出让合同约定的动工开发期限满一年未动工开发的，可以征收相当于土地使用权出让金百分之二十以下的土地闲置费；
条件许可行为
-/
def check_d7887108c40f_15 : Rule := ⟨.may, some "出让合同约定的动工开发期限满一年未动工开发的", none, "征收相当于土地使用权出让金百分之二十以下的土地闲置费"⟩
theorem rule_d7887108c40f_15 (x : Request) :
    basis check_d7887108c40f_15 x = .allowed ↔ established check_d7887108c40f_15 x :=
  basis_iff check_d7887108c40f_15 x
example : tests check_d7887108c40f_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区城镇基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3f2eb22f8
原文节选
第十一条（节选）　城镇各类全日制学校在校学生、学龄前儿童、非从业城镇常住居民可以参加城镇居民基本医疗保险。
主体许可行为
-/
def check_0900a18a86fb_11 : Rule := ⟨.may, none, some "城镇各类全日制学校在校学生、学龄前儿童、非从业城镇常住居民", "参加城镇居民基本医疗保险"⟩
theorem rule_0900a18a86fb_11 (x : Request) :
    basis check_0900a18a86fb_11 x = .allowed ↔ established check_0900a18a86fb_11 x :=
  basis_iff check_0900a18a86fb_11 x
example : tests check_0900a18a86fb_11 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区城镇基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3f2eb22f8
原文节选
第三十条（节选）　城镇基本医疗保险基金先行支付后，有权依法向第三人追偿。
条件权利行使
-/
def check_0900a18a86fb_30 : Rule := ⟨.right, some "城镇基本医疗保险基金先行支付后", none, "依法向第三人追偿"⟩
theorem rule_0900a18a86fb_30 (x : Request) :
    basis check_0900a18a86fb_30 x = .entitled ↔ established check_0900a18a86fb_30 x :=
  basis_iff check_0900a18a86fb_30 x
example : tests check_0900a18a86fb_30 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51dc9a756fe3
原文节选
第四十二条（节选）　因树木生长严重影响管线、交通设施等公共设施安全的，管线或者交通设施管理单位可以向树木管理单位提出修剪请求。
条件许可行为
-/
def check_06852a159302_42 : Rule := ⟨.may, some "因树木生长严重影响管线、交通设施等公共设施安全的", some "管线或者交通设施管理单位", "向树木管理单位提出修剪请求"⟩
theorem rule_06852a159302_42 (x : Request) :
    basis check_06852a159302_42 x = .allowed ↔ established check_06852a159302_42 x :=
  basis_iff check_06852a159302_42 x
example : tests check_06852a159302_42 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056af25df73ae
原文节选
第十三条（节选）　公民、法人和其他组织有权对污染大气环境的行为和大气污染监督管理部门及其工作人员不依法履行职责的行为进行举报。
主体权利行使
-/
def check_d4b55fb3a4a9_13 : Rule := ⟨.right, none, some "公民、法人和其他组织", "对污染大气环境的行为和大气污染监督管理部门及其工作人员不依法履行职责的行为进行举报"⟩
theorem rule_d4b55fb3a4a9_13 (x : Request) :
    basis check_d4b55fb3a4a9_13 x = .entitled ↔ established check_d4b55fb3a4a9_13 x :=
  basis_iff check_d4b55fb3a4a9_13 x
example : tests check_d4b55fb3a4a9_13 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056af25df73ae
原文节选
第三十三条（节选）　盟行政公署、设区的市以上人民政府生态环境主管部门可以在机动车集中停放地、维修地和重型汽车使用地对在用机动车的大气污染物排放状况、排放控制系统运行情况进行监督抽测；
主体许可行为
-/
def check_d4b55fb3a4a9_33 : Rule := ⟨.may, none, some "盟行政公署、设区的市以上人民政府生态环境主管部门", "在机动车集中停放地、维修地和重型汽车使用地对在用机动车的大气污染物排放状况、排放控制系统运行情况进行监督抽测"⟩
theorem rule_d4b55fb3a4a9_33 (x : Request) :
    basis check_d4b55fb3a4a9_33 x = .allowed ↔ established check_d4b55fb3a4a9_33 x :=
  basis_iff check_d4b55fb3a4a9_33 x
example : tests check_d4b55fb3a4a9_33 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区大青山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8c4c7c82207
原文节选
第二十一条（节选）　因保护国家和自治区重点保护野生动物受到损失的，可以向所在地人民政府林业草原行政主管部门提出补偿要求。
条件许可行为
-/
def check_f312c8f03281_21 : Rule := ⟨.may, some "因保护国家和自治区重点保护野生动物受到损失的", none, "向所在地人民政府林业草原行政主管部门提出补偿要求"⟩
theorem rule_f312c8f03281_21 (x : Request) :
    basis check_f312c8f03281_21 x = .allowed ↔ established check_f312c8f03281_21 x :=
  basis_iff check_f312c8f03281_21 x
example : tests check_f312c8f03281_21 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区奶业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae178e962223
原文节选
第三十九条（节选）　乳制品生产者使用国有建设用地的，可以在不低于国家工业用地最低价标准前提下确定出让底价。
条件许可行为
-/
def check_2c16d4a8301a_39 : Rule := ⟨.may, some "乳制品生产者使用国有建设用地的", none, "在不低于国家工业用地最低价标准前提下确定出让底价"⟩
theorem rule_2c16d4a8301a_39 (x : Request) :
    basis check_2c16d4a8301a_39 x = .allowed ↔ established check_2c16d4a8301a_39 x :=
  basis_iff check_2c16d4a8301a_39 x
example : tests check_2c16d4a8301a_39 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国乡村振兴促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad894f881cb5
原文节选
第十六条（节选）　农村牧区集体经济组织可以探索通过资源发包、物业出租、居间服务、经营性财产参股等多样化途径发展新型农村牧区集体经济。
主体许可行为
-/
def check_fdeaff023468_16 : Rule := ⟨.may, none, some "农村牧区集体经济组织", "探索通过资源发包、物业出租、居间服务、经营性财产参股等多样化途径发展新型农村牧区集体经济"⟩
theorem rule_fdeaff023468_16 (x : Request) :
    basis check_fdeaff023468_16 x = .allowed ↔ established check_fdeaff023468_16 x :=
  basis_iff check_fdeaff023468_16 x
example : tests check_fdeaff023468_16 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b50d745121d92
原文节选
第四十条（节选）　对人民防空主管部门行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_1ea174deb3c7_40 : Rule := ⟨.may, some "对人民防空主管部门行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_1ea174deb3c7_40 (x : Request) :
    basis check_1ea174deb3c7_40 x = .allowed ↔ established check_1ea174deb3c7_40 x :=
  basis_iff check_1ea174deb3c7_40 x
example : tests check_1ea174deb3c7_40 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35b1dc051082
原文节选
第十七条（节选）　表示反对的，可以另选他人。
条件许可行为
-/
def check_527de15b9cc5_17 : Rule := ⟨.may, some "表示反对的", none, "另选他人"⟩
theorem rule_527de15b9cc5_17 (x : Request) :
    basis check_527de15b9cc5_17 x = .allowed ↔ established check_527de15b9cc5_17 x :=
  basis_iff check_527de15b9cc5_17 x
example : tests check_527de15b9cc5_17 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35b1dc051082
原文节选
第十八条（节选）　代表在审议议案和报告时，有权向本级有关国家机关提出询问。
条件权利行使
-/
def check_527de15b9cc5_18 : Rule := ⟨.right, some "代表在审议议案和报告时", none, "向本级有关国家机关提出询问"⟩
theorem rule_527de15b9cc5_18 (x : Request) :
    basis check_527de15b9cc5_18 x = .entitled ↔ established check_527de15b9cc5_18 x :=
  basis_iff check_527de15b9cc5_18 x
example : tests check_527de15b9cc5_18 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35b1dc051082
原文节选
第十九条（节选）　提出质询案的代表半数以上对答复不满意的，可以要求受质询机关再作答复。
条件许可行为
-/
def check_527de15b9cc5_19 : Rule := ⟨.may, some "提出质询案的代表半数以上对答复不满意的", none, "要求受质询机关再作答复"⟩
theorem rule_527de15b9cc5_19 (x : Request) :
    basis check_527de15b9cc5_19 x = .allowed ↔ established check_527de15b9cc5_19 x :=
  basis_iff check_527de15b9cc5_19 x
example : tests check_527de15b9cc5_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35b1dc051082
原文节选
第二十三条（节选）　代表有权向本级人民代表大会提出对各方面工作的建议、批评和意见。
主体权利行使
-/
def check_527de15b9cc5_23 : Rule := ⟨.right, none, some "代表", "向本级人民代表大会提出对各方面工作的建议、批评和意见"⟩
theorem rule_527de15b9cc5_23 (x : Request) :
    basis check_527de15b9cc5_23 x = .entitled ↔ established check_527de15b9cc5_23 x :=
  basis_iff check_527de15b9cc5_23 x
example : tests check_527de15b9cc5_23 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35b1dc051082
原文节选
第三十一条（节选）　代表可以持代表证就地进行视察。
主体许可行为
-/
def check_527de15b9cc5_31 : Rule := ⟨.may, none, some "代表", "持代表证就地进行视察"⟩
theorem rule_527de15b9cc5_31 (x : Request) :
    basis check_527de15b9cc5_31 x = .allowed ↔ established check_527de15b9cc5_31 x :=
  basis_iff check_527de15b9cc5_31 x
example : tests check_527de15b9cc5_31 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35b1dc051082
原文节选
第三十四条（节选）　自治区各级人民代表大会代表有权依照法律规定的程序提议临时召集本级人民代表大会会议。
主体权利行使
-/
def check_527de15b9cc5_34 : Rule := ⟨.right, none, some "自治区各级人民代表大会代表", "依照法律规定的程序提议临时召集本级人民代表大会会议"⟩
theorem rule_527de15b9cc5_34 (x : Request) :
    basis check_527de15b9cc5_34 x = .entitled ↔ established check_527de15b9cc5_34 x :=
  basis_iff check_527de15b9cc5_34 x
example : tests check_527de15b9cc5_34 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35b1dc051082
原文节选
第三十六条（节选）　旗、县、自治旗、不设区的市、市辖区的人民代表大会代表可以列席原选区所在的苏木、乡、民族乡、镇的人民代表大会会议。
主体许可行为
-/
def check_527de15b9cc5_36 : Rule := ⟨.may, none, some "旗、县、自治旗、不设区的市、市辖区的人民代表大会代表", "列席原选区所在的苏木、乡、民族乡、镇的人民代表大会会议"⟩
theorem rule_527de15b9cc5_36 (x : Request) :
    basis check_527de15b9cc5_36 x = .allowed ↔ established check_527de15b9cc5_36 x :=
  basis_iff check_527de15b9cc5_36 x
example : tests check_527de15b9cc5_36 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35b1dc051082
原文节选
第三十八条（节选）　代表在本级人民代表大会闭会期间，有权向本级人民代表大会常务委员会或者苏木、乡、民族乡、镇的人民代表大会主席团提出对各方面工作的建议、批评和意见。
条件权利行使
-/
def check_527de15b9cc5_38 : Rule := ⟨.right, some "代表在本级人民代表大会闭会期间", none, "向本级人民代表大会常务委员会或者苏木、乡、民族乡、镇的人民代表大会主席团提出对各方面工作的建议、批评和意见"⟩
theorem rule_527de15b9cc5_38 (x : Request) :
    basis check_527de15b9cc5_38 x = .entitled ↔ established check_527de15b9cc5_38 x :=
  basis_iff check_527de15b9cc5_38 x
example : tests check_527de15b9cc5_38 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35b1dc051082
原文节选
第五十五条（节选）　对办理不当、代表不满意的，可以责成承办单位重新办理。
条件许可行为
-/
def check_527de15b9cc5_55 : Rule := ⟨.may, some "对办理不当、代表不满意的", none, "责成承办单位重新办理"⟩
theorem rule_527de15b9cc5_55 (x : Request) :
    basis check_527de15b9cc5_55 x = .allowed ↔ established check_527de15b9cc5_55 x :=
  basis_iff check_527de15b9cc5_55 x
example : tests check_527de15b9cc5_55 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35b1dc051082
原文节选
第六十四条（节选）　选民或者选举单位有权依法罢免自己选出的代表。
主体权利行使
-/
def check_527de15b9cc5_64 : Rule := ⟨.right, none, some "选民或者选举单位", "依法罢免自己选出的代表"⟩
theorem rule_527de15b9cc5_64 (x : Request) :
    basis check_527de15b9cc5_64 x = .entitled ↔ established check_527de15b9cc5_64 x :=
  basis_iff check_527de15b9cc5_64 x
example : tests check_527de15b9cc5_64 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534c10c693d8d
原文节选
第二十八条（节选）　当事人可以向登记机构申请登记；
主体许可行为
-/
def check_b4e427d19eb2_28 : Rule := ⟨.may, none, some "当事人", "向登记机构申请登记"⟩
theorem rule_b4e427d19eb2_28 (x : Request) :
    basis check_b4e427d19eb2_28 x = .allowed ↔ established check_b4e427d19eb2_28 x :=
  basis_iff check_b4e427d19eb2_28 x
example : tests check_b4e427d19eb2_28 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534c10c693d8d
原文节选
第三十一条（节选）　土地承包经营权互换、转让的，当事人可以向登记机构申请登记。
条件许可行为
-/
def check_b4e427d19eb2_31 : Rule := ⟨.may, some "土地承包经营权互换、转让的", some "当事人", "向登记机构申请登记"⟩
theorem rule_b4e427d19eb2_31 (x : Request) :
    basis check_b4e427d19eb2_31 x = .allowed ↔ established check_b4e427d19eb2_31 x :=
  basis_iff check_b4e427d19eb2_31 x
example : tests check_b4e427d19eb2_31 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534c10c693d8d
原文节选
第三十四条（节选）　承包方有权查阅、复印与其承包地相关的土地承包经营权证登记簿和其他登记资料。
主体权利行使
-/
def check_b4e427d19eb2_34 : Rule := ⟨.right, none, some "承包方", "查阅、复印与其承包地相关的土地承包经营权证登记簿和其他登记资料"⟩
theorem rule_b4e427d19eb2_34 (x : Request) :
    basis check_b4e427d19eb2_34 x = .entitled ↔ established check_b4e427d19eb2_34 x :=
  basis_iff check_b4e427d19eb2_34 x
example : tests check_b4e427d19eb2_34 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534c10c693d8d
原文节选
第四十五条（节选）　自治区人民政府可以根据国家有关法律、法规和本办法作出具体规定。
主体许可行为
-/
def check_b4e427d19eb2_45 : Rule := ⟨.may, none, some "自治区人民政府", "根据国家有关法律、法规和本办法作出具体规定"⟩
theorem rule_b4e427d19eb2_45 (x : Request) :
    basis check_b4e427d19eb2_45 x = .allowed ↔ established check_b4e427d19eb2_45 x :=
  basis_iff check_b4e427d19eb2_45 x
example : tests check_b4e427d19eb2_45 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009256412e09
原文节选
第十一条（节选）　城市、旗县人民政府自然资源主管部门可以组织编制重要地块的城市设计；
主体许可行为
-/
def check_6e04ed47fe64_11 : Rule := ⟨.may, none, some "城市、旗县人民政府自然资源主管部门", "组织编制重要地块的城市设计"⟩
theorem rule_6e04ed47fe64_11 (x : Request) :
    basis check_6e04ed47fe64_11 x = .allowed ↔ established check_6e04ed47fe64_11 x :=
  basis_iff check_6e04ed47fe64_11 x
example : tests check_6e04ed47fe64_11 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819073506301913606664b5e98
原文节选
第十四条（节选）　妇女和妇女组织有权向各级国家机关提出妇女权益保障方面的意见和建议。
主体权利行使
-/
def check_f4b089e6a679_14 : Rule := ⟨.right, none, some "妇女和妇女组织", "向各级国家机关提出妇女权益保障方面的意见和建议"⟩
theorem rule_f4b089e6a679_14 (x : Request) :
    basis check_f4b089e6a679_14 x = .entitled ↔ established check_f4b089e6a679_14 x :=
  basis_iff check_f4b089e6a679_14 x
example : tests check_f4b089e6a679_14 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819073506301913606664b5e98
原文节选
第四十条（节选）　女职工在孕期或者哺乳期不适应原工作岗位的，可以在该期间与用人单位协商改善工作条件、调整工作岗位或者采用弹性工作时间、居家办公等灵活的工作安排。
条件许可行为
-/
def check_f4b089e6a679_40 : Rule := ⟨.may, some "女职工在孕期或者哺乳期不适应原工作岗位的", none, "在该期间与用人单位协商改善工作条件、调整工作岗位或者采用弹性工作时间、居家办公等灵活的工作安排"⟩
theorem rule_f4b089e6a679_40 (x : Request) :
    basis check_f4b089e6a679_40 x = .allowed ↔ established check_f4b089e6a679_40 x :=
  basis_iff check_f4b089e6a679_40 x
example : tests check_f4b089e6a679_40 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819073506301913606664b5e98
原文节选
第五十六条（节选）　女方因抚育子女、照料老人、协助男方工作等负担较多义务的，有权在离婚时要求男方予以补偿。
条件权利行使
-/
def check_f4b089e6a679_56 : Rule := ⟨.right, some "女方因抚育子女、照料老人、协助男方工作等负担较多义务的", none, "在离婚时要求男方予以补偿"⟩
theorem rule_f4b089e6a679_56 (x : Request) :
    basis check_f4b089e6a679_56 x = .entitled ↔ established check_f4b089e6a679_56 x :=
  basis_iff check_f4b089e6a679_56 x
example : tests check_f4b089e6a679_56 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819073506301913606664b5e98
原文节选
第六十五条（节选）　符合法定情形的，检察机关可以依法提起公益诉讼。
条件许可行为
-/
def check_f4b089e6a679_65 : Rule := ⟨.may, some "符合法定情形的", some "检察机关", "依法提起公益诉讼"⟩
theorem rule_f4b089e6a679_65 (x : Request) :
    basis check_f4b089e6a679_65 x = .allowed ↔ established check_f4b089e6a679_65 x :=
  basis_iff check_f4b089e6a679_65 x
example : tests check_f4b089e6a679_65 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019136090fa97733
原文节选
第四十一条（节选）　拒不执行支付令的，可以依法申请人民法院强制执行。
条件许可行为
-/
def check_f543a1a9dfc6_41 : Rule := ⟨.may, some "拒不执行支付令的", none, "依法申请人民法院强制执行"⟩
theorem rule_f543a1a9dfc6_41 (x : Request) :
    basis check_f543a1a9dfc6_41 x = .allowed ↔ established check_f543a1a9dfc6_41 x :=
  basis_iff check_f543a1a9dfc6_41 x
example : tests check_f543a1a9dfc6_41 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad8e80f715d2
原文节选
第十五条（节选）　旗县级或者苏木乡镇人民政府可以聘用护林员。
主体许可行为
-/
def check_b5fc6387a56f_15 : Rule := ⟨.may, none, some "旗县级或者苏木乡镇人民政府", "聘用护林员"⟩
theorem rule_b5fc6387a56f_15 (x : Request) :
    basis check_b5fc6387a56f_15 x = .allowed ↔ established check_b5fc6387a56f_15 x :=
  basis_iff check_b5fc6387a56f_15 x
example : tests check_b5fc6387a56f_15 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b85ef202050
原文节选
第十条（节选）　未征得消费者同意而提供服务的，消费者可以拒付相关费用。
条件许可行为
-/
def check_ea70e8b522a3_10 : Rule := ⟨.may, some "未征得消费者同意而提供服务的", some "消费者", "拒付相关费用"⟩
theorem rule_ea70e8b522a3_10 (x : Request) :
    basis check_ea70e8b522a3_10 x = .allowed ↔ established check_ea70e8b522a3_10 x :=
  basis_iff check_ea70e8b522a3_10 x
example : tests check_ea70e8b522a3_10 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b85ef202050
原文节选
第十七条（节选）　对与消费者有重大利害关系的格式条款内容经营者没有显著说明或者提醒的，消费者可以主张该条款不成为合同的内容。
条件许可行为
-/
def check_ea70e8b522a3_17 : Rule := ⟨.may, some "对与消费者有重大利害关系的格式条款内容经营者没有显著说明或者提醒的", some "消费者", "主张该条款不成为合同的内容"⟩
theorem rule_ea70e8b522a3_17 (x : Request) :
    basis check_ea70e8b522a3_17 x = .allowed ↔ established check_ea70e8b522a3_17 x :=
  basis_iff check_ea70e8b522a3_17 x
example : tests check_ea70e8b522a3_17 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b48bd9422668a
原文节选
第十七条（节选）　获得国家无偿献血奉献奖、无偿捐献造血干细胞奖的个人可以凭相关证件在自治区行政区域内免费游览利用公共资源建设的景区；
主体许可行为
-/
def check_e00354ccbff2_17 : Rule := ⟨.may, none, some "获得国家无偿献血奉献奖、无偿捐献造血干细胞奖的个人", "凭相关证件在自治区行政区域内免费游览利用公共资源建设的景区"⟩
theorem rule_e00354ccbff2_17 (x : Request) :
    basis check_e00354ccbff2_17 x = .allowed ↔ established check_e00354ccbff2_17 x :=
  basis_iff check_e00354ccbff2_17 x
example : tests check_e00354ccbff2_17 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国行政复议法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909123cdf572f4
原文节选
第二十八条（节选）　申请人、第三人认为被申请人未履行或者未全面履行行政复议决定书、调解书的，可以向行政复议机关提出责令履行的书面申请。
条件许可行为
-/
def check_87f5d04844de_28 : Rule := ⟨.may, some "申请人、第三人认为被申请人未履行或者未全面履行行政复议决定书、调解书的", none, "向行政复议机关提出责令履行的书面申请"⟩
theorem rule_87f5d04844de_28 (x : Request) :
    basis check_87f5d04844de_28 x = .allowed ↔ established check_87f5d04844de_28 x :=
  basis_iff check_87f5d04844de_28 x
example : tests check_87f5d04844de_28 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed558eed7561e
原文节选
第十九条（节选）　公安机关交通管理部门可以利用交通技术监控设备收集、固定违法行为证据。
主体许可行为
-/
def check_01492ff1935c_19 : Rule := ⟨.may, none, some "公安机关交通管理部门", "利用交通技术监控设备收集、固定违法行为证据"⟩
theorem rule_01492ff1935c_19 (x : Request) :
    basis check_01492ff1935c_19 x = .allowed ↔ established check_01492ff1935c_19 x :=
  basis_iff check_01492ff1935c_19 x
example : tests check_01492ff1935c_19 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed558eed7561e
原文节选
第二十三条（节选）　当事人有权进行陈述和申辩。
主体权利行使
-/
def check_01492ff1935c_23 : Rule := ⟨.right, none, some "当事人", "进行陈述和申辩"⟩
theorem rule_01492ff1935c_23 (x : Request) :
    basis check_01492ff1935c_23 x = .entitled ↔ established check_01492ff1935c_23 x :=
  basis_iff check_01492ff1935c_23 x
example : tests check_01492ff1935c_23 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed558eed7561e
原文节选
第二十五条（节选）　当事人对拟作出行政处罚决定的事实、理由及依据有异议的，可以向公安机关交通管理部门提出书面复核申请。
条件许可行为
-/
def check_01492ff1935c_25 : Rule := ⟨.may, some "当事人对拟作出行政处罚决定的事实、理由及依据有异议的", none, "向公安机关交通管理部门提出书面复核申请"⟩
theorem rule_01492ff1935c_25 (x : Request) :
    basis check_01492ff1935c_25 x = .allowed ↔ established check_01492ff1935c_25 x :=
  basis_iff check_01492ff1935c_25 x
example : tests check_01492ff1935c_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d90a6017ee
原文节选
第十五条（节选）　集会、游行、示威的负责人在提出申请后接到主管机关通知前，可以撤回申请；
条件许可行为
-/
def check_c1c170cfee18_15 : Rule := ⟨.may, some "集会、游行、示威的负责人在提出申请后接到主管机关通知前", none, "撤回申请"⟩
theorem rule_c1c170cfee18_15 (x : Request) :
    basis check_c1c170cfee18_15 x = .allowed ↔ established check_c1c170cfee18_15 x :=
  basis_iff check_c1c170cfee18_15 x
example : tests check_c1c170cfee18_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186008b29d62d86
原文节选
第二十三条（节选）　未成年人的父母或者其他监护人履行家庭教育义务确有困难的，可以向未成年人所在学校、幼儿园或者居住地的嘎查村民委员会、居民委员会申请家庭教育指导和帮助。
条件许可行为
-/
def check_96cd3e3aa08c_23 : Rule := ⟨.may, some "未成年人的父母或者其他监护人履行家庭教育义务确有困难的", none, "向未成年人所在学校、幼儿园或者居住地的嘎查村民委员会、居民委员会申请家庭教育指导和帮助"⟩
theorem rule_96cd3e3aa08c_23 (x : Request) :
    basis check_96cd3e3aa08c_23 x = .allowed ↔ established check_96cd3e3aa08c_23 x :=
  basis_iff check_96cd3e3aa08c_23 x
example : tests check_96cd3e3aa08c_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186008b29d62d86
原文节选
第四十三条（节选）　嘎查村民委员会、居民委员会可以依托新时代文明实践站、妇女儿童活动场所、文化场馆等城乡社区公共服务设施,采取多种方式设立家长学校或者家庭教育指导服务站点,定期组织公益性的家庭教育指导服务活动,宣传普及家庭教育知识。
主体许可行为
-/
def check_96cd3e3aa08c_43 : Rule := ⟨.may, none, some "嘎查村民委员会、居民委员会", "依托新时代文明实践站、妇女儿童活动场所、文化场馆等城乡社区公共服务设施,采取多种方式设立家长学校或者家庭教育指导服务站点,定期组织公益性的家庭教育指导服务活动,宣传普及家庭教育知识"⟩
theorem rule_96cd3e3aa08c_43 (x : Request) :
    basis check_96cd3e3aa08c_43 x = .allowed ↔ established check_96cd3e3aa08c_43 x :=
  basis_iff check_96cd3e3aa08c_43 x
example : tests check_96cd3e3aa08c_43 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4c254fea065a
原文节选
第二十八条（节选）　新就业形态劳动者可以向工会反映对企业劳动管理的意见建议。
主体许可行为
-/
def check_2def0354ec73_28 : Rule := ⟨.may, none, some "新就业形态劳动者", "向工会反映对企业劳动管理的意见建议"⟩
theorem rule_2def0354ec73_28 (x : Request) :
    basis check_2def0354ec73_28 x = .allowed ↔ established check_2def0354ec73_28 x :=
  basis_iff check_2def0354ec73_28 x
example : tests check_2def0354ec73_28 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534ae45647f3a
原文节选
第二十条（节选）　志愿服务组织可以依法成立行业组织。
主体许可行为
-/
def check_14c79919037a_20 : Rule := ⟨.may, none, some "志愿服务组织", "依法成立行业组织"⟩
theorem rule_14c79919037a_20 (x : Request) :
    basis check_14c79919037a_20 x = .allowed ↔ established check_14c79919037a_20 x :=
  basis_iff check_14c79919037a_20 x
example : tests check_14c79919037a_20 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534ae45647f3a
原文节选
第三十七条（节选）　损害是由志愿者故意或者重大过失造成的，志愿服务组织可以向其追偿。
条件许可行为
-/
def check_14c79919037a_37 : Rule := ⟨.may, some "损害是由志愿者故意或者重大过失造成的", some "志愿服务组织", "向其追偿"⟩
theorem rule_14c79919037a_37 (x : Request) :
    basis check_14c79919037a_37 x = .allowed ↔ established check_14c79919037a_37 x :=
  basis_iff check_14c79919037a_37 x
example : tests check_14c79919037a_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5333936d02e5
原文节选
第四十条（节选）　旗县级以上精神文明建设委员会工作机构可以对下级精神文明建设委员会工作机构文明行为促进工作进行考核。
主体许可行为
-/
def check_65c2a0754ffb_40 : Rule := ⟨.may, none, some "旗县级以上精神文明建设委员会工作机构", "对下级精神文明建设委员会工作机构文明行为促进工作进行考核"⟩
theorem rule_65c2a0754ffb_40 (x : Request) :
    basis check_65c2a0754ffb_40 x = .allowed ↔ established check_65c2a0754ffb_40 x :=
  basis_iff check_65c2a0754ffb_40 x
example : tests check_65c2a0754ffb_40 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f091ab370e6
原文节选
第二十九条（节选）　自治区人民政府文物行政部门可以委托有条件的盟行政公署、设区的市人民政府文物行政部门组织从事考古发掘的单位进行考古调查、勘探。
主体许可行为
-/
def check_7a8372014cb8_29 : Rule := ⟨.may, none, some "自治区人民政府文物行政部门", "委托有条件的盟行政公署、设区的市人民政府文物行政部门组织从事考古发掘的单位进行考古调查、勘探"⟩
theorem rule_7a8372014cb8_29 (x : Request) :
    basis check_7a8372014cb8_29 x = .allowed ↔ established check_7a8372014cb8_29 x :=
  basis_iff check_7a8372014cb8_29 x
example : tests check_7a8372014cb8_29 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f091ab370e6
原文节选
第三十条（节选）　旗县级以上人民政府可以通过适当方式对考古调查、勘探、发掘工作给予支持。
主体许可行为
-/
def check_7a8372014cb8_30 : Rule := ⟨.may, none, some "旗县级以上人民政府", "通过适当方式对考古调查、勘探、发掘工作给予支持"⟩
theorem rule_7a8372014cb8_30 (x : Request) :
    basis check_7a8372014cb8_30 x = .allowed ↔ established check_7a8372014cb8_30 x :=
  basis_iff check_7a8372014cb8_30 x
example : tests check_7a8372014cb8_30 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区旗县级人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae542f0f2523
原文节选
第六条（节选）　市辖区、不设区的市人民代表大会常务委员会可以在街道设立工作机构。
主体许可行为
-/
def check_af4a7468d5b3_6 : Rule := ⟨.may, none, some "市辖区、不设区的市人民代表大会常务委员会", "在街道设立工作机构"⟩
theorem rule_af4a7468d5b3_6 (x : Request) :
    basis check_af4a7468d5b3_6 x = .allowed ↔ established check_af4a7468d5b3_6 x :=
  basis_iff check_af4a7468d5b3_6 x
example : tests check_af4a7468d5b3_6 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区旗县级人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae542f0f2523
原文节选
第二十七条（节选）　遇有特殊需要时，可以临时召集常务委员会会议。
条件许可行为
-/
def check_af4a7468d5b3_27 : Rule := ⟨.may, some "遇有特殊需要时", none, "临时召集常务委员会会议"⟩
theorem rule_af4a7468d5b3_27 (x : Request) :
    basis check_af4a7468d5b3_27 x = .allowed ↔ established check_af4a7468d5b3_27 x :=
  basis_iff check_af4a7468d5b3_27 x
example : tests check_af4a7468d5b3_27 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区旗县级人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae542f0f2523
原文节选
第五十五条（节选）　常务委员会组织专题调查和视察时，可以邀请本级人民代表大会代表参加。
条件许可行为
-/
def check_af4a7468d5b3_55 : Rule := ⟨.may, some "常务委员会组织专题调查和视察时", none, "邀请本级人民代表大会代表参加"⟩
theorem rule_af4a7468d5b3_55 (x : Request) :
    basis check_af4a7468d5b3_55 x = .allowed ↔ established check_af4a7468d5b3_55 x :=
  basis_iff check_af4a7468d5b3_55 x
example : tests check_af4a7468d5b3_55 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区旗县级人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae534d8d7849
原文节选
第五条（节选）　遇有特殊需要时，可以临时召集常务委员会会议。
条件许可行为
-/
def check_875b7914b391_5 : Rule := ⟨.may, some "遇有特殊需要时", none, "临时召集常务委员会会议"⟩
theorem rule_875b7914b391_5 (x : Request) :
    basis check_875b7914b391_5 x = .allowed ↔ established check_875b7914b391_5 x :=
  basis_iff check_875b7914b391_5 x
example : tests check_875b7914b391_5 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区旗县级人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cae5211ef1e86
原文节选
第七条（节选）　代表不足十人的，可以联合组成代表团。
条件许可行为
-/
def check_b0bcb7d13d80_7 : Rule := ⟨.may, some "代表不足十人的", none, "联合组成代表团"⟩
theorem rule_b0bcb7d13d80_7 (x : Request) :
    basis check_b0bcb7d13d80_7 x = .allowed ↔ established check_b0bcb7d13d80_7 x :=
  basis_iff check_b0bcb7d13d80_7 x
example : tests check_b0bcb7d13d80_7 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区旗县级人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cae5211ef1e86
原文节选
第四十六条（节选）　提出质询案的代表对答复不满意的，可以要求受质询机关再作答复。
条件许可行为
-/
def check_b0bcb7d13d80_46 : Rule := ⟨.may, some "提出质询案的代表对答复不满意的", none, "要求受质询机关再作答复"⟩
theorem rule_b0bcb7d13d80_46 (x : Request) :
    basis check_b0bcb7d13d80_46 x = .allowed ↔ established check_b0bcb7d13d80_46 x :=
  basis_iff check_b0bcb7d13d80_46 x
example : tests check_b0bcb7d13d80_46 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区旗县级人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cae5211ef1e86
原文节选
第四十八条（节选）　调查委员会可以聘请专家参加调查工作。
主体许可行为
-/
def check_b0bcb7d13d80_48 : Rule := ⟨.may, none, some "调查委员会", "聘请专家参加调查工作"⟩
theorem rule_b0bcb7d13d80_48 (x : Request) :
    basis check_b0bcb7d13d80_48 x = .allowed ↔ established check_b0bcb7d13d80_48 x :=
  basis_iff check_b0bcb7d13d80_48 x
example : tests check_b0bcb7d13d80_48 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019660b1bce33b1f
原文节选
第二条（节选）　残疾人、老年人之外的其他人有无障碍需求的，可以享受无障碍环境便利。
条件许可行为
-/
def check_98fb0441b9e6_2 : Rule := ⟨.may, some "残疾人、老年人之外的其他人有无障碍需求的", none, "享受无障碍环境便利"⟩
theorem rule_98fb0441b9e6_2 (x : Request) :
    basis check_98fb0441b9e6_2 x = .allowed ↔ established check_98fb0441b9e6_2 x :=
  basis_iff check_98fb0441b9e6_2 x
example : tests check_98fb0441b9e6_2 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d943d0cc63258
原文节选
第十九条（节选）　旗县级以上人民政府林业和草原主管部门可以委托林木种子质量检验机构承担本行政区域内的林木种子质量检验工作。
主体许可行为
-/
def check_740fc5c5dd7d_19 : Rule := ⟨.may, none, some "旗县级以上人民政府林业和草原主管部门", "委托林木种子质量检验机构承担本行政区域内的林木种子质量检验工作"⟩
theorem rule_740fc5c5dd7d_19 (x : Request) :
    basis check_740fc5c5dd7d_19 x = .allowed ↔ established check_740fc5c5dd7d_19 x :=
  basis_iff check_740fc5c5dd7d_19 x
example : tests check_740fc5c5dd7d_19 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181806a99b401806fb5d1003f28
原文节选
第二十条（节选）　社会团体可以协调相关市场主体共同制定团体标准。
主体许可行为
-/
def check_b8d13eb8ca14_20 : Rule := ⟨.may, none, some "社会团体", "协调相关市场主体共同制定团体标准"⟩
theorem rule_b8d13eb8ca14_20 (x : Request) :
    basis check_b8d13eb8ca14_20 x = .allowed ↔ established check_b8d13eb8ca14_20 x :=
  basis_iff check_b8d13eb8ca14_20 x
example : tests check_b8d13eb8ca14_20 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181806a99b401806fb5d1003f28
原文节选
第二十一条（节选）　教育、科研机构等单位制定本单位产品、服务、管理标准的，可以参照企业标准的有关规定。
条件许可行为
-/
def check_b8d13eb8ca14_21 : Rule := ⟨.may, some "教育、科研机构等单位制定本单位产品、服务、管理标准的", none, "参照企业标准的有关规定"⟩
theorem rule_b8d13eb8ca14_21 (x : Request) :
    basis check_b8d13eb8ca14_21 x = .allowed ↔ established check_b8d13eb8ca14_21 x :=
  basis_iff check_b8d13eb8ca14_21 x
example : tests check_b8d13eb8ca14_21 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b359211460e0b
原文节选
第十九条（节选）　旗县级以上人民政府可以依法采取长期租赁、弹性年期、先租后让等方式为民营经济组织提供产业用地。
主体许可行为
-/
def check_0905180b55ea_19 : Rule := ⟨.may, none, some "旗县级以上人民政府", "依法采取长期租赁、弹性年期、先租后让等方式为民营经济组织提供产业用地"⟩
theorem rule_0905180b55ea_19 (x : Request) :
    basis check_0905180b55ea_19 x = .allowed ↔ established check_0905180b55ea_19 x :=
  basis_iff check_0905180b55ea_19 x
example : tests check_0905180b55ea_19 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b359211460e0b
原文节选
第五十四条（节选）　民营经济组织及其经营者纠正失信行为、消除不良影响、符合信用修复条件的，可以提出信用修复申请。
条件许可行为
-/
def check_0905180b55ea_54 : Rule := ⟨.may, some "民营经济组织及其经营者纠正失信行为、消除不良影响、符合信用修复条件的", none, "提出信用修复申请"⟩
theorem rule_0905180b55ea_54 (x : Request) :
    basis check_0905180b55ea_54 x = .allowed ↔ established check_0905180b55ea_54 x :=
  basis_iff check_0905180b55ea_54 x
example : tests check_0905180b55ea_54 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff0af8b9a38be
原文节选
第二十五条（节选）　业主大会或者业主委员会作出的决定侵害业主合法权益的，受侵害的业主可以请求人民法院予以撤销。
条件许可行为
-/
def check_3a4804a65aff_25 : Rule := ⟨.may, some "业主大会或者业主委员会作出的决定侵害业主合法权益的", some "受侵害的业主", "请求人民法院予以撤销"⟩
theorem rule_3a4804a65aff_25 (x : Request) :
    basis check_3a4804a65aff_25 x = .allowed ↔ established check_3a4804a65aff_25 x :=
  basis_iff check_3a4804a65aff_25 x
example : tests check_3a4804a65aff_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b0c83631f8
原文节选
第六十七条（节选）　发现各级人民政府、生态环境保护主管部门和其他负有生态环境保护监督管理职责的部门不依法履行生态环境保护职责的，有权向其上级机关或者监察机关举报。
条件权利行使
-/
def check_9dc84a2dd00b_67 : Rule := ⟨.right, some "发现各级人民政府、生态环境保护主管部门和其他负有生态环境保护监督管理职责的部门不依法履行生态环境保护职责的", none, "向其上级机关或者监察机关举报"⟩
theorem rule_9dc84a2dd00b_67 (x : Request) :
    basis check_9dc84a2dd00b_67 x = .entitled ↔ established check_9dc84a2dd00b_67 x :=
  basis_iff check_9dc84a2dd00b_67 x
example : tests check_9dc84a2dd00b_67 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2297a4270d5e
原文节选
第二十七条（节选）　当事人可以依法自主选择和解、调解、仲裁、行政裁决、行政复议、诉讼以及法律、法规规定的其他途径解决矛盾纠纷。
主体许可行为
-/
def check_e2f459ca545e_27 : Rule := ⟨.may, none, some "当事人", "依法自主选择和解、调解、仲裁、行政裁决、行政复议、诉讼以及法律、法规规定的其他途径解决矛盾纠纷"⟩
theorem rule_e2f459ca545e_27 (x : Request) :
    basis check_e2f459ca545e_27 x = .allowed ↔ established check_e2f459ca545e_27 x :=
  basis_iff check_e2f459ca545e_27 x
example : tests check_e2f459ca545e_27 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2297a4270d5e
原文节选
第五十条（节选）　调解过程中，可以邀请人大代表、政协委员、法律工作者、社区工作者参与调解。
条件许可行为
-/
def check_e2f459ca545e_50 : Rule := ⟨.may, some "调解过程中", none, "邀请人大代表、政协委员、法律工作者、社区工作者参与调解"⟩
theorem rule_e2f459ca545e_50 (x : Request) :
    basis check_e2f459ca545e_50 x = .allowed ↔ established check_e2f459ca545e_50 x :=
  basis_iff check_e2f459ca545e_50 x
example : tests check_e2f459ca545e_50 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f05daaf751e
原文节选
第四十八条（节选）　符合条件的企业可以依法依规开展自主评审。
主体许可行为
-/
def check_455e1f8db19a_48 : Rule := ⟨.may, none, some "符合条件的企业", "依法依规开展自主评审"⟩
theorem rule_455e1f8db19a_48 (x : Request) :
    basis check_455e1f8db19a_48 x = .allowed ↔ established check_455e1f8db19a_48 x :=
  basis_iff check_455e1f8db19a_48 x
example : tests check_455e1f8db19a_48 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f05daaf751e
原文节选
第五十九条（节选）　旗县级以上人民政府可以建立科技信贷风险补偿机制。
主体许可行为
-/
def check_455e1f8db19a_59 : Rule := ⟨.may, none, some "旗县级以上人民政府", "建立科技信贷风险补偿机制"⟩
theorem rule_455e1f8db19a_59 (x : Request) :
    basis check_455e1f8db19a_59 x = .allowed ↔ established check_455e1f8db19a_59 x :=
  basis_iff check_455e1f8db19a_59 x
example : tests check_455e1f8db19a_59 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区筑牢祖国北疆安全稳定屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc7f7155428f
原文节选
第八十三条（节选）　任何组织和个人有权对破坏筑牢祖国北疆安全稳定屏障的行为进行举报；
主体权利行使
-/
def check_18b607b76238_83 : Rule := ⟨.right, none, some "任何组织和个人", "对破坏筑牢祖国北疆安全稳定屏障的行为进行举报"⟩
theorem rule_18b607b76238_83 (x : Request) :
    basis check_18b607b76238_83 x = .entitled ↔ established check_18b607b76238_83 x :=
  basis_iff check_18b607b76238_83 x
example : tests check_18b607b76238_83 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285479ae13f6
原文节选
第十九条（节选）　各级人民政府统计机构有权出版统计资料；
主体权利行使
-/
def check_1ff5b670963e_19 : Rule := ⟨.right, none, some "各级人民政府统计机构", "出版统计资料"⟩
theorem rule_1ff5b670963e_19 (x : Request) :
    basis check_1ff5b670963e_19 x = .entitled ↔ established check_1ff5b670963e_19 x :=
  basis_iff check_1ff5b670963e_19 x
example : tests check_1ff5b670963e_19 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285479ae13f6
原文节选
第三十条（节选）　统计机关可以委托符合法定条件的组织实施行政处罚。
主体许可行为
-/
def check_1ff5b670963e_30 : Rule := ⟨.may, none, some "统计机关", "委托符合法定条件的组织实施行政处罚"⟩
theorem rule_1ff5b670963e_30 (x : Request) :
    basis check_1ff5b670963e_30 x = .allowed ↔ established check_1ff5b670963e_30 x :=
  basis_iff check_1ff5b670963e_30 x
example : tests check_1ff5b670963e_30 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285479ae13f6
原文节选
第三十四条（节选）　三个月内未作处理决定的，统计机关可以直接报请监察部门或者人事部门处理。
条件许可行为
-/
def check_1ff5b670963e_34 : Rule := ⟨.may, some "三个月内未作处理决定的", some "统计机关", "直接报请监察部门或者人事部门处理"⟩
theorem rule_1ff5b670963e_34 (x : Request) :
    basis check_1ff5b670963e_34 x = .allowed ↔ established check_1ff5b670963e_34 x :=
  basis_iff check_1ff5b670963e_34 x
example : tests check_1ff5b670963e_34 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区草畜平衡和禁牧休牧条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cc2bbc63df4
原文节选
第三十条（节选）　未落实草畜平衡和禁牧制度的，可以扣发草原生态保护补助奖励资金。
条件许可行为
-/
def check_f8399a4da9b8_30 : Rule := ⟨.may, some "未落实草畜平衡和禁牧制度的", none, "扣发草原生态保护补助奖励资金"⟩
theorem rule_f8399a4da9b8_30 (x : Request) :
    basis check_f8399a4da9b8_30 x = .allowed ↔ established check_f8399a4da9b8_30 x :=
  basis_iff check_f8399a4da9b8_30 x
example : tests check_f8399a4da9b8_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0cbed1fa7
原文节选
第七条（节选）　见义勇为人员可以向行为发生地公安部门申请确认其见义勇为行为。
主体许可行为
-/
def check_3e34661575be_7 : Rule := ⟨.may, none, some "见义勇为人员", "向行为发生地公安部门申请确认其见义勇为行为"⟩
theorem rule_3e34661575be_7 (x : Request) :
    basis check_3e34661575be_7 x = .allowed ↔ established check_3e34661575be_7 x :=
  basis_iff check_3e34661575be_7 x
example : tests check_3e34661575be_7 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0cbed1fa7
原文节选
第八条（节选）　见义勇为人员或者有关单位、个人对当地人民政府公安部门的确认有异议的，可以要求上一级公安部门重新确认。
条件许可行为
-/
def check_3e34661575be_8 : Rule := ⟨.may, some "见义勇为人员或者有关单位、个人对当地人民政府公安部门的确认有异议的", none, "要求上一级公安部门重新确认"⟩
theorem rule_3e34661575be_8 (x : Request) :
    basis check_3e34661575be_8 x = .allowed ↔ established check_3e34661575be_8 x :=
  basis_iff check_3e34661575be_8 x
example : tests check_3e34661575be_8 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0cbed1fa7
原文节选
第十条（节选）　符合报考自治区中等学校条件的，可以推荐免试入学。
条件许可行为
-/
def check_3e34661575be_10 : Rule := ⟨.may, some "符合报考自治区中等学校条件的", none, "推荐免试入学"⟩
theorem rule_3e34661575be_10 (x : Request) :
    basis check_3e34661575be_10 x = .allowed ↔ established check_3e34661575be_10 x :=
  basis_iff check_3e34661575be_10 x
example : tests check_3e34661575be_10 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d94439bb4454a
原文节选
第三十一条（节选）　当事人不服行政处罚的，可以依法申请行政复议或者向人民法院提起诉讼。
条件许可行为
-/
def check_67c8054eef66_31 : Rule := ⟨.may, some "当事人不服行政处罚的", none, "依法申请行政复议或者向人民法院提起诉讼"⟩
theorem rule_67c8054eef66_31 (x : Request) :
    basis check_67c8054eef66_31 x = .allowed ↔ established check_67c8054eef66_31 x :=
  basis_iff check_67c8054eef66_31 x
example : tests check_67c8054eef66_31 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420bb137323a
原文节选
第十四条（节选）　两个以上单位使用同一用邮地址的，可以设置联合收发室。
条件许可行为
-/
def check_af706742a885_14 : Rule := ⟨.may, some "两个以上单位使用同一用邮地址的", none, "设置联合收发室"⟩
theorem rule_af706742a885_14 (x : Request) :
    basis check_af706742a885_14 x = .allowed ↔ established check_af706742a885_14 x :=
  basis_iff check_af706742a885_14 x
example : tests check_af706742a885_14 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b359e648a3579
原文节选
第三十七条（节选）　确实无能力完成治理任务的，可以委托他人治理或者与他人合作治理。
条件许可行为
-/
def check_25760ed43daa_37 : Rule := ⟨.may, some "确实无能力完成治理任务的", none, "委托他人治理或者与他人合作治理"⟩
theorem rule_25760ed43daa_37 (x : Request) :
    basis check_25760ed43daa_37 x = .allowed ↔ established check_25760ed43daa_37 x :=
  basis_iff check_25760ed43daa_37 x
example : tests check_25760ed43daa_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fcf27734f
原文节选
第十三条（节选）　公民、法人和其他组织可以向所在地旗县级以上人民政府文化主管部门提出将其拥有的非物质文化遗产列入代表性项目名录的申请；
主体许可行为
-/
def check_6aff1fe5dfaf_13 : Rule := ⟨.may, none, some "公民、法人和其他组织", "向所在地旗县级以上人民政府文化主管部门提出将其拥有的非物质文化遗产列入代表性项目名录的申请"⟩
theorem rule_6aff1fe5dfaf_13 (x : Request) :
    basis check_6aff1fe5dfaf_13 x = .allowed ↔ established check_6aff1fe5dfaf_13 x :=
  basis_iff check_6aff1fe5dfaf_13 x
example : tests check_6aff1fe5dfaf_13 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fcf27734f
原文节选
第二十八条（节选）　代表性传承人丧失传承能力的，文化主管部门可以重新认定该项目的代表性传承人。
条件许可行为
-/
def check_6aff1fe5dfaf_28 : Rule := ⟨.may, some "代表性传承人丧失传承能力的", some "文化主管部门", "重新认定该项目的代表性传承人"⟩
theorem rule_6aff1fe5dfaf_28 (x : Request) :
    basis check_6aff1fe5dfaf_28 x = .allowed ↔ established check_6aff1fe5dfaf_28 x :=
  basis_iff check_6aff1fe5dfaf_28 x
example : tests check_6aff1fe5dfaf_28 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fcf27734f
原文节选
第三十一条（节选）　旗县级以上人民政府其他有关部门可以对其工作领域内的非物质文化遗产进行调查。
主体许可行为
-/
def check_6aff1fe5dfaf_31 : Rule := ⟨.may, none, some "旗县级以上人民政府其他有关部门", "对其工作领域内的非物质文化遗产进行调查"⟩
theorem rule_6aff1fe5dfaf_31 (x : Request) :
    basis check_6aff1fe5dfaf_31 x = .allowed ↔ established check_6aff1fe5dfaf_31 x :=
  basis_iff check_6aff1fe5dfaf_31 x
example : tests check_6aff1fe5dfaf_31 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168eefc8f0e11f8
原文节选
第二十三条（节选）　旗县级以上人民代表大会举行会议期间，人民代表大会财政经济委员会或者常务委员会预算工作机构可以召开预算专题审查会。
条件许可行为
-/
def check_2d1d29bf5950_23 : Rule := ⟨.may, some "旗县级以上人民代表大会举行会议期间", some "人民代表大会财政经济委员会或者常务委员会预算工作机构", "召开预算专题审查会"⟩
theorem rule_2d1d29bf5950_23 (x : Request) :
    basis check_2d1d29bf5950_23 x = .allowed ↔ established check_2d1d29bf5950_23 x :=
  basis_iff check_2d1d29bf5950_23 x
example : tests check_2d1d29bf5950_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168eefc8f0e11f8
原文节选
第三十八条（节选）　旗县级以上人民代表大会常务委员会审查本级决算草案时，可以单独对部门决算草案和开发区（园区）决算草案进行审查。
条件许可行为
-/
def check_2d1d29bf5950_38 : Rule := ⟨.may, some "旗县级以上人民代表大会常务委员会审查本级决算草案时", none, "单独对部门决算草案和开发区（园区）决算草案进行审查"⟩
theorem rule_2d1d29bf5950_38 (x : Request) :
    basis check_2d1d29bf5950_38 x = .allowed ↔ established check_2d1d29bf5950_38 x :=
  basis_iff check_2d1d29bf5950_38 x
example : tests check_2d1d29bf5950_38 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928f14aee22764
原文节选
第九条（节选）　各部门、各单位可以根据工作需要委托第三方机构参与预算绩效管理工作。
主体许可行为
-/
def check_dab818efd14d_9 : Rule := ⟨.may, none, some "各部门、各单位", "根据工作需要委托第三方机构参与预算绩效管理工作"⟩
theorem rule_dab818efd14d_9 (x : Request) :
    basis check_dab818efd14d_9 x = .allowed ↔ established check_dab818efd14d_9 x :=
  basis_iff check_dab818efd14d_9 x
example : tests check_dab818efd14d_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928f14aee22764
原文节选
第二十六条（节选）　旗县级以上人民政府财政部门可以根据工作需要会同有关部门对单位自评和部门评价结果进行抽查核验。
主体许可行为
-/
def check_dab818efd14d_26 : Rule := ⟨.may, none, some "旗县级以上人民政府财政部门", "根据工作需要会同有关部门对单位自评和部门评价结果进行抽查核验"⟩
theorem rule_dab818efd14d_26 (x : Request) :
    basis check_dab818efd14d_26 x = .allowed ↔ established check_dab818efd14d_26 x :=
  basis_iff check_dab818efd14d_26 x
example : tests check_dab818efd14d_26 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846ab3005c6
原文节选
第十五条（节选）　电力用户认为自身的合法权益受到他人窃电行为侵害的，可以向电力行政管理部门投诉或者向公安机关报案。
条件许可行为
-/
def check_e2c2f9f0e4c1_15 : Rule := ⟨.may, some "电力用户认为自身的合法权益受到他人窃电行为侵害的", none, "向电力行政管理部门投诉或者向公安机关报案"⟩
theorem rule_e2c2f9f0e4c1_15 (x : Request) :
    basis check_e2c2f9f0e4c1_15 x = .allowed ↔ established check_e2c2f9f0e4c1_15 x :=
  basis_iff check_e2c2f9f0e4c1_15 x
example : tests check_e2c2f9f0e4c1_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae4c184c24cb
原文节选
第十二条（节选）　任何组织和个人有权举报食品小作坊、小餐饮店、小食杂店和食品摊贩违法生产经营行为。
主体权利行使
-/
def check_0c1b0e5c5225_12 : Rule := ⟨.right, none, some "任何组织和个人", "举报食品小作坊、小餐饮店、小食杂店和食品摊贩违法生产经营行为"⟩
theorem rule_0c1b0e5c5225_12 (x : Request) :
    basis check_0c1b0e5c5225_12 x = .entitled ↔ established check_0c1b0e5c5225_12 x :=
  basis_iff check_0c1b0e5c5225_12 x
example : tests check_0c1b0e5c5225_12 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
