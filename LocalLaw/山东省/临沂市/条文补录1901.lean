import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《临沂商城国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166c5c73b263f
原文节选
第十条（节选）　鼓励市场主体研发适配国际市场需求的产品，提高出口产品质量，优化出口产品结构，扩大高技术、高附加值产品以及优势产品出口。
政策表述与事项
-/
def check_83876447cc30_10 : Rule := ⟨"", [.encourage], .none, "市场主体研发适配国际市场需求的产品，提高出口产品质量，优化出口产品结构，扩大高技术、高附加值产品以及优势产品出口"⟩
theorem rule_83876447cc30_10 (e : Evidence) (cs : List Claim) :
    review check_83876447cc30_10 e cs = .matchesText ↔ applies check_83876447cc30_10 e cs :=
  matches_iff check_83876447cc30_10 e cs
example : tests check_83876447cc30_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《临沂商城国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166c5c73b263f
原文节选
第十二条（节选）　鼓励产品出口市场主体申请国际认证，对标国际标准改进产品设计和包装，打造具有国际影响力的自主品牌。
政策表述与事项
-/
def check_83876447cc30_12 : Rule := ⟨"", [.encourage], .none, "产品出口市场主体申请国际认证，对标国际标准改进产品设计和包装，打造具有国际影响力的自主品牌"⟩
theorem rule_83876447cc30_12 (e : Evidence) (cs : List Claim) :
    review check_83876447cc30_12 e cs = .matchesText ↔ applies check_83876447cc30_12 e cs :=
  matches_iff check_83876447cc30_12 e cs
example : tests check_83876447cc30_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《临沂商城国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166c5c73b263f
原文节选
第十六条（节选）　支持市、县（区）人民政府国有资产监督管理部门依法推动国家出资企业优化资产配置，培育国际贸易企业，增强国际贸易竞争力。
政策表述与事项
-/
def check_83876447cc30_16 : Rule := ⟨"", [.support], .none, "市、县（区）人民政府国有资产监督管理部门依法推动国家出资企业优化资产配置，培育国际贸易企业，增强国际贸易竞争力"⟩
theorem rule_83876447cc30_16 (e : Evidence) (cs : List Claim) :
    review check_83876447cc30_16 e cs = .matchesText ↔ applies check_83876447cc30_16 e cs :=
  matches_iff check_83876447cc30_16 e cs
example : tests check_83876447cc30_16 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《临沂商城国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166c5c73b263f
原文节选
第十八条（节选）　支持中央金融管理部门驻临沂机构、海关、税务等单位落实国家和省关于对外贸易的跨境结算、通关、税收等优惠政策，为市场主体开展对外贸易提供全流程、一体化服务。
政策表述与事项
-/
def check_83876447cc30_18 : Rule := ⟨"", [.support], .none, "中央金融管理部门驻临沂机构、海关、税务等单位落实国家和省关于对外贸易的跨境结算、通关、税收等优惠政策，为市场主体开展对外贸易提供全流程、一体化服务"⟩
theorem rule_83876447cc30_18 (e : Evidence) (cs : List Claim) :
    review check_83876447cc30_18 e cs = .matchesText ↔ applies check_83876447cc30_18 e cs :=
  matches_iff check_83876447cc30_18 e cs
example : tests check_83876447cc30_18 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《临沂商城国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166c5c73b263f
原文节选
第二十三条（节选）　支持建设国际选品中心，优化展示、选品、交易全链条服务，提升国际采购与贸易便利化水平。
政策表述与事项
-/
def check_83876447cc30_23 : Rule := ⟨"", [.support], .none, "建设国际选品中心，优化展示、选品、交易全链条服务，提升国际采购与贸易便利化水平"⟩
theorem rule_83876447cc30_23 (e : Evidence) (cs : List Claim) :
    review check_83876447cc30_23 e cs = .matchesText ↔ applies check_83876447cc30_23 e cs :=
  matches_iff check_83876447cc30_23 e cs
example : tests check_83876447cc30_23 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《临沂商城国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166c5c73b263f
原文节选
第二十四条（节选）　支持建设国际化、专业化数字展销平台，整合产品展示、交易撮合、供应链服务等功能，与跨境电商平台实现数据互通，拓展线上销售渠道。
政策表述与事项
-/
def check_83876447cc30_24 : Rule := ⟨"", [.support], .none, "建设国际化、专业化数字展销平台，整合产品展示、交易撮合、供应链服务等功能，与跨境电商平台实现数据互通，拓展线上销售渠道"⟩
theorem rule_83876447cc30_24 (e : Evidence) (cs : List Claim) :
    review check_83876447cc30_24 e cs = .matchesText ↔ applies check_83876447cc30_24 e cs :=
  matches_iff check_83876447cc30_24 e cs
example : tests check_83876447cc30_24 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《临沂商城国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166c5c73b263f
原文节选
第三十条（节选）　支持现代物流城等物流集聚区建设，培育和引进国际物流市场主体。
政策表述与事项
-/
def check_83876447cc30_30 : Rule := ⟨"", [.support], .none, "现代物流城等物流集聚区建设，培育和引进国际物流市场主体"⟩
theorem rule_83876447cc30_30 (e : Evidence) (cs : List Claim) :
    review check_83876447cc30_30 e cs = .matchesText ↔ applies check_83876447cc30_30 e cs :=
  matches_iff check_83876447cc30_30 e cs
example : tests check_83876447cc30_30 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《临沂商城国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166c5c73b263f
原文节选
第三十四条（节选）　鼓励银行业金融机构创新临沂商城国际化专属金融产品，依法开展仓单质押、应收账款融资等业务，优化对市场主体的融资服务。
政策表述与事项
-/
def check_83876447cc30_34 : Rule := ⟨"", [.encourage], .none, "银行业金融机构创新临沂商城国际化专属金融产品，依法开展仓单质押、应收账款融资等业务，优化对市场主体的融资服务"⟩
theorem rule_83876447cc30_34 (e : Evidence) (cs : List Claim) :
    review check_83876447cc30_34 e cs = .matchesText ↔ applies check_83876447cc30_34 e cs :=
  matches_iff check_83876447cc30_34 e cs
example : tests check_83876447cc30_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《临沂商城国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166c5c73b263f
原文节选
第三十五条（节选）　支持高等学校、中等职业学校等教育机构优化学科专业，开设跨境电商、涉外法律、知识产权等相关课程。
政策表述与事项
-/
def check_83876447cc30_35 : Rule := ⟨"", [.support], .none, "高等学校、中等职业学校等教育机构优化学科专业，开设跨境电商、涉外法律、知识产权等相关课程"⟩
theorem rule_83876447cc30_35 (e : Evidence) (cs : List Claim) :
    review check_83876447cc30_35 e cs = .matchesText ↔ applies check_83876447cc30_35 e cs :=
  matches_iff check_83876447cc30_35 e cs
example : tests check_83876447cc30_35 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《临沂市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187977a62601d59
原文节选
第七条（节选）　支持有条件的乡镇和农村社区配套建设供热设施，提高农村地区供热覆盖率。
政策表述与资格
-/
def check_48a761f06ac4_7 : Rule := ⟨"", [.support], .qualification "有条件的", "乡镇和农村社区配套建设供热设施，提高农村地区供热覆盖率"⟩
theorem rule_48a761f06ac4_7 (e : Evidence) (cs : List Claim) :
    review check_48a761f06ac4_7 e cs = .matchesText ↔ applies check_48a761f06ac4_7 e cs :=
  matches_iff check_48a761f06ac4_7 e cs
example : tests check_48a761f06ac4_7 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《临沂市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a4af6642688
原文节选
第九条（节选）　鼓励新闻媒体开设老年频道或者专题、专栏等，传播医养、康养、保健、文体、法律等知识，丰富老年人的精神文化生活。
政策表述与事项
-/
def check_dfa819ccc36d_9 : Rule := ⟨"", [.encourage], .none, "新闻媒体开设老年频道或者专题、专栏等，传播医养、康养、保健、文体、法律等知识，丰富老年人的精神文化生活"⟩
theorem rule_dfa819ccc36d_9 (e : Evidence) (cs : List Claim) :
    review check_dfa819ccc36d_9 e cs = .matchesText ↔ applies check_dfa819ccc36d_9 e cs :=
  matches_iff check_dfa819ccc36d_9 e cs
example : tests check_dfa819ccc36d_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《临沂市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a4af6642688
原文节选
第二十七条（节选）　鼓励养老服务组织按照养老机构服务内容和标准，在失能老年人家中设置家庭照护床位，提供规范化、专业化养老服务。
政策表述与事项
-/
def check_dfa819ccc36d_27 : Rule := ⟨"", [.encourage], .none, "养老服务组织按照养老机构服务内容和标准，在失能老年人家中设置家庭照护床位，提供规范化、专业化养老服务"⟩
theorem rule_dfa819ccc36d_27 (e : Evidence) (cs : List Claim) :
    review check_dfa819ccc36d_27 e cs = .matchesText ↔ applies check_dfa819ccc36d_27 e cs :=
  matches_iff check_dfa819ccc36d_27 e cs
example : tests check_dfa819ccc36d_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《临沂市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0241bbf5d7f79
原文节选
第三十四条（节选）　鼓励和支持新建建筑采用绿色建材，大力发展装配式混凝土建筑和钢结构建筑，推进新建商品住房全装修交付，有效预防和减少建筑工地扬尘。
政策表述与事项
-/
def check_e9af02c37e22_34 : Rule := ⟨"", [.encourage, .support], .none, "新建建筑采用绿色建材，大力发展装配式混凝土建筑和钢结构建筑，推进新建商品住房全装修交付，有效预防和减少建筑工地扬尘"⟩
theorem rule_e9af02c37e22_34 (e : Evidence) (cs : List Claim) :
    review check_e9af02c37e22_34 e cs = .matchesText ↔ applies check_e9af02c37e22_34 e cs :=
  matches_iff check_e9af02c37e22_34 e cs
example : tests check_e9af02c37e22_34 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《临沂市文明乡村条例》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c44e208314cb
原文节选
第二十三条（节选）　鼓励有条件的村成立农村宴席服务队，明确服务项目、收费标准和服务承诺。
政策表述与资格
-/
def check_5697bfb4a235_23 : Rule := ⟨"", [.encourage], .qualification "有条件的", "村成立农村宴席服务队，明确服务项目、收费标准和服务承诺"⟩
theorem rule_5697bfb4a235_23 (e : Evidence) (cs : List Claim) :
    review check_5697bfb4a235_23 e cs = .matchesText ↔ applies check_5697bfb4a235_23 e cs :=
  matches_iff check_5697bfb4a235_23 e cs
example : tests check_5697bfb4a235_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《临沂市文明乡村条例》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c44e208314cb
原文节选
第五十二条（节选）　鼓励和支持社会力量通过提供资金、物质、服务等方式，参与文明乡村建设工作。
政策表述与事项
-/
def check_5697bfb4a235_52 : Rule := ⟨"", [.encourage, .support], .none, "社会力量通过提供资金、物质、服务等方式，参与文明乡村建设工作"⟩
theorem rule_5697bfb4a235_52 (e : Evidence) (cs : List Claim) :
    review check_5697bfb4a235_52 e cs = .matchesText ↔ applies check_5697bfb4a235_52 e cs :=
  matches_iff check_5697bfb4a235_52 e cs
example : tests check_5697bfb4a235_52 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《临沂市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241e87a86a91
原文节选
第二十五条（节选）　鼓励企事业单位、社会组织为慈善公益、志愿服务等活动提供便利，并减免相关费用。
政策表述与事项
-/
def check_73eaa93fea6d_25 : Rule := ⟨"", [.encourage], .none, "企事业单位、社会组织为慈善公益、志愿服务等活动提供便利，并减免相关费用"⟩
theorem rule_73eaa93fea6d_25 (e : Evidence) (cs : List Claim) :
    review check_73eaa93fea6d_25 e cs = .matchesText ↔ applies check_73eaa93fea6d_25 e cs :=
  matches_iff check_73eaa93fea6d_25 e cs
example : tests check_73eaa93fea6d_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《临沂市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241e87a86a91
原文节选
第三十七条（节选）　鼓励村（居）民委员会、业主委员会、行业协会依法组织制定村规民约、居民公约、业主规约、行业协会章程，对文明行为相关内容进行约定。
政策表述与事项
-/
def check_73eaa93fea6d_37 : Rule := ⟨"", [.encourage], .none, "村（居）民委员会、业主委员会、行业协会依法组织制定村规民约、居民公约、业主规约、行业协会章程，对文明行为相关内容进行约定"⟩
theorem rule_73eaa93fea6d_37 (e : Evidence) (cs : List Claim) :
    review check_73eaa93fea6d_37 e cs = .matchesText ↔ applies check_73eaa93fea6d_37 e cs :=
  matches_iff check_73eaa93fea6d_37 e cs
example : tests check_73eaa93fea6d_37 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《临沂市普惠金融服务乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c5498129f55e1
原文节选
第八条（节选）　鼓励金融机构围绕粮食安全、产业融合、文化旅游等乡村振兴重点领域的金融需求，在产品渠道、评级授信、担保方式、风险保障等方面进行创新，开发适合农业农村特点的普惠金融产品，提供有针对性的金融服务。
政策表述与事项
-/
def check_3fefb085defd_8 : Rule := ⟨"", [.encourage], .none, "金融机构围绕粮食安全、产业融合、文化旅游等乡村振兴重点领域的金融需求，在产品渠道、评级授信、担保方式、风险保障等方面进行创新，开发适合农业农村特点的普惠金融产品，提供有针对性的金融服务"⟩
theorem rule_3fefb085defd_8 (e : Evidence) (cs : List Claim) :
    review check_3fefb085defd_8 e cs = .matchesText ↔ applies check_3fefb085defd_8 e cs :=
  matches_iff check_3fefb085defd_8 e cs
example : tests check_3fefb085defd_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《临沂市普惠金融服务乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c5498129f55e1
原文节选
第九条（节选）　鼓励银行业金融机构优化信贷结构，提高乡村振兴领域贷款的规模和比重，简化审批流程，合理确定贷款额度、利率和期限，持续改善信贷环境。
政策表述与事项
-/
def check_3fefb085defd_9 : Rule := ⟨"", [.encourage], .none, "银行业金融机构优化信贷结构，提高乡村振兴领域贷款的规模和比重，简化审批流程，合理确定贷款额度、利率和期限，持续改善信贷环境"⟩
theorem rule_3fefb085defd_9 (e : Evidence) (cs : List Claim) :
    review check_3fefb085defd_9 e cs = .matchesText ↔ applies check_3fefb085defd_9 e cs :=
  matches_iff check_3fefb085defd_9 e cs
example : tests check_3fefb085defd_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《临沂市普惠金融服务乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c5498129f55e1
原文节选
第十五条（节选）　鼓励金融机构创新科技金融产品和服务，建立与涉农科技型中小企业特点相适应的差异化授信评价机制，促进涉农科技型中小企业创新发展。
政策表述与事项
-/
def check_3fefb085defd_15 : Rule := ⟨"", [.encourage], .none, "金融机构创新科技金融产品和服务，建立与涉农科技型中小企业特点相适应的差异化授信评价机制，促进涉农科技型中小企业创新发展"⟩
theorem rule_3fefb085defd_15 (e : Evidence) (cs : List Claim) :
    review check_3fefb085defd_15 e cs = .matchesText ↔ applies check_3fefb085defd_15 e cs :=
  matches_iff check_3fefb085defd_15 e cs
example : tests check_3fefb085defd_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《临沂市普惠金融服务乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c5498129f55e1
原文节选
第十六条（节选）　鼓励金融机构针对农村地区居民养老保障需求，开发推广普惠型养老金融产品，提高医疗保健、康复护理等领域的金融服务能力。
政策表述与事项
-/
def check_3fefb085defd_16 : Rule := ⟨"", [.encourage], .none, "金融机构针对农村地区居民养老保障需求，开发推广普惠型养老金融产品，提高医疗保健、康复护理等领域的金融服务能力"⟩
theorem rule_3fefb085defd_16 (e : Evidence) (cs : List Claim) :
    review check_3fefb085defd_16 e cs = .matchesText ↔ applies check_3fefb085defd_16 e cs :=
  matches_iff check_3fefb085defd_16 e cs
example : tests check_3fefb085defd_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《临沂市普惠金融服务乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c5498129f55e1
原文节选
第二十二条（节选）　鼓励金融机构、地方金融组织运用大数据、人工智能、区块链等科技手段，优化普惠金融服务模式。
政策表述与事项
-/
def check_3fefb085defd_22 : Rule := ⟨"", [.encourage], .none, "金融机构、地方金融组织运用大数据、人工智能、区块链等科技手段，优化普惠金融服务模式"⟩
theorem rule_3fefb085defd_22 (e : Evidence) (cs : List Claim) :
    review check_3fefb085defd_22 e cs = .matchesText ↔ applies check_3fefb085defd_22 e cs :=
  matches_iff check_3fefb085defd_22 e cs
example : tests check_3fefb085defd_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《临沂市普惠金融服务乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c5498129f55e1
原文节选
第二十三条（节选）　支持中央金融管理部门驻临沂机构建立健全普惠金融服务乡村振兴统计指标体系，科学衡量工作开展情况。
政策表述与事项
-/
def check_3fefb085defd_23 : Rule := ⟨"", [.support], .none, "中央金融管理部门驻临沂机构建立健全普惠金融服务乡村振兴统计指标体系，科学衡量工作开展情况"⟩
theorem rule_3fefb085defd_23 (e : Evidence) (cs : List Claim) :
    review check_3fefb085defd_23 e cs = .matchesText ↔ applies check_3fefb085defd_23 e cs :=
  matches_iff check_3fefb085defd_23 e cs
example : tests check_3fefb085defd_23 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《临沂市电力条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019513209e361e31
原文节选
第七条（节选）　鼓励和支持利用可再生能源和清洁能源发电，推动能源绿色低碳转型，促进电力事业可持续发展。
政策表述与事项
-/
def check_a47a0798b4f2_7 : Rule := ⟨"", [.encourage, .support], .none, "利用可再生能源和清洁能源发电，推动能源绿色低碳转型，促进电力事业可持续发展"⟩
theorem rule_a47a0798b4f2_7 (e : Evidence) (cs : List Claim) :
    review check_a47a0798b4f2_7 e cs = .matchesText ↔ applies check_a47a0798b4f2_7 e cs :=
  matches_iff check_a47a0798b4f2_7 e cs
example : tests check_a47a0798b4f2_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《临沂市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f58898987ed9
原文节选
第十三条（节选）　鼓励和支持电梯配置应急救援备用电源，在电梯机房内加装空气调节器等环境温度控制设施、设备。
政策表述与事项
-/
def check_43edd8188fe4_13 : Rule := ⟨"", [.encourage, .support], .none, "电梯配置应急救援备用电源，在电梯机房内加装空气调节器等环境温度控制设施、设备"⟩
theorem rule_43edd8188fe4_13 (e : Evidence) (cs : List Claim) :
    review check_43edd8188fe4_13 e cs = .matchesText ↔ applies check_43edd8188fe4_13 e cs :=
  matches_iff check_43edd8188fe4_13 e cs
example : tests check_43edd8188fe4_13 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《临沂市红色文化保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d695421099d
原文节选
第三十八条（节选）　鼓励和支持以沂蒙精神为主题的文学、影视、戏剧、音乐等文艺作品的创作生产，努力推出更多思想精深、艺术精湛、制作精良的精品力作。
政策表述与事项
-/
def check_8f262eb76525_38 : Rule := ⟨"", [.encourage, .support], .none, "以沂蒙精神为主题的文学、影视、戏剧、音乐等文艺作品的创作生产，努力推出更多思想精深、艺术精湛、制作精良的精品力作"⟩
theorem rule_8f262eb76525_38 (e : Evidence) (cs : List Claim) :
    review check_8f262eb76525_38 e cs = .matchesText ↔ applies check_8f262eb76525_38 e cs :=
  matches_iff check_8f262eb76525_38 e cs
example : tests check_8f262eb76525_38 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《临沂市红色文化保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d695421099d
原文节选
第四十八条（节选）　鼓励社会公众积极参与沂蒙精神的学习、研究、宣传活动，自觉践行沂蒙精神，培育爱国情怀、敬业精神、诚信意识、友善品格，逐步形成全民传承与弘扬沂蒙精神的良好社会风尚。
政策表述与事项
-/
def check_8f262eb76525_48 : Rule := ⟨"", [.encourage], .none, "社会公众积极参与沂蒙精神的学习、研究、宣传活动，自觉践行沂蒙精神，培育爱国情怀、敬业精神、诚信意识、友善品格，逐步形成全民传承与弘扬沂蒙精神的良好社会风尚"⟩
theorem rule_8f262eb76525_48 (e : Evidence) (cs : List Claim) :
    review check_8f262eb76525_48 e cs = .matchesText ↔ applies check_8f262eb76525_48 e cs :=
  matches_iff check_8f262eb76525_48 e cs
example : tests check_8f262eb76525_48 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
