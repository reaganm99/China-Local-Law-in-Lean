import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《苏州市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca9e950b17
原文节选
第二十六条（节选）　学校无过错的，可以根据实际情况，本着自愿和可能的原则，对受伤害学生给予适当帮助。
许可条件与依据
-/
def check_a34320c337fa_26 : Rule := ⟨.may, some "学校无过错的", none, .basis "根据实际情况", "本着自愿和可能的原则，对受伤害学生给予适当帮助"⟩
theorem rule_a34320c337fa_26 (e : Evidence) :
    review check_a34320c337fa_26 e = .allowed ↔ established check_a34320c337fa_26 e :=
  established_iff check_a34320c337fa_26 e
example : tests check_a34320c337fa_26 =
    [.allowed, .outside, .outside, .outside, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《苏州市中小学生心理健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9418fd1b3853
原文节选
第二十六条（节选）　学校可以通过开展心理健康测评、走访家庭、谈心交流等方式，全面了解学生生理健康、性格特点、家庭状况、行为表现等情况，掌握学生心理健康状况。
许可条件与方式
-/
def check_fc0418839e1d_26 : Rule := ⟨.may, none, some "学校", .method "通过开展心理健康测评、走访家庭、谈心交流等方式", "全面了解学生生理健康、性格特点、家庭状况、行为表现等情况，掌握学生心理健康状况"⟩
theorem rule_fc0418839e1d_26 (e : Evidence) :
    review check_fc0418839e1d_26 e = .allowed ↔ established check_fc0418839e1d_26 e :=
  established_iff check_fc0418839e1d_26 e
example : tests check_fc0418839e1d_26 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《苏州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bd42f9e4c03
原文节选
第十一条（节选）　市、县级市（区）人民政府可以根据城市功能定位、发展规划以及环保安全等相关规定，按照规定的权限和程序制定产业引导政策，并向社会公开。
许可条件与依据
-/
def check_2395f509a9ed_11 : Rule := ⟨.may, none, some "市、县级市（区）人民政府", .basis "根据城市功能定位、发展规划以及环保安全等相关规定", "按照规定的权限和程序制定产业引导政策，并向社会公开"⟩
theorem rule_2395f509a9ed_11 (e : Evidence) :
    review check_2395f509a9ed_11 e = .allowed ↔ established check_2395f509a9ed_11 e :=
  established_iff check_2395f509a9ed_11 e
example : tests check_2395f509a9ed_11 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《苏州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bd42f9e4c03
原文节选
第六十条（节选）　镇人民代表大会主席团在镇人民代表大会闭会期间，可以通过安排代表听取专项工作报告、执法检查、组织代表视察、调研等方式，对优化营商环境工作进行监督。
许可条件与方式
-/
def check_2395f509a9ed_60 : Rule := ⟨.may, some "镇人民代表大会主席团在镇人民代表大会闭会期间", none, .method "通过安排代表听取专项工作报告、执法检查、组织代表视察、调研等方式", "对优化营商环境工作进行监督"⟩
theorem rule_2395f509a9ed_60 (e : Evidence) :
    review check_2395f509a9ed_60 e = .allowed ↔ established check_2395f509a9ed_60 e :=
  established_iff check_2395f509a9ed_60 e
example : tests check_2395f509a9ed_60 =
    [.allowed, .outside, .outside, .outside, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《苏州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a87150e287d
原文节选
第十条（节选）　业主户数超过三百户的，业主可以决定成立业主代表大会，履行业主大会的职责。
许可条件与完整事项
-/
def check_fe2ad679a073_10 : Rule := ⟨.may, some "业主户数超过三百户的", some "业主", .none, "决定成立业主代表大会，履行业主大会的职责"⟩
theorem rule_fe2ad679a073_10 (e : Evidence) :
    review check_fe2ad679a073_10 e = .allowed ↔ established check_fe2ad679a073_10 e :=
  established_iff check_fe2ad679a073_10 e
example : tests check_fe2ad679a073_10 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《苏州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f020bb10f6b
原文节选
第三十八条（节选）　经营者提供定制公交等特色公共交通服务的，可以依据市场需求以及运营成本，科学合理制定价格，并接受价格部门的行政指导。
许可条件与完整事项
-/
def check_b348a4d7de94_38 : Rule := ⟨.may, some "经营者提供定制公交等特色公共交通服务的", none, .none, "依据市场需求以及运营成本，科学合理制定价格，并接受价格部门的行政指导"⟩
theorem rule_b348a4d7de94_38 (e : Evidence) :
    review check_b348a4d7de94_38 e = .allowed ↔ established check_b348a4d7de94_38 e :=
  established_iff check_b348a4d7de94_38 e
example : tests check_b348a4d7de94_38 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《苏州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61c176012cb5
原文节选
第二十六条（节选）　根据需要，可以要求有关机关、组织派有关负责人说明情况。
许可条件与完整事项
-/
def check_7b2fa61a8f39_26 : Rule := ⟨.may, some "根据需要", none, .none, "要求有关机关、组织派有关负责人说明情况"⟩
theorem rule_7b2fa61a8f39_26 (e : Evidence) :
    review check_7b2fa61a8f39_26 e = .allowed ↔ established check_7b2fa61a8f39_26 e :=
  established_iff check_7b2fa61a8f39_26 e
example : tests check_7b2fa61a8f39_26 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《苏州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61c176012cb5
原文节选
第六十二条（节选）　经主任会议同意，法制工作委员会和有关的专门委员会、常务委员会工作机构可以对积极参与立法工作的公民、法人和其他组织，给予奖励。
许可条件与完整事项
-/
def check_7b2fa61a8f39_62 : Rule := ⟨.may, some "经主任会议同意", some "法制工作委员会和有关的专门委员会、常务委员会工作机构", .none, "对积极参与立法工作的公民、法人和其他组织，给予奖励"⟩
theorem rule_7b2fa61a8f39_62 (e : Evidence) :
    review check_7b2fa61a8f39_62 e = .allowed ↔ established check_7b2fa61a8f39_62 e :=
  established_iff check_7b2fa61a8f39_62 e
example : tests check_7b2fa61a8f39_62 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《苏州市太湖生态岛条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37c1e73c05e6
原文节选
第三十二条（节选）　市、吴中区有关部门可以结合实际情况，在法治框架内积极探索有利于太湖生态岛保护和发展的改革举措，探索原创性、差异化的具体措施。
许可条件与依据
-/
def check_a43f45a88a07_32 : Rule := ⟨.may, none, some "市、吴中区有关部门", .basis "结合实际情况", "在法治框架内积极探索有利于太湖生态岛保护和发展的改革举措，探索原创性、差异化的具体措施"⟩
theorem rule_a43f45a88a07_32 (e : Evidence) :
    review check_a43f45a88a07_32 e = .allowed ↔ established check_a43f45a88a07_32 e :=
  established_iff check_a43f45a88a07_32 e
example : tests check_a43f45a88a07_32 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《苏州市太湖生态岛条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37c1e73c05e6
原文节选
第三十四条（节选）　符合法律规定条件的社会公益组织可以依法对污染环境、破坏生态的行为提起公益诉讼。
许可条件与完整事项
-/
def check_a43f45a88a07_34 : Rule := ⟨.may, none, some "符合法律规定条件的社会公益组织", .none, "依法对污染环境、破坏生态的行为提起公益诉讼"⟩
theorem rule_a43f45a88a07_34 (e : Evidence) :
    review check_a43f45a88a07_34 e = .allowed ↔ established check_a43f45a88a07_34 e :=
  established_iff check_a43f45a88a07_34 e
example : tests check_a43f45a88a07_34 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《苏州市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5774f1ca4
原文节选
第四十四条（节选）　镇人民代表大会主席团在镇人民代表大会闭会期间，可以通过安排代表听取和讨论专项工作报告、开展执法检查，组织代表视察、调研等方式，对平安建设工作进行监督。
许可条件与完整事项
-/
def check_9dab65973c46_44 : Rule := ⟨.may, some "镇人民代表大会主席团在镇人民代表大会闭会期间", none, .none, "通过安排代表听取和讨论专项工作报告、开展执法检查，组织代表视察、调研等方式，对平安建设工作进行监督"⟩
theorem rule_9dab65973c46_44 (e : Evidence) :
    review check_9dab65973c46_44 e = .allowed ↔ established check_9dab65973c46_44 e :=
  established_iff check_9dab65973c46_44 e
example : tests check_9dab65973c46_44 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《苏州市慈善促进条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072afef173c3f
原文节选
第二十七条（节选）　政府及其有关部门可以通过购买服务等方式，支持符合条件的慈善组织向社会提供服务，并依照有关政府采购的法律、法规向社会公开相关情况。
许可条件与方式
-/
def check_e5161a844eab_27 : Rule := ⟨.may, none, some "政府及其有关部门", .method "通过购买服务等方式", "支持符合条件的慈善组织向社会提供服务，并依照有关政府采购的法律、法规向社会公开相关情况"⟩
theorem rule_e5161a844eab_27 (e : Evidence) :
    review check_e5161a844eab_27 e = .allowed ↔ established check_e5161a844eab_27 e :=
  established_iff check_e5161a844eab_27 e
example : tests check_e5161a844eab_27 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《苏州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b733fa6a40814
原文节选
第三十三条（节选）　市、县级市（区）人民政府可以采取资金补助、委托管理、定向扶持、产业转移、吸引社会资金、社区共建以及与高等学校、科研院所开展协作等方式，加强湿地保护、修复、利用。
许可条件与方式
-/
def check_e1a12cb1528a_33 : Rule := ⟨.may, none, some "市、县级市（区）人民政府", .method "采取资金补助、委托管理、定向扶持、产业转移、吸引社会资金、社区共建以及与高等学校、科研院所开展协作等方式", "加强湿地保护、修复、利用"⟩
theorem rule_e1a12cb1528a_33 (e : Evidence) :
    review check_e1a12cb1528a_33 e = .allowed ↔ established check_e1a12cb1528a_33 e :=
  established_iff check_e1a12cb1528a_33 e
example : tests check_e1a12cb1528a_33 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《苏州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc618642139e0
原文节选
第二十六条（节选）　电梯维护保养单位可以依据实时线上检查和监测维护情况，采取针对性的线下现场维护保养。
许可条件与依据
-/
def check_e4260a4354b5_26 : Rule := ⟨.may, none, some "电梯维护保养单位", .basis "依据实时线上检查和监测维护情况", "采取针对性的线下现场维护保养"⟩
theorem rule_e4260a4354b5_26 (e : Evidence) :
    review check_e4260a4354b5_26 e = .allowed ↔ established check_e4260a4354b5_26 e :=
  established_iff check_e4260a4354b5_26 e
example : tests check_e4260a4354b5_26 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《苏州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5cdcd1ca7
原文节选
第四十一条（节选）　市、县级市（区）人民政府可以设立天使投资引导基金，投资设立天使投资子基金，吸引社会资本对重点领域创新型初创期企业实施股权投资。
许可条件与完整事项
-/
def check_89dce6e46fe9_41 : Rule := ⟨.may, none, some "市、县级市（区）人民政府", .none, "设立天使投资引导基金，投资设立天使投资子基金，吸引社会资本对重点领域创新型初创期企业实施股权投资"⟩
theorem rule_89dce6e46fe9_41 (e : Evidence) :
    review check_89dce6e46fe9_41 e = .allowed ↔ established check_89dce6e46fe9_41 e :=
  established_iff check_89dce6e46fe9_41 e
example : tests check_89dce6e46fe9_41 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《苏州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5cdcd1ca7
原文节选
第六十条（节选）　市、县级市（区）人民政府可以通过配套建设、提高容积率、回购、合作开发等方式筹集创新型产业用房，保障科技创新类产业、科研机构、科技公共服务平台、孵化器和众创空间以及技术先进型服务企业用房需求。
许可条件与完整事项
-/
def check_89dce6e46fe9_60 : Rule := ⟨.may, none, some "市、县级市（区）人民政府", .none, "通过配套建设、提高容积率、回购、合作开发等方式筹集创新型产业用房，保障科技创新类产业、科研机构、科技公共服务平台、孵化器和众创空间以及技术先进型服务企业用房需求"⟩
theorem rule_89dce6e46fe9_60 (e : Evidence) :
    review check_89dce6e46fe9_60 e = .allowed ↔ established check_89dce6e46fe9_60 e :=
  established_iff check_89dce6e46fe9_60 e
example : tests check_89dce6e46fe9_60 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《苏州市终身学习促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865814381968a8
原文节选
第九条（节选）　市民有权按照有关规定使用图书馆、博物馆、美术馆、文化馆、科技馆等场所提供的公共学习资源。
行使条件与完整事项
-/
def check_20e22f94e454_9 : Rule := ⟨.right, none, some "市民", .none, "按照有关规定使用图书馆、博物馆、美术馆、文化馆、科技馆等场所提供的公共学习资源"⟩
theorem rule_20e22f94e454_9 (e : Evidence) :
    review check_20e22f94e454_9 e = .entitled ↔ established check_20e22f94e454_9 e :=
  established_iff check_20e22f94e454_9 e
example : tests check_20e22f94e454_9 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《苏州市道路运输条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c6564c4d05e9
原文节选
第十七条（节选）　取得道路货物运输经营资质的快递企业可以按照规定使用客车从事快递运输，并使用道路运输管理机构统一制发的道路货物运输证件。
许可条件与完整事项
-/
def check_03489d847355_17 : Rule := ⟨.may, none, some "取得道路货物运输经营资质的快递企业", .none, "按照规定使用客车从事快递运输，并使用道路运输管理机构统一制发的道路货物运输证件"⟩
theorem rule_03489d847355_17 (e : Evidence) :
    review check_03489d847355_17 e = .allowed ↔ established check_03489d847355_17 e :=
  established_iff check_03489d847355_17 e
example : tests check_03489d847355_17 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
