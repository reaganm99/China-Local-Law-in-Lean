import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《杭州城市大脑赋能城市治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176937e0e2b16b7
原文节选
第十七条（节选）　鼓励公民、法人和其他组织依法开放自有数据，推动形成多元化的数据开放格局。
政策表述与事项
-/
def check_83e7f351f0e9_17 : Rule := ⟨"", [.encourage], .none, "公民、法人和其他组织依法开放自有数据，推动形成多元化的数据开放格局"⟩
theorem rule_83e7f351f0e9_17 (e : Evidence) (cs : List Claim) :
    review check_83e7f351f0e9_17 e cs = .matchesText ↔ applies check_83e7f351f0e9_17 e cs :=
  matches_iff check_83e7f351f0e9_17 e cs
example : tests check_83e7f351f0e9_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《杭州城市大脑赋能城市治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176937e0e2b16b7
原文节选
第二十条（节选）　鼓励和支持企业、科研机构、高等院校等开展数据开发利用技术和数据安全相关教育和培训，采取多种方式培养、引进专业人才。
政策表述与事项
-/
def check_83e7f351f0e9_20 : Rule := ⟨"", [.encourage, .support], .none, "企业、科研机构、高等院校等开展数据开发利用技术和数据安全相关教育和培训，采取多种方式培养、引进专业人才"⟩
theorem rule_83e7f351f0e9_20 (e : Evidence) (cs : List Claim) :
    review check_83e7f351f0e9_20 e cs = .matchesText ↔ applies check_83e7f351f0e9_20 e cs :=
  matches_iff check_83e7f351f0e9_20 e cs
example : tests check_83e7f351f0e9_20 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《杭州城西科创大走廊条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a8694bf46b3
原文节选
第十五条（节选）　市人民政府支持大走廊内的高等院校、研究开发机构、企业、社会组织等引进和培育高层次人才及团队，提升科技创新能力和发展竞争力。
政策表述与事项
-/
def check_22c08332ab1d_15 : Rule := ⟨"市人民政府", [.support], .none, "大走廊内的高等院校、研究开发机构、企业、社会组织等引进和培育高层次人才及团队，提升科技创新能力和发展竞争力"⟩
theorem rule_22c08332ab1d_15 (e : Evidence) (cs : List Claim) :
    review check_22c08332ab1d_15 e cs = .matchesText ↔ applies check_22c08332ab1d_15 e cs :=
  matches_iff check_22c08332ab1d_15 e cs
example : tests check_22c08332ab1d_15 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《杭州城西科创大走廊条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a8694bf46b3
原文节选
第二十三条（节选）　市人民政府支持设立产业基金，重点投资大走廊内的战略性新兴产业和未来产业。
政策表述与事项
-/
def check_22c08332ab1d_23 : Rule := ⟨"市人民政府", [.support], .none, "设立产业基金，重点投资大走廊内的战略性新兴产业和未来产业"⟩
theorem rule_22c08332ab1d_23 (e : Evidence) (cs : List Claim) :
    review check_22c08332ab1d_23 e cs = .matchesText ↔ applies check_22c08332ab1d_23 e cs :=
  matches_iff check_22c08332ab1d_23 e cs
example : tests check_22c08332ab1d_23 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《杭州城西科创大走廊条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a8694bf46b3
原文节选
第三十二条（节选）　市人民政府支持在大走廊创新住房政策，推进省、市优质的教育医疗、体育卫生、文化艺术等资源投入和设施建设。
政策表述与事项
-/
def check_22c08332ab1d_32 : Rule := ⟨"市人民政府", [.support], .none, "在大走廊创新住房政策，推进省、市优质的教育医疗、体育卫生、文化艺术等资源投入和设施建设"⟩
theorem rule_22c08332ab1d_32 (e : Evidence) (cs : List Claim) :
    review check_22c08332ab1d_32 e cs = .matchesText ↔ applies check_22c08332ab1d_32 e cs :=
  matches_iff check_22c08332ab1d_32 e cs
example : tests check_22c08332ab1d_32 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《杭州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900b22afd284a
原文节选
第三十九条（节选）　鼓励农村集体经济组织及其成员采取自营、出租、入股、合作等方式盘活利用闲置宅基地和闲置农村住房，发展休闲农业、乡村旅游、餐饮民宿、文化体验、电子商务等乡村产业。
政策表述与事项
-/
def check_b5495c42a799_39 : Rule := ⟨"", [.encourage], .none, "农村集体经济组织及其成员采取自营、出租、入股、合作等方式盘活利用闲置宅基地和闲置农村住房，发展休闲农业、乡村旅游、餐饮民宿、文化体验、电子商务等乡村产业"⟩
theorem rule_b5495c42a799_39 (e : Evidence) (cs : List Claim) :
    review check_b5495c42a799_39 e cs = .matchesText ↔ applies check_b5495c42a799_39 e cs :=
  matches_iff check_b5495c42a799_39 e cs
example : tests check_b5495c42a799_39 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《杭州市交通建设工程监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944a92fb2f7886
原文节选
第五条（节选）　鼓励在交通工程建设活动中加强科学技术研究，运用高新技术和先进管理方式，降低能源、土地等资源消耗，保护环境，提高资源利用效率和管理水平。
政策表述与事项
-/
def check_80fadcb6927e_5 : Rule := ⟨"", [.encourage], .none, "在交通工程建设活动中加强科学技术研究，运用高新技术和先进管理方式，降低能源、土地等资源消耗，保护环境，提高资源利用效率和管理水平"⟩
theorem rule_80fadcb6927e_5 (e : Evidence) (cs : List Claim) :
    review check_80fadcb6927e_5 e cs = .matchesText ↔ applies check_80fadcb6927e_5 e cs :=
  matches_iff check_80fadcb6927e_5 e cs
example : tests check_80fadcb6927e_5 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《杭州市会展业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d981670de
原文节选
第十四条（节选）　支持和鼓励会展企业通过专利申请、商标注册等方式，保护和开发利用会展名称、标志、商誉等无形资产。
政策表述与事项
-/
def check_4334ea68a10f_14 : Rule := ⟨"", [.support, .encourage], .none, "会展企业通过专利申请、商标注册等方式，保护和开发利用会展名称、标志、商誉等无形资产"⟩
theorem rule_4334ea68a10f_14 (e : Evidence) (cs : List Claim) :
    review check_4334ea68a10f_14 e cs = .matchesText ↔ applies check_4334ea68a10f_14 e cs :=
  matches_iff check_4334ea68a10f_14 e cs
example : tests check_4334ea68a10f_14 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《杭州市会展业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d981670de
原文节选
第十八条（节选）　市人民政府鼓励和引导会展企业运用云计算、大数据、物联网、移动互联网等现代信息技术开展服务与管理创新，发展新兴会展业态。
政策表述与事项
-/
def check_4334ea68a10f_18 : Rule := ⟨"市人民政府", [.encourage, .guide], .none, "会展企业运用云计算、大数据、物联网、移动互联网等现代信息技术开展服务与管理创新，发展新兴会展业态"⟩
theorem rule_4334ea68a10f_18 (e : Evidence) (cs : List Claim) :
    review check_4334ea68a10f_18 e cs = .matchesText ↔ applies check_4334ea68a10f_18 e cs :=
  matches_iff check_4334ea68a10f_18 e cs
example : tests check_4334ea68a10f_18 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《杭州市促进具身智能机器人产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdb255083187
原文节选
第十三条（节选）　支持开展具身智能模型的研发和应用，推动通用基础模型和垂直应用模型协同适配演进，提高具身智能模型的可靠性、稳定性、安全性、可解释性和泛化性。
政策表述与事项
-/
def check_abe2750c26eb_13 : Rule := ⟨"", [.support], .none, "开展具身智能模型的研发和应用，推动通用基础模型和垂直应用模型协同适配演进，提高具身智能模型的可靠性、稳定性、安全性、可解释性和泛化性"⟩
theorem rule_abe2750c26eb_13 (e : Evidence) (cs : List Claim) :
    review check_abe2750c26eb_13 e cs = .matchesText ↔ applies check_abe2750c26eb_13 e cs :=
  matches_iff check_abe2750c26eb_13 e cs
example : tests check_abe2750c26eb_13 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《杭州市促进具身智能机器人产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdb255083187
原文节选
第十四条（节选）　支持开展具身智能机器人核心元器件、零部件、新材料的研制和应用，增强软硬件协同适配能力，提升具身智能机器人的整机研发制造水平。
政策表述与事项
-/
def check_abe2750c26eb_14 : Rule := ⟨"", [.support], .none, "开展具身智能机器人核心元器件、零部件、新材料的研制和应用，增强软硬件协同适配能力，提升具身智能机器人的整机研发制造水平"⟩
theorem rule_abe2750c26eb_14 (e : Evidence) (cs : List Claim) :
    review check_abe2750c26eb_14 e cs = .matchesText ↔ applies check_abe2750c26eb_14 e cs :=
  matches_iff check_abe2750c26eb_14 e cs
example : tests check_abe2750c26eb_14 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《杭州市促进具身智能机器人产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdb255083187
原文节选
第十七条（节选）　鼓励和支持社会资本建立科技成果转化专业服务机构，提供交易代理、价值评估、人才培训、创业孵化等全方位科技成果转化服务。
政策表述与事项
-/
def check_abe2750c26eb_17 : Rule := ⟨"", [.encourage, .support], .none, "社会资本建立科技成果转化专业服务机构，提供交易代理、价值评估、人才培训、创业孵化等全方位科技成果转化服务"⟩
theorem rule_abe2750c26eb_17 (e : Evidence) (cs : List Claim) :
    review check_abe2750c26eb_17 e cs = .matchesText ↔ applies check_abe2750c26eb_17 e cs :=
  matches_iff check_abe2750c26eb_17 e cs
example : tests check_abe2750c26eb_17 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《杭州市促进具身智能机器人产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdb255083187
原文节选
第二十四条（节选）　支持建设具身智能机器人检测检验平台，向市场提供标准化测试、检测检验和认证等服务。
政策表述与事项
-/
def check_abe2750c26eb_24 : Rule := ⟨"", [.support], .none, "建设具身智能机器人检测检验平台，向市场提供标准化测试、检测检验和认证等服务"⟩
theorem rule_abe2750c26eb_24 (e : Evidence) (cs : List Claim) :
    review check_abe2750c26eb_24 e cs = .matchesText ↔ applies check_abe2750c26eb_24 e cs :=
  matches_iff check_abe2750c26eb_24 e cs
example : tests check_abe2750c26eb_24 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《杭州市促进具身智能机器人产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdb255083187
原文节选
第三十二条（节选）　鼓励保险机构按照国家规定开发适应具身智能机器人产业特点的保险产品和服务，探索面向具身智能机器人研发、生产、销售、应用全过程的市场化风险共担机制。
政策表述与事项
-/
def check_abe2750c26eb_32 : Rule := ⟨"", [.encourage], .none, "保险机构按照国家规定开发适应具身智能机器人产业特点的保险产品和服务，探索面向具身智能机器人研发、生产、销售、应用全过程的市场化风险共担机制"⟩
theorem rule_abe2750c26eb_32 (e : Evidence) (cs : List Claim) :
    review check_abe2750c26eb_32 e cs = .matchesText ↔ applies check_abe2750c26eb_32 e cs :=
  matches_iff check_abe2750c26eb_32 e cs
example : tests check_abe2750c26eb_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《杭州市促进具身智能机器人产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdb255083187
原文节选
第三十四条（节选）　鼓励在本市举办具身智能机器人国际学术论坛、专业展会及创新赛事，构建全球产业合作与技术对接平台，加速技术迭代与场景落地。
政策表述与事项
-/
def check_abe2750c26eb_34 : Rule := ⟨"", [.encourage], .none, "在本市举办具身智能机器人国际学术论坛、专业展会及创新赛事，构建全球产业合作与技术对接平台，加速技术迭代与场景落地"⟩
theorem rule_abe2750c26eb_34 (e : Evidence) (cs : List Claim) :
    review check_abe2750c26eb_34 e cs = .matchesText ↔ applies check_abe2750c26eb_34 e cs :=
  matches_iff check_abe2750c26eb_34 e cs
example : tests check_abe2750c26eb_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《杭州市促进具身智能机器人产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdb255083187
原文节选
第四十六条（节选）　鼓励对在本市生产、销售、应用的具身智能机器人进行编码，建立产品追溯系统，记录生产、销售、维护、报废等全生命周期信息。
政策表述与事项
-/
def check_abe2750c26eb_46 : Rule := ⟨"", [.encourage], .none, "对在本市生产、销售、应用的具身智能机器人进行编码，建立产品追溯系统，记录生产、销售、维护、报废等全生命周期信息"⟩
theorem rule_abe2750c26eb_46 (e : Evidence) (cs : List Claim) :
    review check_abe2750c26eb_46 e cs = .matchesText ↔ applies check_abe2750c26eb_46 e cs :=
  matches_iff check_abe2750c26eb_46 e cs
example : tests check_abe2750c26eb_46 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《杭州市全民健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b91f19ffe50b8
原文节选
第二十二条（节选）　鼓励发展商业健康保险，满足人民群众多样化健康保障需求。
政策表述与事项
-/
def check_f7979d994ea1_22 : Rule := ⟨"", [.encourage], .none, "发展商业健康保险，满足人民群众多样化健康保障需求"⟩
theorem rule_f7979d994ea1_22 (e : Evidence) (cs : List Claim) :
    review check_f7979d994ea1_22 e cs = .matchesText ↔ applies check_f7979d994ea1_22 e cs :=
  matches_iff check_f7979d994ea1_22 e cs
example : tests check_f7979d994ea1_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《杭州市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5300475b632c
原文节选
第二十八条（节选）　鼓励农村公路养护方式创新，提高农村公路养护质量，推进农村公路养护市场化、专业化、机械化。
政策表述与事项
-/
def check_70255d153d62_28 : Rule := ⟨"", [.encourage], .none, "农村公路养护方式创新，提高农村公路养护质量，推进农村公路养护市场化、专业化、机械化"⟩
theorem rule_70255d153d62_28 (e : Evidence) (cs : List Claim) :
    review check_70255d153d62_28 e cs = .matchesText ↔ applies check_70255d153d62_28 e cs :=
  matches_iff check_70255d153d62_28 e cs
example : tests check_70255d153d62_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《杭州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebafbc0e37306
原文节选
第十条（节选）　鼓励采用先进的科学技术，增强城乡规划的科学性，提高城乡规划实施及监督管理的效能。
政策表述与事项
-/
def check_6e1d1f706004_10 : Rule := ⟨"", [.encourage], .none, "采用先进的科学技术，增强城乡规划的科学性，提高城乡规划实施及监督管理的效能"⟩
theorem rule_6e1d1f706004_10 (e : Evidence) (cs : List Claim) :
    review check_6e1d1f706004_10 e cs = .matchesText ↔ applies check_6e1d1f706004_10 e cs :=
  matches_iff check_6e1d1f706004_10 e cs
example : tests check_6e1d1f706004_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《杭州市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900ad00fe280e
原文节选
第八条（节选）　鼓励企业和社会组织参与制定和采用相关领域的国际标准，提高生产、流通和服务领域的标准化水平。
政策表述与事项
-/
def check_b7fbb9fe4361_8 : Rule := ⟨"", [.encourage], .none, "企业和社会组织参与制定和采用相关领域的国际标准，提高生产、流通和服务领域的标准化水平"⟩
theorem rule_b7fbb9fe4361_8 (e : Evidence) (cs : List Claim) :
    review check_b7fbb9fe4361_8 e cs = .matchesText ↔ applies check_b7fbb9fe4361_8 e cs :=
  matches_iff check_b7fbb9fe4361_8 e cs
example : tests check_b7fbb9fe4361_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《杭州市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900ad00fe280e
原文节选
第四十四条（节选）　鼓励开展外语教学和外语志愿服务，提高居民对外交流能力。
政策表述与事项
-/
def check_b7fbb9fe4361_44 : Rule := ⟨"", [.encourage], .none, "开展外语教学和外语志愿服务，提高居民对外交流能力"⟩
theorem rule_b7fbb9fe4361_44 (e : Evidence) (cs : List Claim) :
    review check_b7fbb9fe4361_44 e cs = .matchesText ↔ applies check_b7fbb9fe4361_44 e cs :=
  matches_iff check_b7fbb9fe4361_44 e cs
example : tests check_b7fbb9fe4361_44 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《杭州市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900ad00fe280e
原文节选
第四十七条（节选）　市人民政府鼓励以社会力量为主体的城市国际交流合作，拓展民间对外交往。
政策表述与事项
-/
def check_b7fbb9fe4361_47 : Rule := ⟨"市人民政府", [.encourage], .none, "以社会力量为主体的城市国际交流合作，拓展民间对外交往"⟩
theorem rule_b7fbb9fe4361_47 (e : Evidence) (cs : List Claim) :
    review check_b7fbb9fe4361_47 e cs = .matchesText ↔ applies check_b7fbb9fe4361_47 e cs :=
  matches_iff check_b7fbb9fe4361_47 e cs
example : tests check_b7fbb9fe4361_47 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《杭州市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900ad00fe280e
原文节选
第五十六条（节选）　鼓励和支持区、县（市）人民政府和有关部门承担国家、省改革试点任务，推动科技、人才、金融、教育、医疗和文化等领域国际合作。
政策表述与事项
-/
def check_b7fbb9fe4361_56 : Rule := ⟨"", [.encourage, .support], .none, "区、县（市）人民政府和有关部门承担国家、省改革试点任务，推动科技、人才、金融、教育、医疗和文化等领域国际合作"⟩
theorem rule_b7fbb9fe4361_56 (e : Evidence) (cs : List Claim) :
    review check_b7fbb9fe4361_56 e cs = .matchesText ↔ applies check_b7fbb9fe4361_56 e cs :=
  matches_iff check_b7fbb9fe4361_56 e cs
example : tests check_b7fbb9fe4361_56 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《杭州市学前教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecb16e2c6d
原文节选
第二十五条（节选）　鼓励学前教育机构按照有关规定参加学生意外伤害校方责任保险，所需费用在学前教育机构公用经费中列支。
政策表述与事项
-/
def check_6414920be96c_25 : Rule := ⟨"", [.encourage], .none, "学前教育机构按照有关规定参加学生意外伤害校方责任保险，所需费用在学前教育机构公用经费中列支"⟩
theorem rule_6414920be96c_25 (e : Evidence) (cs : List Claim) :
    review check_6414920be96c_25 e cs = .matchesText ↔ applies check_6414920be96c_25 e cs :=
  matches_iff check_6414920be96c_25 e cs
example : tests check_6414920be96c_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《杭州市安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda2422d5e
原文节选
第三十八条（节选）　鼓励居民委员会、村民委员会配备安全生产协管员，配合和协助负有安全生产监督管理职责的部门和乡（镇）人民政府、街道办事处开展安全生产监督检查。
政策表述与事项
-/
def check_818fff0eb814_38 : Rule := ⟨"", [.encourage], .none, "居民委员会、村民委员会配备安全生产协管员，配合和协助负有安全生产监督管理职责的部门和乡（镇）人民政府、街道办事处开展安全生产监督检查"⟩
theorem rule_818fff0eb814_38 (e : Evidence) (cs : List Claim) :
    review check_818fff0eb814_38 e cs = .matchesText ↔ applies check_818fff0eb814_38 e cs :=
  matches_iff check_818fff0eb814_38 e cs
example : tests check_818fff0eb814_38 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《杭州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe87790705b
原文节选
第三十四条（节选）　鼓励巡游出租车经营者建设巡游出租车信息服务平台，提供电话召车、网络召车等巡游出租车电召服务。
政策表述与事项
-/
def check_4aceeae286f2_34 : Rule := ⟨"", [.encourage], .none, "巡游出租车经营者建设巡游出租车信息服务平台，提供电话召车、网络召车等巡游出租车电召服务"⟩
theorem rule_4aceeae286f2_34 (e : Evidence) (cs : List Claim) :
    review check_4aceeae286f2_34 e cs = .matchesText ↔ applies check_4aceeae286f2_34 e cs :=
  matches_iff check_4aceeae286f2_34 e cs
example : tests check_4aceeae286f2_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《杭州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe87790705b
原文节选
第五十六条（节选）　本市鼓励私人小客车合乘规范发展，具体办法由市交通运输行政主管部门制定。
政策表述与事项
-/
def check_4aceeae286f2_56 : Rule := ⟨"本市", [.encourage], .none, "私人小客车合乘规范发展，具体办法由市交通运输行政主管部门制定"⟩
theorem rule_4aceeae286f2_56 (e : Evidence) (cs : List Claim) :
    review check_4aceeae286f2_56 e cs = .matchesText ↔ applies check_4aceeae286f2_56 e cs :=
  matches_iff check_4aceeae286f2_56 e cs
example : tests check_4aceeae286f2_56 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《杭州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080817355b387017356f7360906cf
原文节选
第四条（节选）　倡导老年人建立文明、健康、积极、合理的养老消费方式。
政策表述与事项
-/
def check_c8036594617d_4 : Rule := ⟨"", [.advocate], .none, "老年人建立文明、健康、积极、合理的养老消费方式"⟩
theorem rule_c8036594617d_4 (e : Evidence) (cs : List Claim) :
    review check_c8036594617d_4 e cs = .matchesText ↔ applies check_c8036594617d_4 e cs :=
  matches_iff check_c8036594617d_4 e cs
example : tests check_c8036594617d_4 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《杭州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080817355b387017356f7360906cf
原文节选
第二十四条（节选）　鼓励医疗机构、医养结合机构与居家养老服务机构通过建设医养护联合体等多种方式，整合医疗、康复、养老和护理资源，为居家老年人提供治疗期住院、康复期护理、稳定期生活照料以及临终关怀一体化的医疗、养老和护理服务。
政策表述与事项
-/
def check_c8036594617d_24 : Rule := ⟨"", [.encourage], .none, "医疗机构、医养结合机构与居家养老服务机构通过建设医养护联合体等多种方式，整合医疗、康复、养老和护理资源，为居家老年人提供治疗期住院、康复期护理、稳定期生活照料以及临终关怀一体化的医疗、养老和护理服务"⟩
theorem rule_c8036594617d_24 (e : Evidence) (cs : List Claim) :
    review check_c8036594617d_24 e cs = .matchesText ↔ applies check_c8036594617d_24 e cs :=
  matches_iff check_c8036594617d_24 e cs
example : tests check_c8036594617d_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《杭州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080817355b387017356f7360906cf
原文节选
第三十二条（节选）　鼓励和支持居家养老服务机构、养老机构投保机构综合保险，市和区、县（市）人民政府对投保的居家养老服务机构、养老机构给予适当保费补贴。
政策表述与事项
-/
def check_c8036594617d_32 : Rule := ⟨"", [.encourage, .support], .none, "居家养老服务机构、养老机构投保机构综合保险，市和区、县（市）人民政府对投保的居家养老服务机构、养老机构给予适当保费补贴"⟩
theorem rule_c8036594617d_32 (e : Evidence) (cs : List Claim) :
    review check_c8036594617d_32 e cs = .matchesText ↔ applies check_c8036594617d_32 e cs :=
  matches_iff check_c8036594617d_32 e cs
example : tests check_c8036594617d_32 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《杭州市慈善促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ce59ef84453f
原文节选
第十六条（节选）　鼓励金融、商业、教育、科技、文化、医疗、体育、法律服务等机构与慈善组织合作开展慈善活动，提高慈善工作精准度与社会参与度。
政策表述与事项
-/
def check_c8125479719f_16 : Rule := ⟨"", [.encourage], .none, "金融、商业、教育、科技、文化、医疗、体育、法律服务等机构与慈善组织合作开展慈善活动，提高慈善工作精准度与社会参与度"⟩
theorem rule_c8125479719f_16 (e : Evidence) (cs : List Claim) :
    review check_c8125479719f_16 e cs = .matchesText ↔ applies check_c8125479719f_16 e cs :=
  matches_iff check_c8125479719f_16 e cs
example : tests check_c8125479719f_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《杭州市慈善促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ce59ef84453f
原文节选
第十七条（节选）　鼓励慈善行业组织按照规定开展褒扬激励活动，推动慈善行业发展。
政策表述与事项
-/
def check_c8125479719f_17 : Rule := ⟨"", [.encourage], .none, "慈善行业组织按照规定开展褒扬激励活动，推动慈善行业发展"⟩
theorem rule_c8125479719f_17 (e : Evidence) (cs : List Claim) :
    review check_c8125479719f_17 e cs = .matchesText ↔ applies check_c8125479719f_17 e cs :=
  matches_iff check_c8125479719f_17 e cs
example : tests check_c8125479719f_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《杭州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c87d4e68705f
原文节选
第九条（节选）　鼓励开展房屋使用安全技术研究和先进技术推广应用，探索建立房屋养老金、房屋保险等多种形式相结合的房屋使用安全风险管控机制，提高房屋使用安全管理水平。
政策表述与事项
-/
def check_f55caa1537d5_9 : Rule := ⟨"", [.encourage], .none, "开展房屋使用安全技术研究和先进技术推广应用，探索建立房屋养老金、房屋保险等多种形式相结合的房屋使用安全风险管控机制，提高房屋使用安全管理水平"⟩
theorem rule_f55caa1537d5_9 (e : Evidence) (cs : List Claim) :
    review check_f55caa1537d5_9 e cs = .matchesText ↔ applies check_f55caa1537d5_9 e cs :=
  matches_iff check_f55caa1537d5_9 e cs
example : tests check_f55caa1537d5_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《杭州市数字贸易促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cabed9d319b
原文节选
第十二条（节选）　支持市场主体依照《杭州市跨境电子商务促进条例》等的规定开展跨境电子商务活动，加强跨境电子商务领域对外合作。
政策表述与事项
-/
def check_eb661f87f076_12 : Rule := ⟨"", [.support], .none, "市场主体依照《杭州市跨境电子商务促进条例》等的规定开展跨境电子商务活动，加强跨境电子商务领域对外合作"⟩
theorem rule_eb661f87f076_12 (e : Evidence) (cs : List Claim) :
    review check_eb661f87f076_12 e cs = .matchesText ↔ applies check_eb661f87f076_12 e cs :=
  matches_iff check_eb661f87f076_12 e cs
example : tests check_eb661f87f076_12 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《杭州市数字贸易促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cabed9d319b
原文节选
第二十四条（节选）　支持培育数字信任生态体系，依法推进数字身份认证、软件实名认证、数据产地标签识别等，提高数字贸易流程透明度与标的可追溯性。
政策表述与事项
-/
def check_eb661f87f076_24 : Rule := ⟨"", [.support], .none, "培育数字信任生态体系，依法推进数字身份认证、软件实名认证、数据产地标签识别等，提高数字贸易流程透明度与标的可追溯性"⟩
theorem rule_eb661f87f076_24 (e : Evidence) (cs : List Claim) :
    review check_eb661f87f076_24 e cs = .matchesText ↔ applies check_eb661f87f076_24 e cs :=
  matches_iff check_eb661f87f076_24 e cs
example : tests check_eb661f87f076_24 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《杭州市数字贸易促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cabed9d319b
原文节选
第三十六条（节选）　鼓励和引导社会资本参与数字贸易重点领域发展以及数字贸易市场主体培育。
政策表述与事项
-/
def check_eb661f87f076_36 : Rule := ⟨"", [.encourage, .guide], .none, "社会资本参与数字贸易重点领域发展以及数字贸易市场主体培育"⟩
theorem rule_eb661f87f076_36 (e : Evidence) (cs : List Claim) :
    review check_eb661f87f076_36 e cs = .matchesText ↔ applies check_eb661f87f076_36 e cs :=
  matches_iff check_eb661f87f076_36 e cs
example : tests check_eb661f87f076_36 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《杭州市数据流通交易促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944a53f2c10bf0
原文节选
第六条（节选）　支持市场主体依法成立行业组织，加强行业自律建设，促进行业规范、健康发展，探索建立行业创新机制。
政策表述与事项
-/
def check_920313a43a78_6 : Rule := ⟨"", [.support], .none, "市场主体依法成立行业组织，加强行业自律建设，促进行业规范、健康发展，探索建立行业创新机制"⟩
theorem rule_920313a43a78_6 (e : Evidence) (cs : List Claim) :
    review check_920313a43a78_6 e cs = .matchesText ↔ applies check_920313a43a78_6 e cs :=
  matches_iff check_920313a43a78_6 e cs
example : tests check_920313a43a78_6 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《杭州市数据流通交易促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944a53f2c10bf0
原文节选
第七条（节选）　支持跨区域合作，推动实现长三角、长江经济带、运河保护带等区域数据基础设施互通、数据汇聚融通、场景应用协同。
政策表述与事项
-/
def check_920313a43a78_7 : Rule := ⟨"", [.support], .none, "跨区域合作，推动实现长三角、长江经济带、运河保护带等区域数据基础设施互通、数据汇聚融通、场景应用协同"⟩
theorem rule_920313a43a78_7 (e : Evidence) (cs : List Claim) :
    review check_920313a43a78_7 e cs = .matchesText ↔ applies check_920313a43a78_7 e cs :=
  matches_iff check_920313a43a78_7 e cs
example : tests check_920313a43a78_7 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《杭州市数据流通交易促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944a53f2c10bf0
原文节选
第二十三条（节选）　支持第三方服务机构按照资产评估准则等规定开展数据资产评估，探索评估报告在融资、交易、信息披露等环节的多种应用方式。
政策表述与事项
-/
def check_920313a43a78_23 : Rule := ⟨"", [.support], .none, "第三方服务机构按照资产评估准则等规定开展数据资产评估，探索评估报告在融资、交易、信息披露等环节的多种应用方式"⟩
theorem rule_920313a43a78_23 (e : Evidence) (cs : List Claim) :
    review check_920313a43a78_23 e cs = .matchesText ↔ applies check_920313a43a78_23 e cs :=
  matches_iff check_920313a43a78_23 e cs
example : tests check_920313a43a78_23 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《杭州市数据流通交易促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944a53f2c10bf0
原文节选
第二十四条（节选）　支持市场主体按照企业会计准则等规定，根据数据资源的持有目的、形成方式、业务模式，以及与数据资源有关经济利益的预期消耗方式等，对数据交易等相关事项进行会计确认、计量和报告。
政策表述与事项
-/
def check_920313a43a78_24 : Rule := ⟨"", [.support], .none, "市场主体按照企业会计准则等规定，根据数据资源的持有目的、形成方式、业务模式，以及与数据资源有关经济利益的预期消耗方式等，对数据交易等相关事项进行会计确认、计量和报告"⟩
theorem rule_920313a43a78_24 (e : Evidence) (cs : List Claim) :
    review check_920313a43a78_24 e cs = .matchesText ↔ applies check_920313a43a78_24 e cs :=
  matches_iff check_920313a43a78_24 e cs
example : tests check_920313a43a78_24 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《杭州市数据流通交易促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944a53f2c10bf0
原文节选
第二十九条（节选）　鼓励市场主体依法开发利用数据资源，融合多源数据打造典型应用场景。
政策表述与事项
-/
def check_920313a43a78_29 : Rule := ⟨"", [.encourage], .none, "市场主体依法开发利用数据资源，融合多源数据打造典型应用场景"⟩
theorem rule_920313a43a78_29 (e : Evidence) (cs : List Claim) :
    review check_920313a43a78_29 e cs = .matchesText ↔ applies check_920313a43a78_29 e cs :=
  matches_iff check_920313a43a78_29 e cs
example : tests check_920313a43a78_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《杭州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5fe61cd32456
原文节选
第十七条（节选）　鼓励公民为需要急救的人员拨打急救电话，并提供必要帮助。
政策表述与事项
-/
def check_6f77528500ac_17 : Rule := ⟨"", [.encourage], .none, "公民为需要急救的人员拨打急救电话，并提供必要帮助"⟩
theorem rule_6f77528500ac_17 (e : Evidence) (cs : List Claim) :
    review check_6f77528500ac_17 e cs = .matchesText ↔ applies check_6f77528500ac_17 e cs :=
  matches_iff check_6f77528500ac_17 e cs
example : tests check_6f77528500ac_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《杭州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5fe61cd32456
原文节选
第十八条（节选）　鼓励和支持扶老、助残、救孤、济困、助学、赈灾、医疗救助等慈善公益活动，依法保护慈善活动当事人的合法权益。
政策表述与事项
-/
def check_6f77528500ac_18 : Rule := ⟨"", [.encourage, .support], .none, "扶老、助残、救孤、济困、助学、赈灾、医疗救助等慈善公益活动，依法保护慈善活动当事人的合法权益"⟩
theorem rule_6f77528500ac_18 (e : Evidence) (cs : List Claim) :
    review check_6f77528500ac_18 e cs = .matchesText ↔ applies check_6f77528500ac_18 e cs :=
  matches_iff check_6f77528500ac_18 e cs
example : tests check_6f77528500ac_18 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《杭州市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd62273e65
原文节选
第二十二条（节选）　鼓励、引导社会资本和社会力量参与旅游公共服务体系建设。
政策表述与事项
-/
def check_03816d55ea45_22 : Rule := ⟨"", [.encourage, .guide], .none, "社会资本和社会力量参与旅游公共服务体系建设"⟩
theorem rule_03816d55ea45_22 (e : Evidence) (cs : List Claim) :
    review check_03816d55ea45_22 e cs = .matchesText ↔ applies check_03816d55ea45_22 e cs :=
  matches_iff check_03816d55ea45_22 e cs
example : tests check_03816d55ea45_22 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《杭州市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd62273e65
原文节选
第四十条（节选）　鼓励旅游经营者实行服务质量标准化管理，按照有关规定取得服务质量等级或者称号。
政策表述与事项
-/
def check_03816d55ea45_40 : Rule := ⟨"", [.encourage], .none, "旅游经营者实行服务质量标准化管理，按照有关规定取得服务质量等级或者称号"⟩
theorem rule_03816d55ea45_40 (e : Evidence) (cs : List Claim) :
    review check_03816d55ea45_40 e cs = .matchesText ↔ applies check_03816d55ea45_40 e cs :=
  matches_iff check_03816d55ea45_40 e cs
example : tests check_03816d55ea45_40 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《杭州市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd62273e65
原文节选
第五十二条（节选）　鼓励旅游经营者发展旅游电子商务，实现信息查询、预定、支付和评价等在线服务。
政策表述与事项
-/
def check_03816d55ea45_52 : Rule := ⟨"", [.encourage], .none, "旅游经营者发展旅游电子商务，实现信息查询、预定、支付和评价等在线服务"⟩
theorem rule_03816d55ea45_52 (e : Evidence) (cs : List Claim) :
    review check_03816d55ea45_52 e cs = .matchesText ↔ applies check_03816d55ea45_52 e cs :=
  matches_iff check_03816d55ea45_52 e cs
example : tests check_03816d55ea45_52 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《杭州市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd62273e65
原文节选
第五十六条（节选）　鼓励旅游经营者注册旅游服务类商标，维护自身的合法权益，提升服务质量。
政策表述与事项
-/
def check_03816d55ea45_56 : Rule := ⟨"", [.encourage], .none, "旅游经营者注册旅游服务类商标，维护自身的合法权益，提升服务质量"⟩
theorem rule_03816d55ea45_56 (e : Evidence) (cs : List Claim) :
    review check_03816d55ea45_56 e cs = .matchesText ↔ applies check_03816d55ea45_56 e cs :=
  matches_iff check_03816d55ea45_56 e cs
example : tests check_03816d55ea45_56 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《杭州市智能网联车辆测试与应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cb63eb53200
原文节选
第二十二条（节选）　鼓励保险机构开发智能网联车辆保险产品，为智能网联车辆测试主体、应用主体提供保险服务。
政策表述与事项
-/
def check_c16ee67cd9bd_22 : Rule := ⟨"", [.encourage], .none, "保险机构开发智能网联车辆保险产品，为智能网联车辆测试主体、应用主体提供保险服务"⟩
theorem rule_c16ee67cd9bd_22 (e : Evidence) (cs : List Claim) :
    review check_c16ee67cd9bd_22 e cs = .matchesText ↔ applies check_c16ee67cd9bd_22 e cs :=
  matches_iff check_c16ee67cd9bd_22 e cs
example : tests check_c16ee67cd9bd_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《杭州市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd6b9b3e6d
原文节选
第九条（节选）　鼓励工会、共产主义青年团、妇女联合会、残疾人联合会等社会组织和高等院校利用自身资源，为职工、未成年人、妇女、残疾人等群体无偿提供法律服务。
政策表述与事项
-/
def check_d8f27f9cc890_9 : Rule := ⟨"", [.encourage], .none, "工会、共产主义青年团、妇女联合会、残疾人联合会等社会组织和高等院校利用自身资源，为职工、未成年人、妇女、残疾人等群体无偿提供法律服务"⟩
theorem rule_d8f27f9cc890_9 (e : Evidence) (cs : List Claim) :
    review check_d8f27f9cc890_9 e cs = .matchesText ↔ applies check_d8f27f9cc890_9 e cs :=
  matches_iff check_d8f27f9cc890_9 e cs
example : tests check_d8f27f9cc890_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《杭州市淳安特别生态功能区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017bbdfa6cb05ac5
原文节选
第六条（节选）　支持淳安特别生态功能区探索拓展政府主导、企业和社会各界参与、可持续的生态产品价值实现路径，建立健全绿水青山转化为金山银山的政策制度。
政策表述与事项
-/
def check_a1529ebaba4b_6 : Rule := ⟨"", [.support], .none, "淳安特别生态功能区探索拓展政府主导、企业和社会各界参与、可持续的生态产品价值实现路径，建立健全绿水青山转化为金山银山的政策制度"⟩
theorem rule_a1529ebaba4b_6 (e : Evidence) (cs : List Claim) :
    review check_a1529ebaba4b_6 e cs = .matchesText ↔ applies check_a1529ebaba4b_6 e cs :=
  matches_iff check_a1529ebaba4b_6 e cs
example : tests check_a1529ebaba4b_6 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《杭州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e593b1604e91
原文节选
第二十一条（节选）　鼓励在保护和发挥湿地生态功能的基础上，根据湿地资源的不同功能定位和自然特性，开展生态体验、生态旅游、生态农业、科研监测、教育宣传等活动，对湿地进行合理利用。
政策表述与事项
-/
def check_c2bb5514f5c1_21 : Rule := ⟨"", [.encourage], .none, "在保护和发挥湿地生态功能的基础上，根据湿地资源的不同功能定位和自然特性，开展生态体验、生态旅游、生态农业、科研监测、教育宣传等活动，对湿地进行合理利用"⟩
theorem rule_c2bb5514f5c1_21 (e : Evidence) (cs : List Claim) :
    review check_c2bb5514f5c1_21 e cs = .matchesText ↔ applies check_c2bb5514f5c1_21 e cs :=
  matches_iff check_c2bb5514f5c1_21 e cs
example : tests check_c2bb5514f5c1_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《杭州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de150fa0e2d1e
原文节选
第四条（节选）　鼓励燃气经营者运用人工智能等数字化新技术，提高燃气安全运营能力，提升燃气服务水平。
政策表述与事项
-/
def check_3538b5e4481e_4 : Rule := ⟨"", [.encourage], .none, "燃气经营者运用人工智能等数字化新技术，提高燃气安全运营能力，提升燃气服务水平"⟩
theorem rule_3538b5e4481e_4 (e : Evidence) (cs : List Claim) :
    review check_3538b5e4481e_4 e cs = .matchesText ↔ applies check_3538b5e4481e_4 e cs :=
  matches_iff check_3538b5e4481e_4 e cs
example : tests check_3538b5e4481e_4 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《杭州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09
原文节选
第四条（节选）　鼓励积极运用数字化等新技术、新方法，发挥公共数据平台作用，提升物业管理质量和服务水平。
政策表述与事项
-/
def check_2b7f3803d975_4 : Rule := ⟨"", [.encourage], .none, "积极运用数字化等新技术、新方法，发挥公共数据平台作用，提升物业管理质量和服务水平"⟩
theorem rule_2b7f3803d975_4 (e : Evidence) (cs : List Claim) :
    review check_2b7f3803d975_4 e cs = .matchesText ↔ applies check_2b7f3803d975_4 e cs :=
  matches_iff check_2b7f3803d975_4 e cs
example : tests check_2b7f3803d975_4 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《杭州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09
原文节选
第三十五条（节选）　鼓励业主委员会编制业主大会、业主委员会年度运行经费预算，提前报请业主大会审议决定。
政策表述与事项
-/
def check_2b7f3803d975_35 : Rule := ⟨"", [.encourage], .none, "业主委员会编制业主大会、业主委员会年度运行经费预算，提前报请业主大会审议决定"⟩
theorem rule_2b7f3803d975_35 (e : Evidence) (cs : List Claim) :
    review check_2b7f3803d975_35 e cs = .matchesText ↔ applies check_2b7f3803d975_35 e cs :=
  matches_iff check_2b7f3803d975_35 e cs
example : tests check_2b7f3803d975_35 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《杭州市生态文明之都建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e027055609e6
原文节选
第六条（节选）　鼓励和支持企业事业单位、基层群众性自治组织依法将生态文明建设内容纳入管理制度、村规民约等，参与生态文明建设宣传。
政策表述与事项
-/
def check_f0b4232fc984_6 : Rule := ⟨"", [.encourage, .support], .none, "企业事业单位、基层群众性自治组织依法将生态文明建设内容纳入管理制度、村规民约等，参与生态文明建设宣传"⟩
theorem rule_f0b4232fc984_6 (e : Evidence) (cs : List Claim) :
    review check_f0b4232fc984_6 e cs = .matchesText ↔ applies check_f0b4232fc984_6 e cs :=
  matches_iff check_f0b4232fc984_6 e cs
example : tests check_f0b4232fc984_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《杭州市生态文明之都建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e027055609e6
原文节选
第二十五条（节选）　鼓励、引导农产品生产者申请使用绿色食品标志、开展有机产品认证。
政策表述与事项
-/
def check_f0b4232fc984_25 : Rule := ⟨"", [.encourage, .guide], .none, "农产品生产者申请使用绿色食品标志、开展有机产品认证"⟩
theorem rule_f0b4232fc984_25 (e : Evidence) (cs : List Claim) :
    review check_f0b4232fc984_25 e cs = .matchesText ↔ applies check_f0b4232fc984_25 e cs :=
  matches_iff check_f0b4232fc984_25 e cs
example : tests check_f0b4232fc984_25 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《杭州市生态文明之都建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e027055609e6
原文节选
第二十九条（节选）　支持淳安特别生态功能区等地区开展生态产品价值实现制度改革试点，推进生态产品价值核算结果的应用，探索碳汇、水资源、优质农产品等价值转化路径，推进绿色共同富裕。
政策表述与事项
-/
def check_f0b4232fc984_29 : Rule := ⟨"", [.support], .none, "淳安特别生态功能区等地区开展生态产品价值实现制度改革试点，推进生态产品价值核算结果的应用，探索碳汇、水资源、优质农产品等价值转化路径，推进绿色共同富裕"⟩
theorem rule_f0b4232fc984_29 (e : Evidence) (cs : List Claim) :
    review check_f0b4232fc984_29 e cs = .matchesText ↔ applies check_f0b4232fc984_29 e cs :=
  matches_iff check_f0b4232fc984_29 e cs
example : tests check_f0b4232fc984_29 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《杭州市生态文明之都建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e027055609e6
原文节选
第六十五条（节选）　鼓励建设碳普惠应用场景，探索碳积分制度和碳普惠减排机制，强化低碳行为激励。
政策表述与事项
-/
def check_f0b4232fc984_65 : Rule := ⟨"", [.encourage], .none, "建设碳普惠应用场景，探索碳积分制度和碳普惠减排机制，强化低碳行为激励"⟩
theorem rule_f0b4232fc984_65 (e : Evidence) (cs : List Claim) :
    review check_f0b4232fc984_65 e cs = .matchesText ↔ applies check_f0b4232fc984_65 e cs :=
  matches_iff check_f0b4232fc984_65 e cs
example : tests check_f0b4232fc984_65 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《杭州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bb405d84b28
原文节选
第五十三条（节选）　鼓励各类慈善、环保人士和社会公益组织，参与生活垃圾分类、回收利用、无害化处理。
政策表述与事项
-/
def check_29d522835563_53 : Rule := ⟨"", [.encourage], .none, "各类慈善、环保人士和社会公益组织，参与生活垃圾分类、回收利用、无害化处理"⟩
theorem rule_29d522835563_53 (e : Evidence) (cs : List Claim) :
    review check_29d522835563_53 e cs = .matchesText ↔ applies check_29d522835563_53 e cs :=
  matches_iff check_29d522835563_53 e cs
example : tests check_29d522835563_53 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《杭州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a62ee6529b8
原文节选
第五条（节选）　鼓励电梯生产、使用、维护保养等单位和检验、检测机构采用互联网、物联网和大数据等信息技术和科学管理手段，提高电梯安全性能和安全管理水平，增强事故防范能力和应急救援能力。
政策表述与事项
-/
def check_def53be66664_5 : Rule := ⟨"", [.encourage], .none, "电梯生产、使用、维护保养等单位和检验、检测机构采用互联网、物联网和大数据等信息技术和科学管理手段，提高电梯安全性能和安全管理水平，增强事故防范能力和应急救援能力"⟩
theorem rule_def53be66664_5 (e : Evidence) (cs : List Claim) :
    review check_def53be66664_5 e cs = .matchesText ↔ applies check_def53be66664_5 e cs :=
  matches_iff check_def53be66664_5 e cs
example : tests check_def53be66664_5 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《杭州市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a7079e03835
原文节选
第九条（节选）　鼓励企业事业单位、社会组织和个人积极参与矛盾纠纷预防和多元化解工作，提供捐助或者志愿服务。
政策表述与事项
-/
def check_903ecd00d8eb_9 : Rule := ⟨"", [.encourage], .none, "企业事业单位、社会组织和个人积极参与矛盾纠纷预防和多元化解工作，提供捐助或者志愿服务"⟩
theorem rule_903ecd00d8eb_9 (e : Evidence) (cs : List Claim) :
    review check_903ecd00d8eb_9 e cs = .matchesText ↔ applies check_903ecd00d8eb_9 e cs :=
  matches_iff check_903ecd00d8eb_9 e cs
example : tests check_903ecd00d8eb_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《杭州市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a7079e03835
原文节选
第二十条（节选）　鼓励当事人就矛盾纠纷自行协商，达成和解协议。
政策表述与事项
-/
def check_903ecd00d8eb_20 : Rule := ⟨"", [.encourage], .none, "当事人就矛盾纠纷自行协商，达成和解协议"⟩
theorem rule_903ecd00d8eb_20 (e : Evidence) (cs : List Claim) :
    review check_903ecd00d8eb_20 e cs = .matchesText ↔ applies check_903ecd00d8eb_20 e cs :=
  matches_iff check_903ecd00d8eb_20 e cs
example : tests check_903ecd00d8eb_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《杭州市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a7079e03835
原文节选
第二十八条（节选）　鼓励成立具有独立法人资格的涉外商事调解组织，培育国际化、专业化的涉外商事调解员队伍和调解品牌，建立涉外商事纠纷多元化解机制。
政策表述与事项
-/
def check_903ecd00d8eb_28 : Rule := ⟨"", [.encourage], .none, "成立具有独立法人资格的涉外商事调解组织，培育国际化、专业化的涉外商事调解员队伍和调解品牌，建立涉外商事纠纷多元化解机制"⟩
theorem rule_903ecd00d8eb_28 (e : Evidence) (cs : List Claim) :
    review check_903ecd00d8eb_28 e cs = .matchesText ↔ applies check_903ecd00d8eb_28 e cs :=
  matches_iff check_903ecd00d8eb_28 e cs
example : tests check_903ecd00d8eb_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《杭州市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448fd99460a8d
原文节选
第六条（节选）　支持针对新产业、新业态、新模式，依法探索知识产权保护和促进的改革创新措施。
政策表述与事项
-/
def check_4b9eec68d12d_6 : Rule := ⟨"", [.support], .none, "针对新产业、新业态、新模式，依法探索知识产权保护和促进的改革创新措施"⟩
theorem rule_4b9eec68d12d_6 (e : Evidence) (cs : List Claim) :
    review check_4b9eec68d12d_6 e cs = .matchesText ↔ applies check_4b9eec68d12d_6 e cs :=
  matches_iff check_4b9eec68d12d_6 e cs
example : tests check_4b9eec68d12d_6 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《杭州市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448fd99460a8d
原文节选
第十一条（节选）　鼓励和支持创作开发具有本地区特色的作品及其衍生产品，推进数字创意、网络视听、数字出版、数字娱乐、线上演播等领域的著作权运用和产业高质量发展。
政策表述与事项
-/
def check_4b9eec68d12d_11 : Rule := ⟨"", [.encourage, .support], .none, "创作开发具有本地区特色的作品及其衍生产品，推进数字创意、网络视听、数字出版、数字娱乐、线上演播等领域的著作权运用和产业高质量发展"⟩
theorem rule_4b9eec68d12d_11 (e : Evidence) (cs : List Claim) :
    review check_4b9eec68d12d_11 e cs = .matchesText ↔ applies check_4b9eec68d12d_11 e cs :=
  matches_iff check_4b9eec68d12d_11 e cs
example : tests check_4b9eec68d12d_11 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《杭州市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448fd99460a8d
原文节选
第十五条（节选）　鼓励和引导企业、高等院校、科研机构等加强国际交流合作，依法开展境外知识产权布局，提升国际竞争力。
政策表述与事项
-/
def check_4b9eec68d12d_15 : Rule := ⟨"", [.encourage, .guide], .none, "企业、高等院校、科研机构等加强国际交流合作，依法开展境外知识产权布局，提升国际竞争力"⟩
theorem rule_4b9eec68d12d_15 (e : Evidence) (cs : List Claim) :
    review check_4b9eec68d12d_15 e cs = .matchesText ↔ applies check_4b9eec68d12d_15 e cs :=
  matches_iff check_4b9eec68d12d_15 e cs
example : tests check_4b9eec68d12d_15 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《杭州市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448fd99460a8d
原文节选
第二十八条（节选）　支持培育和引进知识产权检验检测和鉴定机构，推动长三角区域内知识产权检验检测和鉴定标准统一、结果互认。
政策表述与事项
-/
def check_4b9eec68d12d_28 : Rule := ⟨"", [.support], .none, "培育和引进知识产权检验检测和鉴定机构，推动长三角区域内知识产权检验检测和鉴定标准统一、结果互认"⟩
theorem rule_4b9eec68d12d_28 (e : Evidence) (cs : List Claim) :
    review check_4b9eec68d12d_28 e cs = .matchesText ↔ applies check_4b9eec68d12d_28 e cs :=
  matches_iff check_4b9eec68d12d_28 e cs
example : tests check_4b9eec68d12d_28 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《杭州市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b8b65bbb4b4f
原文节选
第八条（节选）　鼓励和支持社会各方参与社会信用建设，提高守法履约意识，弘扬诚信文化，积极参与诚信教育和信用监督活动，共同提升全社会诚信意识和信用水平。
政策表述与事项
-/
def check_0c87d3256e78_8 : Rule := ⟨"", [.encourage, .support], .none, "社会各方参与社会信用建设，提高守法履约意识，弘扬诚信文化，积极参与诚信教育和信用监督活动，共同提升全社会诚信意识和信用水平"⟩
theorem rule_0c87d3256e78_8 (e : Evidence) (cs : List Claim) :
    review check_0c87d3256e78_8 e cs = .matchesText ↔ applies check_0c87d3256e78_8 e cs :=
  matches_iff check_0c87d3256e78_8 e cs
example : tests check_0c87d3256e78_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《杭州市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b8b65bbb4b4f
原文节选
第十六条（节选）　鼓励信用主体以声明、自愿注册、自主申报等形式，向市公共信用信息平台、信用服务机构、行业协会商会以及其他企业事业单位等提供自身市场信用信息。
政策表述与事项
-/
def check_0c87d3256e78_16 : Rule := ⟨"", [.encourage], .none, "信用主体以声明、自愿注册、自主申报等形式，向市公共信用信息平台、信用服务机构、行业协会商会以及其他企业事业单位等提供自身市场信用信息"⟩
theorem rule_0c87d3256e78_16 (e : Evidence) (cs : List Claim) :
    review check_0c87d3256e78_16 e cs = .matchesText ↔ applies check_0c87d3256e78_16 e cs :=
  matches_iff check_0c87d3256e78_16 e cs
example : tests check_0c87d3256e78_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《杭州市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6a3173707
原文节选
第二十一条（节选）　鼓励境内外的组织和个人采取合资、合作或者国家允许的其他形式来本市投资，进行科学研究和技术开发。
政策表述与事项
-/
def check_36a13ff6c870_21 : Rule := ⟨"", [.encourage], .none, "境内外的组织和个人采取合资、合作或者国家允许的其他形式来本市投资，进行科学研究和技术开发"⟩
theorem rule_36a13ff6c870_21 (e : Evidence) (cs : List Claim) :
    review check_36a13ff6c870_21 e cs = .matchesText ↔ applies check_36a13ff6c870_21 e cs :=
  matches_iff check_36a13ff6c870_21 e cs
example : tests check_36a13ff6c870_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《杭州市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd5ce63e61
原文节选
第七条（节选）　鼓励公民、法人和其他组织为精神卫生工作提供志愿服务，对精神卫生工作进行捐赠。
政策表述与事项
-/
def check_75bf4d77c42c_7 : Rule := ⟨"", [.encourage], .none, "公民、法人和其他组织为精神卫生工作提供志愿服务，对精神卫生工作进行捐赠"⟩
theorem rule_75bf4d77c42c_7 (e : Evidence) (cs : List Claim) :
    review check_75bf4d77c42c_7 e cs = .matchesText ↔ applies check_75bf4d77c42c_7 e cs :=
  matches_iff check_75bf4d77c42c_7 e cs
example : tests check_75bf4d77c42c_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《杭州市跨境电子商务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128088e214a88
原文节选
第十条（节选）　鼓励跨境电子商务经营者、第三方电子商务交易平台等建立行业自律体系，发挥行业组织自治作用。
政策表述与事项
-/
def check_1397956036ca_10 : Rule := ⟨"", [.encourage], .none, "跨境电子商务经营者、第三方电子商务交易平台等建立行业自律体系，发挥行业组织自治作用"⟩
theorem rule_1397956036ca_10 (e : Evidence) (cs : List Claim) :
    review check_1397956036ca_10 e cs = .matchesText ↔ applies check_1397956036ca_10 e cs :=
  matches_iff check_1397956036ca_10 e cs
example : tests check_1397956036ca_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《杭州市跨境电子商务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128088e214a88
原文节选
第二十七条（节选）　支持银行与非银行支付机构开展业务合作，丰富跨境电子商务人民币业务产品，为跨境电子商务业务提供人民币结算服务。
政策表述与事项
-/
def check_1397956036ca_27 : Rule := ⟨"", [.support], .none, "银行与非银行支付机构开展业务合作，丰富跨境电子商务人民币业务产品，为跨境电子商务业务提供人民币结算服务"⟩
theorem rule_1397956036ca_27 (e : Evidence) (cs : List Claim) :
    review check_1397956036ca_27 e cs = .matchesText ↔ applies check_1397956036ca_27 e cs :=
  matches_iff check_1397956036ca_27 e cs
example : tests check_1397956036ca_27 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《杭州市跨境电子商务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128088e214a88
原文节选
第三十条（节选）　鼓励有条件的物流企业建立跨境物流分拨配送和营销服务体系，开拓全球业务，发展共同配送、统一配送、集中配送等先进模式，建立国内保税公共仓储、海外重点国家物流专线、海外公共仓储相结合的便利化物流体系，实现跨境货物的集货运输、集中分送。
政策表述与资格
-/
def check_1397956036ca_30 : Rule := ⟨"", [.encourage], .qualification "有条件的", "物流企业建立跨境物流分拨配送和营销服务体系，开拓全球业务，发展共同配送、统一配送、集中配送等先进模式，建立国内保税公共仓储、海外重点国家物流专线、海外公共仓储相结合的便利化物流体系，实现跨境货物的集货运输、集中分送"⟩
theorem rule_1397956036ca_30 (e : Evidence) (cs : List Claim) :
    review check_1397956036ca_30 e cs = .matchesText ↔ applies check_1397956036ca_30 e cs :=
  matches_iff check_1397956036ca_30 e cs
example : tests check_1397956036ca_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市跨境电子商务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128088e214a88
原文节选
第三十四条（节选）　鼓励社会培训机构开展跨境电子商务人才培训，引进国内外知名培训机构，构建专业化、社会化、国际化的跨境电子商务人才培养体系。
政策表述与事项
-/
def check_1397956036ca_34 : Rule := ⟨"", [.encourage], .none, "社会培训机构开展跨境电子商务人才培训，引进国内外知名培训机构，构建专业化、社会化、国际化的跨境电子商务人才培养体系"⟩
theorem rule_1397956036ca_34 (e : Evidence) (cs : List Claim) :
    review check_1397956036ca_34 e cs = .matchesText ↔ applies check_1397956036ca_34 e cs :=
  matches_iff check_1397956036ca_34 e cs
example : tests check_1397956036ca_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《杭州市跨境电子商务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128088e214a88
原文节选
第三十六条（节选）　鼓励建设开放共享的合作平台，建立跨境电子商务产业联盟与人才发展联盟，推进跨境电子商务人才与企业、项目、资本的对接。
政策表述与事项
-/
def check_1397956036ca_36 : Rule := ⟨"", [.encourage], .none, "建设开放共享的合作平台，建立跨境电子商务产业联盟与人才发展联盟，推进跨境电子商务人才与企业、项目、资本的对接"⟩
theorem rule_1397956036ca_36 (e : Evidence) (cs : List Claim) :
    review check_1397956036ca_36 e cs = .matchesText ↔ applies check_1397956036ca_36 e cs :=
  matches_iff check_1397956036ca_36 e cs
example : tests check_1397956036ca_36 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《杭州市跨境电子商务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128088e214a88
原文节选
第四十三条（节选）　鼓励企业或者个人利用第三方电子商务交易平台从事跨境电子商务活动，推动第三方电子商务交易平台为企业或者个人上线经营提供便利便捷的服务。
政策表述与事项
-/
def check_1397956036ca_43 : Rule := ⟨"", [.encourage], .none, "企业或者个人利用第三方电子商务交易平台从事跨境电子商务活动，推动第三方电子商务交易平台为企业或者个人上线经营提供便利便捷的服务"⟩
theorem rule_1397956036ca_43 (e : Evidence) (cs : List Claim) :
    review check_1397956036ca_43 e cs = .matchesText ↔ applies check_1397956036ca_43 e cs :=
  matches_iff check_1397956036ca_43 e cs
example : tests check_1397956036ca_43 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《杭州市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdc4f38d332a
原文节选
第五条（节选）　鼓励单位和个人在公安机关交通管理部门和同级志愿服务管理机构的统一组织下，进行道路交通安全志愿服务，协助交通警察维护道路交通秩序，宣传道路交通安全法律法规。
政策表述与事项
-/
def check_77762c64847f_5 : Rule := ⟨"", [.encourage], .none, "单位和个人在公安机关交通管理部门和同级志愿服务管理机构的统一组织下，进行道路交通安全志愿服务，协助交通警察维护道路交通秩序，宣传道路交通安全法律法规"⟩
theorem rule_77762c64847f_5 (e : Evidence) (cs : List Claim) :
    review check_77762c64847f_5 e cs = .matchesText ↔ applies check_77762c64847f_5 e cs :=
  matches_iff check_77762c64847f_5 e cs
example : tests check_77762c64847f_5 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《杭州老字号传承与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905da4968d52bf
原文节选
第六条（节选）　支持杭州老字号相关行业协会组织制定团体标准，实施行业自律管理，维护杭州老字号市场主体的合法权益。
政策表述与事项
-/
def check_c161619ed6b6_6 : Rule := ⟨"", [.support], .none, "杭州老字号相关行业协会组织制定团体标准，实施行业自律管理，维护杭州老字号市场主体的合法权益"⟩
theorem rule_c161619ed6b6_6 (e : Evidence) (cs : List Claim) :
    review check_c161619ed6b6_6 e cs = .matchesText ↔ applies check_c161619ed6b6_6 e cs :=
  matches_iff check_c161619ed6b6_6 e cs
example : tests check_c161619ed6b6_6 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《杭州老字号传承与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905da4968d52bf
原文节选
第十九条（节选）　鼓励杭州老字号市场主体加强知识产权保护，对商标、域名、地理标志等申请注册或者登记，对独有配方、工艺、服务等申请专利或者以其他适当方式进行商业秘密保护。
政策表述与事项
-/
def check_c161619ed6b6_19 : Rule := ⟨"", [.encourage], .none, "杭州老字号市场主体加强知识产权保护，对商标、域名、地理标志等申请注册或者登记，对独有配方、工艺、服务等申请专利或者以其他适当方式进行商业秘密保护"⟩
theorem rule_c161619ed6b6_19 (e : Evidence) (cs : List Claim) :
    review check_c161619ed6b6_19 e cs = .matchesText ↔ applies check_c161619ed6b6_19 e cs :=
  matches_iff check_c161619ed6b6_19 e cs
example : tests check_c161619ed6b6_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《杭州老字号传承与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905da4968d52bf
原文节选
第二十条（节选）　鼓励杭州老字号市场主体、其他社会组织建立杭州老字号展示馆、博物馆、传习馆等，促进杭州老字号文化保护和传承。
政策表述与事项
-/
def check_c161619ed6b6_20 : Rule := ⟨"", [.encourage], .none, "杭州老字号市场主体、其他社会组织建立杭州老字号展示馆、博物馆、传习馆等，促进杭州老字号文化保护和传承"⟩
theorem rule_c161619ed6b6_20 (e : Evidence) (cs : List Claim) :
    review check_c161619ed6b6_20 e cs = .matchesText ↔ applies check_c161619ed6b6_20 e cs :=
  matches_iff check_c161619ed6b6_20 e cs
example : tests check_c161619ed6b6_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《杭州老字号传承与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905da4968d52bf
原文节选
第二十二条（节选）　鼓励杭州老字号市场主体建立完善适应社会主义市场经济发展要求的现代企业制度，引入先进管理制度、理念，提高经营管理水平和发展活力。
政策表述与事项
-/
def check_c161619ed6b6_22 : Rule := ⟨"", [.encourage], .none, "杭州老字号市场主体建立完善适应社会主义市场经济发展要求的现代企业制度，引入先进管理制度、理念，提高经营管理水平和发展活力"⟩
theorem rule_c161619ed6b6_22 (e : Evidence) (cs : List Claim) :
    review check_c161619ed6b6_22 e cs = .matchesText ↔ applies check_c161619ed6b6_22 e cs :=
  matches_iff check_c161619ed6b6_22 e cs
example : tests check_c161619ed6b6_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《杭州老字号传承与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905da4968d52bf
原文节选
第二十三条（节选）　鼓励杭州老字号市场主体在保护和传承传统特色技艺的基础上，运用现代科学技术对生产工艺进行提升改造，提高产品质量和工艺技术水平，并根据市场需求研发新产品。
政策表述与事项
-/
def check_c161619ed6b6_23 : Rule := ⟨"", [.encourage], .none, "杭州老字号市场主体在保护和传承传统特色技艺的基础上，运用现代科学技术对生产工艺进行提升改造，提高产品质量和工艺技术水平，并根据市场需求研发新产品"⟩
theorem rule_c161619ed6b6_23 (e : Evidence) (cs : List Claim) :
    review check_c161619ed6b6_23 e cs = .matchesText ↔ applies check_c161619ed6b6_23 e cs :=
  matches_iff check_c161619ed6b6_23 e cs
example : tests check_c161619ed6b6_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《杭州老字号传承与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905da4968d52bf
原文节选
第二十四条（节选）　支持杭州老字号市场主体开展数字化改造，运用现代信息技术提升发展动能，创新消费业态，实施线上线下融合发展。
政策表述与事项
-/
def check_c161619ed6b6_24 : Rule := ⟨"", [.support], .none, "杭州老字号市场主体开展数字化改造，运用现代信息技术提升发展动能，创新消费业态，实施线上线下融合发展"⟩
theorem rule_c161619ed6b6_24 (e : Evidence) (cs : List Claim) :
    review check_c161619ed6b6_24 e cs = .matchesText ↔ applies check_c161619ed6b6_24 e cs :=
  matches_iff check_c161619ed6b6_24 e cs
example : tests check_c161619ed6b6_24 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《杭州高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3bbf078337c0
原文节选
第十四条（节选）　支持高新区的企业建立研发准备金制度，加大基础研究、应用研究和科技成果转化投入。
政策表述与事项
-/
def check_d85438399aa2_14 : Rule := ⟨"", [.support], .none, "高新区的企业建立研发准备金制度，加大基础研究、应用研究和科技成果转化投入"⟩
theorem rule_d85438399aa2_14 (e : Evidence) (cs : List Claim) :
    review check_d85438399aa2_14 e cs = .matchesText ↔ applies check_d85438399aa2_14 e cs :=
  matches_iff check_d85438399aa2_14 e cs
example : tests check_d85438399aa2_14 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《杭州高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3bbf078337c0
原文节选
第十五条（节选）　支持在高新区建设新型研发机构，在开展科技研发、加速成果转化、培育创新人才、建设创新文化等方面进行体制机制创新。
政策表述与事项
-/
def check_d85438399aa2_15 : Rule := ⟨"", [.support], .none, "在高新区建设新型研发机构，在开展科技研发、加速成果转化、培育创新人才、建设创新文化等方面进行体制机制创新"⟩
theorem rule_d85438399aa2_15 (e : Evidence) (cs : List Claim) :
    review check_d85438399aa2_15 e cs = .matchesText ↔ applies check_d85438399aa2_15 e cs :=
  matches_iff check_d85438399aa2_15 e cs
example : tests check_d85438399aa2_15 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《杭州高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3bbf078337c0
原文节选
第二十四条（节选）　鼓励在高新区设立劳动、资本、土地、技术、数据等要素市场，促进生产要素有序流动。
政策表述与事项
-/
def check_d85438399aa2_24 : Rule := ⟨"", [.encourage], .none, "在高新区设立劳动、资本、土地、技术、数据等要素市场，促进生产要素有序流动"⟩
theorem rule_d85438399aa2_24 (e : Evidence) (cs : List Claim) :
    review check_d85438399aa2_24 e cs = .matchesText ↔ applies check_d85438399aa2_24 e cs :=
  matches_iff check_d85438399aa2_24 e cs
example : tests check_d85438399aa2_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《杭州高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3bbf078337c0
原文节选
第三十三条（节选）　市人民政府支持在高新区推进优质的教育、医疗、体育、文化等资源投入和设施建设，促进产业布局与人居环境和谐发展。
政策表述与事项
-/
def check_d85438399aa2_33 : Rule := ⟨"市人民政府", [.support], .none, "在高新区推进优质的教育、医疗、体育、文化等资源投入和设施建设，促进产业布局与人居环境和谐发展"⟩
theorem rule_d85438399aa2_33 (e : Evidence) (cs : List Claim) :
    review check_d85438399aa2_33 e cs = .matchesText ↔ applies check_d85438399aa2_33 e cs :=
  matches_iff check_d85438399aa2_33 e cs
example : tests check_d85438399aa2_33 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
