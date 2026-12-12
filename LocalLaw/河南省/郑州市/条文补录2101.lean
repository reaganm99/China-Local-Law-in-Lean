import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《郑州市不动产登记服务条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f018210f19a222918
原文节选
第二十条（节选）　不动产登记机构可以在人民法院、公积金管理中心、公证机构、银行、社区等场所设立不动产登记便民服务点，提供便捷高效的不动产登记服务。
许可条件与完整事项
-/
def check_6aed884532a2_20 : Rule := ⟨.may, none, some "不动产登记机构", .none, "在人民法院、公积金管理中心、公证机构、银行、社区等场所设立不动产登记便民服务点，提供便捷高效的不动产登记服务"⟩
theorem rule_6aed884532a2_20 (e : Evidence) :
    review check_6aed884532a2_20 e = .allowed ↔ established check_6aed884532a2_20 e :=
  established_iff check_6aed884532a2_20 e
example : tests check_6aed884532a2_20 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《郑州市不动产登记服务条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f018210f19a222918
原文节选
第二十四条（节选）　不动产登记机构可以通过政府购买服务等方式，将不动产登记中的勘测等辅助性事务交由符合条件的单位办理。
许可条件与方式
-/
def check_6aed884532a2_24 : Rule := ⟨.may, none, some "不动产登记机构", .method "通过政府购买服务等方式", "将不动产登记中的勘测等辅助性事务交由符合条件的单位办理"⟩
theorem rule_6aed884532a2_24 (e : Evidence) :
    review check_6aed884532a2_24 e = .allowed ↔ established check_6aed884532a2_24 e :=
  established_iff check_6aed884532a2_24 e
example : tests check_6aed884532a2_24 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《郑州市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd7a868af48b1
原文节选
第十六条（节选）　待建土地、空闲厂区、边角空地等场所闲置的，可以由所在地的区人民政府组织协调设置临时停车设施。
许可条件与完整事项
-/
def check_35b11c7e1a24_16 : Rule := ⟨.may, some "待建土地、空闲厂区、边角空地等场所闲置的", none, .none, "由所在地的区人民政府组织协调设置临时停车设施"⟩
theorem rule_35b11c7e1a24_16 (e : Evidence) :
    review check_35b11c7e1a24_16 e = .allowed ↔ established check_35b11c7e1a24_16 e :=
  established_iff check_35b11c7e1a24_16 e
example : tests check_35b11c7e1a24_16 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《郑州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cc6930612f62
原文节选
第二十条（节选）　专门委员会审议时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_c00845561029_20 : Rule := ⟨.may, some "专门委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_c00845561029_20 (e : Evidence) :
    review check_c00845561029_20 e = .allowed ↔ established check_c00845561029_20 e :=
  established_iff check_c00845561029_20 e
example : tests check_c00845561029_20 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《郑州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cc6930612f62
原文节选
第三十七条（节选）　根据需要，可以要求有关机关、组织派人说明情况。
许可条件与完整事项
-/
def check_c00845561029_37 : Rule := ⟨.may, some "根据需要", none, .none, "要求有关机关、组织派人说明情况"⟩
theorem rule_c00845561029_37 (e : Evidence) :
    review check_c00845561029_37 e = .allowed ↔ established check_c00845561029_37 e :=
  established_iff check_c00845561029_37 e
example : tests check_c00845561029_37 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《郑州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cc6930612f62
原文节选
第五十七条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以与有关设区的市的人民代表大会及其常务委员会，建立区域协同立法工作机制，开展协同立法。
许可条件与完整事项
-/
def check_c00845561029_57 : Rule := ⟨.may, some "市人民代表大会及其常务委员会根据区域协调发展的需要", none, .none, "与有关设区的市的人民代表大会及其常务委员会，建立区域协同立法工作机制，开展协同立法"⟩
theorem rule_c00845561029_57 (e : Evidence) :
    review check_c00845561029_57 e = .allowed ↔ established check_c00845561029_57 e :=
  established_iff check_c00845561029_57 e
example : tests check_c00845561029_57 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《郑州市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aec13f75ad
原文节选
第十七条（节选）　市、县（市）、上街区城乡规划主管部门和镇人民政府可以依据控制性详细规划，组织编制重要地块的修建性详细规划。
许可条件与依据
-/
def check_61601bbe5521_17 : Rule := ⟨.may, none, some "市、县（市）、上街区城乡规划主管部门和镇人民政府", .basis "依据控制性详细规划", "组织编制重要地块的修建性详细规划"⟩
theorem rule_61601bbe5521_17 (e : Evidence) :
    review check_61601bbe5521_17 e = .allowed ↔ established check_61601bbe5521_17 e :=
  established_iff check_61601bbe5521_17 e
example : tests check_61601bbe5521_17 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《郑州市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aec13f75ad
原文节选
第六十六条（节选）　城乡规划主管部门执法人员对建设工程实施监督检查时，有权进入施工现场调查情况、采集资料、组织勘测，要求有关单位和人员提供有关证件、材料；
行使条件与完整事项
-/
def check_61601bbe5521_66 : Rule := ⟨.right, some "城乡规划主管部门执法人员对建设工程实施监督检查时", none, .none, "进入施工现场调查情况、采集资料、组织勘测，要求有关单位和人员提供有关证件、材料"⟩
theorem rule_61601bbe5521_66 (e : Evidence) :
    review check_61601bbe5521_66 e = .entitled ↔ established check_61601bbe5521_66 e :=
  established_iff check_61601bbe5521_66 e
example : tests check_61601bbe5521_66 =
    [.entitled, .outside, .outside, .outside, .entitled, .entitled, .pending, .pending, .outside] := by rfl

/- 《郑州市城市公有房屋管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a81afe135191c
原文节选
第八条（节选）　自管公房的产权单位可以将自管公房委托物业管理公司等代为经营和管理，其产权归属不变。
许可条件与完整事项
-/
def check_412aa4014a8c_8 : Rule := ⟨.may, none, some "自管公房的产权单位", .none, "将自管公房委托物业管理公司等代为经营和管理，其产权归属不变"⟩
theorem rule_412aa4014a8c_8 (e : Evidence) :
    review check_412aa4014a8c_8 e = .allowed ↔ established check_412aa4014a8c_8 e :=
  established_iff check_412aa4014a8c_8 e
example : tests check_412aa4014a8c_8 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《郑州市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed8b0dadb503c
原文节选
第七条（节选）　区城市市容环境卫生行政主管部门可以委托城市街道办事处受理居民家庭养犬注册登记申请，办理养犬证和犬只标识，并对街道办事处养犬注册登记情况进行监督。
许可条件与完整事项
-/
def check_09c82f26625d_7 : Rule := ⟨.may, none, some "区城市市容环境卫生行政主管部门", .none, "委托城市街道办事处受理居民家庭养犬注册登记申请，办理养犬证和犬只标识，并对街道办事处养犬注册登记情况进行监督"⟩
theorem rule_09c82f26625d_7 (e : Evidence) :
    review check_09c82f26625d_7 e = .allowed ↔ established check_09c82f26625d_7 e :=
  established_iff check_09c82f26625d_7 e
example : tests check_09c82f26625d_7 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《郑州市实施《中华人民共和国家庭教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018382124f184fc3
原文节选
第十六条（节选）　村（居）民委员会可以通过社区家长学校等家庭教育指导服务站点，配合家庭教育指导机构，每季度至少开展一次家庭教育活动，提供公益性家庭教育指导服务。
许可条件与完整事项
-/
def check_b447e5185fd3_16 : Rule := ⟨.may, none, some "村（居）民委员会", .none, "通过社区家长学校等家庭教育指导服务站点，配合家庭教育指导机构，每季度至少开展一次家庭教育活动，提供公益性家庭教育指导服务"⟩
theorem rule_b447e5185fd3_16 (e : Evidence) :
    review check_b447e5185fd3_16 e = .allowed ↔ established check_b447e5185fd3_16 e :=
  established_iff check_b447e5185fd3_16 e
example : tests check_b447e5185fd3_16 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《郑州市实施《中华人民共和国家庭教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018382124f184fc3
原文节选
第十九条（节选）　市、县（市）、区人民政府及其教育部门、妇女联合会等部门和单位可以采取政府补贴、奖励激励、购买服务等措施，培育家庭教育服务机构。
许可条件与方式
-/
def check_b447e5185fd3_19 : Rule := ⟨.may, none, some "市、县（市）、区人民政府及其教育部门、妇女联合会等部门和单位", .method "采取政府补贴、奖励激励、购买服务等措施", "培育家庭教育服务机构"⟩
theorem rule_b447e5185fd3_19 (e : Evidence) :
    review check_b447e5185fd3_19 e = .allowed ↔ established check_b447e5185fd3_19 e :=
  established_iff check_b447e5185fd3_19 e
example : tests check_b447e5185fd3_19 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《郑州市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8f13917d6
原文节选
第二十条（节选）　教育督导机构根据工作需要，可以邀请人事、财政、审计、教育、税务、物价、监察等有关行政部门人员或有关专业技术人员参与教育督导活动。
许可条件与完整事项
-/
def check_e4da6c259e93_20 : Rule := ⟨.may, some "教育督导机构根据工作需要", none, .none, "邀请人事、财政、审计、教育、税务、物价、监察等有关行政部门人员或有关专业技术人员参与教育督导活动"⟩
theorem rule_e4da6c259e93_20 (e : Evidence) :
    review check_e4da6c259e93_20 e = .allowed ↔ established check_e4da6c259e93_20 e :=
  established_iff check_e4da6c259e93_20 e
example : tests check_e4da6c259e93_20 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《郑州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8ea25fd1f7e
原文节选
第二十九条（节选）　市、县（市、区）人民政府及有关部门和单位可以依法通过购买服务、资金援助等方式，支持志愿服务运营管理。
许可条件与完整事项
-/
def check_e743afd45c70_29 : Rule := ⟨.may, none, some "市、县（市、区）人民政府及有关部门和单位", .none, "依法通过购买服务、资金援助等方式，支持志愿服务运营管理"⟩
theorem rule_e743afd45c70_29 (e : Evidence) :
    review check_e743afd45c70_29 e = .allowed ↔ established check_e743afd45c70_29 e :=
  established_iff check_e743afd45c70_29 e
example : tests check_e743afd45c70_29 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《郑州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8ea25fd1f7e
原文节选
第三十九条（节选）　市、县（市、区）精神文明建设工作机构可以招募文明行为监督员，协助做好文明行为宣传、教育、监督和不文明行为制止、纠正等工作。
许可条件与完整事项
-/
def check_e743afd45c70_39 : Rule := ⟨.may, none, some "市、县（市、区）精神文明建设工作机构", .none, "招募文明行为监督员，协助做好文明行为宣传、教育、监督和不文明行为制止、纠正等工作"⟩
theorem rule_e743afd45c70_39 (e : Evidence) :
    review check_e743afd45c70_39 e = .allowed ↔ established check_e743afd45c70_39 e :=
  established_iff check_e743afd45c70_39 e
example : tests check_e743afd45c70_39 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《郑州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851aade1165
原文节选
第十三条（节选）　公民有权接受科普教育，参加科普活动。
行使条件与完整事项
-/
def check_0ed205d25778_13 : Rule := ⟨.right, none, some "公民", .none, "接受科普教育，参加科普活动"⟩
theorem rule_0ed205d25778_13 (e : Evidence) :
    review check_0ed205d25778_13 e = .entitled ↔ established check_0ed205d25778_13 e :=
  established_iff check_0ed205d25778_13 e
example : tests check_0ed205d25778_13 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

end LocalLaw.Supplement
