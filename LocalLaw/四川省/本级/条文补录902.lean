import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文节选
第四十八条（节选）　县级以上地方人民政府可以按照国家有关规定对本辖区内模范履职的业主委员会、业主委员会成员给予表彰。
主体许可行为
-/
def check_c3961b007c34_48 : Rule := ⟨.may, none, some "县级以上地方人民政府", "按照国家有关规定对本辖区内模范履职的业主委员会、业主委员会成员给予表彰"⟩
theorem rule_c3961b007c34_48 (x : Request) :
    basis check_c3961b007c34_48 x = .allowed ↔ established check_c3961b007c34_48 x :=
  basis_iff check_c3961b007c34_48 x
example : tests check_c3961b007c34_48 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文节选
第七十一条（节选）　实施自行管理的，管理人可以将物业服务区域内的秩序维护、清洁卫生、园林绿化、共用设施设备的维修养护等事项委托给第三方。
条件许可行为
-/
def check_c3961b007c34_71 : Rule := ⟨.may, some "实施自行管理的", some "管理人", "将物业服务区域内的秩序维护、清洁卫生、园林绿化、共用设施设备的维修养护等事项委托给第三方"⟩
theorem rule_c3961b007c34_71 (x : Request) :
    basis check_c3961b007c34_71 x = .allowed ↔ established check_c3961b007c34_71 x :=
  basis_iff check_c3961b007c34_71 x
example : tests check_c3961b007c34_71 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3ebe43a4
原文节选
第四十七条（节选）　排污单位可以委托环境服务机构运营其污染治理设施或者实施污染治理。
主体许可行为
-/
def check_e344322d1fe5_47 : Rule := ⟨.may, none, some "排污单位", "委托环境服务机构运营其污染治理设施或者实施污染治理"⟩
theorem rule_e344322d1fe5_47 (x : Request) :
    basis check_e344322d1fe5_47 x = .allowed ↔ established check_e344322d1fe5_47 x :=
  basis_iff check_e344322d1fe5_47 x
example : tests check_e344322d1fe5_47 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3ebe43a4
原文节选
第七十五条（节选）　举报线索经查证属实的，可以对举报人给予适当奖励。
条件许可行为
-/
def check_e344322d1fe5_75 : Rule := ⟨.may, some "举报线索经查证属实的", none, "对举报人给予适当奖励"⟩
theorem rule_e344322d1fe5_75 (x : Request) :
    basis check_e344322d1fe5_75 x = .allowed ↔ established check_e344322d1fe5_75 x :=
  basis_iff check_e344322d1fe5_75 x
example : tests check_e344322d1fe5_75 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省生态环境影响评价条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d76ed0773f7
原文节选
第十五条（节选）　生态环境主管部门在规划生态环境影响报告书审查过程中，可以组织技术机构对规划生态环境影响报告书进行技术评估。
条件许可行为
-/
def check_138321ee86d2_15 : Rule := ⟨.may, some "生态环境主管部门在规划生态环境影响报告书审查过程中", none, "组织技术机构对规划生态环境影响报告书进行技术评估"⟩
theorem rule_138321ee86d2_15 (x : Request) :
    basis check_138321ee86d2_15 x = .allowed ↔ established check_138321ee86d2_15 x :=
  basis_iff check_138321ee86d2_15 x
example : tests check_138321ee86d2_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b44044150d6
原文节选
第三十八条（节选）　电梯管理单位不具备自行检测能力的，可以委托符合规定的单位进行检测。
条件许可行为
-/
def check_435a94e3f23a_38 : Rule := ⟨.may, some "电梯管理单位不具备自行检测能力的", none, "委托符合规定的单位进行检测"⟩
theorem rule_435a94e3f23a_38 (x : Request) :
    basis check_435a94e3f23a_38 x = .allowed ↔ established check_435a94e3f23a_38 x :=
  basis_iff check_435a94e3f23a_38 x
example : tests check_435a94e3f23a_38 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b44044150d6
原文节选
第五十一条（节选）　任何单位和个人发现危害电梯安全违法行为或者电梯事故隐患的，有权向市场监管部门或者有关部门投诉、举报。
条件权利行使
-/
def check_435a94e3f23a_51 : Rule := ⟨.right, some "任何单位和个人发现危害电梯安全违法行为或者电梯事故隐患的", none, "向市场监管部门或者有关部门投诉、举报"⟩
theorem rule_435a94e3f23a_51 (x : Request) :
    basis check_435a94e3f23a_51 x = .entitled ↔ established check_435a94e3f23a_51 x :=
  basis_iff check_435a94e3f23a_51 x
example : tests check_435a94e3f23a_51 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821e0a163b7
原文节选
第四十三条（节选）　对下级地质矿产行政主管部门应给予行政处罚而不给予行政处罚的，有权责令改正或者直接给予行政处罚。
条件权利行使
-/
def check_0f49f4e0d995_43 : Rule := ⟨.right, some "对下级地质矿产行政主管部门应给予行政处罚而不给予行政处罚的", none, "责令改正或者直接给予行政处罚"⟩
theorem rule_0f49f4e0d995_43 (x : Request) :
    basis check_0f49f4e0d995_43 x = .entitled ↔ established check_0f49f4e0d995_43 x :=
  basis_iff check_0f49f4e0d995_43 x
example : tests check_0f49f4e0d995_43 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a266c55e6113c
原文节选
第五十二条（节选）　信用主体依法主动纠正失信行为、履行相关义务、消除不利影响的，可以按照国家规定提出信用信息修复的申请并提供相关证明材料。
条件许可行为
-/
def check_cce8bf4aba01_52 : Rule := ⟨.may, some "信用主体依法主动纠正失信行为、履行相关义务、消除不利影响的", none, "按照国家规定提出信用信息修复的申请并提供相关证明材料"⟩
theorem rule_cce8bf4aba01_52 (x : Request) :
    basis check_cce8bf4aba01_52 x = .allowed ↔ established check_cce8bf4aba01_52 x :=
  basis_iff check_cce8bf4aba01_52 x
example : tests check_cce8bf4aba01_52 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ed70d10c48bf
原文节选
第三十一条（节选）　吸毒人员可以自行到戒毒医疗机构接受戒毒治疗。
主体许可行为
-/
def check_7458e3c7f8a3_31 : Rule := ⟨.may, none, some "吸毒人员", "自行到戒毒医疗机构接受戒毒治疗"⟩
theorem rule_7458e3c7f8a3_31 (x : Request) :
    basis check_7458e3c7f8a3_31 x = .allowed ↔ established check_7458e3c7f8a3_31 x :=
  basis_iff check_7458e3c7f8a3_31 x
example : tests check_7458e3c7f8a3_31 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019039837eba4f9d
原文节选
第二十条（节选）　公安机关在开展应急处置时，可以通知医疗机构协同处置。
条件许可行为
-/
def check_04f118b6afa8_20 : Rule := ⟨.may, some "公安机关在开展应急处置时", none, "通知医疗机构协同处置"⟩
theorem rule_04f118b6afa8_20 (x : Request) :
    basis check_04f118b6afa8_20 x = .allowed ↔ established check_04f118b6afa8_20 x :=
  basis_iff check_04f118b6afa8_20 x
example : tests check_04f118b6afa8_20 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省统计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c90d38070dbc
原文节选
第七条（节选）　任何单位和个人有权检举统计中弄虚作假等违法行为。
主体权利行使
-/
def check_931a7814ace7_7 : Rule := ⟨.right, none, some "任何单位和个人", "检举统计中弄虚作假等违法行为"⟩
theorem rule_931a7814ace7_7 (x : Request) :
    basis check_931a7814ace7_7 x = .entitled ↔ established check_931a7814ace7_7 x :=
  basis_iff check_931a7814ace7_7 x
example : tests check_931a7814ace7_7 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省统计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c90d38070dbc
原文节选
第二十六条（节选）　国家机关、社会团体、企业、事业单位及其他组织和个人需要了解有关统计资料的，可以向当地人民政府统计机构查询。
条件许可行为
-/
def check_931a7814ace7_26 : Rule := ⟨.may, some "国家机关、社会团体、企业、事业单位及其他组织和个人需要了解有关统计资料的", none, "向当地人民政府统计机构查询"⟩
theorem rule_931a7814ace7_26 (x : Request) :
    basis check_931a7814ace7_26 x = .allowed ↔ established check_931a7814ace7_26 x :=
  basis_iff check_931a7814ace7_26 x
example : tests check_931a7814ace7_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省统计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c90d38070dbc
原文节选
第四十四条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_931a7814ace7_44 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_931a7814ace7_44 (x : Request) :
    basis check_931a7814ace7_44 x = .allowed ↔ established check_931a7814ace7_44 x :=
  basis_iff check_931a7814ace7_44 x
example : tests check_931a7814ace7_44 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930063dfb64209
原文节选
第四十四条（节选）　规划设计单位因规划设计使造林绿化成活率达不到最低标准的，有关主管部门有权责令退还设计费和责令赔偿经济损失；
条件权利行使
-/
def check_1da57659e7a6_44 : Rule := ⟨.right, some "规划设计单位因规划设计使造林绿化成活率达不到最低标准的", some "有关主管部门", "责令退还设计费和责令赔偿经济损失"⟩
theorem rule_1da57659e7a6_44 (x : Request) :
    basis check_1da57659e7a6_44 x = .entitled ↔ established check_1da57659e7a6_44 x :=
  basis_iff check_1da57659e7a6_44 x
example : tests check_1da57659e7a6_44 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930063dfb64209
原文节选
第五十三条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或提起行政诉讼；
条件许可行为
-/
def check_1da57659e7a6_53 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或提起行政诉讼"⟩
theorem rule_1da57659e7a6_53 (x : Request) :
    basis check_1da57659e7a6_53 x = .allowed ↔ established check_1da57659e7a6_53 x :=
  basis_iff check_1da57659e7a6_53 x
example : tests check_1da57659e7a6_53 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656b05ccb80843
原文节选
第三十四条（节选）　已投入使用的社区、住宅小区无养老服务设施或者现有设施未达到规划要求的，可以通过购置、置换、租赁、改造等方式建设。
条件许可行为
-/
def check_8a406e4094cf_34 : Rule := ⟨.may, some "已投入使用的社区、住宅小区无养老服务设施或者现有设施未达到规划要求的", none, "通过购置、置换、租赁、改造等方式建设"⟩
theorem rule_8a406e4094cf_34 (x : Request) :
    basis check_8a406e4094cf_34 x = .allowed ↔ established check_8a406e4094cf_34 x :=
  basis_iff check_8a406e4094cf_34 x
example : tests check_8a406e4094cf_34 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dab745ef4
原文节选
第九条（节选）　职工代表不履行职责的，可以撤换其代表职务。
条件许可行为
-/
def check_74559b725473_9 : Rule := ⟨.may, some "职工代表不履行职责的", none, "撤换其代表职务"⟩
theorem rule_74559b725473_9 (x : Request) :
    basis check_74559b725473_9 x = .allowed ↔ established check_74559b725473_9 x :=
  basis_iff check_74559b725473_9 x
example : tests check_74559b725473_9 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd661017a74b3843906ee
原文节选
第五条（节选）　上级行政执法监督机关认为有必要的，可以直接监督或者指定监督。
条件许可行为
-/
def check_1f564556526d_5 : Rule := ⟨.may, some "上级行政执法监督机关认为有必要的", none, "直接监督或者指定监督"⟩
theorem rule_1f564556526d_5 (x : Request) :
    basis check_1f564556526d_5 x = .allowed ↔ established check_1f564556526d_5 x :=
  basis_iff check_1f564556526d_5 x
example : tests check_1f564556526d_5 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省财政收支审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873f14c31e3
原文节选
第四条（节选）　省审计机关可以组织市、县级审计机关进行审计。
主体许可行为
-/
def check_1efee7485f97_4 : Rule := ⟨.may, none, some "省审计机关", "组织市、县级审计机关进行审计"⟩
theorem rule_1efee7485f97_4 (x : Request) :
    basis check_1efee7485f97_4 x = .allowed ↔ established check_1efee7485f97_4 x :=
  basis_iff check_1efee7485f97_4 x
example : tests check_1efee7485f97_4 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省财政收支审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873f14c31e3
原文节选
第九条（节选）　审计机关可以将经济责任审计与部门（含直属单位）预算执行审计、下级政府财政决算审计及其他专项审计结合进行。
主体许可行为
-/
def check_1efee7485f97_9 : Rule := ⟨.may, none, some "审计机关", "将经济责任审计与部门（含直属单位）预算执行审计、下级政府财政决算审计及其他专项审计结合进行"⟩
theorem rule_1efee7485f97_9 (x : Request) :
    basis check_1efee7485f97_9 x = .allowed ↔ established check_1efee7485f97_9 x :=
  basis_iff check_1efee7485f97_9 x
example : tests check_1efee7485f97_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d76cf4c4820
原文节选
第五条（节选）　生态环境主管部门可以依法委托所属的具有辐射环境管理监测能力的机构承担辐射环境监督管理的具体工作。
主体许可行为
-/
def check_a693e8884dc3_5 : Rule := ⟨.may, none, some "生态环境主管部门", "依法委托所属的具有辐射环境管理监测能力的机构承担辐射环境监督管理的具体工作"⟩
theorem rule_a693e8884dc3_5 (x : Request) :
    basis check_a693e8884dc3_5 x = .allowed ↔ established check_a693e8884dc3_5 x :=
  basis_iff check_a693e8884dc3_5 x
example : tests check_a693e8884dc3_5 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省都江堰水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc5c30591ff8
原文节选
第三十六条（节选）　灌区内地方各级人民政府在旱情严重时，可以采取临时性的应急供水和限制用水措施。
条件许可行为
-/
def check_5cd03b01ac95_36 : Rule := ⟨.may, some "灌区内地方各级人民政府在旱情严重时", none, "采取临时性的应急供水和限制用水措施"⟩
theorem rule_5cd03b01ac95_36 (x : Request) :
    basis check_5cd03b01ac95_36 x = .allowed ↔ established check_5cd03b01ac95_36 x :=
  basis_iff check_5cd03b01ac95_36 x
example : tests check_5cd03b01ac95_36 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c840ae5658fb
原文节选
第二十五条（节选）　情况紧急的，铁路运输企业可以先行采取相关措施。
条件许可行为
-/
def check_48c372b2187b_25 : Rule := ⟨.may, some "情况紧急的", some "铁路运输企业", "先行采取相关措施"⟩
theorem rule_48c372b2187b_25 (x : Request) :
    basis check_48c372b2187b_25 x = .allowed ↔ established check_48c372b2187b_25 x :=
  basis_iff check_48c372b2187b_25 x
example : tests check_48c372b2187b_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省长江水源涵养保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880061339e7
原文节选
第三十二条（节选）　当事人对行政处罚决定不服的，可以依法申请复议或者提起行政诉讼。
条件许可行为
-/
def check_7a3dcbde77b3_32 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请复议或者提起行政诉讼"⟩
theorem rule_7a3dcbde77b3_32 (x : Request) :
    basis check_7a3dcbde77b3_32 x = .allowed ↔ established check_7a3dcbde77b3_32 x :=
  basis_iff check_7a3dcbde77b3_32 x
example : tests check_7a3dcbde77b3_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省阆中古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b792dfea023e3
原文节选
第二十一条（节选）　阆中古城保护管理机构可以适当给予资金补助和技术支持。
主体许可行为
-/
def check_0ee331bcb530_21 : Rule := ⟨.may, none, some "阆中古城保护管理机构", "适当给予资金补助和技术支持"⟩
theorem rule_0ee331bcb530_21 (x : Request) :
    basis check_0ee331bcb530_21 x = .allowed ↔ established check_0ee331bcb530_21 x :=
  basis_iff check_0ee331bcb530_21 x
example : tests check_0ee331bcb530_21 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128286d506b39
原文节选
第十条（节选）　其他有关部门可以对其工作领域内的非物质文化遗产进行调查。
主体许可行为
-/
def check_250e377c926c_10 : Rule := ⟨.may, none, some "其他有关部门", "对其工作领域内的非物质文化遗产进行调查"⟩
theorem rule_250e377c926c_10 (x : Request) :
    basis check_250e377c926c_10 x = .allowed ↔ established check_250e377c926c_10 x :=
  basis_iff check_250e377c926c_10 x
example : tests check_250e377c926c_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128286d506b39
原文节选
第十八条（节选）　公民、法人和其他组织可以向县级以上地方人民政府文化主管部门提出列入当地代表性项目名录的申请或者建议。
主体许可行为
-/
def check_250e377c926c_18 : Rule := ⟨.may, none, some "公民、法人和其他组织", "向县级以上地方人民政府文化主管部门提出列入当地代表性项目名录的申请或者建议"⟩
theorem rule_250e377c926c_18 (x : Request) :
    basis check_250e377c926c_18 x = .allowed ↔ established check_250e377c926c_18 x :=
  basis_iff check_250e377c926c_18 x
example : tests check_250e377c926c_18 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省非税收入征收管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128248ca366ce
原文节选
第二十三条（节选）　执收单位违法征收非税收入的，缴款义务人有权拒绝缴款。
条件权利行使
-/
def check_9285a0a8458d_23 : Rule := ⟨.right, some "执收单位违法征收非税收入的", some "缴款义务人", "拒绝缴款"⟩
theorem rule_9285a0a8458d_23 (x : Request) :
    basis check_9285a0a8458d_23 x = .entitled ↔ established check_9285a0a8458d_23 x :=
  basis_iff check_9285a0a8458d_23 x
example : tests check_9285a0a8458d_23 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省非税收入征收管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128248ca366ce
原文节选
第三十一条（节选）　执收单位不出具法定票据的，缴款义务人有权拒绝缴款。
条件权利行使
-/
def check_9285a0a8458d_31 : Rule := ⟨.right, some "执收单位不出具法定票据的", some "缴款义务人", "拒绝缴款"⟩
theorem rule_9285a0a8458d_31 (x : Request) :
    basis check_9285a0a8458d_31 x = .entitled ↔ established check_9285a0a8458d_31 x :=
  basis_iff check_9285a0a8458d_31 x
example : tests check_9285a0a8458d_31 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省非税收入征收管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128248ca366ce
原文节选
第三十七条（节选）　任何单位和个人有权投诉、检举非税收入征收管理中的违法违规行为。
主体权利行使
-/
def check_9285a0a8458d_37 : Rule := ⟨.right, none, some "任何单位和个人", "投诉、检举非税收入征收管理中的违法违规行为"⟩
theorem rule_9285a0a8458d_37 (x : Request) :
    basis check_9285a0a8458d_37 x = .entitled ↔ established check_9285a0a8458d_37 x :=
  basis_iff check_9285a0a8458d_37 x
example : tests check_9285a0a8458d_37 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f08a8d794026
原文节选
第十一条（节选）　县级以上地方人民代表大会有关专门委员会或者常务委员会有关工作机构开展预算审查监督相关工作时，可以邀请本级人民代表大会其他专门委员会、常务委员会其他工作机构或者具备专业知识的本级人民代表大会代表参加。
条件许可行为
-/
def check_d224da2c6165_11 : Rule := ⟨.may, some "县级以上地方人民代表大会有关专门委员会或者常务委员会有关工作机构开展预算审查监督相关工作时", none, "邀请本级人民代表大会其他专门委员会、常务委员会其他工作机构或者具备专业知识的本级人民代表大会代表参加"⟩
theorem rule_d224da2c6165_11 (x : Request) :
    basis check_d224da2c6165_11 x = .allowed ↔ established check_d224da2c6165_11 x :=
  basis_iff check_d224da2c6165_11 x
example : tests check_d224da2c6165_11 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f08a8d794026
原文节选
第二十一条（节选）　在本级人民代表大会举行会议期间，县级以上地方人民代表大会主席团、常务委员会、各专门委员会和本级人民代表大会代表可以依法书面提出修正本级预算草案的议案。
条件许可行为
-/
def check_d224da2c6165_21 : Rule := ⟨.may, some "在本级人民代表大会举行会议期间", some "县级以上地方人民代表大会主席团、常务委员会、各专门委员会和本级人民代表大会代表", "依法书面提出修正本级预算草案的议案"⟩
theorem rule_d224da2c6165_21 (x : Request) :
    basis check_d224da2c6165_21 x = .allowed ↔ established check_d224da2c6165_21 x :=
  basis_iff check_d224da2c6165_21 x
example : tests check_d224da2c6165_21 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f08a8d794026
原文节选
第二十六条（节选）　县级以上地方人民代表大会及其常务委员会在对本级人民政府及其有关部门落实本级人民代表大会及其常务委员会有关预算决算的决议决定实施监督时，可以组织关于特定问题的调查委员会就预算、决算中的重大事项或特定问题进行调查。
条件许可行为
-/
def check_d224da2c6165_26 : Rule := ⟨.may, some "县级以上地方人民代表大会及其常务委员会在对本级人民政府及其有关部门落实本级人民代表大会及其常务委员会有关预算决算的决议决定实施监督时", none, "组织关于特定问题的调查委员会就预算、决算中的重大事项或特定问题进行调查"⟩
theorem rule_d224da2c6165_26 (x : Request) :
    basis check_d224da2c6165_26 x = .allowed ↔ established check_d224da2c6165_26 x :=
  basis_iff check_d224da2c6165_26 x
example : tests check_d224da2c6165_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f08a8d794026
原文节选
第四十九条（节选）　县级以上地方人民代表大会常务委员会听取和审议本级人民政府提出的审计查出问题整改情况报告时，可以要求被审计单位报告本单位的审计整改情况；
条件许可行为
-/
def check_d224da2c6165_49 : Rule := ⟨.may, some "县级以上地方人民代表大会常务委员会听取和审议本级人民政府提出的审计查出问题整改情况报告时", none, "要求被审计单位报告本单位的审计整改情况"⟩
theorem rule_d224da2c6165_49 (x : Request) :
    basis check_d224da2c6165_49 x = .allowed ↔ established check_d224da2c6165_49 x :=
  basis_iff check_d224da2c6165_49 x
example : tests check_d224da2c6165_49 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省预防控制狂犬病条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f41e17ebc
原文节选
第十九条（节选）　当事人对行政机关处罚决定不服的，可以在接到处罚决定通知之日起15日内向作出处罚决定机关的上一级行政机关申请行政复议；
条件许可行为
-/
def check_875c5f4972a4_19 : Rule := ⟨.may, some "当事人对行政机关处罚决定不服的", none, "在接到处罚决定通知之日起15日内向作出处罚决定机关的上一级行政机关申请行政复议"⟩
theorem rule_875c5f4972a4_19 (x : Request) :
    basis check_875c5f4972a4_19 x = .allowed ↔ established check_875c5f4972a4_19 x :=
  basis_iff check_875c5f4972a4_19 x
example : tests check_875c5f4972a4_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7c4af3487a
原文节选
第四十九条（节选）　风景名胜区内的单位和个人以及进入风景名胜区的人员不服从风景名胜区管理机构管理的，风景名胜区管理机构有权予以劝阻、制止；
条件权利行使
-/
def check_176ca4b79cef_49 : Rule := ⟨.right, some "风景名胜区内的单位和个人以及进入风景名胜区的人员不服从风景名胜区管理机构管理的", some "风景名胜区管理机构", "予以劝阻、制止"⟩
theorem rule_176ca4b79cef_49 (x : Request) :
    basis check_176ca4b79cef_49 x = .entitled ↔ established check_176ca4b79cef_49 x :=
  basis_iff check_176ca4b79cef_49 x
example : tests check_176ca4b79cef_49 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文节选
第七十条（节选）　地方特色食品没有食品安全国家标准的，省人民政府卫生健康主管部门可以制定并公布食品安全地方标准。
条件许可行为
-/
def check_d040942681ff_70 : Rule := ⟨.may, some "地方特色食品没有食品安全国家标准的", some "省人民政府卫生健康主管部门", "制定并公布食品安全地方标准"⟩
theorem rule_d040942681ff_70 (x : Request) :
    basis check_d040942681ff_70 x = .allowed ↔ established check_d040942681ff_70 x :=
  basis_iff check_d040942681ff_70 x
example : tests check_d040942681ff_70 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省高标准农田建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601940603cce22ec2
原文节选
第十六条（节选）　市（州）人民政府农业农村主管部门可以会同有关部门制定新型农业经营主体、农村集体经济组织自主组织实施高标准农田建设具体办法。
主体许可行为
-/
def check_fb28649ae4bb_16 : Rule := ⟨.may, none, some "市（州）人民政府农业农村主管部门", "会同有关部门制定新型农业经营主体、农村集体经济组织自主组织实施高标准农田建设具体办法"⟩
theorem rule_fb28649ae4bb_16 (x : Request) :
    basis check_fb28649ae4bb_16 x = .allowed ↔ established check_fb28649ae4bb_16 x :=
  basis_iff check_fb28649ae4bb_16 x
example : tests check_fb28649ae4bb_16 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《成都国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ed8b84b749e7
原文节选
第十五条（节选）　符合条件的新型创新组织可以申请登记为法人。
主体许可行为
-/
def check_98d30541d00d_15 : Rule := ⟨.may, none, some "符合条件的新型创新组织", "申请登记为法人"⟩
theorem rule_98d30541d00d_15 (x : Request) :
    basis check_98d30541d00d_15 x = .allowed ↔ established check_98d30541d00d_15 x :=
  basis_iff check_98d30541d00d_15 x
example : tests check_98d30541d00d_15 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
