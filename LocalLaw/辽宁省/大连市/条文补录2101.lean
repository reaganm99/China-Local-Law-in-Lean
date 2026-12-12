import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《大连区域性金融中心建设促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dc6255f11
原文节选
第六条（节选）　市人民政府可以设立专项资金，用于对金融人才、金融创新的奖励和金融产业发展的扶持。
许可条件与完整事项
-/
def check_69e62f032dd4_6 : Rule := ⟨.may, none, some "市人民政府", .none, "设立专项资金，用于对金融人才、金融创新的奖励和金融产业发展的扶持"⟩
theorem rule_69e62f032dd4_6 (e : Evidence) :
    review check_69e62f032dd4_6 e = .allowed ↔ established check_69e62f032dd4_6 e :=
  established_iff check_69e62f032dd4_6 e
example : tests check_69e62f032dd4_6 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《大连太平湾合作创新区条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801894468b6d83722
原文节选
第十条（节选）　管委会可以根据合作创新区发展需要，向市人民政府申请转贷新增地方政府专项债。
许可条件与依据
-/
def check_45c98f39f27d_10 : Rule := ⟨.may, none, some "管委会", .basis "根据合作创新区发展需要", "向市人民政府申请转贷新增地方政府专项债"⟩
theorem rule_45c98f39f27d_10 (e : Evidence) :
    review check_45c98f39f27d_10 e = .allowed ↔ established check_45c98f39f27d_10 e :=
  established_iff check_45c98f39f27d_10 e
example : tests check_45c98f39f27d_10 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《大连市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b441296a3012
原文节选
第十九条（节选）　常务委员会法制工作机构可以通过组织专家论证、委托第三方评估等形式，对立法规划和立法计划草案开展科学论证评估。
许可条件与方式
-/
def check_36c6976a8d08_19 : Rule := ⟨.may, none, some "常务委员会法制工作机构", .method "通过组织专家论证、委托第三方评估等形式", "对立法规划和立法计划草案开展科学论证评估"⟩
theorem rule_36c6976a8d08_19 (e : Evidence) :
    review check_36c6976a8d08_19 e = .allowed ↔ established check_36c6976a8d08_19 e :=
  established_iff check_36c6976a8d08_19 e
example : tests check_36c6976a8d08_19 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《大连市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b441296a3012
原文节选
第二十四条（节选）　常务委员会法制工作机构可以派员提前介入，了解情况，掌握进度。
许可条件与完整事项
-/
def check_36c6976a8d08_24 : Rule := ⟨.may, none, some "常务委员会法制工作机构", .none, "派员提前介入，了解情况，掌握进度"⟩
theorem rule_36c6976a8d08_24 (e : Evidence) :
    review check_36c6976a8d08_24 e = .allowed ↔ established check_36c6976a8d08_24 e :=
  established_iff check_36c6976a8d08_24 e
example : tests check_36c6976a8d08_24 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《大连市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b441296a3012
原文节选
第二十九条（节选）　专门委员会审议时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_36c6976a8d08_29 : Rule := ⟨.may, some "专门委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_36c6976a8d08_29 (e : Evidence) :
    review check_36c6976a8d08_29 e = .allowed ↔ established check_36c6976a8d08_29 e :=
  established_iff check_36c6976a8d08_29 e
example : tests check_36c6976a8d08_29 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《大连市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b441296a3012
原文节选
第五十二条（节选）　根据需要，可以要求有关机关、组织派负责人说明情况。
许可条件与完整事项
-/
def check_36c6976a8d08_52 : Rule := ⟨.may, some "根据需要", none, .none, "要求有关机关、组织派负责人说明情况"⟩
theorem rule_36c6976a8d08_52 (e : Evidence) :
    review check_36c6976a8d08_52 e = .allowed ↔ established check_36c6976a8d08_52 e :=
  established_iff check_36c6976a8d08_52 e
example : tests check_36c6976a8d08_52 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《大连市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b441296a3012
原文节选
第七十条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会以及区（市）县人民代表大会常务委员会可以向常务委员会提出地方性法规解释要求。
许可条件与完整事项
-/
def check_36c6976a8d08_70 : Rule := ⟨.may, none, some "市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会以及区（市）县人民代表大会常务委员会", .none, "向常务委员会提出地方性法规解释要求"⟩
theorem rule_36c6976a8d08_70 (e : Evidence) :
    review check_36c6976a8d08_70 e = .allowed ↔ established check_36c6976a8d08_70 e :=
  established_iff check_36c6976a8d08_70 e
example : tests check_36c6976a8d08_70 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《大连市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b441296a3012
原文节选
第七十三条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以会同有关设区的市人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规。
许可条件与完整事项
-/
def check_36c6976a8d08_73 : Rule := ⟨.may, some "市人民代表大会及其常务委员会根据区域协调发展的需要", none, .none, "会同有关设区的市人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规"⟩
theorem rule_36c6976a8d08_73 (e : Evidence) :
    review check_36c6976a8d08_73 e = .allowed ↔ established check_36c6976a8d08_73 e :=
  established_iff check_36c6976a8d08_73 e
example : tests check_36c6976a8d08_73 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《大连市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b441296a3012
原文节选
第七十九条（节选）　地方性法规根据内容需要，可以分章、节、条、款、项、目。
许可条件与完整事项
-/
def check_36c6976a8d08_79 : Rule := ⟨.may, some "地方性法规根据内容需要", none, .none, "分章、节、条、款、项、目"⟩
theorem rule_36c6976a8d08_79 (e : Evidence) :
    review check_36c6976a8d08_79 e = .allowed ↔ established check_36c6976a8d08_79 e :=
  established_iff check_36c6976a8d08_79 e
example : tests check_36c6976a8d08_79 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《大连市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa57d7d986c57
原文节选
第十一条（节选）　市人民代表大会会议举行前，市人民代表大会常务委员会可以召开由市人民代表大会常务委员会、市人民政府、市监察委员会、市中级人民法院和市人民检察院负责人参加的联席会议以及区（市）县人民代表大会常务委员会主任联席会议，商定会议的准备工作。
许可条件与完整事项
-/
def check_212099df0f53_11 : Rule := ⟨.may, some "市人民代表大会会议举行前", some "市人民代表大会常务委员会", .none, "召开由市人民代表大会常务委员会、市人民政府、市监察委员会、市中级人民法院和市人民检察院负责人参加的联席会议以及区（市）县人民代表大会常务委员会主任联席会议，商定会议的准备工作"⟩
theorem rule_212099df0f53_11 (e : Evidence) :
    review check_212099df0f53_11 e = .allowed ↔ established check_212099df0f53_11 e :=
  established_iff check_212099df0f53_11 e
example : tests check_212099df0f53_11 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《大连市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa57d7d986c57
原文节选
第十二条（节选）　各代表团可以分设若干代表小组，各代表小组会议推选小组召集人。
许可条件与完整事项
-/
def check_212099df0f53_12 : Rule := ⟨.may, none, some "各代表团", .none, "分设若干代表小组，各代表小组会议推选小组召集人"⟩
theorem rule_212099df0f53_12 (e : Evidence) :
    review check_212099df0f53_12 e = .allowed ↔ established check_212099df0f53_12 e :=
  established_iff check_212099df0f53_12 e
example : tests check_212099df0f53_12 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《大连市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa57d7d986c57
原文节选
第十九条（节选）　主席团可以召开大会全体会议，组织代表进行大会发言，就议案和有关报告发表意见。
许可条件与完整事项
-/
def check_212099df0f53_19 : Rule := ⟨.may, none, some "主席团", .none, "召开大会全体会议，组织代表进行大会发言，就议案和有关报告发表意见"⟩
theorem rule_212099df0f53_19 (e : Evidence) :
    review check_212099df0f53_19 e = .allowed ↔ established check_212099df0f53_19 e :=
  established_iff check_212099df0f53_19 e
example : tests check_212099df0f53_19 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《大连市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa57d7d986c57
原文节选
第二十四条（节选）　市人民代表大会会议可以举行新闻发布会和记者会。
许可条件与完整事项
-/
def check_212099df0f53_24 : Rule := ⟨.may, none, some "市人民代表大会会议", .none, "举行新闻发布会和记者会"⟩
theorem rule_212099df0f53_24 (e : Evidence) :
    review check_212099df0f53_24 e = .allowed ↔ established check_212099df0f53_24 e :=
  established_iff check_212099df0f53_24 e
example : tests check_212099df0f53_24 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《大连市促进科技中介服务发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b2530847f1ad3
原文节选
第十八条（节选）　企业事业单位承接、引进和应用科技成果后，可以按照有关规定提取酬金，奖励为促进该项成果转化做出成绩的人员。
许可条件与完整事项
-/
def check_48f4f5e7cbf3_18 : Rule := ⟨.may, some "企业事业单位承接、引进和应用科技成果后", none, .none, "按照有关规定提取酬金，奖励为促进该项成果转化做出成绩的人员"⟩
theorem rule_48f4f5e7cbf3_18 (e : Evidence) :
    review check_48f4f5e7cbf3_18 e = .allowed ↔ established check_48f4f5e7cbf3_18 e :=
  established_iff check_48f4f5e7cbf3_18 e
example : tests check_48f4f5e7cbf3_18 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《大连市劳动和社会保险监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa0f8b3ad0
原文节选
第十三条（节选）　劳动保障监察机构可以根据需要，向用人单位下达询问通知书。
许可条件与完整事项
-/
def check_2b221d147d5a_13 : Rule := ⟨.may, none, some "劳动保障监察机构", .none, "根据需要，向用人单位下达询问通知书"⟩
theorem rule_2b221d147d5a_13 (e : Evidence) :
    review check_2b221d147d5a_13 e = .allowed ↔ established check_2b221d147d5a_13 e :=
  established_iff check_2b221d147d5a_13 e
example : tests check_2b221d147d5a_13 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《大连市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f744beb4a2119
原文节选
第十一条（节选）　华侨回国后，可以向本市出入境管理部门申请换发、补发护照，申请往来港澳通行证、往来台湾通行证及签注。
许可条件与完整事项
-/
def check_54ae7fbd9045_11 : Rule := ⟨.may, some "华侨回国后", none, .none, "向本市出入境管理部门申请换发、补发护照，申请往来港澳通行证、往来台湾通行证及签注"⟩
theorem rule_54ae7fbd9045_11 (e : Evidence) :
    review check_54ae7fbd9045_11 e = .allowed ↔ established check_54ae7fbd9045_11 e :=
  established_iff check_54ae7fbd9045_11 e
example : tests check_54ae7fbd9045_11 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《大连市外商投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba7ed09ff0e32
原文节选
第二十条（节选）　市及区（市）县人民政府可以在法定权限内制定外商投资促进激励措施，对在本行政区域促进经济发展、扩大就业、推进技术创新等方面有突出贡献的外商投资企业，以及对外商投资促进工作有突出贡献的单位和人员给予奖励。
许可条件与完整事项
-/
def check_f976b1814a85_20 : Rule := ⟨.may, none, some "市及区（市）县人民政府", .none, "在法定权限内制定外商投资促进激励措施，对在本行政区域促进经济发展、扩大就业、推进技术创新等方面有突出贡献的外商投资企业，以及对外商投资促进工作有突出贡献的单位和人员给予奖励"⟩
theorem rule_f976b1814a85_20 (e : Evidence) :
    review check_f976b1814a85_20 e = .allowed ↔ established check_f976b1814a85_20 e :=
  established_iff check_f976b1814a85_20 e
example : tests check_f976b1814a85_20 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《大连市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe5de03f81
原文节选
第十五条（节选）　志愿服务组织和其他相关单位或组织可以依法成立市及区（市）县志愿服务联合会等区域性志愿服务组织，按照组织章程规定，组织、协调会员开展志愿服务活动。
许可条件与完整事项
-/
def check_674908747713_15 : Rule := ⟨.may, none, some "志愿服务组织和其他相关单位或组织", .none, "依法成立市及区（市）县志愿服务联合会等区域性志愿服务组织，按照组织章程规定，组织、协调会员开展志愿服务活动"⟩
theorem rule_674908747713_15 (e : Evidence) :
    review check_674908747713_15 e = .allowed ↔ established check_674908747713_15 e :=
  established_iff check_674908747713_15 e
example : tests check_674908747713_15 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《大连市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe5de03f81
原文节选
第三十一条（节选）　志愿服务组织根据实际需要，可以为志愿者办理相应的保险，并鼓励引导志愿者为自身购买保险。
许可条件与完整事项
-/
def check_674908747713_31 : Rule := ⟨.may, some "志愿服务组织根据实际需要", none, .none, "为志愿者办理相应的保险，并鼓励引导志愿者为自身购买保险"⟩
theorem rule_674908747713_31 (e : Evidence) :
    review check_674908747713_31 e = .allowed ↔ established check_674908747713_31 e :=
  established_iff check_674908747713_31 e
example : tests check_674908747713_31 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《大连市旅游条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f01821a90fae40a98
原文节选
第十八条（节选）　市及区（市）县人民政府可以根据旅游业发展需要，设置不同层级的旅游集散中心，发挥旅游集散中心服务平台的线上、线下功能，满足旅游者个性化旅游需求。
许可条件与依据
-/
def check_fbac4d2b03b2_18 : Rule := ⟨.may, none, some "市及区（市）县人民政府", .basis "根据旅游业发展需要", "设置不同层级的旅游集散中心，发挥旅游集散中心服务平台的线上、线下功能，满足旅游者个性化旅游需求"⟩
theorem rule_fbac4d2b03b2_18 (e : Evidence) :
    review check_fbac4d2b03b2_18 e = .allowed ↔ established check_fbac4d2b03b2_18 e :=
  established_iff check_fbac4d2b03b2_18 e
example : tests check_fbac4d2b03b2_18 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《大连市旅游条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f01821a90fae40a98
原文节选
第十九条（节选）　市及区（市）县人民政府可以根据旅游业发展需要，开通旅游客运专线、观光专线，为短途自助旅游者提供便利。
许可条件与依据
-/
def check_fbac4d2b03b2_19 : Rule := ⟨.may, none, some "市及区（市）县人民政府", .basis "根据旅游业发展需要", "开通旅游客运专线、观光专线，为短途自助旅游者提供便利"⟩
theorem rule_fbac4d2b03b2_19 (e : Evidence) :
    review check_fbac4d2b03b2_19 e = .allowed ↔ established check_fbac4d2b03b2_19 e :=
  established_iff check_fbac4d2b03b2_19 e
example : tests check_fbac4d2b03b2_19 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《大连市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894462e74d1253
原文节选
第九条（节选）　物业主管部门、业主、居（村）民委员会、建设单位、物业服务人可以委托物业服务第三方评估机构，开展物业项目承接查验、物业服务收费、物业服务质量评估等活动。
许可条件与完整事项
-/
def check_588eaf6617b7_9 : Rule := ⟨.may, none, some "物业主管部门、业主、居（村）民委员会、建设单位、物业服务人", .none, "委托物业服务第三方评估机构，开展物业项目承接查验、物业服务收费、物业服务质量评估等活动"⟩
theorem rule_588eaf6617b7_9 (e : Evidence) :
    review check_588eaf6617b7_9 e = .allowed ↔ established check_588eaf6617b7_9 e :=
  established_iff check_588eaf6617b7_9 e
example : tests check_588eaf6617b7_9 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《大连市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894462e74d1253
原文节选
第三十五条（节选）　经业主大会同意，可以对业主委员会委员发放工作津贴。
许可条件与完整事项
-/
def check_588eaf6617b7_35 : Rule := ⟨.may, some "经业主大会同意", none, .none, "对业主委员会委员发放工作津贴"⟩
theorem rule_588eaf6617b7_35 (e : Evidence) :
    review check_588eaf6617b7_35 e = .allowed ↔ established check_588eaf6617b7_35 e :=
  established_iff check_588eaf6617b7_35 e
example : tests check_588eaf6617b7_35 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《大连市特种海产品资源保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b1b5e035a17df
原文节选
第十九条（节选）　国家因公共利益需要，可以依照法律规定对已经确定给养殖单位和个人使用的增养殖海域，实行征收或征用并给予补偿。
许可条件与完整事项
-/
def check_dd30426d3c99_19 : Rule := ⟨.may, some "国家因公共利益需要", none, .none, "依照法律规定对已经确定给养殖单位和个人使用的增养殖海域，实行征收或征用并给予补偿"⟩
theorem rule_dd30426d3c99_19 (e : Evidence) :
    review check_dd30426d3c99_19 e = .allowed ↔ established check_dd30426d3c99_19 e :=
  established_iff check_dd30426d3c99_19 e
example : tests check_dd30426d3c99_19 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《大连市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f6a1e60dd
原文节选
第十三条（节选）　市及区（市）县人民政府可以根据本地实际需要，组织开展地震小区划、地震活动断层探测、地震危险性分析，为制定城乡土地利用总体规划、工程震害预测预防措施等提供基础资料和依据。
许可条件与依据
-/
def check_ed5be2a05b62_13 : Rule := ⟨.may, none, some "市及区（市）县人民政府", .basis "根据本地实际需要", "组织开展地震小区划、地震活动断层探测、地震危险性分析，为制定城乡土地利用总体规划、工程震害预测预防措施等提供基础资料和依据"⟩
theorem rule_ed5be2a05b62_13 (e : Evidence) :
    review check_ed5be2a05b62_13 e = .allowed ↔ established check_ed5be2a05b62_13 e :=
  established_iff check_ed5be2a05b62_13 e
example : tests check_ed5be2a05b62_13 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
