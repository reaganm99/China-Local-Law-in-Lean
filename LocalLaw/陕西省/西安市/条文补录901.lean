import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《西安历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d4cd5922612
原文节选
第二十五条（节选）　没有规定的，市资源规划主管部门可以根据需要组织编制。
条件许可行为
-/
def check_d27836e9ba4b_25 : Rule := ⟨.may, some "没有规定的", some "市资源规划主管部门", "根据需要组织编制"⟩
theorem rule_d27836e9ba4b_25 (x : Request) :
    basis check_d27836e9ba4b_25 x = .allowed ↔ established check_d27836e9ba4b_25 x :=
  basis_iff check_d27836e9ba4b_25 x
example : tests check_d27836e9ba4b_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西安历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d4cd5922612
原文节选
第七十条（节选）　市、区县人民政府可以通过政策引导、资金资助、简化手续和技术指导等方式促进历史建筑和工业遗产的活化利用。
主体许可行为
-/
def check_d27836e9ba4b_70 : Rule := ⟨.may, none, some "市、区县人民政府", "通过政策引导、资金资助、简化手续和技术指导等方式促进历史建筑和工业遗产的活化利用"⟩
theorem rule_d27836e9ba4b_70 (x : Request) :
    basis check_d27836e9ba4b_70 x = .allowed ↔ established check_d27836e9ba4b_70 x :=
  basis_iff check_d27836e9ba4b_70 x
example : tests check_d27836e9ba4b_70 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西安市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf3943a55
原文节选
第三十一条（节选）　学校已先行赔付的，可以向提供物品与服务的单位、个人追偿。
条件许可行为
-/
def check_143a44566586_31 : Rule := ⟨.may, some "学校已先行赔付的", none, "向提供物品与服务的单位、个人追偿"⟩
theorem rule_143a44566586_31 (x : Request) :
    basis check_143a44566586_31 x = .allowed ↔ established check_143a44566586_31 x :=
  basis_iff check_143a44566586_31 x
example : tests check_143a44566586_31 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西安市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e54c1a5b37c7a
原文节选
第九条（节选）　举办单位申请年度内在同一场馆举办同等规模、相同内容的多场次会展活动的，相关部门可以按照规定采取一次许可的方式办理。
条件许可行为
-/
def check_e3e6db7db8c6_9 : Rule := ⟨.may, some "举办单位申请年度内在同一场馆举办同等规模、相同内容的多场次会展活动的", some "相关部门", "按照规定采取一次许可的方式办理"⟩
theorem rule_e3e6db7db8c6_9 (x : Request) :
    basis check_e3e6db7db8c6_9 x = .allowed ↔ established check_e3e6db7db8c6_9 x :=
  basis_iff check_e3e6db7db8c6_9 x
example : tests check_e3e6db7db8c6_9 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西安市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1173f1ff9
原文节选
第三十九条（节选）　职工、单位对住房公积金账户内的存缴余额有异议的，可以申请受委托银行复核；
条件许可行为
-/
def check_aa3fb0c3dd9d_39 : Rule := ⟨.may, some "职工、单位对住房公积金账户内的存缴余额有异议的", none, "申请受委托银行复核"⟩
theorem rule_aa3fb0c3dd9d_39 (x : Request) :
    basis check_aa3fb0c3dd9d_39 x = .allowed ↔ established check_aa3fb0c3dd9d_39 x :=
  basis_iff check_aa3fb0c3dd9d_39 x
example : tests check_aa3fb0c3dd9d_39 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西安市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1173f1ff9
原文节选
第四十七条（节选）　当事人对行政处罚不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_aa3fb0c3dd9d_47 : Rule := ⟨.may, some "当事人对行政处罚不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_aa3fb0c3dd9d_47 (x : Request) :
    basis check_aa3fb0c3dd9d_47 x = .allowed ↔ established check_aa3fb0c3dd9d_47 x :=
  basis_iff check_aa3fb0c3dd9d_47 x
example : tests check_aa3fb0c3dd9d_47 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西安市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f79add58a5ca3
原文节选
第二十四条（节选）　对单位处以1万元以上罚款和对个人处以2000元以上罚款的，当事人有权要求举行听证。
条件权利行使
-/
def check_70f79fc066e5_24 : Rule := ⟨.right, some "对单位处以1万元以上罚款和对个人处以2000元以上罚款的", some "当事人", "要求举行听证"⟩
theorem rule_70f79fc066e5_24 (x : Request) :
    basis check_70f79fc066e5_24 x = .entitled ↔ established check_70f79fc066e5_24 x :=
  basis_iff check_70f79fc066e5_24 x
example : tests check_70f79fc066e5_24 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西安市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f79add58a5ca3
原文节选
第二十五条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼；
条件许可行为
-/
def check_70f79fc066e5_25 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_70f79fc066e5_25 (x : Request) :
    basis check_70f79fc066e5_25 x = .allowed ↔ established check_70f79fc066e5_25 x :=
  basis_iff check_70f79fc066e5_25 x
example : tests check_70f79fc066e5_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西安市保护消费者合法权益条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017859659a677c5f
原文节选
第七条（节选）　消费者在购买商品或者接受服务时，有权要求经营者提供正式发票等购货凭证、服务单据以及必要的技术指导和售后服务。
条件权利行使
-/
def check_7193f0a2cdcc_7 : Rule := ⟨.right, some "消费者在购买商品或者接受服务时", none, "要求经营者提供正式发票等购货凭证、服务单据以及必要的技术指导和售后服务"⟩
theorem rule_7193f0a2cdcc_7 (x : Request) :
    basis check_7193f0a2cdcc_7 x = .entitled ↔ established check_7193f0a2cdcc_7 x :=
  basis_iff check_7193f0a2cdcc_7 x
example : tests check_7193f0a2cdcc_7 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西安市保护消费者合法权益条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017859659a677c5f
原文节选
第八条（节选）　消费者有权要求广告的经营者提供经营者的真实名称、地址。
主体权利行使
-/
def check_7193f0a2cdcc_8 : Rule := ⟨.right, none, some "消费者", "要求广告的经营者提供经营者的真实名称、地址"⟩
theorem rule_7193f0a2cdcc_8 (x : Request) :
    basis check_7193f0a2cdcc_8 x = .entitled ↔ established check_7193f0a2cdcc_8 x :=
  basis_iff check_7193f0a2cdcc_8 x
example : tests check_7193f0a2cdcc_8 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西安市保护消费者合法权益条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017859659a677c5f
原文节选
第九条（节选）　消费者在投诉、申诉后，有权获知处理结果。
条件权利行使
-/
def check_7193f0a2cdcc_9 : Rule := ⟨.right, some "消费者在投诉、申诉后", none, "获知处理结果"⟩
theorem rule_7193f0a2cdcc_9 (x : Request) :
    basis check_7193f0a2cdcc_9 x = .entitled ↔ established check_7193f0a2cdcc_9 x :=
  basis_iff check_7193f0a2cdcc_9 x
example : tests check_7193f0a2cdcc_9 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西安市保护消费者合法权益条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017859659a677c5f
原文节选
第二十七条（节选）　消费者协会可以接受有关行政部门的委托对侵害消费者权益的行为进行调查。
主体许可行为
-/
def check_7193f0a2cdcc_27 : Rule := ⟨.may, none, some "消费者协会", "接受有关行政部门的委托对侵害消费者权益的行为进行调查"⟩
theorem rule_7193f0a2cdcc_27 (x : Request) :
    basis check_7193f0a2cdcc_27 x = .allowed ↔ established check_7193f0a2cdcc_27 x :=
  basis_iff check_7193f0a2cdcc_27 x
example : tests check_7193f0a2cdcc_27 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西安市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195601158c91b05
原文节选
第四十八条（节选）　乘客拒不接受安全检查的，公共汽车驾驶员、乘务员或者安保人员可以拒绝其乘车。
条件许可行为
-/
def check_deb1de553f84_48 : Rule := ⟨.may, some "乘客拒不接受安全检查的", some "公共汽车驾驶员、乘务员或者安保人员", "拒绝其乘车"⟩
theorem rule_deb1de553f84_48 (x : Request) :
    basis check_deb1de553f84_48 x = .allowed ↔ established check_deb1de553f84_48 x :=
  basis_iff check_deb1de553f84_48 x
example : tests check_deb1de553f84_48 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西安市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ff720e129c
原文节选
第五十七条（节选）　拒不改正的，公园管理单位有权采取拒绝为其提供服务、封闭相关区域等措施。
条件权利行使
-/
def check_429505fb179b_57 : Rule := ⟨.right, some "拒不改正的", some "公园管理单位", "采取拒绝为其提供服务、封闭相关区域等措施"⟩
theorem rule_429505fb179b_57 (x : Request) :
    basis check_429505fb179b_57 x = .entitled ↔ established check_429505fb179b_57 x :=
  basis_iff check_429505fb179b_57 x
example : tests check_429505fb179b_57 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西安市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448dbf65d6c78
原文节选
第五十八条（节选）　政府举办的养老机构和社会力量举办的非营利性养老机构可以依法使用国有划拨土地或者农村集体所有土地。
主体许可行为
-/
def check_9d9c457ca49c_58 : Rule := ⟨.may, none, some "政府举办的养老机构和社会力量举办的非营利性养老机构", "依法使用国有划拨土地或者农村集体所有土地"⟩
theorem rule_9d9c457ca49c_58 (x : Request) :
    basis check_9d9c457ca49c_58 x = .allowed ↔ established check_9d9c457ca49c_58 x :=
  basis_iff check_9d9c457ca49c_58 x
example : tests check_9d9c457ca49c_58 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西安市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dcc1283
原文节选
第四十五条（节选）　乘客与驾驶员因乘车、收费发生争议的，可以请求出租汽车行业管理机构予以处理。
条件许可行为
-/
def check_64a2967834fa_45 : Rule := ⟨.may, some "乘客与驾驶员因乘车、收费发生争议的", none, "请求出租汽车行业管理机构予以处理"⟩
theorem rule_64a2967834fa_45 (x : Request) :
    basis check_64a2967834fa_45 x = .allowed ↔ established check_64a2967834fa_45 x :=
  basis_iff check_64a2967834fa_45 x
example : tests check_64a2967834fa_45 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西安市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f796f22df7e09
原文节选
第十八条（节选）　古树名木保护行政管理部门可以根据需要对古树名木设置支撑、围栏、避雷针、标牌或者排水沟等相关保护设施。
主体许可行为
-/
def check_61d81efdf0f2_18 : Rule := ⟨.may, none, some "古树名木保护行政管理部门", "根据需要对古树名木设置支撑、围栏、避雷针、标牌或者排水沟等相关保护设施"⟩
theorem rule_61d81efdf0f2_18 (x : Request) :
    basis check_61d81efdf0f2_18 x = .allowed ↔ established check_61d81efdf0f2_18 x :=
  basis_iff check_61d81efdf0f2_18 x
example : tests check_61d81efdf0f2_18 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913a7eb30025f
原文节选
第六十七条（节选）　有关的专门委员会和常务委员会工作委员会可以组织对有关法规或者法规中有关规定进行立法后评估。
主体许可行为
-/
def check_3c64ec771c33_67 : Rule := ⟨.may, none, some "有关的专门委员会和常务委员会工作委员会", "组织对有关法规或者法规中有关规定进行立法后评估"⟩
theorem rule_3c64ec771c33_67 (x : Request) :
    basis check_3c64ec771c33_67 x = .allowed ↔ established check_3c64ec771c33_67 x :=
  basis_iff check_3c64ec771c33_67 x
example : tests check_3c64ec771c33_67 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913a7eb30025f
原文节选
第八十三条（节选）　市人民代表大会专门委员会、常务委员会工作委员会在审查中认为市人民政府规章的内容同宪法、法律、行政法规、省地方性法规、市地方性法规或者省人民政府规章相抵触或者存在合法性问题的，可以向制定机关提出书面审查意见；
条件许可行为
-/
def check_3c64ec771c33_83 : Rule := ⟨.may, some "市人民代表大会专门委员会、常务委员会工作委员会在审查中认为市人民政府规章的内容同宪法、法律、行政法规、省地方性法规、市地方性法规或者省人民政府规章相抵触或者存在合法性问题的", none, "向制定机关提出书面审查意见"⟩
theorem rule_3c64ec771c33_83 (x : Request) :
    basis check_3c64ec771c33_83 x = .allowed ↔ established check_3c64ec771c33_83 x :=
  basis_iff check_3c64ec771c33_83 x
example : tests check_3c64ec771c33_83 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西安市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b017fda6c76b22263
原文节选
第四十七条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_9c186aef0df5_47 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_9c186aef0df5_47 (x : Request) :
    basis check_9c186aef0df5_47 x = .allowed ↔ established check_9c186aef0df5_47 x :=
  basis_iff check_9c186aef0df5_47 x
example : tests check_9c186aef0df5_47 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西安市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6d12c22301
原文节选
第七十三条（节选）　情节严重的，可以提请有关行政管理部门依照有关法律、法规责令停业整顿、降低资质或者吊销资质证书等处罚。
条件许可行为
-/
def check_c9ea1e6622f2_73 : Rule := ⟨.may, some "情节严重的", none, "提请有关行政管理部门依照有关法律、法规责令停业整顿、降低资质或者吊销资质证书等处罚"⟩
theorem rule_c9ea1e6622f2_73 (x : Request) :
    basis check_c9ea1e6622f2_73 x = .allowed ↔ established check_c9ea1e6622f2_73 x :=
  basis_iff check_c9ea1e6622f2_73 x
example : tests check_c9ea1e6622f2_73 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西安市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191970647f51a03
原文节选
第四十一条（节选）　用户或者城市供水企业对贸易结算水表准确度有异议的，可以申请有相应资质的计量检定机构检定。
条件许可行为
-/
def check_ae05c865e4a8_41 : Rule := ⟨.may, some "用户或者城市供水企业对贸易结算水表准确度有异议的", none, "申请有相应资质的计量检定机构检定"⟩
theorem rule_ae05c865e4a8_41 (x : Request) :
    basis check_ae05c865e4a8_41 x = .allowed ↔ established check_ae05c865e4a8_41 x :=
  basis_iff check_ae05c865e4a8_41 x
example : tests check_ae05c865e4a8_41 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西安市城市地下综合管廊条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79d566f8545c
原文节选
第二十五条（节选）　综合管廊运营期间通过收费不能弥补建设、运营成本的，市、区县人民政府可以根据实际情况给予适当补贴。
条件许可行为
-/
def check_917b78c19c03_25 : Rule := ⟨.may, some "综合管廊运营期间通过收费不能弥补建设、运营成本的", some "市、区县人民政府", "根据实际情况给予适当补贴"⟩
theorem rule_917b78c19c03_25 (x : Request) :
    basis check_917b78c19c03_25 x = .allowed ↔ established check_917b78c19c03_25 x :=
  basis_iff check_917b78c19c03_25 x
example : tests check_917b78c19c03_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西安市城市房屋租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f794a88c443da
原文节选
第二十七条（节选）　协商不成的，可以向房屋租赁管理机构申请调解或者向人民法院提起诉讼。
条件许可行为
-/
def check_43c3ff0b4ddb_27 : Rule := ⟨.may, some "协商不成的", none, "向房屋租赁管理机构申请调解或者向人民法院提起诉讼"⟩
theorem rule_43c3ff0b4ddb_27 (x : Request) :
    basis check_43c3ff0b4ddb_27 x = .allowed ↔ established check_43c3ff0b4ddb_27 x :=
  basis_iff check_43c3ff0b4ddb_27 x
example : tests check_43c3ff0b4ddb_27 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西安市城市房屋租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f794a88c443da
原文节选
第三十七条（节选）　当事人对行政处罚决定不服的，可以依法申请复议或者提起诉讼。
条件许可行为
-/
def check_43c3ff0b4ddb_37 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请复议或者提起诉讼"⟩
theorem rule_43c3ff0b4ddb_37 (x : Request) :
    basis check_43c3ff0b4ddb_37 x = .allowed ↔ established check_43c3ff0b4ddb_37 x :=
  basis_iff check_43c3ff0b4ddb_37 x
example : tests check_43c3ff0b4ddb_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西安市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863d5025e1041
原文节选
第二十二条（节选）　需要鉴定的证据数量较大时，可以采取抽样取证的方式进行。
条件许可行为
-/
def check_48651fa8bb4e_22 : Rule := ⟨.may, some "需要鉴定的证据数量较大时", none, "采取抽样取证的方式进行"⟩
theorem rule_48651fa8bb4e_22 (x : Request) :
    basis check_48651fa8bb4e_22 x = .allowed ↔ established check_48651fa8bb4e_22 x :=
  basis_iff check_48651fa8bb4e_22 x
example : tests check_48651fa8bb4e_22 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西安市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f795154214554
原文节选
第六十九条（节选）　当事人对具体行政行为不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_8b2372de0ece_69 : Rule := ⟨.may, some "当事人对具体行政行为不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_8b2372de0ece_69 (x : Request) :
    basis check_8b2372de0ece_69 x = .allowed ↔ established check_8b2372de0ece_69 x :=
  basis_iff check_8b2372de0ece_69 x
example : tests check_8b2372de0ece_69 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西安市城市饮用水源污染防治管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970646cb240b
原文节选
第四十条（节选）　当事人对行政处罚决定不服的，可以依法向人民法院起诉。
条件许可行为
-/
def check_db0e6432d667_40 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法向人民法院起诉"⟩
theorem rule_db0e6432d667_40 (x : Request) :
    basis check_db0e6432d667_40 x = .allowed ↔ established check_db0e6432d667_40 x :=
  basis_iff check_db0e6432d667_40 x
example : tests check_db0e6432d667_40 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西安市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448ca43f80760
原文节选
第四条（节选）　市市政工程设施管理部门可以委托开发区管理委员会对其辖区内的市政工程设施进行管理。
主体许可行为
-/
def check_138cc67b1861_4 : Rule := ⟨.may, none, some "市市政工程设施管理部门", "委托开发区管理委员会对其辖区内的市政工程设施进行管理"⟩
theorem rule_138cc67b1861_4 (x : Request) :
    basis check_138cc67b1861_4 x = .allowed ↔ established check_138cc67b1861_4 x :=
  basis_iff check_138cc67b1861_4 x
example : tests check_138cc67b1861_4 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西安市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fe41c9d
原文节选
第五条（节选）　市户外广告设置行政主管部门可以委托市城市轨道交通管理机构对管辖范围内的户外广告设置进行管理。
主体许可行为
-/
def check_99a294d7202d_5 : Rule := ⟨.may, none, some "市户外广告设置行政主管部门", "委托市城市轨道交通管理机构对管辖范围内的户外广告设置进行管理"⟩
theorem rule_99a294d7202d_5 (x : Request) :
    basis check_99a294d7202d_5 x = .allowed ↔ established check_99a294d7202d_5 x :=
  basis_iff check_99a294d7202d_5 x
example : tests check_99a294d7202d_5 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西安市散装水泥管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79a12cc1041b
原文节选
第二十二条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_dda4074896c1_22 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_dda4074896c1_22 (x : Request) :
    basis check_dda4074896c1_22 x = .allowed ↔ established check_dda4074896c1_22 x :=
  basis_iff check_dda4074896c1_22 x
example : tests check_dda4074896c1_22 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684f2f8e8c0c04
原文节选
第十九条（节选）　积极帮助他人表现突出的，有关部门可以给予表彰、奖励。
条件许可行为
-/
def check_b941546247ee_19 : Rule := ⟨.may, some "积极帮助他人表现突出的", some "有关部门", "给予表彰、奖励"⟩
theorem rule_b941546247ee_19 (x : Request) :
    basis check_b941546247ee_19 x = .allowed ↔ established check_b941546247ee_19 x :=
  basis_iff check_b941546247ee_19 x
example : tests check_b941546247ee_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684f2f8e8c0c04
原文节选
第二十一条（节选）　从事慈善公益活动表现突出的，有关部门可以给予表彰、奖励。
条件许可行为
-/
def check_b941546247ee_21 : Rule := ⟨.may, some "从事慈善公益活动表现突出的", some "有关部门", "给予表彰、奖励"⟩
theorem rule_b941546247ee_21 (x : Request) :
    basis check_b941546247ee_21 x = .allowed ↔ established check_b941546247ee_21 x :=
  basis_iff check_b941546247ee_21 x
example : tests check_b941546247ee_21 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684f2f8e8c0c04
原文节选
第四十八条（节选）　有关行政管理部门在查处违法的不文明行为时，有权要求违法行为人提供个人真实身份信息及通讯联系方式；
条件权利行使
-/
def check_b941546247ee_48 : Rule := ⟨.right, some "有关行政管理部门在查处违法的不文明行为时", none, "要求违法行为人提供个人真实身份信息及通讯联系方式"⟩
theorem rule_b941546247ee_48 (x : Request) :
    basis check_b941546247ee_48 x = .entitled ↔ established check_b941546247ee_48 x :=
  basis_iff check_b941546247ee_48 x
example : tests check_b941546247ee_48 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西安市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f7a02b78e55d9
原文节选
第三十条（节选）　居民住宅区周边道路具备节假日、夜间等时段性停车条件的，公安机关交通管理部门可以设置限时段道路路内停车泊位。
条件许可行为
-/
def check_e298ba20766e_30 : Rule := ⟨.may, some "居民住宅区周边道路具备节假日、夜间等时段性停车条件的", some "公安机关交通管理部门", "设置限时段道路路内停车泊位"⟩
theorem rule_e298ba20766e_30 (x : Request) :
    basis check_e298ba20766e_30 x = .allowed ↔ established check_e298ba20766e_30 x :=
  basis_iff check_e298ba20766e_30 x
example : tests check_e298ba20766e_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西安市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f7a02b78e55d9
原文节选
第四十二条（节选）　单位、个人可以依托停车信息管理服务系统实现停车位有偿使用、错时共享。
主体许可行为
-/
def check_e298ba20766e_42 : Rule := ⟨.may, none, some "单位、个人", "依托停车信息管理服务系统实现停车位有偿使用、错时共享"⟩
theorem rule_e298ba20766e_42 (x : Request) :
    basis check_e298ba20766e_42 x = .allowed ↔ established check_e298ba20766e_42 x :=
  basis_iff check_e298ba20766e_42 x
example : tests check_e298ba20766e_42 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西安市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d662aa72c93
原文节选
第三十四条（节选）　利用档案馆的档案编写出版物或者其他资料的，可以提供样书或者副本供有关档案馆收藏。
条件许可行为
-/
def check_99e3e5a0c876_34 : Rule := ⟨.may, some "利用档案馆的档案编写出版物或者其他资料的", none, "提供样书或者副本供有关档案馆收藏"⟩
theorem rule_99e3e5a0c876_34 (x : Request) :
    basis check_99e3e5a0c876_34 x = .allowed ↔ established check_99e3e5a0c876_34 x :=
  basis_iff check_99e3e5a0c876_34 x
example : tests check_99e3e5a0c876_34 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西安市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f793025803d8c
原文节选
第三十五条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者向人民法院起诉。
条件许可行为
-/
def check_d54a50f9525d_35 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者向人民法院起诉"⟩
theorem rule_d54a50f9525d_35 (x : Request) :
    basis check_d54a50f9525d_35 x = .allowed ↔ established check_d54a50f9525d_35 x :=
  basis_iff check_d54a50f9525d_35 x
example : tests check_d54a50f9525d_35 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文节选
第二十条（节选）　业主委员会未按规定组织召开业主大会会议的，业主可以请求物业所在地街道办事处、镇人民政府或者开发区管理委员会责令其限期组织召开；
条件许可行为
-/
def check_299bd6a0a564_20 : Rule := ⟨.may, some "业主委员会未按规定组织召开业主大会会议的", some "业主", "请求物业所在地街道办事处、镇人民政府或者开发区管理委员会责令其限期组织召开"⟩
theorem rule_299bd6a0a564_20 (x : Request) :
    basis check_299bd6a0a564_20 x = .allowed ↔ established check_299bd6a0a564_20 x :=
  basis_iff check_299bd6a0a564_20 x
example : tests check_299bd6a0a564_20 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西安市献血条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194e49b188531a3
原文节选
第十一条（节选）　应急用血调剂不能保障时，市、区县人民政府可以指定有关单位组织人员自愿应急献血。
条件许可行为
-/
def check_9bda1af5ee4e_11 : Rule := ⟨.may, some "应急用血调剂不能保障时", some "市、区县人民政府", "指定有关单位组织人员自愿应急献血"⟩
theorem rule_9bda1af5ee4e_11 (x : Request) :
    basis check_9bda1af5ee4e_11 x = .allowed ↔ established check_9bda1af5ee4e_11 x :=
  basis_iff check_9bda1af5ee4e_11 x
example : tests check_9bda1af5ee4e_11 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西安市献血条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194e49b188531a3
原文节选
第十二条（节选）　高等学校可以将学生自愿献血或者参加献血志愿服务活动纳入学生综合素质测评内容。
主体许可行为
-/
def check_9bda1af5ee4e_12 : Rule := ⟨.may, none, some "高等学校", "将学生自愿献血或者参加献血志愿服务活动纳入学生综合素质测评内容"⟩
theorem rule_9bda1af5ee4e_12 (x : Request) :
    basis check_9bda1af5ee4e_12 x = .allowed ↔ established check_9bda1af5ee4e_12 x :=
  basis_iff check_9bda1af5ee4e_12 x
example : tests check_9bda1af5ee4e_12 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西安市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec90118c71ce
原文节选
第二十三条（节选）　市市场监督管理（知识产权）部门可以委托具有管理知识产权公共事务职能的组织具体承办专利侵权纠纷行政裁决工作。
主体许可行为
-/
def check_37092a90541d_23 : Rule := ⟨.may, none, some "市市场监督管理（知识产权）部门", "委托具有管理知识产权公共事务职能的组织具体承办专利侵权纠纷行政裁决工作"⟩
theorem rule_37092a90541d_23 (x : Request) :
    basis check_37092a90541d_23 x = .allowed ↔ established check_37092a90541d_23 x :=
  basis_iff check_37092a90541d_23 x
example : tests check_37092a90541d_23 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西安市经纪人条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7997aea755e9
原文节选
第二十四条（节选）　逾期不申请复议、不起诉、又不履行处罚决定的，作出处罚决定的部门可以申请人民法院强制执行。
条件许可行为
-/
def check_4aaf1f404228_24 : Rule := ⟨.may, some "逾期不申请复议、不起诉、又不履行处罚决定的", some "作出处罚决定的部门", "申请人民法院强制执行"⟩
theorem rule_4aaf1f404228_24 (x : Request) :
    basis check_4aaf1f404228_24 x = .allowed ↔ established check_4aaf1f404228_24 x :=
  basis_iff check_4aaf1f404228_24 x
example : tests check_4aaf1f404228_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西安市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a29bb7836129e
原文节选
第十四条（节选）　有条件的，可以分解到水源类型及重点行业。
条件许可行为
-/
def check_4cd559c5f47e_14 : Rule := ⟨.may, some "有条件的", none, "分解到水源类型及重点行业"⟩
theorem rule_4cd559c5f47e_14 (x : Request) :
    basis check_4cd559c5f47e_14 x = .allowed ↔ established check_4cd559c5f47e_14 x :=
  basis_iff check_4cd559c5f47e_14 x
example : tests check_4cd559c5f47e_14 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西安市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33d7af9289a
原文节选
第二十四条（节选）　公安机关交通管理部门可以根据需要合理设置公交专用道。
主体许可行为
-/
def check_7a974c3dd5b4_24 : Rule := ⟨.may, none, some "公安机关交通管理部门", "根据需要合理设置公交专用道"⟩
theorem rule_7a974c3dd5b4_24 (x : Request) :
    basis check_7a974c3dd5b4_24 x = .allowed ↔ established check_7a974c3dd5b4_24 x :=
  basis_iff check_7a974c3dd5b4_24 x
example : tests check_7a974c3dd5b4_24 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西安市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33d7af9289a
原文节选
第六十四条（节选）　当事人对具体行政行为不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_7a974c3dd5b4_64 : Rule := ⟨.may, some "当事人对具体行政行为不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_7a974c3dd5b4_64 (x : Request) :
    basis check_7a974c3dd5b4_64 x = .allowed ↔ established check_7a974c3dd5b4_64 x :=
  basis_iff check_7a974c3dd5b4_64 x
example : tests check_7a974c3dd5b4_64 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017868778e2319b8
原文节选
第三十三条（节选）　用户自测室温不达标的，可以向供热设施管理单位或者供热企业提出测温要求。
条件许可行为
-/
def check_e4c0864c3966_33 : Rule := ⟨.may, some "用户自测室温不达标的", none, "向供热设施管理单位或者供热企业提出测温要求"⟩
theorem rule_e4c0864c3966_33 (x : Request) :
    basis check_e4c0864c3966_33 x = .allowed ↔ established check_e4c0864c3966_33 x :=
  basis_iff check_e4c0864c3966_33 x
example : tests check_e4c0864c3966_33 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西安市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79b95a3e53c9
原文节选
第十五条（节选）　市人大常委会可以就预算执行中的重大事项作出决议。
主体许可行为
-/
def check_e4794d8d1fb3_15 : Rule := ⟨.may, none, some "市人大常委会", "就预算执行中的重大事项作出决议"⟩
theorem rule_e4794d8d1fb3_15 (x : Request) :
    basis check_e4794d8d1fb3_15 x = .allowed ↔ established check_e4794d8d1fb3_15 x :=
  basis_iff check_e4794d8d1fb3_15 x
example : tests check_e4794d8d1fb3_15 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
