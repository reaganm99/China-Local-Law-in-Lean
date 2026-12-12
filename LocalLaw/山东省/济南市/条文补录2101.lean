import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《济南市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f9ab30be
原文节选
第五十五条（节选）　市、县（市、区）总工会可以建立企业民主管理监督检查工作机制，协助市、县（市、区）人民政府做好企业民主管理监督检查工作。
许可条件与完整事项
-/
def check_441b8cf717e2_55 : Rule := ⟨.may, none, some "市、县（市、区）总工会", .none, "建立企业民主管理监督检查工作机制，协助市、县（市、区）人民政府做好企业民主管理监督检查工作"⟩
theorem rule_441b8cf717e2_55 (e : Evidence) :
    review check_441b8cf717e2_55 e = .allowed ↔ established check_441b8cf717e2_55 e :=
  established_iff check_441b8cf717e2_55 e
example : tests check_441b8cf717e2_55 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《济南市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f9ab30be
原文节选
第五十八条（节选）　对逾期不改正的，可以向同级人民政府提出工作建议，同级人民政府协调有关部门依法予以处理。
许可条件与完整事项
-/
def check_441b8cf717e2_58 : Rule := ⟨.may, some "对逾期不改正的", none, .none, "向同级人民政府提出工作建议，同级人民政府协调有关部门依法予以处理"⟩
theorem rule_441b8cf717e2_58 (e : Evidence) :
    review check_441b8cf717e2_58 e = .allowed ↔ established check_441b8cf717e2_58 e :=
  established_iff check_441b8cf717e2_58 e
example : tests check_441b8cf717e2_58 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《济南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648167112235e
原文节选
第三十条（节选）　有关的专门委员会审议地方性法规案时，可以邀请法制委员会和其他有关的专门委员会的成员列席会议，发表意见。
许可条件与完整事项
-/
def check_c6e29f0666d5_30 : Rule := ⟨.may, some "有关的专门委员会审议地方性法规案时", none, .none, "邀请法制委员会和其他有关的专门委员会的成员列席会议，发表意见"⟩
theorem rule_c6e29f0666d5_30 (e : Evidence) :
    review check_c6e29f0666d5_30 e = .allowed ↔ established check_c6e29f0666d5_30 e :=
  established_iff check_c6e29f0666d5_30 e
example : tests check_c6e29f0666d5_30 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《济南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648167112235e
原文节选
第五十二条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院和市人民代表大会各专门委员会以及各区县人民代表大会常务委员会可以向市人民代表大会常务委员会提出地方性法规解释的要求。
许可条件与完整事项
-/
def check_c6e29f0666d5_52 : Rule := ⟨.may, none, some "市人民政府、市监察委员会、市中级人民法院、市人民检察院和市人民代表大会各专门委员会以及各区县人民代表大会常务委员会", .none, "向市人民代表大会常务委员会提出地方性法规解释的要求"⟩
theorem rule_c6e29f0666d5_52 (e : Evidence) :
    review check_c6e29f0666d5_52 e = .allowed ↔ established check_c6e29f0666d5_52 e :=
  established_iff check_c6e29f0666d5_52 e
example : tests check_c6e29f0666d5_52 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《济南市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022a4d30a542c
原文节选
第五十三条（节选）　经市、区人民政府批准，可以聘用城市市容管理协管员。
许可条件与完整事项
-/
def check_62465ef20e47_53 : Rule := ⟨.may, some "经市、区人民政府批准", none, .none, "聘用城市市容管理协管员"⟩
theorem rule_62465ef20e47_53 (e : Evidence) :
    review check_62465ef20e47_53 e = .allowed ↔ established check_62465ef20e47_53 e :=
  established_iff check_62465ef20e47_53 e
example : tests check_62465ef20e47_53 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《济南市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35511e9608c2
原文节选
第三十四条（节选）　市、县自然资源和规划部门可以结合城市更新需求规划设置混合功能用地，推进土地混合开发利用。
许可条件与完整事项
-/
def check_ee104240cedd_34 : Rule := ⟨.may, none, some "市、县自然资源和规划部门", .none, "结合城市更新需求规划设置混合功能用地，推进土地混合开发利用"⟩
theorem rule_ee104240cedd_34 (e : Evidence) :
    review check_ee104240cedd_34 e = .allowed ↔ established check_ee104240cedd_34 e :=
  established_iff check_ee104240cedd_34 e
example : tests check_ee104240cedd_34 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《济南市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ead511a3
原文节选
第三十六条（节选）　城市热网及其附属设施发生故障需要抢修时，供热单位可以先施工，并在施工期限内到有关部门补办有关手续。
许可条件与完整事项
-/
def check_85792f03d51e_36 : Rule := ⟨.may, some "城市热网及其附属设施发生故障需要抢修时", some "供热单位", .none, "先施工，并在施工期限内到有关部门补办有关手续"⟩
theorem rule_85792f03d51e_36 (e : Evidence) :
    review check_85792f03d51e_36 e = .allowed ↔ established check_85792f03d51e_36 e :=
  established_iff check_85792f03d51e_36 e
example : tests check_85792f03d51e_36 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《济南市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb12472aa2
原文节选
第二十七条（节选）　工会有权对企业、事业单位实行厂（事）务公开的情况进行监督。
行使条件与完整事项
-/
def check_8565113714bb_27 : Rule := ⟨.right, none, some "工会", .none, "对企业、事业单位实行厂（事）务公开的情况进行监督"⟩
theorem rule_8565113714bb_27 (e : Evidence) :
    review check_8565113714bb_27 e = .entitled ↔ established check_8565113714bb_27 e :=
  established_iff check_8565113714bb_27 e
example : tests check_8565113714bb_27 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《济南市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df9ef91e7d
原文节选
第八条（节选）　志愿参加志愿服务的个人可以向志愿服务组织提出申请，经志愿服务组织核准，登记注册成为志愿者。
许可条件与完整事项
-/
def check_11dc18d790f9_8 : Rule := ⟨.may, none, some "志愿参加志愿服务的个人", .none, "向志愿服务组织提出申请，经志愿服务组织核准，登记注册成为志愿者"⟩
theorem rule_11dc18d790f9_8 (e : Evidence) :
    review check_11dc18d790f9_8 e = .allowed ↔ established check_11dc18d790f9_8 e :=
  established_iff check_11dc18d790f9_8 e
example : tests check_11dc18d790f9_8 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《济南市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df9ef91e7d
原文节选
第十三条（节选）　国家机关以外的组织可以申请加入从事志愿服务的社会团体，成为单位会员。
许可条件与完整事项
-/
def check_11dc18d790f9_13 : Rule := ⟨.may, none, some "国家机关以外的组织", .none, "申请加入从事志愿服务的社会团体，成为单位会员"⟩
theorem rule_11dc18d790f9_13 (e : Evidence) :
    review check_11dc18d790f9_13 e = .allowed ↔ established check_11dc18d790f9_13 e :=
  established_iff check_11dc18d790f9_13 e
example : tests check_11dc18d790f9_13 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《济南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016975d9fdb75c6c
原文节选
第十九条（节选）　市精神文明建设工作机构可以根据文明行为促进工作需要，确定需要重点治理的其他不文明行为，并向社会公布。
许可条件与依据
-/
def check_4a785150e67e_19 : Rule := ⟨.may, none, some "市精神文明建设工作机构", .basis "根据文明行为促进工作需要", "确定需要重点治理的其他不文明行为，并向社会公布"⟩
theorem rule_4a785150e67e_19 (e : Evidence) :
    review check_4a785150e67e_19 e = .allowed ↔ established check_4a785150e67e_19 e :=
  established_iff check_4a785150e67e_19 e
example : tests check_4a785150e67e_19 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《济南市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0ffcf9ff4f7d
原文节选
第十三条（节选）　文化和旅游主管部门可以根据旅游发展规划，编制重点旅游资源开发利用专项规划，对特定区域内的旅游项目、设施和服务功能配套提出专项要求。
许可条件与依据
-/
def check_ea6bed7598ef_13 : Rule := ⟨.may, none, some "文化和旅游主管部门", .basis "根据旅游发展规划", "编制重点旅游资源开发利用专项规划，对特定区域内的旅游项目、设施和服务功能配套提出专项要求"⟩
theorem rule_ea6bed7598ef_13 (e : Evidence) :
    review check_ea6bed7598ef_13 e = .allowed ↔ established check_ea6bed7598ef_13 e :=
  established_iff check_ea6bed7598ef_13 e
example : tests check_ea6bed7598ef_13 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《济南市档案管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3a9a433a9
原文节选
第十条（节选）　经同级档案行政管理部门同意，可以由分立后承担原单位主要职能的单位单列全宗保管。
许可条件与完整事项
-/
def check_ccc88742b8a6_10 : Rule := ⟨.may, some "经同级档案行政管理部门同意", none, .none, "由分立后承担原单位主要职能的单位单列全宗保管"⟩
theorem rule_ccc88742b8a6_10 (e : Evidence) :
    review check_ccc88742b8a6_10 e = .allowed ↔ established check_ccc88742b8a6_10 e :=
  established_iff check_ccc88742b8a6_10 e
example : tests check_ccc88742b8a6_10 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《济南市森林资源保护管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612856892015df
原文节选
第十二条（节选）　当事人对人民政府的处理不服的，可以在接到通知之日起一个月内，向人民法院起诉。
许可条件与完整事项
-/
def check_600cb1eb0c98_12 : Rule := ⟨.may, some "当事人对人民政府的处理不服的", none, .none, "在接到通知之日起一个月内，向人民法院起诉"⟩
theorem rule_600cb1eb0c98_12 (e : Evidence) :
    review check_600cb1eb0c98_12 e = .allowed ↔ established check_600cb1eb0c98_12 e :=
  established_iff check_600cb1eb0c98_12 e
example : tests check_600cb1eb0c98_12 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
原文节选
第八条（节选）　物业服务人、业主委员会可以申请加入物业服务行业协会，并组成相应的专门委员会。
许可条件与完整事项
-/
def check_6a0924ef5b6d_8 : Rule := ⟨.may, none, some "物业服务人、业主委员会", .none, "申请加入物业服务行业协会，并组成相应的专门委员会"⟩
theorem rule_6a0924ef5b6d_8 (e : Evidence) :
    review check_6a0924ef5b6d_8 e = .allowed ↔ established check_6a0924ef5b6d_8 e :=
  established_iff check_6a0924ef5b6d_8 e
example : tests check_6a0924ef5b6d_8 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
原文节选
第二十一条（节选）　业主可以设立业主大会，选举业主委员会。
许可条件与完整事项
-/
def check_6a0924ef5b6d_21 : Rule := ⟨.may, none, some "业主", .none, "设立业主大会，选举业主委员会"⟩
theorem rule_6a0924ef5b6d_21 (e : Evidence) :
    review check_6a0924ef5b6d_21 e = .allowed ↔ established check_6a0924ef5b6d_21 e :=
  established_iff check_6a0924ef5b6d_21 e
example : tests check_6a0924ef5b6d_21 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《济南市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019513084da4681f
原文节选
第二十二条（节选）　园区管委会、市场管委会、大型商超、游乐场等组织和单位可以设立人民调解组织，做好矛盾纠纷化解工作。
许可条件与完整事项
-/
def check_dab875d950e5_22 : Rule := ⟨.may, none, some "园区管委会、市场管委会、大型商超、游乐场等组织和单位", .none, "设立人民调解组织，做好矛盾纠纷化解工作"⟩
theorem rule_dab875d950e5_22 (e : Evidence) :
    review check_dab875d950e5_22 e = .allowed ↔ established check_dab875d950e5_22 e :=
  established_iff check_dab875d950e5_22 e
example : tests check_dab875d950e5_22 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《济南市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285827b9177b
原文节选
第十三条（节选）　独立科研开发机构可以实行理事会决策制、院（所）长负责制，在研究开发、生产经营、经费使用、机构设置和人员聘用等方面享有自主权。
许可条件与完整事项
-/
def check_a73b39daba73_13 : Rule := ⟨.may, none, some "独立科研开发机构", .none, "实行理事会决策制、院（所）长负责制，在研究开发、生产经营、经费使用、机构设置和人员聘用等方面享有自主权"⟩
theorem rule_a73b39daba73_13 (e : Evidence) :
    review check_a73b39daba73_13 e = .allowed ↔ established check_a73b39daba73_13 e :=
  established_iff check_a73b39daba73_13 e
example : tests check_a73b39daba73_13 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《济南市绩效管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685588a5e70d86
原文节选
第五条（节选）　市绩效管理委员会可以明确相关工作主管部门为绩效管理专项考核部门，负责做好绩效管理专项考核工作。
许可条件与完整事项
-/
def check_183554a0a20c_5 : Rule := ⟨.may, none, some "市绩效管理委员会", .none, "明确相关工作主管部门为绩效管理专项考核部门，负责做好绩效管理专项考核工作"⟩
theorem rule_183554a0a20c_5 (e : Evidence) :
    review check_183554a0a20c_5 e = .allowed ↔ established check_183554a0a20c_5 e :=
  established_iff check_183554a0a20c_5 e
example : tests check_183554a0a20c_5 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《济南市职业技能鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284001357f7d
原文节选
第五条（节选）　市劳动行政部门可以根据本市实际，将国家和省尚未列入职业技能鉴定范围的职业（工种），纳入职业技能鉴定范围。
许可条件与依据
-/
def check_55e8a2cee520_5 : Rule := ⟨.may, none, some "市劳动行政部门", .basis "根据本市实际", "将国家和省尚未列入职业技能鉴定范围的职业（工种），纳入职业技能鉴定范围"⟩
theorem rule_55e8a2cee520_5 (e : Evidence) :
    review check_55e8a2cee520_5 e = .allowed ↔ established check_55e8a2cee520_5 e :=
  established_iff check_55e8a2cee520_5 e
example : tests check_55e8a2cee520_5 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《济南市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1f7fa20e7
原文节选
第四十九条（节选）　经市、县（市、区）人民政府批准，可以聘用交通协管员。
许可条件与完整事项
-/
def check_4e3e1f2a03cc_49 : Rule := ⟨.may, some "经市、县（市、区）人民政府批准", none, .none, "聘用交通协管员"⟩
theorem rule_4e3e1f2a03cc_49 (e : Evidence) :
    review check_4e3e1f2a03cc_49 e = .allowed ↔ established check_4e3e1f2a03cc_49 e :=
  established_iff check_4e3e1f2a03cc_49 e
example : tests check_4e3e1f2a03cc_49 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
