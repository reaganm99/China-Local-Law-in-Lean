import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《中国（广东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f226017df0554
原文节选
第二十二条（节选）　自贸试验区内企业可以开展多种形式的境外投资。
主体许可行为
-/
def check_15853e7aa7af_22 : Rule := ⟨.may, none, some "自贸试验区内企业", "开展多种形式的境外投资"⟩
theorem rule_15853e7aa7af_22 (x : Request) :
    basis check_15853e7aa7af_22 x = .allowed ↔ established check_15853e7aa7af_22 x :=
  basis_iff check_15853e7aa7af_22 x
example : tests check_15853e7aa7af_22 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《中国（广东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f226017df0554
原文节选
第五十一条（节选）　自贸试验区内证券公司、基金管理公司、期货公司、保险公司等非银行金融机构可以开展与港澳地区跨境人民币业务。
主体许可行为
-/
def check_15853e7aa7af_51 : Rule := ⟨.may, none, some "自贸试验区内证券公司、基金管理公司、期货公司、保险公司等非银行金融机构", "开展与港澳地区跨境人民币业务"⟩
theorem rule_15853e7aa7af_51 (x : Request) :
    basis check_15853e7aa7af_51 x = .allowed ↔ established check_15853e7aa7af_51 x :=
  basis_iff check_15853e7aa7af_51 x
example : tests check_15853e7aa7af_51 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《中国（广东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f226017df0554
原文节选
第八十四条（节选）　自贸试验区片区所在市人民代表大会及其常务委员会、市人民政府可以结合片区实际制定片区建设和管理的配套法规、规章。
主体许可行为
-/
def check_15853e7aa7af_84 : Rule := ⟨.may, none, some "自贸试验区片区所在市人民代表大会及其常务委员会、市人民政府", "结合片区实际制定片区建设和管理的配套法规、规章"⟩
theorem rule_15853e7aa7af_84 (x : Request) :
    basis check_15853e7aa7af_84 x = .allowed ↔ established check_15853e7aa7af_84 x :=
  basis_iff check_15853e7aa7af_84 x
example : tests check_15853e7aa7af_84 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南沙深化面向世界的粤港澳全面合作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d731aa7db1341
原文节选
第四十条（节选）　在南沙工作和生活的港澳居民经认定符合条件的，可以纳入社会救助范围。
条件许可行为
-/
def check_c761efce7b55_40 : Rule := ⟨.may, some "在南沙工作和生活的港澳居民经认定符合条件的", none, "纳入社会救助范围"⟩
theorem rule_c761efce7b55_40 (x : Request) :
    basis check_c761efce7b55_40 x = .allowed ↔ established check_c761efce7b55_40 x :=
  basis_iff check_c761efce7b55_40 x
example : tests check_c761efce7b55_40 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南沙深化面向世界的粤港澳全面合作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d731aa7db1341
原文节选
第四十九条（节选）　南沙改革创新需要暂时调整或者暂时停止适用本省或者广州市制定的地方性法规的，省人民政府、广州市人民政府可以提请同级人民代表大会及其常务委员会作出决定后实施；
条件许可行为
-/
def check_c761efce7b55_49 : Rule := ⟨.may, some "南沙改革创新需要暂时调整或者暂时停止适用本省或者广州市制定的地方性法规的", some "省人民政府、广州市人民政府", "提请同级人民代表大会及其常务委员会作出决定后实施"⟩
theorem rule_c761efce7b55_49 (x : Request) :
    basis check_c761efce7b55_49 x = .allowed ↔ established check_c761efce7b55_49 x :=
  basis_iff check_c761efce7b55_49 x
example : tests check_c761efce7b55_49 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省不设区的市和市辖区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017409eae6305139
原文节选
第十三条（节选）　常务委员会认为必要的，可以将有关问题列入常务委员会的监督工作安排。
条件许可行为
-/
def check_7fc7232fd51f_13 : Rule := ⟨.may, some "常务委员会认为必要的", none, "将有关问题列入常务委员会的监督工作安排"⟩
theorem rule_7fc7232fd51f_13 (x : Request) :
    basis check_7fc7232fd51f_13 x = .allowed ↔ established check_7fc7232fd51f_13 x :=
  basis_iff check_7fc7232fd51f_13 x
example : tests check_7fc7232fd51f_13 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284734dd064a
原文节选
第二十六条（节选）　人力资源和社会保障主管部门和有关行政部门可以对继续教育证书及其登记内容的真实性进行核查。
主体许可行为
-/
def check_b2edb1bc5388_26 : Rule := ⟨.may, none, some "人力资源和社会保障主管部门和有关行政部门", "对继续教育证书及其登记内容的真实性进行核查"⟩
theorem rule_b2edb1bc5388_26 (x : Request) :
    basis check_b2edb1bc5388_26 x = .allowed ↔ established check_b2edb1bc5388_26 x :=
  basis_iff check_b2edb1bc5388_26 x
example : tests check_b2edb1bc5388_26 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4905d1390435
原文节选
第二十一条（节选）　单位和个人可以依法通过专利申请权转让、专利权转让、专利实施许可或者专利权质押等方式促进专利应用。
主体许可行为
-/
def check_507b1c70ffe5_21 : Rule := ⟨.may, none, some "单位和个人", "依法通过专利申请权转让、专利权转让、专利实施许可或者专利权质押等方式促进专利应用"⟩
theorem rule_507b1c70ffe5_21 (x : Request) :
    basis check_507b1c70ffe5_21 x = .allowed ↔ established check_507b1c70ffe5_21 x :=
  basis_iff check_507b1c70ffe5_21 x
example : tests check_507b1c70ffe5_21 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4905d1390435
原文节选
第三十二条（节选）　专利行政部门审理专利侵权纠纷案件时，当事人有权进行陈述和申辩。
条件权利行使
-/
def check_507b1c70ffe5_32 : Rule := ⟨.right, some "专利行政部门审理专利侵权纠纷案件时", some "当事人", "进行陈述和申辩"⟩
theorem rule_507b1c70ffe5_32 (x : Request) :
    basis check_507b1c70ffe5_32 x = .entitled ↔ established check_507b1c70ffe5_32 x :=
  basis_iff check_507b1c70ffe5_32 x
example : tests check_507b1c70ffe5_32 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4905d1390435
原文节选
第三十六条（节选）　展会期间发生专利侵权纠纷的，可以采取调解、协议裁决或者行政处理等处理方式。
条件许可行为
-/
def check_507b1c70ffe5_36 : Rule := ⟨.may, some "展会期间发生专利侵权纠纷的", none, "采取调解、协议裁决或者行政处理等处理方式"⟩
theorem rule_507b1c70ffe5_36 (x : Request) :
    basis check_507b1c70ffe5_36 x = .allowed ↔ established check_507b1c70ffe5_36 x :=
  basis_iff check_507b1c70ffe5_36 x
example : tests check_507b1c70ffe5_36 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d8df970d1
原文节选
第九条（节选）　乡镇人民代表大会举行会议时，可以安排全体会议、联组会议或者分组会议审议列入议程的议案和报告；
条件许可行为
-/
def check_771f7932214d_9 : Rule := ⟨.may, some "乡镇人民代表大会举行会议时", none, "安排全体会议、联组会议或者分组会议审议列入议程的议案和报告"⟩
theorem rule_771f7932214d_9 (x : Request) :
    basis check_771f7932214d_9 x = .allowed ↔ established check_771f7932214d_9 x :=
  basis_iff check_771f7932214d_9 x
example : tests check_771f7932214d_9 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d8df970d1
原文节选
第十一条（节选）　乡镇人民代表大会举行会议时，可以邀请本行政区域居住、工作的上级人民代表大会代表列席。
条件许可行为
-/
def check_771f7932214d_11 : Rule := ⟨.may, some "乡镇人民代表大会举行会议时", none, "邀请本行政区域居住、工作的上级人民代表大会代表列席"⟩
theorem rule_771f7932214d_11 (x : Request) :
    basis check_771f7932214d_11 x = .allowed ↔ established check_771f7932214d_11 x :=
  basis_iff check_771f7932214d_11 x
example : tests check_771f7932214d_11 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d8df970d1
原文节选
第十二条（节选）　乡镇人民代表大会可以制定讨论决定重大事项的具体办法。
主体许可行为
-/
def check_771f7932214d_12 : Rule := ⟨.may, none, some "乡镇人民代表大会", "制定讨论决定重大事项的具体办法"⟩
theorem rule_771f7932214d_12 (x : Request) :
    basis check_771f7932214d_12 x = .allowed ↔ established check_771f7932214d_12 x :=
  basis_iff check_771f7932214d_12 x
example : tests check_771f7932214d_12 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d8df970d1
原文节选
第二十三条（节选）　主席团举行会议时，可以邀请本级人民政府负责人列席；
条件许可行为
-/
def check_771f7932214d_23 : Rule := ⟨.may, some "主席团举行会议时", none, "邀请本级人民政府负责人列席"⟩
theorem rule_771f7932214d_23 (x : Request) :
    basis check_771f7932214d_23 x = .allowed ↔ established check_771f7932214d_23 x :=
  basis_iff check_771f7932214d_23 x
example : tests check_771f7932214d_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d8df970d1
原文节选
第三十八条（节选）　有代表三人以上的居民地区或者生产单位可以组织代表小组。
主体许可行为
-/
def check_771f7932214d_38 : Rule := ⟨.may, none, some "有代表三人以上的居民地区或者生产单位", "组织代表小组"⟩
theorem rule_771f7932214d_38 (x : Request) :
    basis check_771f7932214d_38 x = .allowed ↔ established check_771f7932214d_38 x :=
  basis_iff check_771f7932214d_38 x
example : tests check_771f7932214d_38 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d8df970d1
原文节选
第三十九条（节选）　代表可以持代表证就地进行视察。
主体许可行为
-/
def check_771f7932214d_39 : Rule := ⟨.may, none, some "代表", "持代表证就地进行视察"⟩
theorem rule_771f7932214d_39 (x : Request) :
    basis check_771f7932214d_39 x = .allowed ↔ established check_771f7932214d_39 x :=
  basis_iff check_771f7932214d_39 x
example : tests check_771f7932214d_39 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284011ed7f8f
原文节选
第二十八条（节选）　任何单位和个人发现生产、销售假冒伪劣商品的，有权向有关部门举报。
条件权利行使
-/
def check_8eac5d407c67_28 : Rule := ⟨.right, some "任何单位和个人发现生产、销售假冒伪劣商品的", none, "向有关部门举报"⟩
theorem rule_8eac5d407c67_28 (x : Request) :
    basis check_8eac5d407c67_28 x = .entitled ↔ established check_8eac5d407c67_28 x :=
  basis_iff check_8eac5d407c67_28 x
example : tests check_8eac5d407c67_28 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284011ed7f8f
原文节选
第三十九条（节选）　当事人对行政处罚决定不服的，可以依照《产品质量法》的相关规定申请复议或向人民法院起诉。
条件许可行为
-/
def check_8eac5d407c67_39 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依照《产品质量法》的相关规定申请复议或向人民法院起诉"⟩
theorem rule_8eac5d407c67_39 (x : Request) :
    basis check_8eac5d407c67_39 x = .allowed ↔ established check_8eac5d407c67_39 x :=
  basis_iff check_8eac5d407c67_39 x
example : tests check_8eac5d407c67_39 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省人才发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ba2b6c41254d
原文节选
第二十九条（节选）　高等学校、科研机构可以聘请具有创新实践经验的企业家、科研和技术技能人才担任兼职教师或者兼职研究员。
主体许可行为
-/
def check_e065a9c9c60c_29 : Rule := ⟨.may, none, some "高等学校、科研机构", "聘请具有创新实践经验的企业家、科研和技术技能人才担任兼职教师或者兼职研究员"⟩
theorem rule_e065a9c9c60c_29 (x : Request) :
    basis check_e065a9c9c60c_29 x = .allowed ↔ established check_e065a9c9c60c_29 x :=
  basis_iff check_e065a9c9c60c_29 x
example : tests check_e065a9c9c60c_29 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省人才发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ba2b6c41254d
原文节选
第三十五条（节选）　符合条件的高等学校、科研机构、医院、新型研发机构、国有企业、高新技术企业、大型骨干企业可以自主制定职称评审标准、组建评审机构及评审专家库、开展职称评审。
主体许可行为
-/
def check_e065a9c9c60c_35 : Rule := ⟨.may, none, some "符合条件的高等学校、科研机构、医院、新型研发机构、国有企业、高新技术企业、大型骨干企业", "自主制定职称评审标准、组建评审机构及评审专家库、开展职称评审"⟩
theorem rule_e065a9c9c60c_35 (x : Request) :
    basis check_e065a9c9c60c_35 x = .allowed ↔ established check_e065a9c9c60c_35 x :=
  basis_iff check_e065a9c9c60c_35 x
example : tests check_e065a9c9c60c_35 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省人才发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ba2b6c41254d
原文节选
第四十条（节选）　国有企业事业单位可以采用年薪制、协议工资制等方式引进高层次人才和高技能人才。
主体许可行为
-/
def check_e065a9c9c60c_40 : Rule := ⟨.may, none, some "国有企业事业单位", "采用年薪制、协议工资制等方式引进高层次人才和高技能人才"⟩
theorem rule_e065a9c9c60c_40 (x : Request) :
    basis check_e065a9c9c60c_40 x = .allowed ↔ established check_e065a9c9c60c_40 x :=
  basis_iff check_e065a9c9c60c_40 x
example : tests check_e065a9c9c60c_40 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省人才发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ba2b6c41254d
原文节选
第四十五条（节选）　省和地级以上市人民政府可以将高等学校和科研机构引进的高层次人才纳入人才公寓统筹范围。
主体许可行为
-/
def check_e065a9c9c60c_45 : Rule := ⟨.may, none, some "省和地级以上市人民政府", "将高等学校和科研机构引进的高层次人才纳入人才公寓统筹范围"⟩
theorem rule_e065a9c9c60c_45 (x : Request) :
    basis check_e065a9c9c60c_45 x = .allowed ↔ established check_e065a9c9c60c_45 x :=
  basis_iff check_e065a9c9c60c_45 x
example : tests check_e065a9c9c60c_45 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878ce3207024fb
原文节选
第四十三条（节选）　调查委员会可以聘请专家参加调查工作。
主体许可行为
-/
def check_b244498400a5_43 : Rule := ⟨.may, none, some "调查委员会", "聘请专家参加调查工作"⟩
theorem rule_b244498400a5_43 (x : Request) :
    basis check_b244498400a5_43 x = .allowed ↔ established check_b244498400a5_43 x :=
  basis_iff check_b244498400a5_43 x
example : tests check_b244498400a5_43 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878ce3207024fb
原文节选
第四十八条（节选）　未发言或者有补充意见的，可以提供书面发言材料。
条件许可行为
-/
def check_b244498400a5_48 : Rule := ⟨.may, some "未发言或者有补充意见的", none, "提供书面发言材料"⟩
theorem rule_b244498400a5_48 (x : Request) :
    basis check_b244498400a5_48 x = .allowed ↔ established check_b244498400a5_48 x :=
  basis_iff check_b244498400a5_48 x
example : tests check_b244498400a5_48 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ee173276a5fc5
原文节选
第十八条（节选）　省人民代表大会可以邀请外国驻穗领事官员旁听大会全体会议。
主体许可行为
-/
def check_716516e12e56_18 : Rule := ⟨.may, none, some "省人民代表大会", "邀请外国驻穗领事官员旁听大会全体会议"⟩
theorem rule_716516e12e56_18 (x : Request) :
    basis check_716516e12e56_18 x = .allowed ↔ established check_716516e12e56_18 x :=
  basis_iff check_716516e12e56_18 x
example : tests check_716516e12e56_18 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ee173276a5fc5
原文节选
第五十三条（节选）　调查委员会可以聘请专家参加调查工作。
主体许可行为
-/
def check_716516e12e56_53 : Rule := ⟨.may, none, some "调查委员会", "聘请专家参加调查工作"⟩
theorem rule_716516e12e56_53 (x : Request) :
    basis check_716516e12e56_53 x = .allowed ↔ established check_716516e12e56_53 x :=
  basis_iff check_716516e12e56_53 x
example : tests check_716516e12e56_53 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bac3f424c
原文节选
第十三条（节选）　企业和企业经营者、工商业联合会、企业联合会、企业家协会、行业协会、商会认为县级以上人民政府有关部门制定的规范性文件侵害企业和企业经营者合法权益的，可以向同级人民政府提出审查建议；
条件许可行为
-/
def check_ee848b5b04cf_13 : Rule := ⟨.may, some "企业和企业经营者、工商业联合会、企业联合会、企业家协会、行业协会、商会认为县级以上人民政府有关部门制定的规范性文件侵害企业和企业经营者合法权益的", none, "向同级人民政府提出审查建议"⟩
theorem rule_ee848b5b04cf_13 (x : Request) :
    basis check_ee848b5b04cf_13 x = .allowed ↔ established check_ee848b5b04cf_13 x :=
  basis_iff check_ee848b5b04cf_13 x
example : tests check_ee848b5b04cf_13 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e825371e5
原文节选
第二十七条（节选）　当事人对窃电量有争议的，有关机关可以委托计量行政部门指定的计量检定机构仲裁检定或者司法鉴定等机构进行认定。
条件许可行为
-/
def check_ee428110763c_27 : Rule := ⟨.may, some "当事人对窃电量有争议的", some "有关机关", "委托计量行政部门指定的计量检定机构仲裁检定或者司法鉴定等机构进行认定"⟩
theorem rule_ee428110763c_27 (x : Request) :
    basis check_ee428110763c_27 x = .allowed ↔ established check_ee428110763c_27 x :=
  basis_iff check_ee428110763c_27 x
example : tests check_ee428110763c_27 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e825371e5
原文节选
第四十二条（节选）　供电企业和用户在电力供应与使用活动中产生争议的，可以通过协商方式解决；
条件许可行为
-/
def check_ee428110763c_42 : Rule := ⟨.may, some "供电企业和用户在电力供应与使用活动中产生争议的", none, "通过协商方式解决"⟩
theorem rule_ee428110763c_42 (x : Request) :
    basis check_ee428110763c_42 x = .allowed ↔ established check_ee428110763c_42 x :=
  basis_iff check_ee428110763c_42 x
example : tests check_ee428110763c_42 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省促进民族地区发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b696677be3d06
原文节选
第三十一条（节选）　有条件的市、县人民政府可以对市、县级少数民族非物质文化遗产项目代表性传承人给予传承补助。
主体许可行为
-/
def check_f9501bf9e19b_31 : Rule := ⟨.may, none, some "有条件的市、县人民政府", "对市、县级少数民族非物质文化遗产项目代表性传承人给予传承补助"⟩
theorem rule_f9501bf9e19b_31 (x : Request) :
    basis check_f9501bf9e19b_31 x = .allowed ↔ established check_f9501bf9e19b_31 x :=
  basis_iff check_f9501bf9e19b_31 x
example : tests check_f9501bf9e19b_31 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省促进港澳青年在粤港澳大湾区内地九市就业创业条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915507419e07c1
原文节选
第十条（节选）　开展见习的用人单位可以按照规定享受就业见习补贴。
主体许可行为
-/
def check_7f7d8a5744a6_10 : Rule := ⟨.may, none, some "开展见习的用人单位", "按照规定享受就业见习补贴"⟩
theorem rule_7f7d8a5744a6_10 (x : Request) :
    basis check_7f7d8a5744a6_10 x = .allowed ↔ established check_7f7d8a5744a6_10 x :=
  basis_iff check_7f7d8a5744a6_10 x
example : tests check_7f7d8a5744a6_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省促进港澳青年在粤港澳大湾区内地九市就业创业条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915507419e07c1
原文节选
第十二条（节选）　符合条件的港澳青年在内地九市就业创业的，可以享受就业补贴、创业资助、创业培训补贴、租金补贴等各项扶持政策以及税收优惠。
条件许可行为
-/
def check_7f7d8a5744a6_12 : Rule := ⟨.may, some "符合条件的港澳青年在内地九市就业创业的", none, "享受就业补贴、创业资助、创业培训补贴、租金补贴等各项扶持政策以及税收优惠"⟩
theorem rule_7f7d8a5744a6_12 (x : Request) :
    basis check_7f7d8a5744a6_12 x = .allowed ↔ established check_7f7d8a5744a6_12 x :=
  basis_iff check_7f7d8a5744a6_12 x
example : tests check_7f7d8a5744a6_12 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省促进港澳青年在粤港澳大湾区内地九市就业创业条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915507419e07c1
原文节选
第十六条（节选）　专业孵化载体被认定为港澳青年创新创业基地并且服务效果符合相关标准的，可以按照规定享受奖励补助。
条件许可行为
-/
def check_7f7d8a5744a6_16 : Rule := ⟨.may, some "专业孵化载体被认定为港澳青年创新创业基地并且服务效果符合相关标准的", none, "按照规定享受奖励补助"⟩
theorem rule_7f7d8a5744a6_16 (x : Request) :
    basis check_7f7d8a5744a6_16 x = .allowed ↔ established check_7f7d8a5744a6_16 x :=
  basis_iff check_7f7d8a5744a6_16 x
example : tests check_7f7d8a5744a6_16 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f215e010e1a6b
原文节选
第十三条（节选）　高等院校、科学技术研究开发机构可以委托第三方科技成果转化服务机构代理开展科技成果许可、转让、作价投资等工作。
主体许可行为
-/
def check_2f3252d08cc9_13 : Rule := ⟨.may, none, some "高等院校、科学技术研究开发机构", "委托第三方科技成果转化服务机构代理开展科技成果许可、转让、作价投资等工作"⟩
theorem rule_2f3252d08cc9_13 (x : Request) :
    basis check_2f3252d08cc9_13 x = .allowed ↔ established check_2f3252d08cc9_13 x :=
  basis_iff check_2f3252d08cc9_13 x
example : tests check_2f3252d08cc9_13 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f215e010e1a6b
原文节选
第四十条（节选）　科技成果完成单位实施科技成果转化的，可以规定或者与成果研发团队、完成人约定科技成果转化奖励和报酬的方式、数额和时限。
条件许可行为
-/
def check_2f3252d08cc9_40 : Rule := ⟨.may, some "科技成果完成单位实施科技成果转化的", none, "规定或者与成果研发团队、完成人约定科技成果转化奖励和报酬的方式、数额和时限"⟩
theorem rule_2f3252d08cc9_40 (x : Request) :
    basis check_2f3252d08cc9_40 x = .allowed ↔ established check_2f3252d08cc9_40 x :=
  basis_iff check_2f3252d08cc9_40 x
example : tests check_2f3252d08cc9_40 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省保税区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb1f352ab0
原文节选
第十六条（节选）　保税区企业、机构、个人对保税区的有关行政管理部门的具体行政行为不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_10d60a1ac5a5_16 : Rule := ⟨.may, some "保税区企业、机构、个人对保税区的有关行政管理部门的具体行政行为不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_10d60a1ac5a5_16 (x : Request) :
    basis check_10d60a1ac5a5_16 x = .allowed ↔ established check_10d60a1ac5a5_16 x :=
  basis_iff check_10d60a1ac5a5_16 x
example : tests check_10d60a1ac5a5_16 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b456e5a8c1df8
原文节选
第三十二条（节选）　国家机关、社会团体、企业事业组织利用其自有场地配置体育设施的，所在地县级以上人民政府可以依法对其配置体育设施给予适当补贴。
条件许可行为
-/
def check_38b348623363_32 : Rule := ⟨.may, some "国家机关、社会团体、企业事业组织利用其自有场地配置体育设施的", some "所在地县级以上人民政府", "依法对其配置体育设施给予适当补贴"⟩
theorem rule_38b348623363_32 (x : Request) :
    basis check_38b348623363_32 x = .allowed ↔ established check_38b348623363_32 x :=
  basis_iff check_38b348623363_32 x
example : tests check_38b348623363_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b456e5a8c1df8
原文节选
第四十八条（节选）　社会力量举办或者参与举办全民健身体育赛事活动的，县级以上人民政府及其有关部门可以在场地、技术、资金等方面给予支持。
条件许可行为
-/
def check_38b348623363_48 : Rule := ⟨.may, some "社会力量举办或者参与举办全民健身体育赛事活动的", some "县级以上人民政府及其有关部门", "在场地、技术、资金等方面给予支持"⟩
theorem rule_38b348623363_48 (x : Request) :
    basis check_38b348623363_48 x = .allowed ↔ established check_38b348623363_48 x :=
  basis_iff check_38b348623363_48 x
example : tests check_38b348623363_48 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ceb33e523466
原文节选
第八条（节选）　县级以上人民政府可以按照国家和省的规定对在公共文化服务工作中做出突出贡献的公民、法人和其他组织给予表彰和奖励。
主体许可行为
-/
def check_984b277318d8_8 : Rule := ⟨.may, none, some "县级以上人民政府", "按照国家和省的规定对在公共文化服务工作中做出突出贡献的公民、法人和其他组织给予表彰和奖励"⟩
theorem rule_984b277318d8_8 (x : Request) :
    basis check_984b277318d8_8 x = .allowed ↔ established check_984b277318d8_8 x :=
  basis_iff check_984b277318d8_8 x
example : tests check_984b277318d8_8 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ceb33e523466
原文节选
第三十条（节选）　能够常态化开放的，文化等有关主管部门可以按照规定通过购买服务、补助等方式支持其设施开放。
条件许可行为
-/
def check_984b277318d8_30 : Rule := ⟨.may, some "能够常态化开放的", some "文化等有关主管部门", "按照规定通过购买服务、补助等方式支持其设施开放"⟩
theorem rule_984b277318d8_30 (x : Request) :
    basis check_984b277318d8_30 x = .allowed ↔ established check_984b277318d8_30 x :=
  basis_iff check_984b277318d8_30 x
example : tests check_984b277318d8_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d24bfe6322b
原文节选
第九条（节选）　不能建设规模化供水工程的，可以结合实际对小型集中式供水工程进行联村并网。
条件许可行为
-/
def check_941dbcbe1aaf_9 : Rule := ⟨.may, some "不能建设规模化供水工程的", none, "结合实际对小型集中式供水工程进行联村并网"⟩
theorem rule_941dbcbe1aaf_9 (x : Request) :
    basis check_941dbcbe1aaf_9 x = .allowed ↔ established check_941dbcbe1aaf_9 x :=
  basis_iff check_941dbcbe1aaf_9 x
example : tests check_941dbcbe1aaf_9 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省农村公路条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457286df1db2
原文节选
第二十八条（节选）　当地政府可以通过购买服务、设置公益性岗位等方式逐步建立相对稳定的群众性养护队伍。
主体许可行为
-/
def check_03304b9e1c24_28 : Rule := ⟨.may, none, some "当地政府", "通过购买服务、设置公益性岗位等方式逐步建立相对稳定的群众性养护队伍"⟩
theorem rule_03304b9e1c24_28 (x : Request) :
    basis check_03304b9e1c24_28 x = .allowed ↔ established check_03304b9e1c24_28 x :=
  basis_iff check_03304b9e1c24_28 x
example : tests check_03304b9e1c24_28 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285733a81686
原文节选
第十一条（节选）　协商不成的，可以向乡镇人民政府、街道办事处申请调解；
条件许可行为
-/
def check_4726bd58a5b3_11 : Rule := ⟨.may, some "协商不成的", none, "向乡镇人民政府、街道办事处申请调解"⟩
theorem rule_4726bd58a5b3_11 (x : Request) :
    basis check_4726bd58a5b3_11 x = .allowed ↔ established check_4726bd58a5b3_11 x :=
  basis_iff check_4726bd58a5b3_11 x
example : tests check_4726bd58a5b3_11 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省制造业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d73181204133c
原文节选
第十九条（节选）　省人民政府可以根据制造业高质量发展的实际需要统筹安排资金支持制造业企业开展技术改造。
主体许可行为
-/
def check_6c2d48c4bdde_19 : Rule := ⟨.may, none, some "省人民政府", "根据制造业高质量发展的实际需要统筹安排资金支持制造业企业开展技术改造"⟩
theorem rule_6c2d48c4bdde_19 (x : Request) :
    basis check_6c2d48c4bdde_19 x = .allowed ↔ established check_6c2d48c4bdde_19 x :=
  basis_iff check_6c2d48c4bdde_19 x
example : tests check_6c2d48c4bdde_19 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b4575badb1e08
原文节选
第八条（节选）　劳动者认为用人单位侵犯其劳动保障合法权益的，有权向人力资源社会保障行政部门投诉。
条件权利行使
-/
def check_65bb8addd3c0_8 : Rule := ⟨.right, some "劳动者认为用人单位侵犯其劳动保障合法权益的", none, "向人力资源社会保障行政部门投诉"⟩
theorem rule_65bb8addd3c0_8 (x : Request) :
    basis check_65bb8addd3c0_8 x = .entitled ↔ established check_65bb8addd3c0_8 x :=
  basis_iff check_65bb8addd3c0_8 x
example : tests check_65bb8addd3c0_8 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省化妆品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a78a45700c1
原文节选
第四十五条（节选）　化妆品检验机构按照国家有关标准规定的检验方法和检验项目不能完成化妆品检验时，可以依据国家和省级化妆品监督管理部门公布的补充检验方法和检验项目进行检验。
条件许可行为
-/
def check_da649505dfcc_45 : Rule := ⟨.may, some "化妆品检验机构按照国家有关标准规定的检验方法和检验项目不能完成化妆品检验时", none, "依据国家和省级化妆品监督管理部门公布的补充检验方法和检验项目进行检验"⟩
theorem rule_da649505dfcc_45 (x : Request) :
    basis check_da649505dfcc_45 x = .allowed ↔ established check_da649505dfcc_45 x :=
  basis_iff check_da649505dfcc_45 x
example : tests check_da649505dfcc_45 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b6960b9f43ccc
原文节选
第十一条（节选）　华侨领取基本养老金后出国定居的，可以继续领取基本养老金。
条件许可行为
-/
def check_09e86461a432_11 : Rule := ⟨.may, some "华侨领取基本养老金后出国定居的", none, "继续领取基本养老金"⟩
theorem rule_09e86461a432_11 (x : Request) :
    basis check_09e86461a432_11 x = .allowed ↔ established check_09e86461a432_11 x :=
  basis_iff check_09e86461a432_11 x
example : tests check_09e86461a432_11 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b6960b9f43ccc
原文节选
第十二条（节选）　在本省离休、退休后出国定居的华侨回本省临时就医的，可以按照国家和本省有关规定享受离休、退休医疗待遇。
条件许可行为
-/
def check_09e86461a432_12 : Rule := ⟨.may, some "在本省离休、退休后出国定居的华侨回本省临时就医的", none, "按照国家和本省有关规定享受离休、退休医疗待遇"⟩
theorem rule_09e86461a432_12 (x : Request) :
    basis check_09e86461a432_12 x = .allowed ↔ established check_09e86461a432_12 x :=
  basis_iff check_09e86461a432_12 x
example : tests check_09e86461a432_12 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b6960b9f43ccc
原文节选
第三十一条（节选）　华侨认为其合法权益受到侵害的，可以向侨务主管部门和有关部门提出意见、建议或者投诉。
条件许可行为
-/
def check_09e86461a432_31 : Rule := ⟨.may, some "华侨认为其合法权益受到侵害的", none, "向侨务主管部门和有关部门提出意见、建议或者投诉"⟩
theorem rule_09e86461a432_31 (x : Request) :
    basis check_09e86461a432_31 x = .allowed ↔ established check_09e86461a432_31 x :=
  basis_iff check_09e86461a432_31 x
example : tests check_09e86461a432_31 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省厂务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8c061280b
原文节选
第九条（节选）　企业可以通过厂情发布会、企业内部信息网络、广播、电视、厂报、墙报等形式公开厂务。
主体许可行为
-/
def check_49e727816ee5_9 : Rule := ⟨.may, none, some "企业", "通过厂情发布会、企业内部信息网络、广播、电视、厂报、墙报等形式公开厂务"⟩
theorem rule_49e727816ee5_9 (x : Request) :
    basis check_49e727816ee5_9 x = .allowed ↔ established check_49e727816ee5_9 x :=
  basis_iff check_49e727816ee5_9 x
example : tests check_49e727816ee5_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac543303ff9
原文节选
第二十九条（节选）　县级以上人民政府可以从保护资金中对历史建筑的维护和修缮给予补助。
主体许可行为
-/
def check_4d2c208bd80d_29 : Rule := ⟨.may, none, some "县级以上人民政府", "从保护资金中对历史建筑的维护和修缮给予补助"⟩
theorem rule_4d2c208bd80d_29 (x : Request) :
    basis check_4d2c208bd80d_29 x = .allowed ↔ established check_4d2c208bd80d_29 x :=
  basis_iff check_4d2c208bd80d_29 x
example : tests check_4d2c208bd80d_29 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省反走私综合治理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7db4e7e0ffe
原文节选
第七条（节选）　任何单位和个人有权对走私或者经营无合法来源证明进口货物、物品等行为进行举报。
主体权利行使
-/
def check_88046a98248f_7 : Rule := ⟨.right, none, some "任何单位和个人", "对走私或者经营无合法来源证明进口货物、物品等行为进行举报"⟩
theorem rule_88046a98248f_7 (x : Request) :
    basis check_88046a98248f_7 x = .entitled ↔ established check_88046a98248f_7 x :=
  basis_iff check_88046a98248f_7 x
example : tests check_88046a98248f_7 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省反走私综合治理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7db4e7e0ffe
原文节选
第二十七条（节选）　情节严重的，可以并处货值百分之五十以上等值以下罚款。
条件许可行为
-/
def check_88046a98248f_27 : Rule := ⟨.may, some "情节严重的", none, "并处货值百分之五十以上等值以下罚款"⟩
theorem rule_88046a98248f_27 (x : Request) :
    basis check_88046a98248f_27 x = .allowed ↔ established check_88046a98248f_27 x :=
  basis_iff check_88046a98248f_27 x
example : tests check_88046a98248f_27 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf2c1af4ee2
原文节选
第六十条（节选）　司法行政部门在对涉嫌违法的司法鉴定活动进行调查时，可以向公安机关、市场监管等相关部门提出协助调查请求。
条件许可行为
-/
def check_30a0141263f9_60 : Rule := ⟨.may, some "司法行政部门在对涉嫌违法的司法鉴定活动进行调查时", none, "向公安机关、市场监管等相关部门提出协助调查请求"⟩
theorem rule_30a0141263f9_60 (x : Request) :
    basis check_30a0141263f9_60 x = .allowed ↔ established check_30a0141263f9_60 x :=
  basis_iff check_30a0141263f9_60 x
example : tests check_30a0141263f9_60 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省各级人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017554c177482327
原文节选
第三十九条（节选）　县级以上的地方各级人民代表大会代表可以就建议、批评和意见的办理情况向本级人民代表大会常务委员会提出约见本级有关国家机关负责人。
主体许可行为
-/
def check_80a74871a5b7_39 : Rule := ⟨.may, none, some "县级以上的地方各级人民代表大会代表", "就建议、批评和意见的办理情况向本级人民代表大会常务委员会提出约见本级有关国家机关负责人"⟩
theorem rule_80a74871a5b7_39 (x : Request) :
    basis check_80a74871a5b7_39 x = .allowed ↔ established check_80a74871a5b7_39 x :=
  basis_iff check_80a74871a5b7_39 x
example : tests check_80a74871a5b7_39 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省各级人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018286ef5f173fdd
原文节选
第十六条（节选）　在本级人民代表大会闭会期间，人民代表大会常务委员会可以决定撤销本级人民政府个别副省长、副市长、副县长、副区长的职务；
条件许可行为
-/
def check_a81b6e60a31f_16 : Rule := ⟨.may, some "在本级人民代表大会闭会期间", some "人民代表大会常务委员会", "决定撤销本级人民政府个别副省长、副市长、副县长、副区长的职务"⟩
theorem rule_a81b6e60a31f_16 (x : Request) :
    basis check_a81b6e60a31f_16 x = .allowed ↔ established check_a81b6e60a31f_16 x :=
  basis_iff check_a81b6e60a31f_16 x
example : tests check_a81b6e60a31f_16 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550208ce078e
原文节选
第二十三条（节选）　移送时，可以提出研究处理的意见和建议。
条件许可行为
-/
def check_b392c501fc4c_23 : Rule := ⟨.may, some "移送时", none, "提出研究处理的意见和建议"⟩
theorem rule_b392c501fc4c_23 (x : Request) :
    basis check_b392c501fc4c_23 x = .allowed ↔ established check_b392c501fc4c_23 x :=
  basis_iff check_b392c501fc4c_23 x
example : tests check_b392c501fc4c_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550208ce078e
原文节选
第二十四条（节选）　认为有必要进行共同审查的，法制委员会或者常委会法制工作机构可以召开联合审查会议。
条件许可行为
-/
def check_b392c501fc4c_24 : Rule := ⟨.may, some "认为有必要进行共同审查的", some "法制委员会或者常委会法制工作机构", "召开联合审查会议"⟩
theorem rule_b392c501fc4c_24 (x : Request) :
    basis check_b392c501fc4c_24 x = .allowed ↔ established check_b392c501fc4c_24 x :=
  basis_iff check_b392c501fc4c_24 x
example : tests check_b392c501fc4c_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550208ce078e
原文节选
第四十五条（节选）　有条件的，可以推动成立备案审查专家委员会和备案审查研究中心。
条件许可行为
-/
def check_b392c501fc4c_45 : Rule := ⟨.may, some "有条件的", none, "推动成立备案审查专家委员会和备案审查研究中心"⟩
theorem rule_b392c501fc4c_45 (x : Request) :
    basis check_b392c501fc4c_45 x = .allowed ↔ established check_b392c501fc4c_45 x :=
  basis_iff check_b392c501fc4c_45 x
example : tests check_b392c501fc4c_45 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省各级人民代表大会常务委员会讨论决定重大事项规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289156234800
原文节选
第二十条（节选）　对不执行决定决议的或者执行决定决议不力造成严重后果的，人大常委会可以通过询问、质询、特定问题调查等方式进行监督。
条件许可行为
-/
def check_5feec32a7dcd_20 : Rule := ⟨.may, some "对不执行决定决议的或者执行决定决议不力造成严重后果的", some "人大常委会", "通过询问、质询、特定问题调查等方式进行监督"⟩
theorem rule_5feec32a7dcd_20 (x : Request) :
    basis check_5feec32a7dcd_20 x = .allowed ↔ established check_5feec32a7dcd_20 x :=
  basis_iff check_5feec32a7dcd_20 x
example : tests check_5feec32a7dcd_20 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846d5c605f2
原文节选
第五十二条（节选）　选民或者选举单位有权依法罢免自己选出的代表。
主体权利行使
-/
def check_de57a38d7235_52 : Rule := ⟨.right, none, some "选民或者选举单位", "依法罢免自己选出的代表"⟩
theorem rule_de57a38d7235_52 (x : Request) :
    basis check_de57a38d7235_52 x = .entitled ↔ established check_de57a38d7235_52 x :=
  basis_iff check_de57a38d7235_52 x
example : tests check_de57a38d7235_52 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省商品房预售管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284216cf0198
原文节选
第四十二条（节选）　对复议决定不服的，可以在接到复议决定之日起十五日内向人民法院起诉。
条件许可行为
-/
def check_104061040fa4_42 : Rule := ⟨.may, some "对复议决定不服的", none, "在接到复议决定之日起十五日内向人民法院起诉"⟩
theorem rule_104061040fa4_42 (x : Request) :
    basis check_104061040fa4_42 x = .allowed ↔ established check_104061040fa4_42 x :=
  basis_iff check_104061040fa4_42 x
example : tests check_104061040fa4_42 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533f8502a3c2a
原文节选
第三十二条（节选）　省人民政府生态环境主管部门可以委托地级以上市人民政府生态环境主管部门核发危险废物经营许可证。
主体许可行为
-/
def check_1a1749b365d1_32 : Rule := ⟨.may, none, some "省人民政府生态环境主管部门", "委托地级以上市人民政府生态环境主管部门核发危险废物经营许可证"⟩
theorem rule_1a1749b365d1_32 (x : Request) :
    basis check_1a1749b365d1_32 x = .allowed ↔ established check_1a1749b365d1_32 x :=
  basis_iff check_1a1749b365d1_32 x
example : tests check_1a1749b365d1_32 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省土地权属纠纷处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d73279469140e
原文节选
第十二条（节选）　申请当事人可以放弃或者变更申请请求。
主体许可行为
-/
def check_b7e614c390f1_12 : Rule := ⟨.may, none, some "申请当事人", "放弃或者变更申请请求"⟩
theorem rule_b7e614c390f1_12 (x : Request) :
    basis check_b7e614c390f1_12 x = .allowed ↔ established check_b7e614c390f1_12 x :=
  basis_iff check_b7e614c390f1_12 x
example : tests check_b7e614c390f1_12 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省土地权属纠纷处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d73279469140e
原文节选
第十八条（节选）　对行政复议决定不服的，可以依法提起行政诉讼。
条件许可行为
-/
def check_b7e614c390f1_18 : Rule := ⟨.may, some "对行政复议决定不服的", none, "依法提起行政诉讼"⟩
theorem rule_b7e614c390f1_18 (x : Request) :
    basis check_b7e614c390f1_18 x = .allowed ↔ established check_b7e614c390f1_18 x :=
  basis_iff check_b7e614c390f1_18 x
example : tests check_b7e614c390f1_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb0181709149613fb6
原文节选
第四十七条（节选）　省人民政府授权的机构进行督察时，有权向有关单位和个人了解督察事项有关情况。
条件权利行使
-/
def check_1495b88b4382_47 : Rule := ⟨.right, some "省人民政府授权的机构进行督察时", none, "向有关单位和个人了解督察事项有关情况"⟩
theorem rule_1495b88b4382_47 (x : Request) :
    basis check_1495b88b4382_47 x = .entitled ↔ established check_1495b88b4382_47 x :=
  basis_iff check_1495b88b4382_47 x
example : tests check_1495b88b4382_47 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb0181709149613fb6
原文节选
第五十条（节选）　县级以上人民政府自然资源主管部门在调查处理土地违法案件期间，有权暂停或者责令暂停办理与该违法案件相关的土地审批、登记等手续。
条件权利行使
-/
def check_1495b88b4382_50 : Rule := ⟨.right, some "县级以上人民政府自然资源主管部门在调查处理土地违法案件期间", none, "暂停或者责令暂停办理与该违法案件相关的土地审批、登记等手续"⟩
theorem rule_1495b88b4382_50 (x : Request) :
    basis check_1495b88b4382_50 x = .entitled ↔ established check_1495b88b4382_50 x :=
  basis_iff check_1495b88b4382_50 x
example : tests check_1495b88b4382_50 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第七十九条（节选）　设区的市的人民代表大会及其常务委员会制定地方性法规、自治县的人民代表大会制定自治条例和单行条例时，可以根据需要征求省人民代表大会有关的专门委员会和常务委员会工作机构的意见。
条件许可行为
-/
def check_a9ef6a47ad76_79 : Rule := ⟨.may, some "设区的市的人民代表大会及其常务委员会制定地方性法规、自治县的人民代表大会制定自治条例和单行条例时", none, "根据需要征求省人民代表大会有关的专门委员会和常务委员会工作机构的意见"⟩
theorem rule_a9ef6a47ad76_79 (x : Request) :
    basis check_a9ef6a47ad76_79 x = .allowed ↔ established check_a9ef6a47ad76_79 x :=
  basis_iff check_a9ef6a47ad76_79 x
example : tests check_a9ef6a47ad76_79 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210adf2910bf0
原文节选
第四十五条（节选）　县级以上人民政府环境卫生主管部门可以委托专业机构、行业协会等对生活垃圾处理的数量、服务质量以及运营情况进行监管和评价。
主体许可行为
-/
def check_f58a6e422c0b_45 : Rule := ⟨.may, none, some "县级以上人民政府环境卫生主管部门", "委托专业机构、行业协会等对生活垃圾处理的数量、服务质量以及运营情况进行监管和评价"⟩
theorem rule_f58a6e422c0b_45 (x : Request) :
    basis check_f58a6e422c0b_45 x = .allowed ↔ established check_f58a6e422c0b_45 x :=
  basis_iff check_f58a6e422c0b_45 x
example : tests check_f58a6e422c0b_45 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb799c2b1a
原文节选
第三十条（节选）　建设项目规划选址审批或者规划许可机关对重大项目作出审批或者许可决定前，可以以政府购买服务的方式委托具有相应资质的单位对建设单位或者个人提交的材料进行技术审查。
条件许可行为
-/
def check_af315c3996bd_30 : Rule := ⟨.may, some "建设项目规划选址审批或者规划许可机关对重大项目作出审批或者许可决定前", none, "以政府购买服务的方式委托具有相应资质的单位对建设单位或者个人提交的材料进行技术审查"⟩
theorem rule_af315c3996bd_30 (x : Request) :
    basis check_af315c3996bd_30 x = .allowed ↔ established check_af315c3996bd_30 x :=
  basis_iff check_af315c3996bd_30 x
example : tests check_af315c3996bd_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省城镇华侨房屋征收补偿规定》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd25c9d95efa
原文节选
第十条（节选）　对评估确定的被征收房屋价值有异议的，可以向房地产价格评估机构申请复核评估。
条件许可行为
-/
def check_f3b68abb5c63_10 : Rule := ⟨.may, some "对评估确定的被征收房屋价值有异议的", none, "向房地产价格评估机构申请复核评估"⟩
theorem rule_f3b68abb5c63_10 (x : Request) :
    basis check_f3b68abb5c63_10 x = .allowed ↔ established check_f3b68abb5c63_10 x :=
  basis_iff check_f3b68abb5c63_10 x
example : tests check_f3b68abb5c63_10 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省城镇房屋租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5e27fa7094b
原文节选
第九条（节选）　承租人在租赁期内死亡的，与其生前共同居住的人或者共同经营人可以按照原租赁合同租赁该房屋。
条件许可行为
-/
def check_82befb60cb79_9 : Rule := ⟨.may, some "承租人在租赁期内死亡的", some "与其生前共同居住的人或者共同经营人", "按照原租赁合同租赁该房屋"⟩
theorem rule_82befb60cb79_9 (x : Request) :
    basis check_82befb60cb79_9 x = .allowed ↔ established check_82befb60cb79_9 x :=
  basis_iff check_82befb60cb79_9 x
example : tests check_82befb60cb79_9 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省城镇房屋租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5e27fa7094b
原文节选
第十二条（节选）　当事人可以委托他人代为出租或者承租房屋。
主体许可行为
-/
def check_82befb60cb79_12 : Rule := ⟨.may, none, some "当事人", "委托他人代为出租或者承租房屋"⟩
theorem rule_82befb60cb79_12 (x : Request) :
    basis check_82befb60cb79_12 x = .allowed ↔ established check_82befb60cb79_12 x :=
  basis_iff check_82befb60cb79_12 x
example : tests check_82befb60cb79_12 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194831e24d97a56
原文节选
第二十九条（节选）　任何组织或者个人有权对违反失业保险法律、法规的行为进行举报、投诉。
主体权利行使
-/
def check_9a248f14b8e5_29 : Rule := ⟨.right, none, some "任何组织或者个人", "对违反失业保险法律、法规的行为进行举报、投诉"⟩
theorem rule_9a248f14b8e5_29 (x : Request) :
    basis check_9a248f14b8e5_29 x = .entitled ↔ established check_9a248f14b8e5_29 x :=
  basis_iff check_9a248f14b8e5_29 x
example : tests check_9a248f14b8e5_29 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194831e24d97a56
原文节选
第三十五条（节选）　用人单位或者个人认为社会保险费征收机构、社会保险经办机构或者公共就业服务机构的行政行为侵害自己合法权益的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_9a248f14b8e5_35 : Rule := ⟨.may, some "用人单位或者个人认为社会保险费征收机构、社会保险经办机构或者公共就业服务机构的行政行为侵害自己合法权益的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_9a248f14b8e5_35 (x : Request) :
    basis check_9a248f14b8e5_35 x = .allowed ↔ established check_9a248f14b8e5_35 x :=
  basis_iff check_9a248f14b8e5_35 x
example : tests check_9a248f14b8e5_35 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194831e24d97a56
原文节选
第四十四条（节选）　省人民政府可以根据国家规定探索建立灵活就业人员参加失业保险制度。
主体许可行为
-/
def check_9a248f14b8e5_44 : Rule := ⟨.may, none, some "省人民政府", "根据国家规定探索建立灵活就业人员参加失业保险制度"⟩
theorem rule_9a248f14b8e5_44 (x : Request) :
    basis check_9a248f14b8e5_44 x = .allowed ↔ established check_9a248f14b8e5_44 x :=
  basis_iff check_9a248f14b8e5_44 x
example : tests check_9a248f14b8e5_44 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172082b32017217885fdd0a5a
原文节选
第四十八条（节选）　学生违反实习纪律情节严重的，学校可以责令其暂停实习。
条件许可行为
-/
def check_1f6be3fb7d81_48 : Rule := ⟨.may, some "学生违反实习纪律情节严重的", some "学校", "责令其暂停实习"⟩
theorem rule_1f6be3fb7d81_48 (x : Request) :
    basis check_1f6be3fb7d81_48 x = .allowed ↔ established check_1f6be3fb7d81_48 x :=
  basis_iff check_1f6be3fb7d81_48 x
example : tests check_1f6be3fb7d81_48 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172082b32017217885fdd0a5a
原文节选
第六十三条（节选）　调解组织可以聘任人大代表、政协委员、法治副校长、教育和法律工作者等具备相应专业知识或者能力的人员参与调解。
主体许可行为
-/
def check_1f6be3fb7d81_63 : Rule := ⟨.may, none, some "调解组织", "聘任人大代表、政协委员、法治副校长、教育和法律工作者等具备相应专业知识或者能力的人员参与调解"⟩
theorem rule_1f6be3fb7d81_63 (x : Request) :
    basis check_1f6be3fb7d81_63 x = .allowed ↔ established check_1f6be3fb7d81_63 x :=
  basis_iff check_1f6be3fb7d81_63 x
example : tests check_1f6be3fb7d81_63 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b696903bf3a22
原文节选
第四十三条（节选）　宗教团体、宗教院校、宗教活动场所、宗教教职人员可以依法兴办公益慈善事业。
主体许可行为
-/
def check_64a6d65d61f0_43 : Rule := ⟨.may, none, some "宗教团体、宗教院校、宗教活动场所、宗教教职人员", "依法兴办公益慈善事业"⟩
theorem rule_64a6d65d61f0_43 (x : Request) :
    basis check_64a6d65d61f0_43 x = .allowed ↔ established check_64a6d65d61f0_43 x :=
  basis_iff check_64a6d65d61f0_43 x
example : tests check_64a6d65d61f0_43 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b696903bf3a22
原文节选
第四十四条（节选）　政府有关部门可以组织对宗教团体、宗教院校、宗教活动场所进行财务、资产检查和审计。
主体许可行为
-/
def check_64a6d65d61f0_44 : Rule := ⟨.may, none, some "政府有关部门", "组织对宗教团体、宗教院校、宗教活动场所进行财务、资产检查和审计"⟩
theorem rule_64a6d65d61f0_44 (x : Request) :
    basis check_64a6d65d61f0_44 x = .allowed ↔ established check_64a6d65d61f0_44 x :=
  basis_iff check_64a6d65d61f0_44 x
example : tests check_64a6d65d61f0_44 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e754b42680
原文节选
第五十四条（节选）　司法行政部门可以向设立单位提出处理建议。
主体许可行为
-/
def check_7bba3c8420ee_54 : Rule := ⟨.may, none, some "司法行政部门", "向设立单位提出处理建议"⟩
theorem rule_7bba3c8420ee_54 (x : Request) :
    basis check_7bba3c8420ee_54 x = .allowed ↔ established check_7bba3c8420ee_54 x :=
  basis_iff check_7bba3c8420ee_54 x
example : tests check_7bba3c8420ee_54 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e754b42680
原文节选
第五十五条（节选）　司法行政部门可以向人民调解委员会或者设立单位提出处理建议。
主体许可行为
-/
def check_7bba3c8420ee_55 : Rule := ⟨.may, none, some "司法行政部门", "向人民调解委员会或者设立单位提出处理建议"⟩
theorem rule_7bba3c8420ee_55 (x : Request) :
    basis check_7bba3c8420ee_55 x = .allowed ↔ established check_7bba3c8420ee_55 x :=
  basis_iff check_7bba3c8420ee_55 x
example : tests check_7bba3c8420ee_55 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b69489f713855
原文节选
第十二条（节选）　代表在审议议案和报告时，可以口头或者书面向本级有关国家机关提出询问。
条件许可行为
-/
def check_50cc24033005_12 : Rule := ⟨.may, some "代表在审议议案和报告时", none, "口头或者书面向本级有关国家机关提出询问"⟩
theorem rule_50cc24033005_12 (x : Request) :
    basis check_50cc24033005_12 x = .allowed ↔ established check_50cc24033005_12 x :=
  basis_iff check_50cc24033005_12 x
example : tests check_50cc24033005_12 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b69489f713855
原文节选
第十七条（节选）　代表可以持代表证就地进行视察。
主体许可行为
-/
def check_50cc24033005_17 : Rule := ⟨.may, none, some "代表", "持代表证就地进行视察"⟩
theorem rule_50cc24033005_17 (x : Request) :
    basis check_50cc24033005_17 x = .allowed ↔ established check_50cc24033005_17 x :=
  basis_iff check_50cc24033005_17 x
example : tests check_50cc24033005_17 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b69489f713855
原文节选
第二十一条（节选）　县、自治县、不设区的市、市辖区的人民代表大会代表可以列席原选区所在的乡、民族乡、镇的人民代表大会会议。
主体许可行为
-/
def check_50cc24033005_21 : Rule := ⟨.may, none, some "县、自治县、不设区的市、市辖区的人民代表大会代表", "列席原选区所在的乡、民族乡、镇的人民代表大会会议"⟩
theorem rule_50cc24033005_21 (x : Request) :
    basis check_50cc24033005_21 x = .allowed ↔ established check_50cc24033005_21 x :=
  basis_iff check_50cc24033005_21 x
example : tests check_50cc24033005_21 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409e098d450d8
原文节选
第三十一条（节选）　当事人因年老、残疾、重病等原因不便前往人民法院申请人身安全保护令的，可以委托其近亲属、公安机关、妇女联合会、居民委员会、村民委员会、救助管理机构代为申请。
条件许可行为
-/
def check_ba712d508c39_31 : Rule := ⟨.may, some "当事人因年老、残疾、重病等原因不便前往人民法院申请人身安全保护令的", none, "委托其近亲属、公安机关、妇女联合会、居民委员会、村民委员会、救助管理机构代为申请"⟩
theorem rule_ba712d508c39_31 (x : Request) :
    basis check_ba712d508c39_31 x = .allowed ↔ established check_ba712d508c39_31 x :=
  basis_iff check_ba712d508c39_31 x
example : tests check_ba712d508c39_31 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409e098d450d8
原文节选
第三十二条（节选）　申请人申请多项人身安全保护令措施的，人民法院可以分批多次作出。
条件许可行为
-/
def check_ba712d508c39_32 : Rule := ⟨.may, some "申请人申请多项人身安全保护令措施的", some "人民法院", "分批多次作出"⟩
theorem rule_ba712d508c39_32 (x : Request) :
    basis check_ba712d508c39_32 x = .allowed ↔ established check_ba712d508c39_32 x :=
  basis_iff check_ba712d508c39_32 x
example : tests check_ba712d508c39_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409e098d450d8
原文节选
第三十九条（节选）　县级或者设区的市级人民政府可以单独或者依托救助管理机构设立临时庇护场所。
主体许可行为
-/
def check_ba712d508c39_39 : Rule := ⟨.may, none, some "县级或者设区的市级人民政府", "单独或者依托救助管理机构设立临时庇护场所"⟩
theorem rule_ba712d508c39_39 (x : Request) :
    basis check_ba712d508c39_39 x = .allowed ↔ established check_ba712d508c39_39 x :=
  basis_iff check_ba712d508c39_39 x
example : tests check_ba712d508c39_39 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409e098d450d8
原文节选
第四十一条（节选）　家庭暴力受害人因遭受家庭暴力导致人身安全受到威胁、处于无处居住等暂时生活困境的，可以向民政部门、乡镇人民政府、街道办事处或者临时庇护场所提出临时庇护请求。
条件许可行为
-/
def check_ba712d508c39_41 : Rule := ⟨.may, some "家庭暴力受害人因遭受家庭暴力导致人身安全受到威胁、处于无处居住等暂时生活困境的", none, "向民政部门、乡镇人民政府、街道办事处或者临时庇护场所提出临时庇护请求"⟩
theorem rule_ba712d508c39_41 (x : Request) :
    basis check_ba712d508c39_41 x = .allowed ↔ established check_ba712d508c39_41 x :=
  basis_iff check_ba712d508c39_41 x
example : tests check_ba712d508c39_41 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ff63b7f73
原文节选
第十七条（节选）　台湾同胞投资者因经济活动或者商务需要从大陆前往其他国家的，可以向所在地县级以上公安机关申请办理中华人民共和国公民普通护照。
条件许可行为
-/
def check_96c1fcec6903_17 : Rule := ⟨.may, some "台湾同胞投资者因经济活动或者商务需要从大陆前往其他国家的", none, "向所在地县级以上公安机关申请办理中华人民共和国公民普通护照"⟩
theorem rule_96c1fcec6903_17 (x : Request) :
    basis check_96c1fcec6903_17 x = .allowed ↔ established check_96c1fcec6903_17 x :=
  basis_iff check_96c1fcec6903_17 x
example : tests check_96c1fcec6903_17 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128371c4876a1
原文节选
第七条（节选）　居民委员会可以分设若干居民小组。
主体许可行为
-/
def check_abc328e3d9af_7 : Rule := ⟨.may, none, some "居民委员会", "分设若干居民小组"⟩
theorem rule_abc328e3d9af_7 (x : Request) :
    basis check_abc328e3d9af_7 x = .allowed ↔ established check_abc328e3d9af_7 x :=
  basis_iff check_abc328e3d9af_7 x
example : tests check_abc328e3d9af_7 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e10a581feb
原文节选
第五十三条（节选）　公民、法人或者其他组织对人力资源和社会保障、财政等部门作出的具体行政行为不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_2445601d2c54_53 : Rule := ⟨.may, some "公民、法人或者其他组织对人力资源和社会保障、财政等部门作出的具体行政行为不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_2445601d2c54_53 (x : Request) :
    basis check_2445601d2c54_53 x = .allowed ↔ established check_2445601d2c54_53 x :=
  basis_iff check_2445601d2c54_53 x
example : tests check_2445601d2c54_53 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省实施《中华人民共和国律师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f72b6bc9
原文节选
第十一条（节选）　在经济欠发达的县（市）设立律师事务所或者分支机构的，可以按照国家规定适当放宽设立条件。
条件许可行为
-/
def check_3f7309f9e04f_11 : Rule := ⟨.may, some "在经济欠发达的县（市）设立律师事务所或者分支机构的", none, "按照国家规定适当放宽设立条件"⟩
theorem rule_3f7309f9e04f_11 (x : Request) :
    basis check_3f7309f9e04f_11 x = .allowed ↔ established check_3f7309f9e04f_11 x :=
  basis_iff check_3f7309f9e04f_11 x
example : tests check_3f7309f9e04f_11 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省实施《中华人民共和国律师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f72b6bc9
原文节选
第四十条（节选）　律师为被采取行政强制措施或者受行政处罚的当事人提供法律服务的，可以向行政部门了解案件情况、会见当事人。
条件许可行为
-/
def check_3f7309f9e04f_40 : Rule := ⟨.may, some "律师为被采取行政强制措施或者受行政处罚的当事人提供法律服务的", none, "向行政部门了解案件情况、会见当事人"⟩
theorem rule_3f7309f9e04f_40 (x : Request) :
    basis check_3f7309f9e04f_40 x = .allowed ↔ established check_3f7309f9e04f_40 x :=
  basis_iff check_3f7309f9e04f_40 x
example : tests check_3f7309f9e04f_40 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省实施《中华人民共和国律师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f72b6bc9
原文节选
第五十五条（节选）　地级以上市律师协会可以根据需要在县（区）设立律师协会工作站或者联络点。
主体许可行为
-/
def check_3f7309f9e04f_55 : Rule := ⟨.may, none, some "地级以上市律师协会", "根据需要在县（区）设立律师协会工作站或者联络点"⟩
theorem rule_3f7309f9e04f_55 (x : Request) :
    basis check_3f7309f9e04f_55 x = .allowed ↔ established check_3f7309f9e04f_55 x :=
  basis_iff check_3f7309f9e04f_55 x
example : tests check_3f7309f9e04f_55 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省实施《中华人民共和国律师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f72b6bc9
原文节选
第五十九条（节选）　律师协会制定的行业规则或者作出的决议违反法律法规或者损害国家利益、公共利益的，司法行政部门可以提出监督意见或者责令改正。
条件许可行为
-/
def check_3f7309f9e04f_59 : Rule := ⟨.may, some "律师协会制定的行业规则或者作出的决议违反法律法规或者损害国家利益、公共利益的", some "司法行政部门", "提出监督意见或者责令改正"⟩
theorem rule_3f7309f9e04f_59 (x : Request) :
    basis check_3f7309f9e04f_59 x = .allowed ↔ established check_3f7309f9e04f_59 x :=
  basis_iff check_3f7309f9e04f_59 x
example : tests check_3f7309f9e04f_59 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bfff59559a0
原文节选
第九条（节选）　小微企业可以通过集群托管、资源共享等方式履行前两款规定的消防安全职责。
主体许可行为
-/
def check_376e2d9f083a_9 : Rule := ⟨.may, none, some "小微企业", "通过集群托管、资源共享等方式履行前两款规定的消防安全职责"⟩
theorem rule_376e2d9f083a_9 (x : Request) :
    basis check_376e2d9f083a_9 x = .allowed ↔ established check_376e2d9f083a_9 x :=
  basis_iff check_376e2d9f083a_9 x
example : tests check_376e2d9f083a_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bfff59559a0
原文节选
第三十五条（节选）　国家综合性消防救援队在执行扑救火灾和应急救援任务时，可以对占用消防车通道并影响消防车通行的障碍物予以清理。
条件许可行为
-/
def check_376e2d9f083a_35 : Rule := ⟨.may, some "国家综合性消防救援队在执行扑救火灾和应急救援任务时", none, "对占用消防车通道并影响消防车通行的障碍物予以清理"⟩
theorem rule_376e2d9f083a_35 (x : Request) :
    basis check_376e2d9f083a_35 x = .allowed ↔ established check_376e2d9f083a_35 x :=
  basis_iff check_376e2d9f083a_35 x
example : tests check_376e2d9f083a_35 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省实施《中华人民共和国计量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4fae32401
原文节选
第三十七条（节选）　企业、事业单位根据需要对本单位的计量保证体系和提供数据的有效性进行评定的，可以向省、市计量行政主管部门申请计量保证体系确认。
条件许可行为
-/
def check_ee598fe0c04e_37 : Rule := ⟨.may, some "企业、事业单位根据需要对本单位的计量保证体系和提供数据的有效性进行评定的", none, "向省、市计量行政主管部门申请计量保证体系确认"⟩
theorem rule_ee598fe0c04e_37 (x : Request) :
    basis check_ee598fe0c04e_37 x = .allowed ↔ established check_ee598fe0c04e_37 x :=
  basis_iff check_ee598fe0c04e_37 x
example : tests check_ee598fe0c04e_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省实施珠江三角洲地区改革发展规划纲要保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f319f23300
原文节选
第二十五条（节选）　改革创新工作涉及面广、问题复杂的，可以在局部地区或者部分单位进行试点；
条件许可行为
-/
def check_7ac62ae1d96d_25 : Rule := ⟨.may, some "改革创新工作涉及面广、问题复杂的", none, "在局部地区或者部分单位进行试点"⟩
theorem rule_7ac62ae1d96d_25 (x : Request) :
    basis check_7ac62ae1d96d_25 x = .allowed ↔ established check_7ac62ae1d96d_25 x :=
  basis_iff check_7ac62ae1d96d_25 x
example : tests check_7ac62ae1d96d_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省岭南中药材保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194831aca724fcd
原文节选
第三十一条（节选）　需要对基地土壤、水源、空气质量进行检测的，可以委托具有资质的第三方检测。
条件许可行为
-/
def check_9a527fc6e3f4_31 : Rule := ⟨.may, some "需要对基地土壤、水源、空气质量进行检测的", none, "委托具有资质的第三方检测"⟩
theorem rule_9a527fc6e3f4_31 (x : Request) :
    basis check_9a527fc6e3f4_31 x = .allowed ↔ established check_9a527fc6e3f4_31 x :=
  basis_iff check_9a527fc6e3f4_31 x
example : tests check_9a527fc6e3f4_31 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省工伤保险条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457b5cc91dc6
原文节选
第五十条（节选）　职工有权监督用人单位参加工伤保险及缴费情况。
主体权利行使
-/
def check_bc79c915c2e6_50 : Rule := ⟨.right, none, some "职工", "监督用人单位参加工伤保险及缴费情况"⟩
theorem rule_bc79c915c2e6_50 (x : Request) :
    basis check_bc79c915c2e6_50 x = .entitled ↔ established check_bc79c915c2e6_50 x :=
  basis_iff check_bc79c915c2e6_50 x
example : tests check_bc79c915c2e6_50 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省工伤保险条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457b5cc91dc6
原文节选
第五十一条（节选）　用人单位和职工有权向税务部门和社会保险经办机构查询本单位工伤保险缴费和工伤保险待遇支付情况。
主体权利行使
-/
def check_bc79c915c2e6_51 : Rule := ⟨.right, none, some "用人单位和职工", "向税务部门和社会保险经办机构查询本单位工伤保险缴费和工伤保险待遇支付情况"⟩
theorem rule_bc79c915c2e6_51 (x : Request) :
    basis check_bc79c915c2e6_51 x = .entitled ↔ established check_bc79c915c2e6_51 x :=
  basis_iff check_bc79c915c2e6_51 x
example : tests check_bc79c915c2e6_51 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省工艺美术保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179effc9ce5780e
原文节选
第二十六条（节选）　符合条件的，可以申请省工艺美术大师认定。
条件许可行为
-/
def check_b2616f76cfd7_26 : Rule := ⟨.may, some "符合条件的", none, "申请省工艺美术大师认定"⟩
theorem rule_b2616f76cfd7_26 (x : Request) :
    basis check_b2616f76cfd7_26 x = .allowed ↔ established check_b2616f76cfd7_26 x :=
  basis_iff check_b2616f76cfd7_26 x
example : tests check_b2616f76cfd7_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省工艺美术保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179effc9ce5780e
原文节选
第二十七条（节选）　工艺美术大师带徒授艺的，所在地人民政府以及所在单位可以予以授艺补贴。
条件许可行为
-/
def check_b2616f76cfd7_27 : Rule := ⟨.may, some "工艺美术大师带徒授艺的", some "所在地人民政府以及所在单位", "予以授艺补贴"⟩
theorem rule_b2616f76cfd7_27 (x : Request) :
    basis check_b2616f76cfd7_27 x = .allowed ↔ established check_b2616f76cfd7_27 x :=
  basis_iff check_b2616f76cfd7_27 x
example : tests check_b2616f76cfd7_27 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省市场监管条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5d4e60c08c6
原文节选
第十条（节选）　省人民政府可以整合监管部门的职能,依法决定一个监管部门相对集中行使市场监管领域的行政处罚权。
主体许可行为
-/
def check_4dc9ee201108_10 : Rule := ⟨.may, none, some "省人民政府", "整合监管部门的职能,依法决定一个监管部门相对集中行使市场监管领域的行政处罚权"⟩
theorem rule_4dc9ee201108_10 (x : Request) :
    basis check_4dc9ee201108_10 x = .allowed ↔ established check_4dc9ee201108_10 x :=
  basis_iff check_4dc9ee201108_10 x
example : tests check_4dc9ee201108_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省市场监管条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5d4e60c08c6
原文节选
第三十一条（节选）　对市场主体违法行为依法不予行政处罚的，监管部门可以对其进行劝告、提醒、建议、约谈、告诫。
条件许可行为
-/
def check_4dc9ee201108_31 : Rule := ⟨.may, some "对市场主体违法行为依法不予行政处罚的", some "监管部门", "对其进行劝告、提醒、建议、约谈、告诫"⟩
theorem rule_4dc9ee201108_31 (x : Request) :
    basis check_4dc9ee201108_31 x = .allowed ↔ established check_4dc9ee201108_31 x :=
  basis_iff check_4dc9ee201108_31 x
example : tests check_4dc9ee201108_31 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省市场监管条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5d4e60c08c6
原文节选
第四十条（节选）　不同的监管部门在履行监管职责过程中，可以开展联合执法。
条件许可行为
-/
def check_4dc9ee201108_40 : Rule := ⟨.may, some "不同的监管部门在履行监管职责过程中", none, "开展联合执法"⟩
theorem rule_4dc9ee201108_40 (x : Request) :
    basis check_4dc9ee201108_40 x = .allowed ↔ established check_4dc9ee201108_40 x :=
  basis_iff check_4dc9ee201108_40 x
example : tests check_4dc9ee201108_40 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省建设工程项目使用袋装水泥和现场搅拌混凝土行政许可规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837d83e775d
原文节选
第八条（节选）　省人民政府可以根据本规定制订实施细则。
主体许可行为
-/
def check_5213b25b3178_8 : Rule := ⟨.may, none, some "省人民政府", "根据本规定制订实施细则"⟩
theorem rule_5213b25b3178_8 (x : Request) :
    basis check_5213b25b3178_8 x = .allowed ↔ established check_5213b25b3178_8 x :=
  basis_iff check_5213b25b3178_8 x
example : tests check_5213b25b3178_8 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省归侨侨眷权益保护实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fe24c0faf
原文节选
第二十二条（节选）　归侨、侨眷的合法权益受到侵害时，有权要求有关主管部门依法处理或者依法向人民法院提起诉讼。
条件权利行使
-/
def check_a17c065ff8c9_22 : Rule := ⟨.right, some "归侨、侨眷的合法权益受到侵害时", none, "要求有关主管部门依法处理或者依法向人民法院提起诉讼"⟩
theorem rule_a17c065ff8c9_22 (x : Request) :
    basis check_a17c065ff8c9_22 x = .entitled ↔ established check_a17c065ff8c9_22 x :=
  basis_iff check_a17c065ff8c9_22 x
example : tests check_a17c065ff8c9_22 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176609eff7276bf
原文节选
第十条（节选）　志愿服务组织可以依法成立行业组织。
主体许可行为
-/
def check_2965f1952397_10 : Rule := ⟨.may, none, some "志愿服务组织", "依法成立行业组织"⟩
theorem rule_2965f1952397_10 (x : Request) :
    basis check_2965f1952397_10 x = .allowed ↔ established check_2965f1952397_10 x :=
  basis_iff check_2965f1952397_10 x
example : tests check_2965f1952397_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176609eff7276bf
原文节选
第十三条（节选）　志愿服务组织可以招募志愿者开展志愿服务活动；
主体许可行为
-/
def check_2965f1952397_13 : Rule := ⟨.may, none, some "志愿服务组织", "招募志愿者开展志愿服务活动"⟩
theorem rule_2965f1952397_13 (x : Request) :
    basis check_2965f1952397_13 x = .allowed ↔ established check_2965f1952397_13 x :=
  basis_iff check_2965f1952397_13 x
example : tests check_2965f1952397_13 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省房地产开发经营条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017660b8c6b97752
原文节选
第三十条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_b412aa7e86aa_30 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_b412aa7e86aa_30 (x : Request) :
    basis check_b412aa7e86aa_30 x = .allowed ↔ established check_b412aa7e86aa_30 x :=
  basis_iff check_b412aa7e86aa_30 x
example : tests check_b412aa7e86aa_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省房地产评估条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766aaf47e07e87
原文节选
第十二条（节选）　房地产评估专业人员可以依法组织专业协会。
主体许可行为
-/
def check_975a2db0da3d_12 : Rule := ⟨.may, none, some "房地产评估专业人员", "依法组织专业协会"⟩
theorem rule_975a2db0da3d_12 (x : Request) :
    basis check_975a2db0da3d_12 x = .allowed ↔ established check_975a2db0da3d_12 x :=
  basis_iff check_975a2db0da3d_12 x
example : tests check_975a2db0da3d_12 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省房地产评估条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766aaf47e07e87
原文节选
第十八条（节选）　当事人对行政处罚决定不服的，可以依法申请复议或者向人民法院起诉。
条件许可行为
-/
def check_975a2db0da3d_18 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请复议或者向人民法院起诉"⟩
theorem rule_975a2db0da3d_18 (x : Request) :
    basis check_975a2db0da3d_18 x = .allowed ↔ established check_975a2db0da3d_18 x :=
  basis_iff check_975a2db0da3d_18 x
example : tests check_975a2db0da3d_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省技能人才发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a34839f4454
原文节选
第二十七条（节选）　符合条件的，可以破格晋升职业技能等级。
条件许可行为
-/
def check_eeaad685b987_27 : Rule := ⟨.may, some "符合条件的", none, "破格晋升职业技能等级"⟩
theorem rule_eeaad685b987_27 (x : Request) :
    basis check_eeaad685b987_27 x = .allowed ↔ established check_eeaad685b987_27 x :=
  basis_iff check_eeaad685b987_27 x
example : tests check_eeaad685b987_27 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省技能人才发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a34839f4454
原文节选
第三十一条（节选）　技能人才符合《中华人民共和国个人所得税法》相关规定的，可以依法享受个人所得税继续教育专项附加扣除政策。
条件许可行为
-/
def check_eeaad685b987_31 : Rule := ⟨.may, some "技能人才符合《中华人民共和国个人所得税法》相关规定的", none, "依法享受个人所得税继续教育专项附加扣除政策"⟩
theorem rule_eeaad685b987_31 (x : Request) :
    basis check_eeaad685b987_31 x = .allowed ↔ established check_eeaad685b987_31 x :=
  basis_iff check_eeaad685b987_31 x
example : tests check_eeaad685b987_31 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省政务服务数字化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c5d27703b1b96
原文节选
第二十四条（节选）　申请人可以委托代理人办理政务服务事项。
主体许可行为
-/
def check_dfc53b17879f_24 : Rule := ⟨.may, none, some "申请人", "委托代理人办理政务服务事项"⟩
theorem rule_dfc53b17879f_24 (x : Request) :
    basis check_dfc53b17879f_24 x = .allowed ↔ established check_dfc53b17879f_24 x :=
  basis_iff check_dfc53b17879f_24 x
example : tests check_dfc53b17879f_24 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843773f02f4
原文节选
第五十四条（节选）　未成年人生活无着的，可以直接或者通过监护人、所在学校、基层群众性自治组织向民政部门申请生活安置。
条件许可行为
-/
def check_a2efe1393b67_54 : Rule := ⟨.may, some "未成年人生活无着的", none, "直接或者通过监护人、所在学校、基层群众性自治组织向民政部门申请生活安置"⟩
theorem rule_a2efe1393b67_54 (x : Request) :
    basis check_a2efe1393b67_54 x = .allowed ↔ established check_a2efe1393b67_54 x :=
  basis_iff check_a2efe1393b67_54 x
example : tests check_a2efe1393b67_54 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533f105753c14
原文节选
第二十四条（节选）　县级以上生态环境主管部门可以在机动车停放地对在用机动车进行排气污染抽检。
主体许可行为
-/
def check_648788fd1c7e_24 : Rule := ⟨.may, none, some "县级以上生态环境主管部门", "在机动车停放地对在用机动车进行排气污染抽检"⟩
theorem rule_648788fd1c7e_24 (x : Request) :
    basis check_648788fd1c7e_24 x = .allowed ↔ established check_648788fd1c7e_24 x :=
  basis_iff check_648788fd1c7e_24 x
example : tests check_648788fd1c7e_24 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省林木林地权属争议调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d73256c4111dd
原文节选
第五条（节选）　当事人协商不成的，可以申请行政调处；
条件许可行为
-/
def check_49b213a3db02_5 : Rule := ⟨.may, some "当事人协商不成的", none, "申请行政调处"⟩
theorem rule_49b213a3db02_5 (x : Request) :
    basis check_49b213a3db02_5 x = .allowed ↔ established check_49b213a3db02_5 x :=
  basis_iff check_49b213a3db02_5 x
example : tests check_49b213a3db02_5 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省林木林地权属争议调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d73256c4111dd
原文节选
第十六条（节选）　对当事人提供的权属凭证提出异议的，可以通过司法鉴定确定真伪。
条件许可行为
-/
def check_49b213a3db02_16 : Rule := ⟨.may, some "对当事人提供的权属凭证提出异议的", none, "通过司法鉴定确定真伪"⟩
theorem rule_49b213a3db02_16 (x : Request) :
    basis check_49b213a3db02_16 x = .allowed ↔ established check_49b213a3db02_16 x :=
  basis_iff check_49b213a3db02_16 x
example : tests check_49b213a3db02_16 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省林木林地权属争议调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d73256c4111dd
原文节选
第二十一条（节选）　属国有单位之间的，可以以行政区域界线确定权属。
条件许可行为
-/
def check_49b213a3db02_21 : Rule := ⟨.may, some "属国有单位之间的", none, "以行政区域界线确定权属"⟩
theorem rule_49b213a3db02_21 (x : Request) :
    basis check_49b213a3db02_21 x = .allowed ↔ established check_49b213a3db02_21 x :=
  basis_iff check_49b213a3db02_21 x
example : tests check_49b213a3db02_21 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省林木林地权属争议调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d73256c4111dd
原文节选
第三十三条（节选）　申请人对驳回申请决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_49b213a3db02_33 : Rule := ⟨.may, some "申请人对驳回申请决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_49b213a3db02_33 (x : Request) :
    basis check_49b213a3db02_33 x = .allowed ↔ established check_49b213a3db02_33 x :=
  basis_iff check_49b213a3db02_33 x
example : tests check_49b213a3db02_33 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省林木林地权属争议调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d73256c4111dd
原文节选
第五十一条（节选）　当事人认为调处人员与林权争议有利害关系或者其他关系可能影响公正处理的，可以申请回避；
条件许可行为
-/
def check_49b213a3db02_51 : Rule := ⟨.may, some "当事人认为调处人员与林权争议有利害关系或者其他关系可能影响公正处理的", none, "申请回避"⟩
theorem rule_49b213a3db02_51 (x : Request) :
    basis check_49b213a3db02_51 x = .allowed ↔ established check_49b213a3db02_51 x :=
  basis_iff check_49b213a3db02_51 x
example : tests check_49b213a3db02_51 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省查处生产销售假冒伪劣商品违法行为条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313032d2
原文节选
第四十九条（节选）　用户和消费者有权要求生产者、销售者提供的商品符合保障人身、财产安全的要求；
主体权利行使
-/
def check_cc1bc7fc310f_49 : Rule := ⟨.right, none, some "用户和消费者", "要求生产者、销售者提供的商品符合保障人身、财产安全的要求"⟩
theorem rule_cc1bc7fc310f_49 (x : Request) :
    basis check_cc1bc7fc310f_49 x = .entitled ↔ established check_cc1bc7fc310f_49 x :=
  basis_iff check_cc1bc7fc310f_49 x
example : tests check_cc1bc7fc310f_49 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省查处生产销售假冒伪劣商品违法行为条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313032d2
原文节选
第六十三条（节选）　当事人对监督管理部门作出的处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_cc1bc7fc310f_63 : Rule := ⟨.may, some "当事人对监督管理部门作出的处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_cc1bc7fc310f_63 (x : Request) :
    basis check_cc1bc7fc310f_63 x = .allowed ↔ established check_cc1bc7fc310f_63 x :=
  basis_iff check_cc1bc7fc310f_63 x
example : tests check_cc1bc7fc310f_63 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e29fa0cdb
原文节选
第十三条（节选）　公民可以建立个人档案馆。
主体许可行为
-/
def check_a0809deadbb0_13 : Rule := ⟨.may, none, some "公民", "建立个人档案馆"⟩
theorem rule_a0809deadbb0_13 (x : Request) :
    basis check_a0809deadbb0_13 x = .allowed ↔ established check_a0809deadbb0_13 x :=
  basis_iff check_a0809deadbb0_13 x
example : tests check_a0809deadbb0_13 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省森林保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188c1f333ec3439
原文节选
第四十七条（节选）　农村居民采伐自留山和个人承包集体林地上的林木的，县级人民政府林业主管部门可以委托乡镇人民政府或者街道办事处核发采伐许可证。
条件许可行为
-/
def check_3dc273cf44ae_47 : Rule := ⟨.may, some "农村居民采伐自留山和个人承包集体林地上的林木的", some "县级人民政府林业主管部门", "委托乡镇人民政府或者街道办事处核发采伐许可证"⟩
theorem rule_3dc273cf44ae_47 (x : Request) :
    basis check_3dc273cf44ae_47 x = .allowed ↔ established check_3dc273cf44ae_47 x :=
  basis_iff check_3dc273cf44ae_47 x
example : tests check_3dc273cf44ae_47 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省森林保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188c1f333ec3439
原文节选
第六十二条（节选）　逾期未完成的，可以处未完成造林任务所需费用二倍以下的罚款。
条件许可行为
-/
def check_3dc273cf44ae_62 : Rule := ⟨.may, some "逾期未完成的", none, "处未完成造林任务所需费用二倍以下的罚款"⟩
theorem rule_3dc273cf44ae_62 (x : Request) :
    basis check_3dc273cf44ae_62 x = .allowed ↔ established check_3dc273cf44ae_62 x :=
  basis_iff check_3dc273cf44ae_62 x
example : tests check_3dc273cf44ae_62 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca70bfdb90f7a
原文节选
第二十五条（节选）　县级人民政府可以委托其林业主管部门或者乡镇人民政府、街道办事处审批野外用火。
主体许可行为
-/
def check_c93d9065b1c4_25 : Rule := ⟨.may, none, some "县级人民政府", "委托其林业主管部门或者乡镇人民政府、街道办事处审批野外用火"⟩
theorem rule_c93d9065b1c4_25 (x : Request) :
    basis check_c93d9065b1c4_25 x = .allowed ↔ established check_c93d9065b1c4_25 x :=
  basis_iff check_c93d9065b1c4_25 x
example : tests check_c93d9065b1c4_25 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省气瓶安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4b00127236d
原文节选
第二十五条（节选）　瓶装气体使用人发现气瓶涂敷的信息与销售凭据不一致、超过检验合格有效期或者可能存在其他安全隐患的，有权拒收并要求调换瓶装气体。
条件权利行使
-/
def check_77abbe477540_25 : Rule := ⟨.right, some "瓶装气体使用人发现气瓶涂敷的信息与销售凭据不一致、超过检验合格有效期或者可能存在其他安全隐患的", none, "拒收并要求调换瓶装气体"⟩
theorem rule_77abbe477540_25 (x : Request) :
    basis check_77abbe477540_25 x = .entitled ↔ established check_77abbe477540_25 x :=
  basis_iff check_77abbe477540_25 x
example : tests check_77abbe477540_25 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省水产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4bd27202430
原文节选
第十条（节选）　任何单位和个人可以对水产品质量安全违法行为进行举报、投诉。
主体许可行为
-/
def check_60ca16bfb4cf_10 : Rule := ⟨.may, none, some "任何单位和个人", "对水产品质量安全违法行为进行举报、投诉"⟩
theorem rule_60ca16bfb4cf_10 (x : Request) :
    basis check_60ca16bfb4cf_10 x = .allowed ↔ established check_60ca16bfb4cf_10 x :=
  basis_iff check_60ca16bfb4cf_10 x
example : tests check_60ca16bfb4cf_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省水产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4bd27202430
原文节选
第三十七条（节选）　被抽检人对水产品检验结果有异议的，可以依法申请复检。
条件许可行为
-/
def check_60ca16bfb4cf_37 : Rule := ⟨.may, some "被抽检人对水产品检验结果有异议的", none, "依法申请复检"⟩
theorem rule_60ca16bfb4cf_37 (x : Request) :
    basis check_60ca16bfb4cf_37 x = .allowed ↔ established check_60ca16bfb4cf_37 x :=
  basis_iff check_60ca16bfb4cf_37 x
example : tests check_60ca16bfb4cf_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac79d494030
原文节选
第二十三条（节选）　县级以上河长制办公室、镇级承担河湖长制实施工作的机构可以选聘热心河湖保护工作的个人担任民间河长湖长。
主体许可行为
-/
def check_acca8ae37184_23 : Rule := ⟨.may, none, some "县级以上河长制办公室、镇级承担河湖长制实施工作的机构", "选聘热心河湖保护工作的个人担任民间河长湖长"⟩
theorem rule_acca8ae37184_23 (x : Request) :
    basis check_acca8ae37184_23 x = .allowed ↔ established check_acca8ae37184_23 x :=
  basis_iff check_acca8ae37184_23 x
example : tests check_acca8ae37184_23 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac79d494030
原文节选
第二十七条（节选）　任何单位和个人有权对河湖管理保护和合理利用有关问题进行投诉、举报。
主体权利行使
-/
def check_acca8ae37184_27 : Rule := ⟨.right, none, some "任何单位和个人", "对河湖管理保护和合理利用有关问题进行投诉、举报"⟩
theorem rule_acca8ae37184_27 (x : Request) :
    basis check_acca8ae37184_27 x = .entitled ↔ established check_acca8ae37184_27 x :=
  basis_iff check_acca8ae37184_27 x
example : tests check_acca8ae37184_27 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c81208f18581d
原文节选
第八条（节选）　对查证属实的，可以对举报人和投诉人给予相应奖励。
条件许可行为
-/
def check_bdb86caab565_8 : Rule := ⟨.may, some "对查证属实的", none, "对举报人和投诉人给予相应奖励"⟩
theorem rule_bdb86caab565_8 (x : Request) :
    basis check_bdb86caab565_8 x = .allowed ↔ established check_bdb86caab565_8 x :=
  basis_iff check_bdb86caab565_8 x
example : tests check_bdb86caab565_8 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c81208f18581d
原文节选
第三十六条（节选）　上级人民政府水行政主管部门可以对本行政区域内河道采砂、运砂、停泊等违法行为直接进行查处。
主体许可行为
-/
def check_bdb86caab565_36 : Rule := ⟨.may, none, some "上级人民政府水行政主管部门", "对本行政区域内河道采砂、运砂、停泊等违法行为直接进行查处"⟩
theorem rule_bdb86caab565_36 (x : Request) :
    basis check_bdb86caab565_36 x = .allowed ↔ established check_bdb86caab565_36 x :=
  basis_iff check_bdb86caab565_36 x
example : tests check_bdb86caab565_36 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f7a23b72a74f7
原文节选
第十三条（节选）　经济困难公民、符合法定条件的其他当事人在遇有法律问题或者因合法权益受到侵害主张相关权利时没有委托代理人的，可以向法律援助机构申请法律援助。
条件许可行为
-/
def check_722b769ff7dd_13 : Rule := ⟨.may, some "经济困难公民、符合法定条件的其他当事人在遇有法律问题或者因合法权益受到侵害主张相关权利时没有委托代理人的", none, "向法律援助机构申请法律援助"⟩
theorem rule_722b769ff7dd_13 (x : Request) :
    basis check_722b769ff7dd_13 x = .allowed ↔ established check_722b769ff7dd_13 x :=
  basis_iff check_722b769ff7dd_13 x
example : tests check_722b769ff7dd_13 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f7a23b72a74f7
原文节选
第二十七条（节选）　县级人民政府司法行政部门所属法律援助机构受理的案件量过大、超过其办理能力的，可以报请地级以上市人民政府司法行政部门按照就近、便利的原则协调其他法律援助机构办理。
条件许可行为
-/
def check_722b769ff7dd_27 : Rule := ⟨.may, some "县级人民政府司法行政部门所属法律援助机构受理的案件量过大、超过其办理能力的", none, "报请地级以上市人民政府司法行政部门按照就近、便利的原则协调其他法律援助机构办理"⟩
theorem rule_722b769ff7dd_27 (x : Request) :
    basis check_722b769ff7dd_27 x = .allowed ↔ established check_722b769ff7dd_27 x :=
  basis_iff check_722b769ff7dd_27 x
example : tests check_722b769ff7dd_27 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
