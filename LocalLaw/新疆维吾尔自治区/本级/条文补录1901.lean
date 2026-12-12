import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《新疆维吾尔自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f909685265ec7
原文节选
第四十条（节选）　各级人民政府支持和引导农村集体经济组织依法管理集体资产，维护集体经济组织成员土地承包经营权、宅基地使用权、集体收益分配权等合法权益，健全农村集体资产登记、交易、监督各项管理制度。
政策表述与事项
-/
def check_bf45ff4b7389_40 : Rule := ⟨"各级人民政府", [.support, .guide], .none, "农村集体经济组织依法管理集体资产，维护集体经济组织成员土地承包经营权、宅基地使用权、集体收益分配权等合法权益，健全农村集体资产登记、交易、监督各项管理制度"⟩
theorem rule_bf45ff4b7389_40 (e : Evidence) (cs : List Claim) :
    review check_bf45ff4b7389_40 e cs = .matchesText ↔ applies check_bf45ff4b7389_40 e cs :=
  matches_iff check_bf45ff4b7389_40 e cs
example : tests check_bf45ff4b7389_40 =
    [.notStated, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《新疆维吾尔自治区民族团结进步模范区创建条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178345fe2774b42
原文节选
第三十七条（节选）　倡导各民族参与互嵌式社区、互嵌式乡村建设，在共同生产生活和工作学习中加深了解、增进感情、融洽民族关系。
政策表述与事项
-/
def check_4959a571f2ad_37 : Rule := ⟨"", [.advocate], .none, "各民族参与互嵌式社区、互嵌式乡村建设，在共同生产生活和工作学习中加深了解、增进感情、融洽民族关系"⟩
theorem rule_4959a571f2ad_37 (e : Evidence) (cs : List Claim) :
    review check_4959a571f2ad_37 e cs = .matchesText ↔ applies check_4959a571f2ad_37 e cs :=
  matches_iff check_4959a571f2ad_37 e cs
example : tests check_4959a571f2ad_37 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《新疆维吾尔自治区民族团结进步模范区创建条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178345fe2774b42
原文节选
第三十八条（节选）　鼓励各族干部群众积极参加民族团结一家亲和民族团结联谊活动，不说不利于民族团结的话，不做不利于民族团结的事，互相走动、互相关爱、互相帮助，建立新型社会主义民族关系。
政策表述与事项
-/
def check_4959a571f2ad_38 : Rule := ⟨"", [.encourage], .none, "各族干部群众积极参加民族团结一家亲和民族团结联谊活动，不说不利于民族团结的话，不做不利于民族团结的事，互相走动、互相关爱、互相帮助，建立新型社会主义民族关系"⟩
theorem rule_4959a571f2ad_38 (e : Evidence) (cs : List Claim) :
    review check_4959a571f2ad_38 e cs = .matchesText ↔ applies check_4959a571f2ad_38 e cs :=
  matches_iff check_4959a571f2ad_38 e cs
example : tests check_4959a571f2ad_38 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《新疆维吾尔自治区矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a6016b041f5a
原文节选
第十八条（节选）　鼓励和支持兵地接合部、交叉管理区域建立兵地联合调解组织，建立完善兵地联合调解工作机制，及时预防和化解兵地跨界矛盾纠纷。
政策表述与事项
-/
def check_ddd6bba47abd_18 : Rule := ⟨"", [.encourage, .support], .none, "兵地接合部、交叉管理区域建立兵地联合调解组织，建立完善兵地联合调解工作机制，及时预防和化解兵地跨界矛盾纠纷"⟩
theorem rule_ddd6bba47abd_18 (e : Evidence) (cs : List Claim) :
    review check_ddd6bba47abd_18 e cs = .matchesText ↔ applies check_ddd6bba47abd_18 e cs :=
  matches_iff check_ddd6bba47abd_18 e cs
example : tests check_ddd6bba47abd_18 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《新疆维吾尔自治区矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a6016b041f5a
原文节选
第二十八条（节选）　鼓励和引导当事人优先选择成本较低、快捷高效、有利于修复关系的非诉讼方式化解矛盾纠纷。
政策表述与事项
-/
def check_ddd6bba47abd_28 : Rule := ⟨"", [.encourage, .guide], .none, "当事人优先选择成本较低、快捷高效、有利于修复关系的非诉讼方式化解矛盾纠纷"⟩
theorem rule_ddd6bba47abd_28 (e : Evidence) (cs : List Claim) :
    review check_ddd6bba47abd_28 e cs = .matchesText ↔ applies check_ddd6bba47abd_28 e cs :=
  matches_iff check_ddd6bba47abd_28 e cs
example : tests check_ddd6bba47abd_28 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《新疆维吾尔自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c8dd130ce3a7f
原文节选
第十一条（节选）　鼓励社会力量依法设立科学技术奖项，激励科技创新。
政策表述与事项
-/
def check_a983a44f3999_11 : Rule := ⟨"", [.encourage], .none, "社会力量依法设立科学技术奖项，激励科技创新"⟩
theorem rule_a983a44f3999_11 (e : Evidence) (cs : List Claim) :
    review check_a983a44f3999_11 e cs = .matchesText ↔ applies check_a983a44f3999_11 e cs :=
  matches_iff check_a983a44f3999_11 e cs
example : tests check_a983a44f3999_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《新疆维吾尔自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c8dd130ce3a7f
原文节选
第二十条（节选）　鼓励和支持科学技术研究开发机构、高等学校、企业和社会组织等建设概念验证中心、小试中试基地和检验检测机构，为科技成果的技术概念验证、投产前试验、试生产以及产品示范验证等活动提供服务。
政策表述与事项
-/
def check_a983a44f3999_20 : Rule := ⟨"", [.encourage, .support], .none, "科学技术研究开发机构、高等学校、企业和社会组织等建设概念验证中心、小试中试基地和检验检测机构，为科技成果的技术概念验证、投产前试验、试生产以及产品示范验证等活动提供服务"⟩
theorem rule_a983a44f3999_20 (e : Evidence) (cs : List Claim) :
    review check_a983a44f3999_20 e cs = .matchesText ↔ applies check_a983a44f3999_20 e cs :=
  matches_iff check_a983a44f3999_20 e cs
example : tests check_a983a44f3999_20 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《新疆维吾尔自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c8dd130ce3a7f
原文节选
第二十二条（节选）　鼓励和支持企业建立健全科技创新管理制度，设立研发机构，建设企业技术中心、技术创新中心等创新平台，开展面向市场和产业化应用的研发活动，逐步实现规模以上工业企业设立研发机构全覆盖。
政策表述与事项
-/
def check_a983a44f3999_22 : Rule := ⟨"", [.encourage, .support], .none, "企业建立健全科技创新管理制度，设立研发机构，建设企业技术中心、技术创新中心等创新平台，开展面向市场和产业化应用的研发活动，逐步实现规模以上工业企业设立研发机构全覆盖"⟩
theorem rule_a983a44f3999_22 (e : Evidence) (cs : List Claim) :
    review check_a983a44f3999_22 e cs = .matchesText ↔ applies check_a983a44f3999_22 e cs :=
  matches_iff check_a983a44f3999_22 e cs
example : tests check_a983a44f3999_22 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《新疆维吾尔自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c8dd130ce3a7f
原文节选
第二十三条（节选）　支持有条件的科技型企业牵头组建创新联合体，推动产业链上中下游、大中小企业融通创新。
政策表述与资格
-/
def check_a983a44f3999_23 : Rule := ⟨"", [.support], .qualification "有条件的", "科技型企业牵头组建创新联合体，推动产业链上中下游、大中小企业融通创新"⟩
theorem rule_a983a44f3999_23 (e : Evidence) (cs : List Claim) :
    review check_a983a44f3999_23 e cs = .matchesText ↔ applies check_a983a44f3999_23 e cs :=
  matches_iff check_a983a44f3999_23 e cs
example : tests check_a983a44f3999_23 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《新疆维吾尔自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c8dd130ce3a7f
原文节选
第二十七条（节选）　鼓励企业以多种形式培养、吸引和使用科学技术人员，开展职工技术培训、技术攻关、技术创新和技术协作活动。
政策表述与事项
-/
def check_a983a44f3999_27 : Rule := ⟨"", [.encourage], .none, "企业以多种形式培养、吸引和使用科学技术人员，开展职工技术培训、技术攻关、技术创新和技术协作活动"⟩
theorem rule_a983a44f3999_27 (e : Evidence) (cs : List Claim) :
    review check_a983a44f3999_27 e cs = .matchesText ↔ applies check_a983a44f3999_27 e cs :=
  matches_iff check_a983a44f3999_27 e cs
example : tests check_a983a44f3999_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《新疆维吾尔自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c8dd130ce3a7f
原文节选
第二十八条（节选）　鼓励企业推进核心技术专利化，提高知识产权质量和效益，增强自主创新能力和市场竞争力。
政策表述与事项
-/
def check_a983a44f3999_28 : Rule := ⟨"", [.encourage], .none, "企业推进核心技术专利化，提高知识产权质量和效益，增强自主创新能力和市场竞争力"⟩
theorem rule_a983a44f3999_28 (e : Evidence) (cs : List Claim) :
    review check_a983a44f3999_28 e cs = .matchesText ↔ applies check_a983a44f3999_28 e cs :=
  matches_iff check_a983a44f3999_28 e cs
example : tests check_a983a44f3999_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《新疆维吾尔自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c8dd130ce3a7f
原文节选
第五十二条（节选）　自治区鼓励创办国际性科技论坛、展会等活动，加强国际科技创新前沿和热点问题、技术与成果展示、海外人才创新创业等方面的交流合作，构建具有国际影响力的交流平台。
政策表述与事项
-/
def check_a983a44f3999_52 : Rule := ⟨"自治区", [.encourage], .none, "创办国际性科技论坛、展会等活动，加强国际科技创新前沿和热点问题、技术与成果展示、海外人才创新创业等方面的交流合作，构建具有国际影响力的交流平台"⟩
theorem rule_a983a44f3999_52 (e : Evidence) (cs : List Claim) :
    review check_a983a44f3999_52 e cs = .matchesText ↔ applies check_a983a44f3999_52 e cs :=
  matches_iff check_a983a44f3999_52 e cs
example : tests check_a983a44f3999_52 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《新疆维吾尔自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c8dd130ce3a7f
原文节选
第五十三条（节选）　鼓励各类创新主体加大科学技术研究开发经费投入，推动全社会科学技术研究开发经费占地区生产总值的比例逐步提高。
政策表述与事项
-/
def check_a983a44f3999_53 : Rule := ⟨"", [.encourage], .none, "各类创新主体加大科学技术研究开发经费投入，推动全社会科学技术研究开发经费占地区生产总值的比例逐步提高"⟩
theorem rule_a983a44f3999_53 (e : Evidence) (cs : List Claim) :
    review check_a983a44f3999_53 e cs = .matchesText ↔ applies check_a983a44f3999_53 e cs :=
  matches_iff check_a983a44f3999_53 e cs
example : tests check_a983a44f3999_53 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《新疆维吾尔自治区通信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0de7c64f6522
原文节选
第十二条（节选）　鼓励通信业务经营者和有关单位采取示范、实验、试点方式，推进通信设施与道路、桥梁、地下管廊（沟）、城市绿地等基础设施及其附属设施的共建共享，促进通信网、广播电视网、互联网业务融合。
政策表述与事项
-/
def check_3afcb192b6e7_12 : Rule := ⟨"", [.encourage], .none, "通信业务经营者和有关单位采取示范、实验、试点方式，推进通信设施与道路、桥梁、地下管廊（沟）、城市绿地等基础设施及其附属设施的共建共享，促进通信网、广播电视网、互联网业务融合"⟩
theorem rule_3afcb192b6e7_12 (e : Evidence) (cs : List Claim) :
    review check_3afcb192b6e7_12 e cs = .matchesText ↔ applies check_3afcb192b6e7_12 e cs :=
  matches_iff check_3afcb192b6e7_12 e cs
example : tests check_3afcb192b6e7_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《霍尔果斯经济开发区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e4f7d7965dc
原文节选
第六条（节选）　鼓励开发区先行先试，探索制度创新，建立容错免责机制。
政策表述与事项
-/
def check_8dbf4e1cf7ea_6 : Rule := ⟨"", [.encourage], .none, "开发区先行先试，探索制度创新，建立容错免责机制"⟩
theorem rule_8dbf4e1cf7ea_6 (e : Evidence) (cs : List Claim) :
    review check_8dbf4e1cf7ea_6 e cs = .matchesText ↔ applies check_8dbf4e1cf7ea_6 e cs :=
  matches_iff check_8dbf4e1cf7ea_6 e cs
example : tests check_8dbf4e1cf7ea_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《霍尔果斯经济开发区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e4f7d7965dc
原文节选
第二十四条（节选）　鼓励国内外企业、其他经济组织或者个人、对口支援省市，采取投资合作等方式，参与开发区建设。
政策表述与事项
-/
def check_8dbf4e1cf7ea_24 : Rule := ⟨"", [.encourage], .none, "国内外企业、其他经济组织或者个人、对口支援省市，采取投资合作等方式，参与开发区建设"⟩
theorem rule_8dbf4e1cf7ea_24 (e : Evidence) (cs : List Claim) :
    review check_8dbf4e1cf7ea_24 e cs = .matchesText ↔ applies check_8dbf4e1cf7ea_24 e cs :=
  matches_iff check_8dbf4e1cf7ea_24 e cs
example : tests check_8dbf4e1cf7ea_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《霍尔果斯经济开发区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e4f7d7965dc
原文节选
第三十四条（节选）　鼓励国内外投资基金和各类金融机构在开发区设立分支机构，开展金融服务。
政策表述与事项
-/
def check_8dbf4e1cf7ea_34 : Rule := ⟨"", [.encourage], .none, "国内外投资基金和各类金融机构在开发区设立分支机构，开展金融服务"⟩
theorem rule_8dbf4e1cf7ea_34 (e : Evidence) (cs : List Claim) :
    review check_8dbf4e1cf7ea_34 e cs = .matchesText ↔ applies check_8dbf4e1cf7ea_34 e cs :=
  matches_iff check_8dbf4e1cf7ea_34 e cs
example : tests check_8dbf4e1cf7ea_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《霍尔果斯经济开发区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e4f7d7965dc
原文节选
第三十八条（节选）　鼓励在开发区内设立法律服务、资产评估、信用评级、投资咨询、知识产权交易、人才资源服务等中介服务机构，为开发区的生产经营和创新创业活动提供服务。
政策表述与事项
-/
def check_8dbf4e1cf7ea_38 : Rule := ⟨"", [.encourage], .none, "在开发区内设立法律服务、资产评估、信用评级、投资咨询、知识产权交易、人才资源服务等中介服务机构，为开发区的生产经营和创新创业活动提供服务"⟩
theorem rule_8dbf4e1cf7ea_38 (e : Evidence) (cs : List Claim) :
    review check_8dbf4e1cf7ea_38 e cs = .matchesText ↔ applies check_8dbf4e1cf7ea_38 e cs :=
  matches_iff check_8dbf4e1cf7ea_38 e cs
example : tests check_8dbf4e1cf7ea_38 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
