import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《兰州市什川古梨树保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d114f6dfb147a
原文节选
第十一条（节选）　捐资保护、认养古梨树的单位和个人可以享有捐资、认养期限内的署名权。
主体许可行为
-/
def check_452a65d7b3fd_11 : Rule := ⟨.may, none, some "捐资保护、认养古梨树的单位和个人", "享有捐资、认养期限内的署名权"⟩
theorem rule_452a65d7b3fd_11 (x : Request) :
    basis check_452a65d7b3fd_11 x = .allowed ↔ established check_452a65d7b3fd_11 x :=
  basis_iff check_452a65d7b3fd_11 x
example : tests check_452a65d7b3fd_11 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《兰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b6db5a6734c
原文节选
第十七条（节选）　市、县（区）人民政府和有关部门闲置的培训中心、宾馆、招待所、学校、幼儿园等国有资产适宜用于养老服务的，可以优先改造为养老服务设施。
条件许可行为
-/
def check_e0f019f0edb5_17 : Rule := ⟨.may, some "市、县（区）人民政府和有关部门闲置的培训中心、宾馆、招待所、学校、幼儿园等国有资产适宜用于养老服务的", none, "优先改造为养老服务设施"⟩
theorem rule_e0f019f0edb5_17 (x : Request) :
    basis check_e0f019f0edb5_17 x = .allowed ↔ established check_e0f019f0edb5_17 x :=
  basis_iff check_e0f019f0edb5_17 x
example : tests check_e0f019f0edb5_17 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《兰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b6db5a6734c
原文节选
第三十六条（节选）　医疗卫生机构可以通过变更登记事项或者经营范围开展养老服务。
主体许可行为
-/
def check_e0f019f0edb5_36 : Rule := ⟨.may, none, some "医疗卫生机构", "通过变更登记事项或者经营范围开展养老服务"⟩
theorem rule_e0f019f0edb5_36 (x : Request) :
    basis check_e0f019f0edb5_36 x = .allowed ↔ established check_e0f019f0edb5_36 x :=
  basis_iff check_e0f019f0edb5_36 x
example : tests check_e0f019f0edb5_36 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《兰州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945e87427846ef
原文节选
第十七条（节选）　市人民代表大会常务委员会主任会议、市人民代表大会专门委员会、市人民政府可以根据立法规划和计划组织专门起草小组或者指定有关部门起草法规。
主体许可行为
-/
def check_e40e3e9871ba_17 : Rule := ⟨.may, none, some "市人民代表大会常务委员会主任会议、市人民代表大会专门委员会、市人民政府", "根据立法规划和计划组织专门起草小组或者指定有关部门起草法规"⟩
theorem rule_e40e3e9871ba_17 (x : Request) :
    basis check_e40e3e9871ba_17 x = .allowed ↔ established check_e40e3e9871ba_17 x :=
  basis_iff check_e40e3e9871ba_17 x
example : tests check_e40e3e9871ba_17 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《兰州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945e87427846ef
原文节选
第二十六条（节选）　如果主任会议认为法规案有重大问题需要进一步研究的，可以建议提案人修改完善后再向常务委员会提出。
条件许可行为
-/
def check_e40e3e9871ba_26 : Rule := ⟨.may, some "如果主任会议认为法规案有重大问题需要进一步研究的", none, "建议提案人修改完善后再向常务委员会提出"⟩
theorem rule_e40e3e9871ba_26 (x : Request) :
    basis check_e40e3e9871ba_26 x = .allowed ↔ established check_e40e3e9871ba_26 x :=
  basis_iff check_e40e3e9871ba_26 x
example : tests check_e40e3e9871ba_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《兰州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945e87427846ef
原文节选
第三十一条（节选）　有关专门委员会可以向主席团提出书面审议意见。
主体许可行为
-/
def check_e40e3e9871ba_31 : Rule := ⟨.may, none, some "有关专门委员会", "向主席团提出书面审议意见"⟩
theorem rule_e40e3e9871ba_31 (x : Request) :
    basis check_e40e3e9871ba_31 x = .allowed ↔ established check_e40e3e9871ba_31 x :=
  basis_iff check_e40e3e9871ba_31 x
example : tests check_e40e3e9871ba_31 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《兰州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945e87427846ef
原文节选
第六十一条（节选）　市人民代表大会常务委员会可以对已经颁布实施的地方性法规或者法规中的有关规定进行立法后评估。
主体许可行为
-/
def check_e40e3e9871ba_61 : Rule := ⟨.may, none, some "市人民代表大会常务委员会", "对已经颁布实施的地方性法规或者法规中的有关规定进行立法后评估"⟩
theorem rule_e40e3e9871ba_61 (x : Request) :
    basis check_e40e3e9871ba_61 x = .allowed ↔ established check_e40e3e9871ba_61 x :=
  basis_iff check_e40e3e9871ba_61 x
example : tests check_e40e3e9871ba_61 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《兰州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4e5dd2d356d
原文节选
第十六条（节选）　市、县人民政府城乡规划主管部门和镇人民政府可以组织编制重要地块的修建性详细规划；
主体许可行为
-/
def check_63e4f5ba690c_16 : Rule := ⟨.may, none, some "市、县人民政府城乡规划主管部门和镇人民政府", "组织编制重要地块的修建性详细规划"⟩
theorem rule_63e4f5ba690c_16 (x : Request) :
    basis check_63e4f5ba690c_16 x = .allowed ↔ established check_63e4f5ba690c_16 x :=
  basis_iff check_63e4f5ba690c_16 x
example : tests check_63e4f5ba690c_16 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《兰州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4e5dd2d356d
原文节选
第四十三条（节选）　经审查符合规划条件的，可以变更规划许可。
条件许可行为
-/
def check_63e4f5ba690c_43 : Rule := ⟨.may, some "经审查符合规划条件的", none, "变更规划许可"⟩
theorem rule_63e4f5ba690c_43 (x : Request) :
    basis check_63e4f5ba690c_43 x = .allowed ↔ established check_63e4f5ba690c_43 x :=
  basis_iff check_63e4f5ba690c_43 x
example : tests check_63e4f5ba690c_43 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《兰州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4e5dd2d356d
原文节选
第五十二条（节选）　建设工程竣工后，建设单位可以申请有关主管部门对建设工程实施竣工联合验收。
条件许可行为
-/
def check_63e4f5ba690c_52 : Rule := ⟨.may, some "建设工程竣工后", some "建设单位", "申请有关主管部门对建设工程实施竣工联合验收"⟩
theorem rule_63e4f5ba690c_52 (x : Request) :
    basis check_63e4f5ba690c_52 x = .allowed ↔ established check_63e4f5ba690c_52 x :=
  basis_iff check_63e4f5ba690c_52 x
example : tests check_63e4f5ba690c_52 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《兰州市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03db89bd6499b
原文节选
第三十九条（节选）　符合立即实施代履行情形的，市容环境卫生主管部门可以决定立即施行代履行。
条件许可行为
-/
def check_1fa8fa7fea79_39 : Rule := ⟨.may, some "符合立即实施代履行情形的", some "市容环境卫生主管部门", "决定立即施行代履行"⟩
theorem rule_1fa8fa7fea79_39 (x : Request) :
    basis check_1fa8fa7fea79_39 x = .allowed ↔ established check_1fa8fa7fea79_39 x :=
  basis_iff check_1fa8fa7fea79_39 x
example : tests check_1fa8fa7fea79_39 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《兰州市文明城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199287d786275eb
原文节选
第三十六条（节选）　志愿者参加志愿服务活动的，所在单位可以给予支持。
条件许可行为
-/
def check_24ab4220355f_36 : Rule := ⟨.may, some "志愿者参加志愿服务活动的", some "所在单位", "给予支持"⟩
theorem rule_24ab4220355f_36 (x : Request) :
    basis check_24ab4220355f_36 x = .allowed ↔ established check_24ab4220355f_36 x :=
  basis_iff check_24ab4220355f_36 x
example : tests check_24ab4220355f_36 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《兰州市文明城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199287d786275eb
原文节选
第五十二条（节选）　单位和个人有权举报、投诉不文明行为。
主体权利行使
-/
def check_24ab4220355f_52 : Rule := ⟨.right, none, some "单位和个人", "举报、投诉不文明行为"⟩
theorem rule_24ab4220355f_52 (x : Request) :
    basis check_24ab4220355f_52 x = .entitled ↔ established check_24ab4220355f_52 x :=
  basis_iff check_24ab4220355f_52 x
example : tests check_24ab4220355f_52 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《兰州市无公害蔬菜管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d5fcbc0b2c99
原文节选
第二十二条（节选）　取得无公害蔬菜产品认证证书的，可以在产品的包装、标签、广告、说明书上使用无公害农产品标志。
条件许可行为
-/
def check_903d833d992e_22 : Rule := ⟨.may, some "取得无公害蔬菜产品认证证书的", none, "在产品的包装、标签、广告、说明书上使用无公害农产品标志"⟩
theorem rule_903d833d992e_22 (x : Request) :
    basis check_903d833d992e_22 x = .allowed ↔ established check_903d833d992e_22 x :=
  basis_iff check_903d833d992e_22 x
example : tests check_903d833d992e_22 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《兰州市机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03dbb30df764d
原文节选
第二十二条（节选）　市生态环境主管部门、机构可以在机动车集中停放地、维修地加强对货运车、公交车、出租车、长途客运车、旅游车等车辆的监督抽测工作；
主体许可行为
-/
def check_cb1297de6897_22 : Rule := ⟨.may, none, some "市生态环境主管部门、机构", "在机动车集中停放地、维修地加强对货运车、公交车、出租车、长途客运车、旅游车等车辆的监督抽测工作"⟩
theorem rule_cb1297de6897_22 (x : Request) :
    basis check_cb1297de6897_22 x = .allowed ↔ established check_cb1297de6897_22 x :=
  basis_iff check_cb1297de6897_22 x
example : tests check_cb1297de6897_22 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《兰州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dc7e8dd41333b
原文节选
第七条（节选）　任何单位和个人有权对损坏燃气设施的行为进行制止和举报。
主体权利行使
-/
def check_5e104a6dae02_7 : Rule := ⟨.right, none, some "任何单位和个人", "对损坏燃气设施的行为进行制止和举报"⟩
theorem rule_5e104a6dae02_7 (x : Request) :
    basis check_5e104a6dae02_7 x = .entitled ↔ established check_5e104a6dae02_7 x :=
  basis_iff check_5e104a6dae02_7 x
example : tests check_5e104a6dae02_7 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《兰州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e00b24870cb1
原文节选
第二十五条（节选）　业主大会、业主委员会可以委托有资质的中介机构对公共收益的收支情况、业主委员会工作经费进行年度财务审计和换届财务审计。
主体许可行为
-/
def check_1688784fbd3c_25 : Rule := ⟨.may, none, some "业主大会、业主委员会", "委托有资质的中介机构对公共收益的收支情况、业主委员会工作经费进行年度财务审计和换届财务审计"⟩
theorem rule_1688784fbd3c_25 (x : Request) :
    basis check_1688784fbd3c_25 x = .allowed ↔ established check_1688784fbd3c_25 x :=
  basis_iff check_1688784fbd3c_25 x
example : tests check_1688784fbd3c_25 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《兰州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180b5cd9ce51c70
原文节选
第七条（节选）　任何单位和个人有权对危害轨道交通安全的行为向有关部门投诉、举报。
主体权利行使
-/
def check_2472ad7ec116_7 : Rule := ⟨.right, none, some "任何单位和个人", "对危害轨道交通安全的行为向有关部门投诉、举报"⟩
theorem rule_2472ad7ec116_7 (x : Request) :
    basis check_2472ad7ec116_7 x = .entitled ↔ established check_2472ad7ec116_7 x :=
  basis_iff check_2472ad7ec116_7 x
example : tests check_2472ad7ec116_7 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《兰州市道路交通安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190baa6da875710
原文节选
第五条（节选）　使用电动自行车从事物流、配送、快递、外卖等活动的经营者和共享自行车运营单位可以通过购买第三者责任险、驾驶人人身意外伤害险等方式提高企业偿付能力。
主体许可行为
-/
def check_8e6dd975685d_5 : Rule := ⟨.may, none, some "使用电动自行车从事物流、配送、快递、外卖等活动的经营者和共享自行车运营单位", "通过购买第三者责任险、驾驶人人身意外伤害险等方式提高企业偿付能力"⟩
theorem rule_8e6dd975685d_5 (x : Request) :
    basis check_8e6dd975685d_5 x = .allowed ↔ established check_8e6dd975685d_5 x :=
  basis_iff check_8e6dd975685d_5 x
example : tests check_8e6dd975685d_5 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《兰州市道路交通安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190baa6da875710
原文节选
第二十条（节选）　对拒绝接受罚款处罚的，可以扣留其电动自行车。
条件许可行为
-/
def check_8e6dd975685d_20 : Rule := ⟨.may, some "对拒绝接受罚款处罚的", none, "扣留其电动自行车"⟩
theorem rule_8e6dd975685d_20 (x : Request) :
    basis check_8e6dd975685d_20 x = .allowed ↔ established check_8e6dd975685d_20 x :=
  basis_iff check_8e6dd975685d_20 x
example : tests check_8e6dd975685d_20 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《兰州高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7795537fe
原文节选
第十四条（节选）　高新区内的组织和个人合法权益受到行政行为侵害时，可以向高新区管委会及其所属机构投诉。
条件许可行为
-/
def check_946244cafcce_14 : Rule := ⟨.may, some "高新区内的组织和个人合法权益受到行政行为侵害时", none, "向高新区管委会及其所属机构投诉"⟩
theorem rule_946244cafcce_14 (x : Request) :
    basis check_946244cafcce_14 x = .allowed ↔ established check_946244cafcce_14 x :=
  basis_iff check_946244cafcce_14 x
example : tests check_946244cafcce_14 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《兰州高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7795537fe
原文节选
第十八条（节选）　风险投资机构在高新区对高新技术企业的投资额达到一定比例后，可以享受高新区有关高新技术企业的优惠政策。
条件许可行为
-/
def check_946244cafcce_18 : Rule := ⟨.may, some "风险投资机构在高新区对高新技术企业的投资额达到一定比例后", none, "享受高新区有关高新技术企业的优惠政策"⟩
theorem rule_946244cafcce_18 (x : Request) :
    basis check_946244cafcce_18 x = .allowed ↔ established check_946244cafcce_18 x :=
  basis_iff check_946244cafcce_18 x
example : tests check_946244cafcce_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《连城国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec094fc4f0324
原文节选
第二十六条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_0f0b676b9184_26 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_0f0b676b9184_26 (x : Request) :
    basis check_0f0b676b9184_26 x = .allowed ↔ established check_0f0b676b9184_26 x :=
  basis_iff check_0f0b676b9184_26 x
example : tests check_0f0b676b9184_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
