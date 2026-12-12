import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《大连市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b441296a3012
原文节选
第二十一条（节选）　常务委员会可以对立法规划开展中期评估。
主体许可行为
-/
def check_36c6976a8d08_21 : Rule := ⟨.may, none, some "常务委员会", "对立法规划开展中期评估"⟩
theorem rule_36c6976a8d08_21 (x : Request) :
    basis check_36c6976a8d08_21 x = .allowed ↔ established check_36c6976a8d08_21 x :=
  basis_iff check_36c6976a8d08_21 x
example : tests check_36c6976a8d08_21 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《大连市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b441296a3012
原文节选
第二十五条（节选）　有关专门委员会或者常务委员会有关工作机构组织起草的，可以成立由专门委员会、常务委员会工作机构、市人民政府有关部门、市人大代表、专家学者等共同参加的立法起草工作专班。
条件许可行为
-/
def check_36c6976a8d08_25 : Rule := ⟨.may, some "有关专门委员会或者常务委员会有关工作机构组织起草的", none, "成立由专门委员会、常务委员会工作机构、市人民政府有关部门、市人大代表、专家学者等共同参加的立法起草工作专班"⟩
theorem rule_36c6976a8d08_25 (x : Request) :
    basis check_36c6976a8d08_25 x = .allowed ↔ established check_36c6976a8d08_25 x :=
  basis_iff check_36c6976a8d08_25 x
example : tests check_36c6976a8d08_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《大连市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b441296a3012
原文节选
第八十一条（节选）　地方性法规实施满一年后，有关专门委员会或者常务委员会工作机构、办事机构可以组织对该法规或者法规中的有关规定进行立法后评估。
条件许可行为
-/
def check_36c6976a8d08_81 : Rule := ⟨.may, some "地方性法规实施满一年后", some "有关专门委员会或者常务委员会工作机构、办事机构", "组织对该法规或者法规中的有关规定进行立法后评估"⟩
theorem rule_36c6976a8d08_81 (x : Request) :
    basis check_36c6976a8d08_81 x = .allowed ↔ established check_36c6976a8d08_81 x :=
  basis_iff check_36c6976a8d08_81 x
example : tests check_36c6976a8d08_81 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《大连市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b441296a3012
原文节选
第八十七条（节选）　有关专门委员会、常务委员会有关工作机构可以向制定机关提出书面审查意见；
主体许可行为
-/
def check_36c6976a8d08_87 : Rule := ⟨.may, none, some "有关专门委员会、常务委员会有关工作机构", "向制定机关提出书面审查意见"⟩
theorem rule_36c6976a8d08_87 (x : Request) :
    basis check_36c6976a8d08_87 x = .allowed ↔ established check_36c6976a8d08_87 x :=
  basis_iff check_36c6976a8d08_87 x
example : tests check_36c6976a8d08_87 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《大连市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa57d7d986c57
原文节选
第三十三条（节选）　专门委员会可以决定举行秘密会议。
主体许可行为
-/
def check_212099df0f53_33 : Rule := ⟨.may, none, some "专门委员会", "决定举行秘密会议"⟩
theorem rule_212099df0f53_33 (x : Request) :
    basis check_212099df0f53_33 x = .allowed ↔ established check_212099df0f53_33 x :=
  basis_iff check_212099df0f53_33 x
example : tests check_212099df0f53_33 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《大连市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa57d7d986c57
原文节选
第五十八条（节选）　调查委员会可以聘请专家参加调查工作。
主体许可行为
-/
def check_212099df0f53_58 : Rule := ⟨.may, none, some "调查委员会", "聘请专家参加调查工作"⟩
theorem rule_212099df0f53_58 (x : Request) :
    basis check_212099df0f53_58 x = .allowed ↔ established check_212099df0f53_58 x :=
  basis_iff check_212099df0f53_58 x
example : tests check_212099df0f53_58 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《大连市住房公积金管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802180543aa
原文节选
第十条（节选）　单位未按规定为职工办理住房公积金账户转移、封存、启封等手续的，职工可以凭有效证明材料向公积金管理中心申请督促办理。
条件许可行为
-/
def check_13fe8609b061_10 : Rule := ⟨.may, some "单位未按规定为职工办理住房公积金账户转移、封存、启封等手续的", some "职工", "凭有效证明材料向公积金管理中心申请督促办理"⟩
theorem rule_13fe8609b061_10 (x : Request) :
    basis check_13fe8609b061_10 x = .allowed ↔ established check_13fe8609b061_10 x :=
  basis_iff check_13fe8609b061_10 x
example : tests check_13fe8609b061_10 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《大连市住房公积金管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802180543aa
原文节选
第十五条（节选）　职工或者其父母、子女在本市购买、建造、翻建、大修自住住房时，职工可以向公积金管理中心申请住房公积金贷款。
条件许可行为
-/
def check_13fe8609b061_15 : Rule := ⟨.may, some "职工或者其父母、子女在本市购买、建造、翻建、大修自住住房时", some "职工", "向公积金管理中心申请住房公积金贷款"⟩
theorem rule_13fe8609b061_15 (x : Request) :
    basis check_13fe8609b061_15 x = .allowed ↔ established check_13fe8609b061_15 x :=
  basis_iff check_13fe8609b061_15 x
example : tests check_13fe8609b061_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《大连市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad0c9b00be8
原文节选
第二十四条（节选）　双方对测温结果有争议的，可以向所在区（市）县供热用热管理机构或者计量技术检测机构申请复测。
条件许可行为
-/
def check_374104cb7bb5_24 : Rule := ⟨.may, some "双方对测温结果有争议的", none, "向所在区（市）县供热用热管理机构或者计量技术检测机构申请复测"⟩
theorem rule_374104cb7bb5_24 (x : Request) :
    basis check_374104cb7bb5_24 x = .allowed ↔ established check_374104cb7bb5_24 x :=
  basis_iff check_374104cb7bb5_24 x
example : tests check_374104cb7bb5_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《大连市劳动和社会保险监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa0f8b3ad0
原文节选
第十条（节选）　劳动和社会保险监察人员执行公务时，有权进入用人单位进行检查；
条件权利行使
-/
def check_2b221d147d5a_10 : Rule := ⟨.right, some "劳动和社会保险监察人员执行公务时", none, "进入用人单位进行检查"⟩
theorem rule_2b221d147d5a_10 (x : Request) :
    basis check_2b221d147d5a_10 x = .entitled ↔ established check_2b221d147d5a_10 x :=
  basis_iff check_2b221d147d5a_10 x
example : tests check_2b221d147d5a_10 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《大连市劳动和社会保险监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa0f8b3ad0
原文节选
第二十三条（节选）　当事人对行政处罚或行政处理不服的，可以依法申请行政复议或向人民法院提起行政诉讼。
条件许可行为
-/
def check_2b221d147d5a_23 : Rule := ⟨.may, some "当事人对行政处罚或行政处理不服的", none, "依法申请行政复议或向人民法院提起行政诉讼"⟩
theorem rule_2b221d147d5a_23 (x : Request) :
    basis check_2b221d147d5a_23 x = .allowed ↔ established check_2b221d147d5a_23 x :=
  basis_iff check_2b221d147d5a_23 x
example : tests check_2b221d147d5a_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《大连市医疗纠纷预防和处理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182fd065fb82bef
原文节选
第二十三条（节选）　申请人可以以书面或者口头形式申请调解。
主体许可行为
-/
def check_f52d7f10f5c5_23 : Rule := ⟨.may, none, some "申请人", "以书面或者口头形式申请调解"⟩
theorem rule_f52d7f10f5c5_23 (x : Request) :
    basis check_f52d7f10f5c5_23 x = .allowed ↔ established check_f52d7f10f5c5_23 x :=
  basis_iff check_f52d7f10f5c5_23 x
example : tests check_f52d7f10f5c5_23 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《大连市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f744beb4a2119
原文节选
第十六条（节选）　华侨在本市灵活就业的，可以按照国家有关规定参加社会保险。
条件许可行为
-/
def check_54ae7fbd9045_16 : Rule := ⟨.may, some "华侨在本市灵活就业的", none, "按照国家有关规定参加社会保险"⟩
theorem rule_54ae7fbd9045_16 (x : Request) :
    basis check_54ae7fbd9045_16 x = .allowed ↔ established check_54ae7fbd9045_16 x :=
  basis_iff check_54ae7fbd9045_16 x
example : tests check_54ae7fbd9045_16 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《大连市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfa58cd40a19
原文节选
第十一条（节选）　区（市）县人民政府仍不申报的，名城保护委员会可以直接向市人民政府提出确定其为历史文化风貌区的建议。
条件许可行为
-/
def check_2028b2c6187d_11 : Rule := ⟨.may, some "区（市）县人民政府仍不申报的", some "名城保护委员会", "直接向市人民政府提出确定其为历史文化风貌区的建议"⟩
theorem rule_2028b2c6187d_11 (x : Request) :
    basis check_2028b2c6187d_11 x = .allowed ↔ established check_2028b2c6187d_11 x :=
  basis_iff check_2028b2c6187d_11 x
example : tests check_2028b2c6187d_11 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《大连市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfa58cd40a19
原文节选
第十六条（节选）　单位或者个人可以依法查询、利用保护名录档案记载的相关信息。
主体许可行为
-/
def check_2028b2c6187d_16 : Rule := ⟨.may, none, some "单位或者个人", "依法查询、利用保护名录档案记载的相关信息"⟩
theorem rule_2028b2c6187d_16 (x : Request) :
    basis check_2028b2c6187d_16 x = .allowed ↔ established check_2028b2c6187d_16 x :=
  basis_iff check_2028b2c6187d_16 x
example : tests check_2028b2c6187d_16 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《大连市城市商业网点规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec01821a8a24957e31
原文节选
第十四条（节选）　当事人对行政处罚不服的，可以依法申请行政复议或向人民法院提起行政诉讼。
条件许可行为
-/
def check_fbce7f0e6a3a_14 : Rule := ⟨.may, some "当事人对行政处罚不服的", none, "依法申请行政复议或向人民法院提起行政诉讼"⟩
theorem rule_fbce7f0e6a3a_14 (x : Request) :
    basis check_fbce7f0e6a3a_14 x = .allowed ↔ established check_fbce7f0e6a3a_14 x :=
  basis_iff check_fbce7f0e6a3a_14 x
example : tests check_fbce7f0e6a3a_14 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《大连市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec01821a8c6cea7ecc
原文节选
第三条（节选）　任何单位和个人有权对损毁、破坏绿地及绿化设施的行为进行检举和控告。
主体权利行使
-/
def check_a3e1d093d421_3 : Rule := ⟨.right, none, some "任何单位和个人", "对损毁、破坏绿地及绿化设施的行为进行检举和控告"⟩
theorem rule_a3e1d093d421_3 (x : Request) :
    basis check_a3e1d093d421_3 x = .entitled ↔ established check_a3e1d093d421_3 x :=
  basis_iff check_a3e1d093d421_3 x
example : tests check_a3e1d093d421_3 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《大连市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e38ef6b3d4237
原文节选
第四十二条（节选）　市及区（市）县人民政府负有安全生产监督管理职责的部门可以聘请专家为安全生产检查和指导、重大事故隐患整改验收、应急救援、事故调查等活动提供决策咨询和技术支撑。
主体许可行为
-/
def check_a35407d43299_42 : Rule := ⟨.may, none, some "市及区（市）县人民政府负有安全生产监督管理职责的部门", "聘请专家为安全生产检查和指导、重大事故隐患整改验收、应急救援、事故调查等活动提供决策咨询和技术支撑"⟩
theorem rule_a35407d43299_42 (x : Request) :
    basis check_a35407d43299_42 x = .allowed ↔ established check_a35407d43299_42 x :=
  basis_iff check_a35407d43299_42 x
example : tests check_a35407d43299_42 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《大连市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe5de03f81
原文节选
第十六条（节选）　国家机关、人民团体、企业事业单位、基层群众性自治组织和其他社会组织可以依法组织本单位、本系统、本行业、本社区的志愿者开展志愿服务活动。
主体许可行为
-/
def check_674908747713_16 : Rule := ⟨.may, none, some "国家机关、人民团体、企业事业单位、基层群众性自治组织和其他社会组织", "依法组织本单位、本系统、本行业、本社区的志愿者开展志愿服务活动"⟩
theorem rule_674908747713_16 (x : Request) :
    basis check_674908747713_16 x = .allowed ↔ established check_674908747713_16 x :=
  basis_iff check_674908747713_16 x
example : tests check_674908747713_16 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《大连市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe5de03f81
原文节选
第二十四条（节选）　国家机关、人民团体、企业事业单位、基层群众性自治组织和其他社会组织可以委托志愿服务组织等开展志愿服务活动。
主体许可行为
-/
def check_674908747713_24 : Rule := ⟨.may, none, some "国家机关、人民团体、企业事业单位、基层群众性自治组织和其他社会组织", "委托志愿服务组织等开展志愿服务活动"⟩
theorem rule_674908747713_24 (x : Request) :
    basis check_674908747713_24 x = .allowed ↔ established check_674908747713_24 x :=
  basis_iff check_674908747713_24 x
example : tests check_674908747713_24 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《大连市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec01821a8ec69a7f6e
原文节选
第二十七条（节选）　对行政处罚不服的，有权依法申请行政复议或提起行政诉讼。
条件权利行使
-/
def check_24e467591258_27 : Rule := ⟨.right, some "对行政处罚不服的", none, "依法申请行政复议或提起行政诉讼"⟩
theorem rule_24e467591258_27 (x : Request) :
    basis check_24e467591258_27 x = .entitled ↔ established check_24e467591258_27 x :=
  basis_iff check_24e467591258_27 x
example : tests check_24e467591258_27 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《大连市旅游条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f01821a90fae40a98
原文节选
第六条（节选）　旅游主管部门可以在其法定职权范围内委托其所属的旅游质量监督管理机构实施行政处罚。
主体许可行为
-/
def check_fbac4d2b03b2_6 : Rule := ⟨.may, none, some "旅游主管部门", "在其法定职权范围内委托其所属的旅游质量监督管理机构实施行政处罚"⟩
theorem rule_fbac4d2b03b2_6 (x : Request) :
    basis check_fbac4d2b03b2_6 x = .allowed ↔ established check_fbac4d2b03b2_6 x :=
  basis_iff check_fbac4d2b03b2_6 x
example : tests check_fbac4d2b03b2_6 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《大连市海域使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdcc173ede
原文节选
第三十七条（节选）　逾期不缴纳的，海洋行政主管部门或者其所属的中国海监机构可以依法申请人民法院强制执行。
条件许可行为
-/
def check_b0d9c219fc9c_37 : Rule := ⟨.may, some "逾期不缴纳的", some "海洋行政主管部门或者其所属的中国海监机构", "依法申请人民法院强制执行"⟩
theorem rule_b0d9c219fc9c_37 (x : Request) :
    basis check_b0d9c219fc9c_37 x = .allowed ↔ established check_b0d9c219fc9c_37 x :=
  basis_iff check_b0d9c219fc9c_37 x
example : tests check_b0d9c219fc9c_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《大连市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e93fe66340d
原文节选
第三十三条（节选）　国家综合性消防救援队执行扑救火灾任务时，可以对因占用消防车通道或消防车登高操作场地、堵塞消防设施而影响扑救火灾的车辆及其他障碍物实施强制让道或者排除。
条件许可行为
-/
def check_f8dcfaf8042b_33 : Rule := ⟨.may, some "国家综合性消防救援队执行扑救火灾任务时", none, "对因占用消防车通道或消防车登高操作场地、堵塞消防设施而影响扑救火灾的车辆及其他障碍物实施强制让道或者排除"⟩
theorem rule_f8dcfaf8042b_33 (x : Request) :
    basis check_f8dcfaf8042b_33 x = .allowed ↔ established check_f8dcfaf8042b_33 x :=
  basis_iff check_f8dcfaf8042b_33 x
example : tests check_f8dcfaf8042b_33 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《大连市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e93fe66340d
原文节选
第三十五条（节选）　消防救援机构可以根据需要委托依法设立的价格认定机构对火灾直接财产损失进行认定。
主体许可行为
-/
def check_f8dcfaf8042b_35 : Rule := ⟨.may, none, some "消防救援机构", "根据需要委托依法设立的价格认定机构对火灾直接财产损失进行认定"⟩
theorem rule_f8dcfaf8042b_35 (x : Request) :
    basis check_f8dcfaf8042b_35 x = .allowed ↔ established check_f8dcfaf8042b_35 x :=
  basis_iff check_f8dcfaf8042b_35 x
example : tests check_f8dcfaf8042b_35 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《大连市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894462e74d1253
原文节选
第四十八条（节选）　欠缴物业费的，物业服务人可以通过上门催交等方式督促其在合理期限内交付；
条件许可行为
-/
def check_588eaf6617b7_48 : Rule := ⟨.may, some "欠缴物业费的", some "物业服务人", "通过上门催交等方式督促其在合理期限内交付"⟩
theorem rule_588eaf6617b7_48 (x : Request) :
    basis check_588eaf6617b7_48 x = .allowed ↔ established check_588eaf6617b7_48 x :=
  basis_iff check_588eaf6617b7_48 x
example : tests check_588eaf6617b7_48 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《大连市特种海产品资源保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b1b5e035a17df
原文节选
第二十三条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或向人民法院提起行政诉讼。
条件许可行为
-/
def check_dd30426d3c99_23 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或向人民法院提起行政诉讼"⟩
theorem rule_dd30426d3c99_23 (x : Request) :
    basis check_dd30426d3c99_23 x = .allowed ↔ established check_dd30426d3c99_23 x :=
  basis_iff check_dd30426d3c99_23 x
example : tests check_dd30426d3c99_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《大连市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932acef5ad0be4
原文节选
第三十九条（节选）　排放污染物的企业事业单位和其他生产经营者可以委托具有相应能力的单位处理污染物、运营其环境保护设施或者实施污染治理。
主体许可行为
-/
def check_320925f3caed_39 : Rule := ⟨.may, none, some "排放污染物的企业事业单位和其他生产经营者", "委托具有相应能力的单位处理污染物、运营其环境保护设施或者实施污染治理"⟩
theorem rule_320925f3caed_39 (x : Request) :
    basis check_320925f3caed_39 x = .allowed ↔ established check_320925f3caed_39 x :=
  basis_iff check_320925f3caed_39 x
example : tests check_320925f3caed_39 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《大连市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932acef5ad0be4
原文节选
第六十五条（节选）　公民、法人和其他组织发现任何单位和个人有污染环境和破坏生态行为的，可以通过市民服务热线、政府网络信息平台等途径向有关部门投诉或者举报。
条件许可行为
-/
def check_320925f3caed_65 : Rule := ⟨.may, some "公民、法人和其他组织发现任何单位和个人有污染环境和破坏生态行为的", none, "通过市民服务热线、政府网络信息平台等途径向有关部门投诉或者举报"⟩
theorem rule_320925f3caed_65 (x : Request) :
    basis check_320925f3caed_65 x = .allowed ↔ established check_320925f3caed_65 x :=
  basis_iff check_320925f3caed_65 x
example : tests check_320925f3caed_65 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《大连市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e2eea45c67bc3
原文节选
第三十四条（节选）　任何单位或者个人发现负有畜禽养殖污染防治职责的部门或者其工作人员未依法履行职责的，有权向其上级机关或者监察机关举报。
条件权利行使
-/
def check_2ee7efad73e6_34 : Rule := ⟨.right, some "任何单位或者个人发现负有畜禽养殖污染防治职责的部门或者其工作人员未依法履行职责的", none, "向其上级机关或者监察机关举报"⟩
theorem rule_2ee7efad73e6_34 (x : Request) :
    basis check_2ee7efad73e6_34 x = .entitled ↔ established check_2ee7efad73e6_34 x :=
  basis_iff check_2ee7efad73e6_34 x
example : tests check_2ee7efad73e6_34 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《大连市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019abded5b0d5e93
原文节选
第十八条（节选）　经依法设立的调解组织调解达成知识产权纠纷调解协议的，当事人可以依法向人民法院申请司法确认。
条件许可行为
-/
def check_7c7a67370032_18 : Rule := ⟨.may, some "经依法设立的调解组织调解达成知识产权纠纷调解协议的", some "当事人", "依法向人民法院申请司法确认"⟩
theorem rule_7c7a67370032_18 (x : Request) :
    basis check_7c7a67370032_18 x = .allowed ↔ established check_7c7a67370032_18 x :=
  basis_iff check_7c7a67370032_18 x
example : tests check_7c7a67370032_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《大连市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b2527318f1ac0
原文节选
第五十三条（节选）　乘客冒用他人优惠乘车证件乘坐列车的，轨道交通运营单位可以加收线网最高票价二倍以上五倍以下票款；
条件许可行为
-/
def check_146540e08c10_53 : Rule := ⟨.may, some "乘客冒用他人优惠乘车证件乘坐列车的", some "轨道交通运营单位", "加收线网最高票价二倍以上五倍以下票款"⟩
theorem rule_146540e08c10_53 (x : Request) :
    basis check_146540e08c10_53 x = .allowed ↔ established check_146540e08c10_53 x :=
  basis_iff check_146540e08c10_53 x
example : tests check_146540e08c10_53 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《大连市邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feda38400b
原文节选
第三十一条（节选）　快递企业的车辆取得道路运输证件后，快递企业可以向市邮政管理部门申请办理快递服务专用标识。
条件许可行为
-/
def check_282d85aeb833_31 : Rule := ⟨.may, some "快递企业的车辆取得道路运输证件后", some "快递企业", "向市邮政管理部门申请办理快递服务专用标识"⟩
theorem rule_282d85aeb833_31 (x : Request) :
    basis check_282d85aeb833_31 x = .allowed ↔ established check_282d85aeb833_31 x :=
  basis_iff check_282d85aeb833_31 x
example : tests check_282d85aeb833_31 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
