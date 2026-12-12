import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《大连东北亚国际物流中心建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61d82e672869
原文节选
第十六条（节选）　鼓励传统物流企业逐步向现代物流服务提供商、供应链集成商转变，提供采购执行、物流服务、分销执行、融资结算、报关等一体化服务。
政策表述与事项
-/
def check_a847682e649c_16 : Rule := ⟨"", [.encourage], .none, "传统物流企业逐步向现代物流服务提供商、供应链集成商转变，提供采购执行、物流服务、分销执行、融资结算、报关等一体化服务"⟩
theorem rule_a847682e649c_16 (e : Evidence) (cs : List Claim) :
    review check_a847682e649c_16 e cs = .matchesText ↔ applies check_a847682e649c_16 e cs :=
  matches_iff check_a847682e649c_16 e cs
example : tests check_a847682e649c_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《大连东北亚国际物流中心建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61d82e672869
原文节选
第十七条（节选）　鼓励物流企业加强绿色物流新技术、新设备研发应用，并扩大新能源、清洁能源的应用。
政策表述与事项
-/
def check_a847682e649c_17 : Rule := ⟨"", [.encourage], .none, "物流企业加强绿色物流新技术、新设备研发应用，并扩大新能源、清洁能源的应用"⟩
theorem rule_a847682e649c_17 (e : Evidence) (cs : List Claim) :
    review check_a847682e649c_17 e cs = .matchesText ↔ applies check_a847682e649c_17 e cs :=
  matches_iff check_a847682e649c_17 e cs
example : tests check_a847682e649c_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《大连东北亚国际物流中心建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61d82e672869
原文节选
第二十条（节选）　鼓励电商、快递等企业主动对接农业企业、农民合作社，扩容升级工业品下乡、农产品出村双向物流服务通道。
政策表述与事项
-/
def check_a847682e649c_20 : Rule := ⟨"", [.encourage], .none, "电商、快递等企业主动对接农业企业、农民合作社，扩容升级工业品下乡、农产品出村双向物流服务通道"⟩
theorem rule_a847682e649c_20 (e : Evidence) (cs : List Claim) :
    review check_a847682e649c_20 e cs = .matchesText ↔ applies check_a847682e649c_20 e cs :=
  matches_iff check_a847682e649c_20 e cs
example : tests check_a847682e649c_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《大连东北亚国际物流中心建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61d82e672869
原文节选
第二十一条（节选）　鼓励物流企业加快发展共同配送、集中配送、分时配送、夜间配送等集约化配送模式，优化完善前置仓配送、即时配送、网订店取、自助提货等末端配送模式，提升商贸物流服务质效。
政策表述与事项
-/
def check_a847682e649c_21 : Rule := ⟨"", [.encourage], .none, "物流企业加快发展共同配送、集中配送、分时配送、夜间配送等集约化配送模式，优化完善前置仓配送、即时配送、网订店取、自助提货等末端配送模式，提升商贸物流服务质效"⟩
theorem rule_a847682e649c_21 (e : Evidence) (cs : List Claim) :
    review check_a847682e649c_21 e cs = .matchesText ↔ applies check_a847682e649c_21 e cs :=
  matches_iff check_a847682e649c_21 e cs
example : tests check_a847682e649c_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《大连东北亚国际物流中心建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61d82e672869
原文节选
第三十条（节选）　本市鼓励物流企业引进现代物流高级技术、管理人才，按照规定为物流业发展所需人才落户、住房保障、医疗保障、子女就学等方面提供便利。
政策表述与事项
-/
def check_a847682e649c_30 : Rule := ⟨"本市", [.encourage], .none, "物流企业引进现代物流高级技术、管理人才，按照规定为物流业发展所需人才落户、住房保障、医疗保障、子女就学等方面提供便利"⟩
theorem rule_a847682e649c_30 (e : Evidence) (cs : List Claim) :
    review check_a847682e649c_30 e cs = .matchesText ↔ applies check_a847682e649c_30 e cs :=
  matches_iff check_a847682e649c_30 e cs
example : tests check_a847682e649c_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《大连保税区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa5875bc1351e
原文节选
第十一条（节选）　鼓励金融机构对标国际标准，在保税区开展跨境金融业务，加强跨境资金灵活使用。
政策表述与事项
-/
def check_4b01f9299330_11 : Rule := ⟨"", [.encourage], .none, "金融机构对标国际标准，在保税区开展跨境金融业务，加强跨境资金灵活使用"⟩
theorem rule_4b01f9299330_11 (e : Evidence) (cs : List Claim) :
    review check_4b01f9299330_11 e cs = .matchesText ↔ applies check_4b01f9299330_11 e cs :=
  matches_iff check_4b01f9299330_11 e cs
example : tests check_4b01f9299330_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《大连区域性金融中心建设促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dc6255f11
原文节选
第十四条（节选）　鼓励发展信贷、同业拆借、票据等市场，逐步建立信贷转让、信托资产转让等市场。
政策表述与事项
-/
def check_69e62f032dd4_14 : Rule := ⟨"", [.encourage], .none, "发展信贷、同业拆借、票据等市场，逐步建立信贷转让、信托资产转让等市场"⟩
theorem rule_69e62f032dd4_14 (e : Evidence) (cs : List Claim) :
    review check_69e62f032dd4_14 e cs = .matchesText ↔ applies check_69e62f032dd4_14 e cs :=
  matches_iff check_69e62f032dd4_14 e cs
example : tests check_69e62f032dd4_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《大连区域性金融中心建设促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dc6255f11
原文节选
第二十二条（节选）　本市支持银行、保险、证券、期货、信托等各类金融机构发展，健全、完善金融机构体系。
政策表述与事项
-/
def check_69e62f032dd4_22 : Rule := ⟨"本市", [.support], .none, "银行、保险、证券、期货、信托等各类金融机构发展，健全、完善金融机构体系"⟩
theorem rule_69e62f032dd4_22 (e : Evidence) (cs : List Claim) :
    review check_69e62f032dd4_22 e cs = .matchesText ↔ applies check_69e62f032dd4_22 e cs :=
  matches_iff check_69e62f032dd4_22 e cs
example : tests check_69e62f032dd4_22 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《大连区域性金融中心建设促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dc6255f11
原文节选
第二十五条（节选）　鼓励发展地方金融控股公司，整合金融资源，提升本地金融竞争力。
政策表述与事项
-/
def check_69e62f032dd4_25 : Rule := ⟨"", [.encourage], .none, "发展地方金融控股公司，整合金融资源，提升本地金融竞争力"⟩
theorem rule_69e62f032dd4_25 (e : Evidence) (cs : List Claim) :
    review check_69e62f032dd4_25 e cs = .matchesText ↔ applies check_69e62f032dd4_25 e cs :=
  matches_iff check_69e62f032dd4_25 e cs
example : tests check_69e62f032dd4_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《大连太平湾合作创新区条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801894468b6d83722
原文节选
第二十条（节选）　鼓励企业依法建立行业协会、商会等行业组织，维护行业合法权益。
政策表述与事项
-/
def check_45c98f39f27d_20 : Rule := ⟨"", [.encourage], .none, "企业依法建立行业协会、商会等行业组织，维护行业合法权益"⟩
theorem rule_45c98f39f27d_20 (e : Evidence) (cs : List Claim) :
    review check_45c98f39f27d_20 e cs = .matchesText ↔ applies check_45c98f39f27d_20 e cs :=
  matches_iff check_45c98f39f27d_20 e cs
example : tests check_45c98f39f27d_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《大连市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f744beb4a2119
原文节选
第六条（节选）　支持和引导华侨利用海内外联系广泛的资源优势，在对外开展的经济、科技、文化、教育、卫生、体育等领域的合作交流和民间友好往来中发挥桥梁纽带作用。
政策表述与事项
-/
def check_54ae7fbd9045_6 : Rule := ⟨"", [.support, .guide], .none, "华侨利用海内外联系广泛的资源优势，在对外开展的经济、科技、文化、教育、卫生、体育等领域的合作交流和民间友好往来中发挥桥梁纽带作用"⟩
theorem rule_54ae7fbd9045_6 (e : Evidence) (cs : List Claim) :
    review check_54ae7fbd9045_6 e cs = .matchesText ↔ applies check_54ae7fbd9045_6 e cs :=
  matches_iff check_54ae7fbd9045_6 e cs
example : tests check_54ae7fbd9045_6 =
    [.notStated, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《大连市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f744beb4a2119
原文节选
第二十四条（节选）　支持和引导华侨以本人、其设立的企业或者其他经济组织的名义在本市投资。
政策表述与事项
-/
def check_54ae7fbd9045_24 : Rule := ⟨"", [.support, .guide], .none, "华侨以本人、其设立的企业或者其他经济组织的名义在本市投资"⟩
theorem rule_54ae7fbd9045_24 (e : Evidence) (cs : List Claim) :
    review check_54ae7fbd9045_24 e cs = .matchesText ↔ applies check_54ae7fbd9045_24 e cs :=
  matches_iff check_54ae7fbd9045_24 e cs
example : tests check_54ae7fbd9045_24 =
    [.notStated, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《大连市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f744beb4a2119
原文节选
第二十五条（节选）　支持和引导华侨及其投资企业开展专利申请、商标注册和著作权登记等活动。
政策表述与事项
-/
def check_54ae7fbd9045_25 : Rule := ⟨"", [.support, .guide], .none, "华侨及其投资企业开展专利申请、商标注册和著作权登记等活动"⟩
theorem rule_54ae7fbd9045_25 (e : Evidence) (cs : List Claim) :
    review check_54ae7fbd9045_25 e cs = .matchesText ↔ applies check_54ae7fbd9045_25 e cs :=
  matches_iff check_54ae7fbd9045_25 e cs
example : tests check_54ae7fbd9045_25 =
    [.notStated, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《大连市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f744beb4a2119
原文节选
第二十七条（节选）　支持和引导华侨投资企业依法通过公平竞争参与政府采购活动。
政策表述与事项
-/
def check_54ae7fbd9045_27 : Rule := ⟨"", [.support, .guide], .none, "华侨投资企业依法通过公平竞争参与政府采购活动"⟩
theorem rule_54ae7fbd9045_27 (e : Evidence) (cs : List Claim) :
    review check_54ae7fbd9045_27 e cs = .matchesText ↔ applies check_54ae7fbd9045_27 e cs :=
  matches_iff check_54ae7fbd9045_27 e cs
example : tests check_54ae7fbd9045_27 =
    [.notStated, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《大连市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f744beb4a2119
原文节选
第二十九条（节选）　支持和引导华侨个人、华侨投资企业和华侨社会团体依法向慈善公益事业捐赠。
政策表述与事项
-/
def check_54ae7fbd9045_29 : Rule := ⟨"", [.support, .guide], .none, "华侨个人、华侨投资企业和华侨社会团体依法向慈善公益事业捐赠"⟩
theorem rule_54ae7fbd9045_29 (e : Evidence) (cs : List Claim) :
    review check_54ae7fbd9045_29 e cs = .matchesText ↔ applies check_54ae7fbd9045_29 e cs :=
  matches_iff check_54ae7fbd9045_29 e cs
example : tests check_54ae7fbd9045_29 =
    [.notStated, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《大连市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa1a163ade
原文节选
第七条（节选）　鼓励行业性组织发挥行业自律作用，为市场经营活动提供指导和服务。
政策表述与事项
-/
def check_ba7d9dd75abb_7 : Rule := ⟨"", [.encourage], .none, "行业性组织发挥行业自律作用，为市场经营活动提供指导和服务"⟩
theorem rule_ba7d9dd75abb_7 (e : Evidence) (cs : List Claim) :
    review check_ba7d9dd75abb_7 e cs = .matchesText ↔ applies check_ba7d9dd75abb_7 e cs :=
  matches_iff check_ba7d9dd75abb_7 e cs
example : tests check_ba7d9dd75abb_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《大连市城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e0f8ae07cad
原文节选
第十一条（节选）　鼓励和引导社会资本按照城市市政设施发展规划，参与经营性的城市市政设施项目建设。
政策表述与事项
-/
def check_ab2ca66d99b5_11 : Rule := ⟨"", [.encourage, .guide], .none, "社会资本按照城市市政设施发展规划，参与经营性的城市市政设施项目建设"⟩
theorem rule_ab2ca66d99b5_11 (e : Evidence) (cs : List Claim) :
    review check_ab2ca66d99b5_11 e cs = .matchesText ↔ applies check_ab2ca66d99b5_11 e cs :=
  matches_iff check_ab2ca66d99b5_11 e cs
example : tests check_ab2ca66d99b5_11 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《大连市基层社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa57932ee34b2
原文节选
第九条（节选）　鼓励和引导企业事业单位、社会组织、社会公众等依法有序参与基层社会治理工作。
政策表述与事项
-/
def check_39094a5725f9_9 : Rule := ⟨"", [.encourage, .guide], .none, "企业事业单位、社会组织、社会公众等依法有序参与基层社会治理工作"⟩
theorem rule_39094a5725f9_9 (e : Evidence) (cs : List Claim) :
    review check_39094a5725f9_9 e cs = .matchesText ↔ applies check_39094a5725f9_9 e cs :=
  matches_iff check_39094a5725f9_9 e cs
example : tests check_39094a5725f9_9 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《大连市基层社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa57932ee34b2
原文节选
第三十四条（节选）　支持乡镇人民政府、街道办事处通过购买服务的形式，将符合政府购买服务相关规定的民生保障、公益慈善、社会治理等领域的公共服务，依法委托有专业能力的社会组织承接。
政策表述与事项
-/
def check_39094a5725f9_34 : Rule := ⟨"", [.support], .none, "乡镇人民政府、街道办事处通过购买服务的形式，将符合政府购买服务相关规定的民生保障、公益慈善、社会治理等领域的公共服务，依法委托有专业能力的社会组织承接"⟩
theorem rule_39094a5725f9_34 (e : Evidence) (cs : List Claim) :
    review check_39094a5725f9_34 e cs = .matchesText ↔ applies check_39094a5725f9_34 e cs :=
  matches_iff check_39094a5725f9_34 e cs
example : tests check_39094a5725f9_34 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《大连市外商投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba7ed09ff0e32
原文节选
第十八条（节选）　支持外国投资者通过出资入股、收购股权、认购可转债、股权置换等方式，参与我市国有企业改革。
政策表述与事项
-/
def check_f976b1814a85_18 : Rule := ⟨"", [.support], .none, "外国投资者通过出资入股、收购股权、认购可转债、股权置换等方式，参与我市国有企业改革"⟩
theorem rule_f976b1814a85_18 (e : Evidence) (cs : List Claim) :
    review check_f976b1814a85_18 e cs = .matchesText ↔ applies check_f976b1814a85_18 e cs :=
  matches_iff check_f976b1814a85_18 e cs
example : tests check_f976b1814a85_18 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《大连市外商投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba7ed09ff0e32
原文节选
第三十条（节选）　支持本市依法设立的仲裁机构深化体制机制创新，依法并借鉴国际仲裁惯例，完善与外商投资相适应的仲裁规则，提高仲裁的国际化程度，提供公正、独立、专业、高效的仲裁服务。
政策表述与事项
-/
def check_f976b1814a85_30 : Rule := ⟨"", [.support], .none, "本市依法设立的仲裁机构深化体制机制创新，依法并借鉴国际仲裁惯例，完善与外商投资相适应的仲裁规则，提高仲裁的国际化程度，提供公正、独立、专业、高效的仲裁服务"⟩
theorem rule_f976b1814a85_30 (e : Evidence) (cs : List Claim) :
    review check_f976b1814a85_30 e cs = .matchesText ↔ applies check_f976b1814a85_30 e cs :=
  matches_iff check_f976b1814a85_30 e cs
example : tests check_f976b1814a85_30 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《大连市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e38ef6b3d4237
原文节选
第十七条（节选）　鼓励生产经营单位结合生产经营规模、安全风险等因素设置专职安全生产分管负责人或者安全总监，协助本单位主要负责人履行安全生产管理职责，负责组织本单位安全生产管理体系建设及监督检查，协调解决重大安全生产问题。
政策表述与事项
-/
def check_a35407d43299_17 : Rule := ⟨"", [.encourage], .none, "生产经营单位结合生产经营规模、安全风险等因素设置专职安全生产分管负责人或者安全总监，协助本单位主要负责人履行安全生产管理职责，负责组织本单位安全生产管理体系建设及监督检查，协调解决重大安全生产问题"⟩
theorem rule_a35407d43299_17 (e : Evidence) (cs : List Claim) :
    review check_a35407d43299_17 e cs = .matchesText ↔ applies check_a35407d43299_17 e cs :=
  matches_iff check_a35407d43299_17 e cs
example : tests check_a35407d43299_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《大连市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e38ef6b3d4237
原文节选
第四十条（节选）　支持依法设立的为安全生产提供技术、管理服务的机构，依照法律、法规和执业准则，接受生产经营单位的委托为其安全生产工作提供技术、管理服务。
政策表述与事项
-/
def check_a35407d43299_40 : Rule := ⟨"", [.support], .none, "依法设立的为安全生产提供技术、管理服务的机构，依照法律、法规和执业准则，接受生产经营单位的委托为其安全生产工作提供技术、管理服务"⟩
theorem rule_a35407d43299_40 (e : Evidence) (cs : List Claim) :
    review check_a35407d43299_40 e cs = .matchesText ↔ applies check_a35407d43299_40 e cs :=
  matches_iff check_a35407d43299_40 e cs
example : tests check_a35407d43299_40 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《大连市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189445eee6f1247
原文节选
第六条（节选）　鼓励和支持客运出租汽车行业实行集约化、规模化经营，推广使用安全、环保、节能车辆，建立先进的指挥调度和管理系统，创建优秀品牌客运出租汽车企业。
政策表述与事项
-/
def check_968474dd1085_6 : Rule := ⟨"", [.encourage, .support], .none, "客运出租汽车行业实行集约化、规模化经营，推广使用安全、环保、节能车辆，建立先进的指挥调度和管理系统，创建优秀品牌客运出租汽车企业"⟩
theorem rule_968474dd1085_6 (e : Evidence) (cs : List Claim) :
    review check_968474dd1085_6 e cs = .matchesText ↔ applies check_968474dd1085_6 e cs :=
  matches_iff check_968474dd1085_6 e cs
example : tests check_968474dd1085_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《大连市循环经济促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128016d2f42e7
原文节选
第十五条（节选）　鼓励和支持对新建民用建筑严于国家节能标准进行设计，多渠道筹集资金对具有改造价值的既有民用建筑按照国家节能标准进行改造。
政策表述与事项
-/
def check_97356cbeecd9_15 : Rule := ⟨"", [.encourage, .support], .none, "对新建民用建筑严于国家节能标准进行设计，多渠道筹集资金对具有改造价值的既有民用建筑按照国家节能标准进行改造"⟩
theorem rule_97356cbeecd9_15 (e : Evidence) (cs : List Claim) :
    review check_97356cbeecd9_15 e cs = .matchesText ↔ applies check_97356cbeecd9_15 e cs :=
  matches_iff check_97356cbeecd9_15 e cs
example : tests check_97356cbeecd9_15 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《大连市循环经济促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128016d2f42e7
原文节选
第十七条（节选）　鼓励建设单位提供产业化装修一次到位的成品房，提高建筑资源利用效率。
政策表述与事项
-/
def check_97356cbeecd9_17 : Rule := ⟨"", [.encourage], .none, "建设单位提供产业化装修一次到位的成品房，提高建筑资源利用效率"⟩
theorem rule_97356cbeecd9_17 (e : Evidence) (cs : List Claim) :
    review check_97356cbeecd9_17 e cs = .matchesText ↔ applies check_97356cbeecd9_17 e cs :=
  matches_iff check_97356cbeecd9_17 e cs
example : tests check_97356cbeecd9_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《大连市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec01821a8ec69a7f6e
原文节选
第十六条（节选）　鼓励有条件的企事业单位及个人采用多种形式，建设常设技术市场。
政策表述与资格
-/
def check_24e467591258_16 : Rule := ⟨"", [.encourage], .qualification "有条件的", "企事业单位及个人采用多种形式，建设常设技术市场"⟩
theorem rule_24e467591258_16 (e : Evidence) (cs : List Claim) :
    review check_24e467591258_16 e cs = .matchesText ↔ applies check_24e467591258_16 e cs :=
  matches_iff check_24e467591258_16 e cs
example : tests check_24e467591258_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《大连市推进东北亚国际航运中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710b9761740a54
原文节选
第十八条（节选）　支持、引导船舶修造、海洋工程装备、石油化工等临港产业发展。
政策表述与事项
-/
def check_701ef0267459_18 : Rule := ⟨"", [.support, .guide], .none, "船舶修造、海洋工程装备、石油化工等临港产业发展"⟩
theorem rule_701ef0267459_18 (e : Evidence) (cs : List Claim) :
    review check_701ef0267459_18 e cs = .matchesText ↔ applies check_701ef0267459_18 e cs :=
  matches_iff check_701ef0267459_18 e cs
example : tests check_701ef0267459_18 =
    [.notStated, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《大连市推进东北亚国际航运中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710b9761740a54
原文节选
第二十一条（节选）　本市鼓励和支持国内外船公司、航空公司和行业联盟在本市设立总部或者区域总部、营运中心、采购中心、资金结算中心等，开展港航及航空关联业务，建立航运服务和总部经济集聚区。
政策表述与事项
-/
def check_701ef0267459_21 : Rule := ⟨"本市", [.encourage, .support], .none, "国内外船公司、航空公司和行业联盟在本市设立总部或者区域总部、营运中心、采购中心、资金结算中心等，开展港航及航空关联业务，建立航运服务和总部经济集聚区"⟩
theorem rule_701ef0267459_21 (e : Evidence) (cs : List Claim) :
    review check_701ef0267459_21 e cs = .matchesText ↔ applies check_701ef0267459_21 e cs :=
  matches_iff check_701ef0267459_21 e cs
example : tests check_701ef0267459_21 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《大连市推进东北亚国际航运中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710b9761740a54
原文节选
第三十九条（节选）　鼓励、支持各种社会资本参与大连东北亚国际航运中心建设，为航运业的发展提供资金服务。
政策表述与事项
-/
def check_701ef0267459_39 : Rule := ⟨"", [.encourage, .support], .none, "各种社会资本参与大连东北亚国际航运中心建设，为航运业的发展提供资金服务"⟩
theorem rule_701ef0267459_39 (e : Evidence) (cs : List Claim) :
    review check_701ef0267459_39 e cs = .matchesText ↔ applies check_701ef0267459_39 e cs :=
  matches_iff check_701ef0267459_39 e cs
example : tests check_701ef0267459_39 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《大连市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932ad3246c5350
原文节选
第十七条（节选）　倡导公民文明就医，遵守医疗机构管理规定，尊重医务人员，维护正常医疗秩序。
政策表述与事项
-/
def check_32261f92ae51_17 : Rule := ⟨"", [.advocate], .none, "公民文明就医，遵守医疗机构管理规定，尊重医务人员，维护正常医疗秩序"⟩
theorem rule_32261f92ae51_17 (e : Evidence) (cs : List Claim) :
    review check_32261f92ae51_17 e cs = .matchesText ↔ applies check_32261f92ae51_17 e cs :=
  matches_iff check_32261f92ae51_17 e cs
example : tests check_32261f92ae51_17 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《大连市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932ad3246c5350
原文节选
第二十二条（节选）　鼓励单位和个人主动开展赈灾捐赠、扶贫、助残、救孤、济困以及助老、助学、助医等慈善公益活动，对空巢老人、失独家庭、残疾人、留守儿童、困境儿童以及外来务工人员的未成年子女等社会群体提供帮助。
政策表述与事项
-/
def check_32261f92ae51_22 : Rule := ⟨"", [.encourage], .none, "单位和个人主动开展赈灾捐赠、扶贫、助残、救孤、济困以及助老、助学、助医等慈善公益活动，对空巢老人、失独家庭、残疾人、留守儿童、困境儿童以及外来务工人员的未成年子女等社会群体提供帮助"⟩
theorem rule_32261f92ae51_22 (e : Evidence) (cs : List Claim) :
    review check_32261f92ae51_22 e cs = .matchesText ↔ applies check_32261f92ae51_22 e cs :=
  matches_iff check_32261f92ae51_22 e cs
example : tests check_32261f92ae51_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《大连市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932ad3246c5350
原文节选
第二十四条（节选）　鼓励公民参加应急救护、逃生避险知识和技能培训，提高自救互救能力。
政策表述与事项
-/
def check_32261f92ae51_24 : Rule := ⟨"", [.encourage], .none, "公民参加应急救护、逃生避险知识和技能培训，提高自救互救能力"⟩
theorem rule_32261f92ae51_24 (e : Evidence) (cs : List Claim) :
    review check_32261f92ae51_24 e cs = .matchesText ↔ applies check_32261f92ae51_24 e cs :=
  matches_iff check_32261f92ae51_24 e cs
example : tests check_32261f92ae51_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《大连市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e6108730049
原文节选
第二十八条（节选）　倡导文明祭扫理念，合理设置祭扫区域，推广集体共祭、敬献鲜花、植树绿化、家庭追思会等文明低碳祭扫方式。
政策表述与事项
-/
def check_e2dbbb55ca39_28 : Rule := ⟨"", [.advocate], .none, "文明祭扫理念，合理设置祭扫区域，推广集体共祭、敬献鲜花、植树绿化、家庭追思会等文明低碳祭扫方式"⟩
theorem rule_e2dbbb55ca39_28 (e : Evidence) (cs : List Claim) :
    review check_e2dbbb55ca39_28 e cs = .matchesText ↔ applies check_e2dbbb55ca39_28 e cs :=
  matches_iff check_e2dbbb55ca39_28 e cs
example : tests check_e2dbbb55ca39_28 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《大连市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c30bf38c73115
原文节选
第四十条（节选）　本市鼓励采用新技术、新设备和先进手段，推进水土保持监测信息化建设，提高水土保持监测能力和水平。
政策表述与事项
-/
def check_fe93f5db987d_40 : Rule := ⟨"本市", [.encourage], .none, "采用新技术、新设备和先进手段，推进水土保持监测信息化建设，提高水土保持监测能力和水平"⟩
theorem rule_fe93f5db987d_40 (e : Evidence) (cs : List Claim) :
    review check_fe93f5db987d_40 e cs = .matchesText ↔ applies check_fe93f5db987d_40 e cs :=
  matches_iff check_fe93f5db987d_40 e cs
example : tests check_fe93f5db987d_40 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《大连市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894462e74d1253
原文节选
第八条（节选）　鼓励采用互联网、物联网等信息化、智能化技术，提升物业服务质量和管理水平，方便业主参与公共事务、开展协商活动。
政策表述与事项
-/
def check_588eaf6617b7_8 : Rule := ⟨"", [.encourage], .none, "采用互联网、物联网等信息化、智能化技术，提升物业服务质量和管理水平，方便业主参与公共事务、开展协商活动"⟩
theorem rule_588eaf6617b7_8 (e : Evidence) (cs : List Claim) :
    review check_588eaf6617b7_8 e cs = .matchesText ↔ applies check_588eaf6617b7_8 e cs :=
  matches_iff check_588eaf6617b7_8 e cs
example : tests check_588eaf6617b7_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《大连市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175974dd34d6784
原文节选
第二十六条（节选）　鼓励、引导社会资本参与生活垃圾分类收集、运输和处理。
政策表述与事项
-/
def check_4f9a76a581cd_26 : Rule := ⟨"", [.encourage, .guide], .none, "社会资本参与生活垃圾分类收集、运输和处理"⟩
theorem rule_4f9a76a581cd_26 (e : Evidence) (cs : List Claim) :
    review check_4f9a76a581cd_26 e cs = .matchesText ↔ applies check_4f9a76a581cd_26 e cs :=
  matches_iff check_4f9a76a581cd_26 e cs
example : tests check_4f9a76a581cd_26 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《大连市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175974dd34d6784
原文节选
第二十七条（节选）　鼓励、支持新技术、新工艺、新材料、新装备在生活垃圾源头减量、分类投放、分类收集、分类运输、分类处置、资源化利用等方面的研发和应用，逐步提高生活垃圾分类管理运行的智能化水平。
政策表述与事项
-/
def check_4f9a76a581cd_27 : Rule := ⟨"", [.encourage, .support], .none, "新技术、新工艺、新材料、新装备在生活垃圾源头减量、分类投放、分类收集、分类运输、分类处置、资源化利用等方面的研发和应用，逐步提高生活垃圾分类管理运行的智能化水平"⟩
theorem rule_4f9a76a581cd_27 (e : Evidence) (cs : List Claim) :
    review check_4f9a76a581cd_27 e cs = .matchesText ↔ applies check_4f9a76a581cd_27 e cs :=
  matches_iff check_4f9a76a581cd_27 e cs
example : tests check_4f9a76a581cd_27 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《大连市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e2eea45c67bc3
原文节选
第十八条（节选）　鼓励和支持畜禽养殖场、养殖小区使用节水式饮水器，建设漏缝地板、自动清粪等设施，改善畜禽养殖和粪污贮存发酵工艺，减少粪污产生总量，降低粪污处理和利用难度。
政策表述与事项
-/
def check_2ee7efad73e6_18 : Rule := ⟨"", [.encourage, .support], .none, "畜禽养殖场、养殖小区使用节水式饮水器，建设漏缝地板、自动清粪等设施，改善畜禽养殖和粪污贮存发酵工艺，减少粪污产生总量，降低粪污处理和利用难度"⟩
theorem rule_2ee7efad73e6_18 (e : Evidence) (cs : List Claim) :
    review check_2ee7efad73e6_18 e cs = .matchesText ↔ applies check_2ee7efad73e6_18 e cs :=
  matches_iff check_2ee7efad73e6_18 e cs
example : tests check_2ee7efad73e6_18 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《大连市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019abded5b0d5e93
原文节选
第九条（节选）　鼓励知识产权权利人依法运用新技术获取、固定知识产权保护相关证据，提升风险应对能力。
政策表述与事项
-/
def check_7c7a67370032_9 : Rule := ⟨"", [.encourage], .none, "知识产权权利人依法运用新技术获取、固定知识产权保护相关证据，提升风险应对能力"⟩
theorem rule_7c7a67370032_9 (e : Evidence) (cs : List Claim) :
    review check_7c7a67370032_9 e cs = .matchesText ↔ applies check_7c7a67370032_9 e cs :=
  matches_iff check_7c7a67370032_9 e cs
example : tests check_7c7a67370032_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《大连市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019abded5b0d5e93
原文节选
第三十条（节选）　鼓励和引导知识产权服务机构拓展服务领域，开发知识产权服务产品，提供集成化知识产权保护和转化运用解决方案。
政策表述与事项
-/
def check_7c7a67370032_30 : Rule := ⟨"", [.encourage, .guide], .none, "知识产权服务机构拓展服务领域，开发知识产权服务产品，提供集成化知识产权保护和转化运用解决方案"⟩
theorem rule_7c7a67370032_30 (e : Evidence) (cs : List Claim) :
    review check_7c7a67370032_30 e cs = .matchesText ↔ applies check_7c7a67370032_30 e cs :=
  matches_iff check_7c7a67370032_30 e cs
example : tests check_7c7a67370032_30 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《大连市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad40ab30bf8
原文节选
第四十九条（节选）　鼓励信用服务机构利用互联网、大数据、人工智能等技术手段，开发和创新具有自主知识产权的信用产品和信用服务，拓展应用市场和服务领域，为政府部门、市场主体、社会组织和个人提供多样化、定制化、专业化的信用产品和服务。
政策表述与事项
-/
def check_d15e3820234d_49 : Rule := ⟨"", [.encourage], .none, "信用服务机构利用互联网、大数据、人工智能等技术手段，开发和创新具有自主知识产权的信用产品和信用服务，拓展应用市场和服务领域，为政府部门、市场主体、社会组织和个人提供多样化、定制化、专业化的信用产品和服务"⟩
theorem rule_d15e3820234d_49 (e : Evidence) (cs : List Claim) :
    review check_d15e3820234d_49 e cs = .matchesText ↔ applies check_d15e3820234d_49 e cs :=
  matches_iff check_d15e3820234d_49 e cs
example : tests check_d15e3820234d_49 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《大连市经营主体服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943f6ebda35ef0
原文节选
第十七条（节选）　鼓励有重整价值的经营主体及其相关利益主体，按照当事人意思自治原则进行协商谈判，依法进行重整。
政策表述与事项
-/
def check_7ac28435bc4a_17 : Rule := ⟨"", [.encourage], .none, "有重整价值的经营主体及其相关利益主体，按照当事人意思自治原则进行协商谈判，依法进行重整"⟩
theorem rule_7ac28435bc4a_17 (e : Evidence) (cs : List Claim) :
    review check_7ac28435bc4a_17 e cs = .matchesText ↔ applies check_7ac28435bc4a_17 e cs :=
  matches_iff check_7ac28435bc4a_17 e cs
example : tests check_7ac28435bc4a_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《大连市邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feda38400b
原文节选
第十五条（节选）　鼓励大专院校与经营快递业务的企业开展校企合作，通过开办校园快递、设置自助服务终端等形式，为师生提供规范有序、方便快捷的服务。
政策表述与事项
-/
def check_282d85aeb833_15 : Rule := ⟨"", [.encourage], .none, "大专院校与经营快递业务的企业开展校企合作，通过开办校园快递、设置自助服务终端等形式，为师生提供规范有序、方便快捷的服务"⟩
theorem rule_282d85aeb833_15 (e : Evidence) (cs : List Claim) :
    review check_282d85aeb833_15 e cs = .matchesText ↔ applies check_282d85aeb833_15 e cs :=
  matches_iff check_282d85aeb833_15 e cs
example : tests check_282d85aeb833_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《大连港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8a2483942
原文节选
第六条（节选）　鼓励和支持国内外经济组织和个人依法投资建设、经营港口，引进先进技术和管理经验。
政策表述与事项
-/
def check_073d63c669fb_6 : Rule := ⟨"", [.encourage, .support], .none, "国内外经济组织和个人依法投资建设、经营港口，引进先进技术和管理经验"⟩
theorem rule_073d63c669fb_6 (e : Evidence) (cs : List Claim) :
    review check_073d63c669fb_6 e cs = .matchesText ↔ applies check_073d63c669fb_6 e cs :=
  matches_iff check_073d63c669fb_6 e cs
example : tests check_073d63c669fb_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《大连港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8a2483942
原文节选
第二十条（节选）　鼓励、支持单位和个人在本市和内陆地区进行内陆干港建设，或者从事与内陆干港建设直接相关的投资、业务往来等活动，具体办法由市或者有关区（市）县人民政府制定。
政策表述与事项
-/
def check_073d63c669fb_20 : Rule := ⟨"", [.encourage, .support], .none, "单位和个人在本市和内陆地区进行内陆干港建设，或者从事与内陆干港建设直接相关的投资、业务往来等活动，具体办法由市或者有关区（市）县人民政府制定"⟩
theorem rule_073d63c669fb_20 (e : Evidence) (cs : List Claim) :
    review check_073d63c669fb_20 e cs = .matchesText ↔ applies check_073d63c669fb_20 e cs :=
  matches_iff check_073d63c669fb_20 e cs
example : tests check_073d63c669fb_20 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《大连高新技术产业园区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f89f12393d
原文节选
第十五条（节选）　支持社会组织参与高新区建设，开展经济技术交流与合作，帮助企业开拓国际市场，进行品牌推广。
政策表述与事项
-/
def check_6a15cea3ea74_15 : Rule := ⟨"", [.support], .none, "社会组织参与高新区建设，开展经济技术交流与合作，帮助企业开拓国际市场，进行品牌推广"⟩
theorem rule_6a15cea3ea74_15 (e : Evidence) (cs : List Claim) :
    review check_6a15cea3ea74_15 e cs = .matchesText ↔ applies check_6a15cea3ea74_15 e cs :=
  matches_iff check_6a15cea3ea74_15 e cs
example : tests check_6a15cea3ea74_15 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《大连高新技术产业园区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f89f12393d
原文节选
第十八条（节选）　鼓励高新区内的企业、高等学校、科研机构及相关人员进行专利申请、商标注册、软件著作权登记，取得自主知识产权，并对自主知识产权采取保护措施。
政策表述与事项
-/
def check_6a15cea3ea74_18 : Rule := ⟨"", [.encourage], .none, "高新区内的企业、高等学校、科研机构及相关人员进行专利申请、商标注册、软件著作权登记，取得自主知识产权，并对自主知识产权采取保护措施"⟩
theorem rule_6a15cea3ea74_18 (e : Evidence) (cs : List Claim) :
    review check_6a15cea3ea74_18 e cs = .matchesText ↔ applies check_6a15cea3ea74_18 e cs :=
  matches_iff check_6a15cea3ea74_18 e cs
example : tests check_6a15cea3ea74_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《大连高新技术产业园区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f89f12393d
原文节选
第二十四条（节选）　鼓励高新区内的企业境内外上市融资，进入代办股权转让系统或者股权交易市场挂牌，促进股权流动和私募融资。
政策表述与事项
-/
def check_6a15cea3ea74_24 : Rule := ⟨"", [.encourage], .none, "高新区内的企业境内外上市融资，进入代办股权转让系统或者股权交易市场挂牌，促进股权流动和私募融资"⟩
theorem rule_6a15cea3ea74_24 (e : Evidence) (cs : List Claim) :
    review check_6a15cea3ea74_24 e cs = .matchesText ↔ applies check_6a15cea3ea74_24 e cs :=
  matches_iff check_6a15cea3ea74_24 e cs
example : tests check_6a15cea3ea74_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
