import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《陕西省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd3ee433bc9
原文节选
第二十三条（节选）　乡（镇）人民政府可以设立村级便民服务站点，开展政务服务事项延伸服务，为农民就近办理政务服务事项提供便利。
许可条件与完整事项
-/
def check_7d7d74c86e4d_23 : Rule := ⟨.may, none, some "乡（镇）人民政府", .none, "设立村级便民服务站点，开展政务服务事项延伸服务，为农民就近办理政务服务事项提供便利"⟩
theorem rule_7d7d74c86e4d_23 (e : Evidence) :
    review check_7d7d74c86e4d_23 e = .allowed ↔ established check_7d7d74c86e4d_23 e :=
  established_iff check_7d7d74c86e4d_23 e
example : tests check_7d7d74c86e4d_23 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《陕西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f26d4ae386585
原文节选
第三十七条（节选）　代表小组可以根据实际情况，组织集体视察原选区的有关工作。
许可条件与依据
-/
def check_3a51a5bc3d4f_37 : Rule := ⟨.may, none, some "代表小组", .basis "根据实际情况", "组织集体视察原选区的有关工作"⟩
theorem rule_3a51a5bc3d4f_37 (e : Evidence) :
    review check_3a51a5bc3d4f_37 e = .allowed ↔ established check_3a51a5bc3d4f_37 e :=
  established_iff check_3a51a5bc3d4f_37 e
example : tests check_3a51a5bc3d4f_37 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《陕西省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd50953f60966
原文节选
第七条（节选）　企业可以按照国家的有关规定，自愿申请企业质量体系认证或产品质量认证。
许可条件与依据
-/
def check_e3da6f85d14c_7 : Rule := ⟨.may, none, some "企业", .basis "按照国家的有关规定", "自愿申请企业质量体系认证或产品质量认证"⟩
theorem rule_e3da6f85d14c_7 (e : Evidence) :
    review check_e3da6f85d14c_7 e = .allowed ↔ established check_e3da6f85d14c_7 e :=
  established_iff check_e3da6f85d14c_7 e
example : tests check_e3da6f85d14c_7 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《陕西省人民代表大会常务委员会讨论决定重大事项规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174345966427e1e
原文节选
第十五条（节选）　省人民代表大会常务委员会可以通过询问、质询、执法检查、特定问题调查等方式，对有关重大事项决议、决定实施情况进行监督检查。
许可条件与方式
-/
def check_27f331869016_15 : Rule := ⟨.may, none, some "省人民代表大会常务委员会", .method "通过询问、质询、执法检查、特定问题调查等方式", "对有关重大事项决议、决定实施情况进行监督检查"⟩
theorem rule_27f331869016_15 (e : Evidence) :
    review check_27f331869016_15 e = .allowed ↔ established check_27f331869016_15 e :=
  established_iff check_27f331869016_15 e
example : tests check_27f331869016_15 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b6c278f3b97
原文节选
第八条（节选）　遇有特殊情况，可以作出适当调整。
许可条件与完整事项
-/
def check_52d9ef2a5f71_8 : Rule := ⟨.may, some "遇有特殊情况", none, .none, "作出适当调整"⟩
theorem rule_52d9ef2a5f71_8 (e : Evidence) :
    review check_52d9ef2a5f71_8 e = .allowed ↔ established check_52d9ef2a5f71_8 e :=
  established_iff check_52d9ef2a5f71_8 e
example : tests check_52d9ef2a5f71_8 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《陕西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b6c278f3b97
原文节选
第十条（节选）　主任会议可以根据会议的进展情况，调整会议日程。
许可条件与依据
-/
def check_52d9ef2a5f71_10 : Rule := ⟨.may, none, some "主任会议", .basis "根据会议的进展情况", "调整会议日程"⟩
theorem rule_52d9ef2a5f71_10 (e : Evidence) :
    review check_52d9ef2a5f71_10 e = .allowed ↔ established check_52d9ef2a5f71_10 e :=
  established_iff check_52d9ef2a5f71_10 e
example : tests check_52d9ef2a5f71_10 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《陕西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b6c278f3b97
原文节选
第二十条（节选）　主任会议根据工作需要，可以委托常务委员会的工作委员会、办公厅起草议案草案。
许可条件与完整事项
-/
def check_52d9ef2a5f71_20 : Rule := ⟨.may, some "主任会议根据工作需要", none, .none, "委托常务委员会的工作委员会、办公厅起草议案草案"⟩
theorem rule_52d9ef2a5f71_20 (e : Evidence) :
    review check_52d9ef2a5f71_20 e = .allowed ↔ established check_52d9ef2a5f71_20 e :=
  established_iff check_52d9ef2a5f71_20 e
example : tests check_52d9ef2a5f71_20 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《陕西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784a7c29756ba4
原文节选
第九条（节选）　代表团可以分设若干代表小组。
许可条件与完整事项
-/
def check_39dd36ea59f5_9 : Rule := ⟨.may, none, some "代表团", .none, "分设若干代表小组"⟩
theorem rule_39dd36ea59f5_9 (e : Evidence) :
    review check_39dd36ea59f5_9 e = .allowed ↔ established check_39dd36ea59f5_9 e :=
  established_iff check_39dd36ea59f5_9 e
example : tests check_39dd36ea59f5_9 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《陕西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784a7c29756ba4
原文节选
第二十条（节选）　代表团可以根据需要组织本代表团代表接受新闻媒体采访。
许可条件与完整事项
-/
def check_39dd36ea59f5_20 : Rule := ⟨.may, none, some "代表团", .none, "根据需要组织本代表团代表接受新闻媒体采访"⟩
theorem rule_39dd36ea59f5_20 (e : Evidence) :
    review check_39dd36ea59f5_20 e = .allowed ↔ established check_39dd36ea59f5_20 e :=
  established_iff check_39dd36ea59f5_20 e
example : tests check_39dd36ea59f5_20 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《陕西省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851e698119f
原文节选
第十九条（节选）　设区的市人民政府可以委托区人民政府，制定在本地区执行的政府指导价、政府定价。
许可条件与完整事项
-/
def check_1a4f310e09fc_19 : Rule := ⟨.may, none, some "设区的市人民政府", .none, "委托区人民政府，制定在本地区执行的政府指导价、政府定价"⟩
theorem rule_1a4f310e09fc_19 (e : Evidence) :
    review check_1a4f310e09fc_19 e = .allowed ↔ established check_1a4f310e09fc_19 e :=
  established_iff check_1a4f310e09fc_19 e
example : tests check_1a4f310e09fc_19 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《陕西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500364bb0bb7
原文节选
第三十三条（节选）　企业工会有权对合同履行情况进行监督。
行使条件与完整事项
-/
def check_99a20e2e8c05_33 : Rule := ⟨.right, none, some "企业工会", .none, "对合同履行情况进行监督"⟩
theorem rule_99a20e2e8c05_33 (e : Evidence) :
    review check_99a20e2e8c05_33 e = .entitled ↔ established check_99a20e2e8c05_33 e :=
  established_iff check_99a20e2e8c05_33 e
example : tests check_99a20e2e8c05_33 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《陕西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500364bb0bb7
原文节选
第三十八条（节选）　乡镇、街道、产业园区等区域内同行业或中小企业集中的，可以由区域性行业性工会与企业方代表进行区域性行业性工资集体协商，订立工资专项集体合同。
许可条件与完整事项
-/
def check_99a20e2e8c05_38 : Rule := ⟨.may, some "乡镇、街道、产业园区等区域内同行业或中小企业集中的", none, .none, "由区域性行业性工会与企业方代表进行区域性行业性工资集体协商，订立工资专项集体合同"⟩
theorem rule_99a20e2e8c05_38 (e : Evidence) :
    review check_99a20e2e8c05_38 e = .allowed ↔ established check_99a20e2e8c05_38 e :=
  established_iff check_99a20e2e8c05_38 e
example : tests check_99a20e2e8c05_38 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《陕西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434740dc67e91
原文节选
第二十八条（节选）　县级以上人民政府可以设立科技成果转化引导基金，主要用于引导社会力量加大科技成果转化投入。
许可条件与完整事项
-/
def check_5ca6a00e416d_28 : Rule := ⟨.may, none, some "县级以上人民政府", .none, "设立科技成果转化引导基金，主要用于引导社会力量加大科技成果转化投入"⟩
theorem rule_5ca6a00e416d_28 (e : Evidence) :
    review check_5ca6a00e416d_28 e = .allowed ↔ established check_5ca6a00e416d_28 e :=
  established_iff check_5ca6a00e416d_28 e
example : tests check_5ca6a00e416d_28 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《陕西省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79ef57fb07b7
原文节选
第二十条（节选）　县级以上体育主管部门可以组织开展全民健身赛事评选，创建全民健身品牌赛事活动，推动全民健身活动开展。
许可条件与完整事项
-/
def check_754ec10b081f_20 : Rule := ⟨.may, none, some "县级以上体育主管部门", .none, "组织开展全民健身赛事评选，创建全民健身品牌赛事活动，推动全民健身活动开展"⟩
theorem rule_754ec10b081f_20 (e : Evidence) :
    review check_754ec10b081f_20 e = .allowed ↔ established check_754ec10b081f_20 e :=
  established_iff check_754ec10b081f_20 e
example : tests check_754ec10b081f_20 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《陕西省公共信用信息条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8f1352841
原文节选
第十八条（节选）　〔个人信用信息系统〕公共信用信息工作机构可以从有关机关和组织征集企业主要经营管理者、个体工商户和具有专业执业资格等人员的信用信息，逐步建立健全个人信用信息系统。
许可条件与完整事项
-/
def check_dc5012fa6e24_18 : Rule := ⟨.may, none, some "〔个人信用信息系统〕公共信用信息工作机构", .none, "从有关机关和组织征集企业主要经营管理者、个体工商户和具有专业执业资格等人员的信用信息，逐步建立健全个人信用信息系统"⟩
theorem rule_dc5012fa6e24_18 (e : Evidence) :
    review check_dc5012fa6e24_18 e = .allowed ↔ established check_dc5012fa6e24_18 e :=
  established_iff check_dc5012fa6e24_18 e
example : tests check_dc5012fa6e24_18 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《陕西省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a503ba74bf
原文节选
第四十一条（节选）　公路管理机构、公路经营企业可以与保险公司签订保险合同，对桥梁、涵洞、公路附属设施等路产投保。
许可条件与完整事项
-/
def check_d932bb9df816_41 : Rule := ⟨.may, none, some "公路管理机构、公路经营企业", .none, "与保险公司签订保险合同，对桥梁、涵洞、公路附属设施等路产投保"⟩
theorem rule_d932bb9df816_41 (e : Evidence) :
    review check_d932bb9df816_41 e = .allowed ↔ established check_d932bb9df816_41 e :=
  established_iff check_d932bb9df816_41 e
example : tests check_d932bb9df816_41 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《陕西省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860bd25d4a4041
原文节选
第五十八条（节选）　县级以上人民政府可以通过补贴、补助、购买服务等方式，对经济困难的老年人逐步给予养老服务补贴，为经济困难的失能老年人提供护理补贴。
许可条件与方式
-/
def check_a2b3d4085241_58 : Rule := ⟨.may, none, some "县级以上人民政府", .method "通过补贴、补助、购买服务等方式", "对经济困难的老年人逐步给予养老服务补贴，为经济困难的失能老年人提供护理补贴"⟩
theorem rule_a2b3d4085241_58 (e : Evidence) :
    review check_a2b3d4085241_58 e = .allowed ↔ established check_a2b3d4085241_58 e :=
  established_iff check_a2b3d4085241_58 e
example : tests check_a2b3d4085241_58 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193fd008a6c790a
原文节选
第十五条（节选）　农业机械产品质量检验机构可以根据市场监督管理部门的委托，对农业机械产品进行质量监督检验。
许可条件与完整事项
-/
def check_711a5c838513_15 : Rule := ⟨.may, none, some "农业机械产品质量检验机构", .none, "根据市场监督管理部门的委托，对农业机械产品进行质量监督检验"⟩
theorem rule_711a5c838513_15 (e : Evidence) :
    review check_711a5c838513_15 e = .allowed ↔ established check_711a5c838513_15 e :=
  established_iff check_711a5c838513_15 e
example : tests check_711a5c838513_15 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《陕西省华山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15dd24707778d
原文节选
第二十二条（节选）　华山风景名胜区管理机构可以根据生态恢复、自然灾害应对和野生动植物保护等需要，对相关景区、景点实行临时性封闭，并提前予以公告。
许可条件与依据
-/
def check_c4b4f35d218b_22 : Rule := ⟨.may, none, some "华山风景名胜区管理机构", .basis "根据生态恢复、自然灾害应对和野生动植物保护等需要", "对相关景区、景点实行临时性封闭，并提前予以公告"⟩
theorem rule_c4b4f35d218b_22 (e : Evidence) :
    review check_c4b4f35d218b_22 e = .allowed ↔ established check_c4b4f35d218b_22 e :=
  established_iff check_c4b4f35d218b_22 e
example : tests check_c4b4f35d218b_22 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《陕西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c328040221284
原文节选
第十八条（节选）　接到申报建议满一年仍未申报的，省住房城乡建设主管部门会同文物主管部门可以向省人民政府提出确定其为省级历史文化名城、名镇、名村、传统村落，以及历史文化街区、历史地段的建议。
许可条件与完整事项
-/
def check_d3e0ed22b841_18 : Rule := ⟨.may, some "接到申报建议满一年仍未申报的", some "省住房城乡建设主管部门会同文物主管部门", .none, "向省人民政府提出确定其为省级历史文化名城、名镇、名村、传统村落，以及历史文化街区、历史地段的建议"⟩
theorem rule_d3e0ed22b841_18 (e : Evidence) :
    review check_d3e0ed22b841_18 e = .allowed ↔ established check_d3e0ed22b841_18 e :=
  established_iff check_d3e0ed22b841_18 e
example : tests check_d3e0ed22b841_18 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《陕西省各级人民代表大会常务委员会规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e549a38597aaf
原文节选
第十四条（节选）　备案审查机构根据需要，可以对涉及党中央决策部署、国家重大改革、重要法律实施、人民群众切身利益等方面的规范性文件进行专项审查，解决规范性文件中普遍存在的问题。
许可条件与完整事项
-/
def check_94ecc577ad9b_14 : Rule := ⟨.may, some "备案审查机构根据需要", none, .none, "对涉及党中央决策部署、国家重大改革、重要法律实施、人民群众切身利益等方面的规范性文件进行专项审查，解决规范性文件中普遍存在的问题"⟩
theorem rule_94ecc577ad9b_14 (e : Evidence) :
    review check_94ecc577ad9b_14 e = .allowed ↔ established check_94ecc577ad9b_14 e :=
  established_iff check_94ecc577ad9b_14 e
example : tests check_94ecc577ad9b_14 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《陕西省国家建设项目审计条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb493b073b
原文节选
第三十条（节选）　审计机关根据国家建设项目投资规模、建设周期、管理水平等情况，可以对国家建设项目实施分阶段、分年度的跟踪审计。
许可条件与完整事项
-/
def check_17f1625481ff_30 : Rule := ⟨.may, some "审计机关根据国家建设项目投资规模、建设周期、管理水平等情况", none, .none, "对国家建设项目实施分阶段、分年度的跟踪审计"⟩
theorem rule_17f1625481ff_30 (e : Evidence) :
    review check_17f1625481ff_30 e = .allowed ↔ established check_17f1625481ff_30 e :=
  established_iff check_17f1625481ff_30 e
example : tests check_17f1625481ff_30 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文节选
第六条（节选）　省和设区的市人民代表大会及其常务委员会根据区域协调发展的需要，可以建立区域协同立法工作机制，开展省际间、市际间协同立法，加强区域协调发展和区域合作治理。
许可条件与完整事项
-/
def check_83bf6fcfef56_6 : Rule := ⟨.may, some "省和设区的市人民代表大会及其常务委员会根据区域协调发展的需要", none, .none, "建立区域协同立法工作机制，开展省际间、市际间协同立法，加强区域协调发展和区域合作治理"⟩
theorem rule_83bf6fcfef56_6 (e : Evidence) :
    review check_83bf6fcfef56_6 e = .allowed ↔ established check_83bf6fcfef56_6 e :=
  established_iff check_83bf6fcfef56_6 e
example : tests check_83bf6fcfef56_6 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文节选
第十二条（节选）　专门委员会审议法规案时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_83bf6fcfef56_12 : Rule := ⟨.may, some "专门委员会审议法规案时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_83bf6fcfef56_12 (e : Evidence) :
    review check_83bf6fcfef56_12 e = .allowed ↔ established check_83bf6fcfef56_12 e :=
  established_iff check_83bf6fcfef56_12 e
example : tests check_83bf6fcfef56_12 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文节选
第二十九条（节选）　有关的专门委员会审议和工作委员会审查法规案时，可以邀请其他专门委员会的成员、工作委员会的负责人列席会议，发表意见。
许可条件与完整事项
-/
def check_83bf6fcfef56_29 : Rule := ⟨.may, some "有关的专门委员会审议和工作委员会审查法规案时", none, .none, "邀请其他专门委员会的成员、工作委员会的负责人列席会议，发表意见"⟩
theorem rule_83bf6fcfef56_29 (e : Evidence) :
    review check_83bf6fcfef56_29 e = .allowed ↔ established check_83bf6fcfef56_29 e :=
  established_iff check_83bf6fcfef56_29 e
example : tests check_83bf6fcfef56_29 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文节选
第六十一条（节选）　省地方性法规根据内容需要，可以分编、章、节、条、款、项、目。
许可条件与完整事项
-/
def check_83bf6fcfef56_61 : Rule := ⟨.may, some "省地方性法规根据内容需要", none, .none, "分编、章、节、条、款、项、目"⟩
theorem rule_83bf6fcfef56_61 (e : Evidence) :
    review check_83bf6fcfef56_61 e = .allowed ↔ established check_83bf6fcfef56_61 e :=
  established_iff check_83bf6fcfef56_61 e
example : tests check_83bf6fcfef56_61 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文节选
第七十六条（节选）　省人民代表大会常务委员会主任会议可以建议设区的市人民代表大会常务委员会撤回报请批准的地方性法规。
许可条件与完整事项
-/
def check_83bf6fcfef56_76 : Rule := ⟨.may, none, some "省人民代表大会常务委员会主任会议", .none, "建议设区的市人民代表大会常务委员会撤回报请批准的地方性法规"⟩
theorem rule_83bf6fcfef56_76 (e : Evidence) :
    review check_83bf6fcfef56_76 e = .allowed ↔ established check_83bf6fcfef56_76 e :=
  established_iff check_83bf6fcfef56_76 e
example : tests check_83bf6fcfef56_76 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文节选
第七十九条（节选）　省和设区的市的人民政府可以根据法律、行政法规和本省的地方性法规，制定地方政府规章。
许可条件与完整事项
-/
def check_83bf6fcfef56_79 : Rule := ⟨.may, none, some "省和设区的市的人民政府", .none, "根据法律、行政法规和本省的地方性法规，制定地方政府规章"⟩
theorem rule_83bf6fcfef56_79 (e : Evidence) :
    review check_83bf6fcfef56_79 e = .allowed ↔ established check_83bf6fcfef56_79 e :=
  established_iff check_83bf6fcfef56_79 e
example : tests check_83bf6fcfef56_79 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《陕西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e59cf724ac
原文节选
第八条（节选）　省、设区的市规划主管部门根据省域城镇体系规划和区域经济社会发展的需要，可以组织编制跨设区的市、跨县（市、区）的区域性城镇体系规划，用于指导区域内城市总体规划、镇总体规划的编制。
许可条件与完整事项
-/
def check_ec7ce2025d74_8 : Rule := ⟨.may, some "省、设区的市规划主管部门根据省域城镇体系规划和区域经济社会发展的需要", none, .none, "组织编制跨设区的市、跨县（市、区）的区域性城镇体系规划，用于指导区域内城市总体规划、镇总体规划的编制"⟩
theorem rule_ec7ce2025d74_8 (e : Evidence) :
    review check_ec7ce2025d74_8 e = .allowed ↔ established check_ec7ce2025d74_8 e :=
  established_iff check_ec7ce2025d74_8 e
example : tests check_ec7ce2025d74_8 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《陕西省城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500e50dd0c04
原文节选
第二十条（节选）　城市管理综合执法主管部门可以根据实际工作需要，适当配置城市管理执法协管人员，并建立健全协管人员招聘、管理、培训、考核、奖惩、保障、退出等制度。
许可条件与依据
-/
def check_472d861e4bd9_20 : Rule := ⟨.may, none, some "城市管理综合执法主管部门", .basis "根据实际工作需要", "适当配置城市管理执法协管人员，并建立健全协管人员招聘、管理、培训、考核、奖惩、保障、退出等制度"⟩
theorem rule_472d861e4bd9_20 (e : Evidence) :
    review check_472d861e4bd9_20 e = .allowed ↔ established check_472d861e4bd9_20 e :=
  established_iff check_472d861e4bd9_20 e
example : tests check_472d861e4bd9_20 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《陕西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d12407c89
原文节选
第三十八条（节选）　全省性宗教团体按照国家有关规定，可以邀请外国宗教教职人员在本省宗教活动场所讲经、讲道。
许可条件与完整事项
-/
def check_c35710361adb_38 : Rule := ⟨.may, some "全省性宗教团体按照国家有关规定", none, .none, "邀请外国宗教教职人员在本省宗教活动场所讲经、讲道"⟩
theorem rule_c35710361adb_38 (e : Evidence) :
    review check_c35710361adb_38 e = .allowed ↔ established check_c35710361adb_38 e :=
  established_iff check_c35710361adb_38 e
example : tests check_c35710361adb_38 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《陕西省实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fa5e01d017fa6ccfe830636
原文节选
第五十八条（节选）　设区的市、县（市、区）人民政府可以根据实际情况委托第三方机构，依照国家有关规定开展中小企业发展环境评估。
许可条件与完整事项
-/
def check_4bdb5d66fb2b_58 : Rule := ⟨.may, none, some "设区的市、县（市、区）人民政府", .none, "根据实际情况委托第三方机构，依照国家有关规定开展中小企业发展环境评估"⟩
theorem rule_4bdb5d66fb2b_58 (e : Evidence) :
    review check_4bdb5d66fb2b_58 e = .allowed ↔ established check_4bdb5d66fb2b_58 e :=
  established_iff check_4bdb5d66fb2b_58 e
example : tests check_4bdb5d66fb2b_58 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《陕西省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a2a619747bc
原文节选
第五十三条（节选）　县级以上人民政府可以通过财政补贴等方式，支持饲养动物的单位和个人参加动物疫病保险。
许可条件与方式
-/
def check_ea4629deffd2_53 : Rule := ⟨.may, none, some "县级以上人民政府", .method "通过财政补贴等方式", "支持饲养动物的单位和个人参加动物疫病保险"⟩
theorem rule_ea4629deffd2_53 (e : Evidence) :
    review check_ea4629deffd2_53 e = .allowed ↔ established check_ea4629deffd2_53 e :=
  established_iff check_ea4629deffd2_53 e
example : tests check_ea4629deffd2_53 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017609596e883a9d
原文节选
第二十六条（节选）　有条件的居民委员会、村民委员会、城乡社区服务机构可以为区域内遭受家庭暴力的居民、村民提供应急庇护救助服务。
许可条件与完整事项
-/
def check_9820746e7b81_26 : Rule := ⟨.may, none, some "有条件的居民委员会、村民委员会、城乡社区服务机构", .none, "为区域内遭受家庭暴力的居民、村民提供应急庇护救助服务"⟩
theorem rule_9820746e7b81_26 (e : Evidence) :
    review check_9820746e7b81_26 e = .allowed ↔ established check_9820746e7b81_26 e :=
  established_iff check_9820746e7b81_26 e
example : tests check_9820746e7b81_26 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《陕西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a105a8842346
原文节选
第十五条（节选）　主任会议可以决定将报告交有关专门委员会审议。
许可条件与完整事项
-/
def check_221747cf4789_15 : Rule := ⟨.may, none, some "主任会议", .none, "决定将报告交有关专门委员会审议"⟩
theorem rule_221747cf4789_15 (e : Evidence) :
    review check_221747cf4789_15 e = .allowed ↔ established check_221747cf4789_15 e :=
  established_iff check_221747cf4789_15 e
example : tests check_221747cf4789_15 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《陕西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a105a8842346
原文节选
第三十条（节选）　执法检查组根据工作需要，可以邀请专家学者提供专业咨询意见。
许可条件与完整事项
-/
def check_221747cf4789_30 : Rule := ⟨.may, some "执法检查组根据工作需要", none, .none, "邀请专家学者提供专业咨询意见"⟩
theorem rule_221747cf4789_30 (e : Evidence) :
    review check_221747cf4789_30 e = .allowed ↔ established check_221747cf4789_30 e :=
  established_iff check_221747cf4789_30 e
example : tests check_221747cf4789_30 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《陕西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a105a8842346
原文节选
第三十四条（节选）　省人民代表大会常务委员会根据需要，可以委托下一级人民代表大会常务委员会进行执法检查，受委托的人民代表大会常务委员会依照本办法有关规定实施执法检查，并邀请在本行政区域的部分省人大代表参加。
许可条件与完整事项
-/
def check_221747cf4789_34 : Rule := ⟨.may, some "省人民代表大会常务委员会根据需要", none, .none, "委托下一级人民代表大会常务委员会进行执法检查，受委托的人民代表大会常务委员会依照本办法有关规定实施执法检查，并邀请在本行政区域的部分省人大代表参加"⟩
theorem rule_221747cf4789_34 (e : Evidence) :
    review check_221747cf4789_34 e = .allowed ↔ established check_221747cf4789_34 e :=
  established_iff check_221747cf4789_34 e
example : tests check_221747cf4789_34 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《陕西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a105a8842346
原文节选
第三十五条（节选）　常务委员会根据需要，可以与下级人民代表大会常务委员会联动开展执法检查。
许可条件与完整事项
-/
def check_221747cf4789_35 : Rule := ⟨.may, some "常务委员会根据需要", none, .none, "与下级人民代表大会常务委员会联动开展执法检查"⟩
theorem rule_221747cf4789_35 (e : Evidence) :
    review check_221747cf4789_35 e = .allowed ↔ established check_221747cf4789_35 e :=
  established_iff check_221747cf4789_35 e
example : tests check_221747cf4789_35 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《陕西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a105a8842346
原文节选
第四十七条（节选）　在专门委员会会议上答复的，提出质询案的常务委员会组成人员有权列席会议，发表意见。
行使条件与完整事项
-/
def check_221747cf4789_47 : Rule := ⟨.right, some "在专门委员会会议上答复的", some "提出质询案的常务委员会组成人员", .none, "列席会议，发表意见"⟩
theorem rule_221747cf4789_47 (e : Evidence) :
    review check_221747cf4789_47 e = .entitled ↔ established check_221747cf4789_47 e :=
  established_iff check_221747cf4789_47 e
example : tests check_221747cf4789_47 =
    [.entitled, .outside, .outside, .outside, .entitled, .entitled, .pending, .pending, .outside] := by rfl

/- 《陕西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a105a8842346
原文节选
第五十一条（节选）　主任会议可以提议组织关于特定问题的调查委员会，提请常务委员会会议审议。
许可条件与完整事项
-/
def check_221747cf4789_51 : Rule := ⟨.may, none, some "主任会议", .none, "提议组织关于特定问题的调查委员会，提请常务委员会会议审议"⟩
theorem rule_221747cf4789_51 (e : Evidence) :
    review check_221747cf4789_51 e = .allowed ↔ established check_221747cf4789_51 e :=
  established_iff check_221747cf4789_51 e
example : tests check_221747cf4789_51 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《陕西省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434c08bba0020
原文节选
第十八条（节选）　居民委员会可以分设若干居民小组，每个居民小组设组长一名，规模大的居民小组可增设一名副组长。
许可条件与完整事项
-/
def check_2d59d7ef1b29_18 : Rule := ⟨.may, none, some "居民委员会", .none, "分设若干居民小组，每个居民小组设组长一名，规模大的居民小组可增设一名副组长"⟩
theorem rule_2d59d7ef1b29_18 (e : Evidence) :
    review check_2d59d7ef1b29_18 e = .allowed ↔ established check_2d59d7ef1b29_18 e :=
  established_iff check_2d59d7ef1b29_18 e
example : tests check_2d59d7ef1b29_18 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《陕西省实施《中华人民共和国家庭教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194e49fb0473dbf
原文节选
第六条（节选）　县级以上人民政府可以按照国家和本省有关规定，对在家庭教育工作中做出突出贡献的单位和个人给予表彰、奖励。
许可条件与依据
-/
def check_46d9e6c60d7d_6 : Rule := ⟨.may, none, some "县级以上人民政府", .basis "按照国家和本省有关规定", "对在家庭教育工作中做出突出贡献的单位和个人给予表彰、奖励"⟩
theorem rule_46d9e6c60d7d_6 (e : Evidence) :
    review check_46d9e6c60d7d_6 e = .allowed ↔ established check_46d9e6c60d7d_6 e :=
  established_iff check_46d9e6c60d7d_6 e
example : tests check_46d9e6c60d7d_6 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《陕西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975e8d591e7271
原文节选
第三十五条（节选）　工会可以通过购买社会服务、开展志愿活动等方式，为职工提供疗休养、托育托管、婚恋交友、心理咨询等服务，提升职工生活品质。
许可条件与方式
-/
def check_1e5dcf0eaa52_35 : Rule := ⟨.may, none, some "工会", .method "通过购买社会服务、开展志愿活动等方式", "为职工提供疗休养、托育托管、婚恋交友、心理咨询等服务，提升职工生活品质"⟩
theorem rule_1e5dcf0eaa52_35 (e : Evidence) :
    review check_1e5dcf0eaa52_35 e = .allowed ↔ established check_1e5dcf0eaa52_35 e :=
  established_iff check_1e5dcf0eaa52_35 e
example : tests check_1e5dcf0eaa52_35 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975e8d591e7271
原文节选
第四十条（节选）　县级以上总工会可以与税务部门合作，做好工会经费收缴工作。
许可条件与完整事项
-/
def check_1e5dcf0eaa52_40 : Rule := ⟨.may, none, some "县级以上总工会", .none, "与税务部门合作，做好工会经费收缴工作"⟩
theorem rule_1e5dcf0eaa52_40 (e : Evidence) :
    review check_1e5dcf0eaa52_40 e = .allowed ↔ established check_1e5dcf0eaa52_40 e :=
  established_iff check_1e5dcf0eaa52_40 e
example : tests check_1e5dcf0eaa52_40 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《陕西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171295dfc6e3abe
原文节选
第四十七条（节选）　县级以上人民政府及其有关部门可以依法通过购买服务等方式，支持符合条件的慈善组织、社会工作服务机构、志愿服务组织向社会提供服务，并依照政府采购有关法律法规向社会公开相关情况。
许可条件与完整事项
-/
def check_ede803ddb212_47 : Rule := ⟨.may, none, some "县级以上人民政府及其有关部门", .none, "依法通过购买服务等方式，支持符合条件的慈善组织、社会工作服务机构、志愿服务组织向社会提供服务，并依照政府采购有关法律法规向社会公开相关情况"⟩
theorem rule_ede803ddb212_47 (e : Evidence) :
    review check_ede803ddb212_47 e = .allowed ↔ established check_ede803ddb212_47 e :=
  established_iff check_ede803ddb212_47 e
example : tests check_ede803ddb212_47 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《陕西省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a342a2b7d5136
原文节选
第三十二条（节选）　县级以上卫生健康主管部门可以指定母婴保健服务机构，负责本行政区域内母婴保健业务工作的监测和技术指导。
许可条件与完整事项
-/
def check_9bcc500c60e1_32 : Rule := ⟨.may, none, some "县级以上卫生健康主管部门", .none, "指定母婴保健服务机构，负责本行政区域内母婴保健业务工作的监测和技术指导"⟩
theorem rule_9bcc500c60e1_32 (e : Evidence) :
    review check_9bcc500c60e1_32 e = .allowed ↔ established check_9bcc500c60e1_32 e :=
  established_iff check_9bcc500c60e1_32 e
example : tests check_9bcc500c60e1_32 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《陕西省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e7284b7476438
原文节选
第十条（节选）　县级以上人民代表大会常务委员会可以采取听取和审议专项工作报告、执法检查、专题询问和规范性文件备案审查等法定监督方式，加强对本行政区域民营经济促进工作的监督。
许可条件与方式
-/
def check_5824505e4a11_10 : Rule := ⟨.may, none, some "县级以上人民代表大会常务委员会", .method "采取听取和审议专项工作报告、执法检查、专题询问和规范性文件备案审查等法定监督方式", "加强对本行政区域民营经济促进工作的监督"⟩
theorem rule_5824505e4a11_10 (e : Evidence) :
    review check_5824505e4a11_10 e = .allowed ↔ established check_5824505e4a11_10 e :=
  established_iff check_5824505e4a11_10 e
example : tests check_5824505e4a11_10 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b1090c73ae9
原文节选
第二十条（节选）　县级以上人民政府可以每年在本级留成的福利彩票公益金中安排适当资金，用于红十字会开展救援、救助、应急救护培训、捐献服务、志愿服务、养老服务和红十字青少年工作。
许可条件与完整事项
-/
def check_16098ed68b90_20 : Rule := ⟨.may, none, some "县级以上人民政府", .none, "每年在本级留成的福利彩票公益金中安排适当资金，用于红十字会开展救援、救助、应急救护培训、捐献服务、志愿服务、养老服务和红十字青少年工作"⟩
theorem rule_16098ed68b90_20 (e : Evidence) :
    review check_16098ed68b90_20 e = .allowed ↔ established check_16098ed68b90_20 e :=
  established_iff check_16098ed68b90_20 e
example : tests check_16098ed68b90_20 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《陕西省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0e26d1
原文节选
第三十八条（节选）　县级草原行政主管部门根据有利于草原生态恢复和草原再生的需要，可以划定草原休牧区、轮牧区，报本级人民政府批准后实施，并向社会公告。
许可条件与完整事项
-/
def check_f7d01ea47b07_38 : Rule := ⟨.may, some "县级草原行政主管部门根据有利于草原生态恢复和草原再生的需要", none, .none, "划定草原休牧区、轮牧区，报本级人民政府批准后实施，并向社会公告"⟩
theorem rule_f7d01ea47b07_38 (e : Evidence) :
    review check_f7d01ea47b07_38 e = .allowed ↔ established check_f7d01ea47b07_38 e :=
  established_iff check_f7d01ea47b07_38 e
example : tests check_f7d01ea47b07_38 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《陕西省实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b266ce84b08b1
原文节选
第三十七条（节选）　对监护缺失、监护不当的情况，可以对监护人开展家庭教育指导，督促其依法履行监护职责。
许可条件与完整事项
-/
def check_77f92a76a749_37 : Rule := ⟨.may, some "对监护缺失、监护不当的情况", none, .none, "对监护人开展家庭教育指导，督促其依法履行监护职责"⟩
theorem rule_77f92a76a749_37 (e : Evidence) :
    review check_77f92a76a749_37 e = .allowed ↔ established check_77f92a76a749_37 e :=
  established_iff check_77f92a76a749_37 e
example : tests check_77f92a76a749_37 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《陕西省封山禁牧条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201743438e3467a63
原文节选
第七条（节选）　县级以上林业行政主管部门可以在乡（镇）人民政府、街道办事处派驻行政执法人员，开展封山禁牧行政执法。
许可条件与完整事项
-/
def check_75cde207c4a6_7 : Rule := ⟨.may, none, some "县级以上林业行政主管部门", .none, "在乡（镇）人民政府、街道办事处派驻行政执法人员，开展封山禁牧行政执法"⟩
theorem rule_75cde207c4a6_7 (e : Evidence) :
    review check_75cde207c4a6_7 e = .allowed ↔ established check_75cde207c4a6_7 e :=
  established_iff check_75cde207c4a6_7 e
example : tests check_75cde207c4a6_7 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《陕西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd50af097164f
原文节选
第三十四条（节选）　城镇失业人员、大中专院校毕业生、退役军人、残疾人、留学回国人员、被征地农民、返乡农民工等开展创业活动的，可以申领《个人自主创业优惠证》，享受有关优惠扶持政策。
许可条件与完整事项
-/
def check_561be661a124_34 : Rule := ⟨.may, some "城镇失业人员、大中专院校毕业生、退役军人、残疾人、留学回国人员、被征地农民、返乡农民工等开展创业活动的", none, .none, "申领《个人自主创业优惠证》，享受有关优惠扶持政策"⟩
theorem rule_561be661a124_34 (e : Evidence) :
    review check_561be661a124_34 e = .allowed ↔ established check_561be661a124_34 e :=
  established_iff check_561be661a124_34 e
example : tests check_561be661a124_34 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《陕西省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019347a4d6c67480
原文节选
第十一条（节选）　县级以上总工会和产业工会可以聘请人大代表、政协委员、专家学者、律师、劳动模范等担任本级工会劳动法律监督委员会特邀监督员，参与工会劳动法律监督工作。
许可条件与完整事项
-/
def check_30978083a6d0_11 : Rule := ⟨.may, none, some "县级以上总工会和产业工会", .none, "聘请人大代表、政协委员、专家学者、律师、劳动模范等担任本级工会劳动法律监督委员会特邀监督员，参与工会劳动法律监督工作"⟩
theorem rule_30978083a6d0_11 (e : Evidence) :
    review check_30978083a6d0_11 e = .allowed ↔ established check_30978083a6d0_11 e :=
  established_iff check_30978083a6d0_11 e
example : tests check_30978083a6d0_11 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《陕西省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019347a4d6c67480
原文节选
第二十一条（节选）　县级以上总工会可以结合实际，按照有关规定建立非公有制企业工会劳动法律监督员配套补助制度。
许可条件与完整事项
-/
def check_30978083a6d0_21 : Rule := ⟨.may, none, some "县级以上总工会", .none, "结合实际，按照有关规定建立非公有制企业工会劳动法律监督员配套补助制度"⟩
theorem rule_30978083a6d0_21 (e : Evidence) :
    review check_30978083a6d0_21 e = .allowed ↔ established check_30978083a6d0_21 e :=
  established_iff check_30978083a6d0_21 e
example : tests check_30978083a6d0_21 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《陕西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6b1817c6f70
原文节选
第二十八条（节选）　县级以上人民政府可以采取购买人身意外伤害保险、给予差旅补助等措施，为应征公民提供相应的权益保障。
许可条件与方式
-/
def check_bdb3d05b3392_28 : Rule := ⟨.may, none, some "县级以上人民政府", .method "采取购买人身意外伤害保险、给予差旅补助等措施", "为应征公民提供相应的权益保障"⟩
theorem rule_bdb3d05b3392_28 (e : Evidence) :
    review check_bdb3d05b3392_28 e = .allowed ↔ established check_bdb3d05b3392_28 e :=
  established_iff check_bdb3d05b3392_28 e
example : tests check_bdb3d05b3392_28 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6b1817c6f70
原文节选
第三十九条（节选）　退役士兵创办小微企业的，可以按照国家有关规定申请创业担保贷款，并享受贷款贴息等融资优惠政策；
许可条件与完整事项
-/
def check_bdb3d05b3392_39 : Rule := ⟨.may, some "退役士兵创办小微企业的", none, .none, "按照国家有关规定申请创业担保贷款，并享受贷款贴息等融资优惠政策"⟩
theorem rule_bdb3d05b3392_39 (e : Evidence) :
    review check_bdb3d05b3392_39 e = .allowed ↔ established check_bdb3d05b3392_39 e :=
  established_iff check_bdb3d05b3392_39 e
example : tests check_bdb3d05b3392_39 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《陕西省志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd07071bce
原文节选
第二十四条（节选）　受委托的志愿服务组织可以联合其他志愿服务组织共同开展志愿服务活动。
许可条件与完整事项
-/
def check_9a8640773da2_24 : Rule := ⟨.may, none, some "受委托的志愿服务组织", .none, "联合其他志愿服务组织共同开展志愿服务活动"⟩
theorem rule_9a8640773da2_24 (e : Evidence) :
    review check_9a8640773da2_24 e = .allowed ↔ established check_9a8640773da2_24 e :=
  established_iff check_9a8640773da2_24 e
example : tests check_9a8640773da2_24 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《陕西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434b9cef97fe3
原文节选
第十三条（节选）　设区的市、县（市、区）人民政府可以对重大旅游建设项目、重点旅游资源的开发利用编制专项规划，对特定区域内的旅游项目、设施和服务功能配套以及旅游资源保护作出专门规定。
许可条件与完整事项
-/
def check_115f71d614de_13 : Rule := ⟨.may, none, some "设区的市、县（市、区）人民政府", .none, "对重大旅游建设项目、重点旅游资源的开发利用编制专项规划，对特定区域内的旅游项目、设施和服务功能配套以及旅游资源保护作出专门规定"⟩
theorem rule_115f71d614de_13 (e : Evidence) :
    review check_115f71d614de_13 e = .allowed ↔ established check_115f71d614de_13 e :=
  established_iff check_115f71d614de_13 e
example : tests check_115f71d614de_13 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《陕西省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e456ce3a3b45
原文节选
第二十四条（节选）　各级机关可以结合实际，推动办公场所便民利用，向社会有序开放停车位等机关公共设施，实现资源共享。
许可条件与完整事项
-/
def check_c400b3f14503_24 : Rule := ⟨.may, none, some "各级机关", .none, "结合实际，推动办公场所便民利用，向社会有序开放停车位等机关公共设施，实现资源共享"⟩
theorem rule_c400b3f14503_24 (e : Evidence) :
    review check_c400b3f14503_24 e = .allowed ↔ established check_c400b3f14503_24 e :=
  established_iff check_c400b3f14503_24 e
example : tests check_c400b3f14503_24 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《陕西省果业条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165b1b9305411fa
原文节选
第四十六条（节选）　县级以上果业行政主管部门可以通过多种形式对果品生产者和经营者开展专业技术、营销业务、政策法规等方面的宣传培训，提高果品生产者和经营者的技能和素质。
许可条件与完整事项
-/
def check_b0d0a0fc89a5_46 : Rule := ⟨.may, none, some "县级以上果业行政主管部门", .none, "通过多种形式对果品生产者和经营者开展专业技术、营销业务、政策法规等方面的宣传培训，提高果品生产者和经营者的技能和素质"⟩
theorem rule_b0d0a0fc89a5_46 (e : Evidence) :
    review check_b0d0a0fc89a5_46 e = .allowed ↔ established check_b0d0a0fc89a5_46 e :=
  established_iff check_b0d0a0fc89a5_46 e
example : tests check_b0d0a0fc89a5_46 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《陕西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196aa33a10f2d4c
原文节选
第十一条（节选）　为满足地方自然条件、风俗习惯等特殊技术要求，省标准化行政主管部门可以在农业、工业、服务业以及社会事业等领域制定地方标准。
许可条件与完整事项
-/
def check_68fd06760ad0_11 : Rule := ⟨.may, some "为满足地方自然条件、风俗习惯等特殊技术要求", some "省标准化行政主管部门", .none, "在农业、工业、服务业以及社会事业等领域制定地方标准"⟩
theorem rule_68fd06760ad0_11 (e : Evidence) :
    review check_68fd06760ad0_11 e = .allowed ↔ established check_68fd06760ad0_11 e :=
  established_iff check_68fd06760ad0_11 e
example : tests check_68fd06760ad0_11 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《陕西省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9ce7992e1f
原文节选
第二十一条（节选）　县级以上人民政府可以设立民办教育专项资金，主要用于资助民办学校的发展，按照国家有关规定表彰奖励有突出贡献的集体和个人。
许可条件与完整事项
-/
def check_87562f6119c7_21 : Rule := ⟨.may, none, some "县级以上人民政府", .none, "设立民办教育专项资金，主要用于资助民办学校的发展，按照国家有关规定表彰奖励有突出贡献的集体和个人"⟩
theorem rule_87562f6119c7_21 (e : Evidence) :
    review check_87562f6119c7_21 e = .allowed ↔ established check_87562f6119c7_21 e :=
  established_iff check_87562f6119c7_21 e
example : tests check_87562f6119c7_21 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《陕西省民生实事项目人大代表票决制规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019afd1ac64b6f08
原文节选
第二十二条（节选）　县（市、区）人民代表大会或其常务委员会、乡（镇）人民代表大会可以对民生实事项目实施情况进行满意度测评，测评结果以书面形式反馈本级人民政府。
许可条件与完整事项
-/
def check_5eb254539494_22 : Rule := ⟨.may, none, some "县（市、区）人民代表大会或其常务委员会、乡（镇）人民代表大会", .none, "对民生实事项目实施情况进行满意度测评，测评结果以书面形式反馈本级人民政府"⟩
theorem rule_5eb254539494_22 (e : Evidence) :
    review check_5eb254539494_22 e = .allowed ↔ established check_5eb254539494_22 e :=
  established_iff check_5eb254539494_22 e
example : tests check_5eb254539494_22 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《陕西省民用建筑节能与绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019348c2e183426b
原文节选
第四十一条（节选）　设区的市、县（市、区）人民政府可以结合实际，制定支持建筑节能和绿色建筑发展的政策措施，从财政资金奖励、金融信贷支持、土地供应等方面给予引导鼓励。
许可条件与完整事项
-/
def check_60dc079f50f2_41 : Rule := ⟨.may, none, some "设区的市、县（市、区）人民政府", .none, "结合实际，制定支持建筑节能和绿色建筑发展的政策措施，从财政资金奖励、金融信贷支持、土地供应等方面给予引导鼓励"⟩
theorem rule_60dc079f50f2_41 (e : Evidence) :
    review check_60dc079f50f2_41 e = .allowed ↔ established check_60dc079f50f2_41 e :=
  established_iff check_60dc079f50f2_41 e
example : tests check_60dc079f50f2_41 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《陕西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fe9cfc54b7de2
原文节选
第十六条（节选）　消费者有权对商品和服务的质量、价格、计量、服务态度等提出评价意见，对经营者的违法侵权行为向有关行政主管部门举报，向大众传播媒介反映。
行使条件与完整事项
-/
def check_79513a30ca8f_16 : Rule := ⟨.right, none, some "消费者", .none, "对商品和服务的质量、价格、计量、服务态度等提出评价意见，对经营者的违法侵权行为向有关行政主管部门举报，向大众传播媒介反映"⟩
theorem rule_79513a30ca8f_16 (e : Evidence) :
    review check_79513a30ca8f_16 e = .entitled ↔ established check_79513a30ca8f_16 e :=
  established_iff check_79513a30ca8f_16 e
example : tests check_79513a30ca8f_16 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《陕西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fe9cfc54b7de2
原文节选
第六十条（节选）　消费者权益保护委员会可以在乡镇、街道、经营场所和有关企业设立投诉咨询点，方便消费者咨询和投诉。
许可条件与完整事项
-/
def check_79513a30ca8f_60 : Rule := ⟨.may, none, some "消费者权益保护委员会", .none, "在乡镇、街道、经营场所和有关企业设立投诉咨询点，方便消费者咨询和投诉"⟩
theorem rule_79513a30ca8f_60 (e : Evidence) :
    review check_79513a30ca8f_60 e = .allowed ↔ established check_79513a30ca8f_60 e :=
  established_iff check_79513a30ca8f_60 e
example : tests check_79513a30ca8f_60 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《陕西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9905390c99
原文节选
第六十三条（节选）　省、设区的市消防救援部门经本级人民政府批准，可以招用政府专职消防员，参与火灾预防、火灾扑救以及其他灾害事故的应急救援工作，协助从事消防监督检查、火灾事故调查等消防工作。
许可条件与完整事项
-/
def check_a983eb2c3aed_63 : Rule := ⟨.may, some "省、设区的市消防救援部门经本级人民政府批准", none, .none, "招用政府专职消防员，参与火灾预防、火灾扑救以及其他灾害事故的应急救援工作，协助从事消防监督检查、火灾事故调查等消防工作"⟩
theorem rule_a983eb2c3aed_63 (e : Evidence) :
    review check_a983eb2c3aed_63 e = .allowed ↔ established check_a983eb2c3aed_63 e :=
  established_iff check_a983eb2c3aed_63 e
example : tests check_a983eb2c3aed_63 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《陕西省清真食品生产经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcba261b82
原文节选
第十七条（节选）　县级以上民族事务行政主管部门可以聘请清真食品社会监督员，协助对清真食品生产经营活动进行监督。
许可条件与完整事项
-/
def check_20aa1fb37fbd_17 : Rule := ⟨.may, none, some "县级以上民族事务行政主管部门", .none, "聘请清真食品社会监督员，协助对清真食品生产经营活动进行监督"⟩
theorem rule_20aa1fb37fbd_17 (e : Evidence) :
    review check_20aa1fb37fbd_17 e = .allowed ↔ established check_20aa1fb37fbd_17 e :=
  established_iff check_20aa1fb37fbd_17 e
example : tests check_20aa1fb37fbd_17 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《陕西省渭河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd28c7c7a6e
原文节选
第一百条（节选）　根据渭河生态区保护的需要，设区的市、县（市、区）人民政府可以依法委托有关保护管理机构进行执法。
许可条件与完整事项
-/
def check_872bf1468634_100 : Rule := ⟨.may, some "根据渭河生态区保护的需要", some "设区的市、县（市、区）人民政府", .none, "依法委托有关保护管理机构进行执法"⟩
theorem rule_872bf1468634_100 (e : Evidence) :
    review check_872bf1468634_100 e = .allowed ↔ established check_872bf1468634_100 e :=
  established_iff check_872bf1468634_100 e
example : tests check_872bf1468634_100 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文节选
第四十五条（节选）　经业主共同决定，业主委员会可以聘请执行秘书，负责处理业主委员会日常事务；
许可条件与完整事项
-/
def check_8fbd45f5ed53_45 : Rule := ⟨.may, some "经业主共同决定", some "业主委员会", .none, "聘请执行秘书，负责处理业主委员会日常事务"⟩
theorem rule_8fbd45f5ed53_45 (e : Evidence) :
    review check_8fbd45f5ed53_45 e = .allowed ↔ established check_8fbd45f5ed53_45 e :=
  established_iff check_8fbd45f5ed53_45 e
example : tests check_8fbd45f5ed53_45 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《陕西省现代农业园区条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434cbf2d7008a
原文节选
第二十一条（节选）　园区经营者可以以知识产权、固定资产和其他财产性资产在金融机构依法设立抵押、质押担保，取得贷款支持。
许可条件与完整事项
-/
def check_959e08de7261_21 : Rule := ⟨.may, none, some "园区经营者", .none, "以知识产权、固定资产和其他财产性资产在金融机构依法设立抵押、质押担保，取得贷款支持"⟩
theorem rule_959e08de7261_21 (e : Evidence) :
    review check_959e08de7261_21 e = .allowed ↔ established check_959e08de7261_21 e :=
  established_iff check_959e08de7261_21 e
example : tests check_959e08de7261_21 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《陕西省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d64f9b154d
原文节选
第二十八条（节选）　用电检查人员现场检查发现涉嫌窃电行为时，可以当场予以制止，并收集、提取有关窃电行为的证据，报电力行政主管部门处理。
许可条件与完整事项
-/
def check_4fd6db380f87_28 : Rule := ⟨.may, some "用电检查人员现场检查发现涉嫌窃电行为时", none, .none, "当场予以制止，并收集、提取有关窃电行为的证据，报电力行政主管部门处理"⟩
theorem rule_4fd6db380f87_28 (e : Evidence) :
    review check_4fd6db380f87_28 e = .allowed ↔ established check_4fd6db380f87_28 e :=
  established_iff check_4fd6db380f87_28 e
example : tests check_4fd6db380f87_28 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《陕西省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b1126d2
原文节选
第十五条（节选）　对尚未制定国家、行业节能标准的，省标准化行政主管部门可以根据技术先进、经济合理的原则，组织制定地方节能标准。
许可条件与依据
-/
def check_4c1341e9c87e_15 : Rule := ⟨.may, some "对尚未制定国家、行业节能标准的", some "省标准化行政主管部门", .basis "根据技术先进、经济合理的原则", "组织制定地方节能标准"⟩
theorem rule_4c1341e9c87e_15 (e : Evidence) :
    review check_4c1341e9c87e_15 e = .allowed ↔ established check_4c1341e9c87e_15 e :=
  established_iff check_4c1341e9c87e_15 e
example : tests check_4c1341e9c87e_15 =
    [.allowed, .outside, .outside, .outside, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《陕西省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b5a76c50f37
原文节选
第十二条（节选）　根据工作需要，可以委托第三方组织开展行政执法工作社会调查、评估。
许可条件与完整事项
-/
def check_7a14496b584e_12 : Rule := ⟨.may, some "根据工作需要", none, .none, "委托第三方组织开展行政执法工作社会调查、评估"⟩
theorem rule_7a14496b584e_12 (e : Evidence) :
    review check_7a14496b584e_12 e = .allowed ↔ established check_7a14496b584e_12 e :=
  established_iff check_7a14496b584e_12 e
example : tests check_7a14496b584e_12 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《陕西省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c328b665812eb
原文节选
第三十条（节选）　按照国家和本省有关规定，可以从特别优秀辅警中招录人民警察。
许可条件与完整事项
-/
def check_e4fbd3fe73ca_30 : Rule := ⟨.may, some "按照国家和本省有关规定", none, .none, "从特别优秀辅警中招录人民警察"⟩
theorem rule_e4fbd3fe73ca_30 (e : Evidence) :
    review check_e4fbd3fe73ca_30 e = .allowed ↔ established check_e4fbd3fe73ca_30 e :=
  established_iff check_e4fbd3fe73ca_30 e
example : tests check_e4fbd3fe73ca_30 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《陕西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348e27aa7f34
原文节选
第二十条（节选）　邮政企业根据用户需要，可以提供邮政普遍服务的延伸服务，延伸服务项目由省邮政管理部门核定，资费标准由省价格行政管理部门核定。
许可条件与完整事项
-/
def check_1dd78c77459d_20 : Rule := ⟨.may, some "邮政企业根据用户需要", none, .none, "提供邮政普遍服务的延伸服务，延伸服务项目由省邮政管理部门核定，资费标准由省价格行政管理部门核定"⟩
theorem rule_1dd78c77459d_20 (e : Evidence) :
    review check_1dd78c77459d_20 e = .allowed ↔ established check_1dd78c77459d_20 e :=
  established_iff check_1dd78c77459d_20 e
example : tests check_1dd78c77459d_20 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《陕西省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fee65512a0efa
原文节选
第二十四条（节选）　省野生植物保护主管部门可以委托设区的市野生植物保护主管部门，办理省重点保护野生植物的采集、出售、收购的审批手续。
许可条件与完整事项
-/
def check_dfa9e110d150_24 : Rule := ⟨.may, none, some "省野生植物保护主管部门", .none, "委托设区的市野生植物保护主管部门，办理省重点保护野生植物的采集、出售、收购的审批手续"⟩
theorem rule_dfa9e110d150_24 (e : Evidence) :
    review check_dfa9e110d150_24 e = .allowed ↔ established check_dfa9e110d150_24 e :=
  established_iff check_dfa9e110d150_24 e
example : tests check_dfa9e110d150_24 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《陕西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7d90281034
原文节选
第五十五条（节选）　县级以上人民政府及其有关部门、企业事业单位和社会团体可以建立地震灾害救援志愿者队伍，开展地震应急救援培训和演练，提高地震灾害应急救援能力。
许可条件与完整事项
-/
def check_0e4ea36d8450_55 : Rule := ⟨.may, none, some "县级以上人民政府及其有关部门、企业事业单位和社会团体", .none, "建立地震灾害救援志愿者队伍，开展地震应急救援培训和演练，提高地震灾害应急救援能力"⟩
theorem rule_0e4ea36d8450_55 (e : Evidence) :
    review check_0e4ea36d8450_55 e = .allowed ↔ established check_0e4ea36d8450_55 e :=
  established_iff check_0e4ea36d8450_55 e
example : tests check_0e4ea36d8450_55 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《陕西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de59031d1c
原文节选
第三十三条（节选）　县级以上文化主管部门可以依托传习所、学校、培训机构等，组织建立非物质文化遗产传承基地，招收、培养后继人才。
许可条件与完整事项
-/
def check_cd97ca87bbe7_33 : Rule := ⟨.may, none, some "县级以上文化主管部门", .none, "依托传习所、学校、培训机构等，组织建立非物质文化遗产传承基地，招收、培养后继人才"⟩
theorem rule_cd97ca87bbe7_33 (e : Evidence) :
    review check_cd97ca87bbe7_33 e = .allowed ↔ established check_cd97ca87bbe7_33 e :=
  established_iff check_cd97ca87bbe7_33 e
example : tests check_cd97ca87bbe7_33 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《陕西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c34a0cc82922
原文节选
第四十一条（节选）　县级以上人民代表大会常务委员会可以要求本级人民政府对重点部门、重点支出、重大投资项目以及政府性债务等进行专项绩效评价，并听取和审议关于绩效评价的专项工作报告。
许可条件与完整事项
-/
def check_6fa6cdae210a_41 : Rule := ⟨.may, none, some "县级以上人民代表大会常务委员会", .none, "要求本级人民政府对重点部门、重点支出、重大投资项目以及政府性债务等进行专项绩效评价，并听取和审议关于绩效评价的专项工作报告"⟩
theorem rule_6fa6cdae210a_41 (e : Evidence) :
    review check_6fa6cdae210a_41 e = .allowed ↔ established check_6fa6cdae210a_41 e :=
  established_iff check_6fa6cdae210a_41 e
example : tests check_6fa6cdae210a_41 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《陕西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c34a0cc82922
原文节选
第四十二条（节选）　县级以上人民代表大会财政经济委员会和常务委员会预算工作机构可以对照绩效目标、支出预算计划和支出政策等，通过听取汇报、实地检查、专题询问和召开座谈会等多种形式跟踪监督绩效管理情况。
许可条件与完整事项
-/
def check_6fa6cdae210a_42 : Rule := ⟨.may, none, some "县级以上人民代表大会财政经济委员会和常务委员会预算工作机构", .none, "对照绩效目标、支出预算计划和支出政策等，通过听取汇报、实地检查、专题询问和召开座谈会等多种形式跟踪监督绩效管理情况"⟩
theorem rule_6fa6cdae210a_42 (e : Evidence) :
    review check_6fa6cdae210a_42 e = .allowed ↔ established check_6fa6cdae210a_42 e :=
  established_iff check_6fa6cdae210a_42 e
example : tests check_6fa6cdae210a_42 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
