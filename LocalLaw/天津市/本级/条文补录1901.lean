import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《中国（天津）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183cb0c674e6ffe
原文节选
第十条（节选）　鼓励、支持自贸试验区管委会创新体制机制，在自贸试验区管委会设立承担相应行政职能、实行企业化管理的法定机构，具体负责自贸试验区制度政策研究、产业创新发展等工作。
政策表述与事项
-/
def check_fa197034e485_10 : Rule := ⟨"", [.encourage, .support], .none, "自贸试验区管委会创新体制机制，在自贸试验区管委会设立承担相应行政职能、实行企业化管理的法定机构，具体负责自贸试验区制度政策研究、产业创新发展等工作"⟩
theorem rule_fa197034e485_10 (e : Evidence) (cs : List Claim) :
    review check_fa197034e485_10 e cs = .matchesText ↔ applies check_fa197034e485_10 e cs :=
  matches_iff check_fa197034e485_10 e cs
example : tests check_fa197034e485_10 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（天津）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183cb0c674e6ffe
原文节选
第二十一条（节选）　鼓励取得国际资质的外籍和港澳台地区专业服务人员和机构，在自贸试验区内依照国家有关规定开展相关业务。
政策表述与事项
-/
def check_fa197034e485_21 : Rule := ⟨"", [.encourage], .none, "取得国际资质的外籍和港澳台地区专业服务人员和机构，在自贸试验区内依照国家有关规定开展相关业务"⟩
theorem rule_fa197034e485_21 (e : Evidence) (cs : List Claim) :
    review check_fa197034e485_21 e cs = .matchesText ↔ applies check_fa197034e485_21 e cs :=
  matches_iff check_fa197034e485_21 e cs
example : tests check_fa197034e485_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（天津）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183cb0c674e6ffe
原文节选
第二十二条（节选）　支持自贸试验区内自然人、法人和其他组织开展多种形式的境外投资合作，对投资主体直接开展的非敏感类项目依法实行备案管理。
政策表述与事项
-/
def check_fa197034e485_22 : Rule := ⟨"", [.support], .none, "自贸试验区内自然人、法人和其他组织开展多种形式的境外投资合作，对投资主体直接开展的非敏感类项目依法实行备案管理"⟩
theorem rule_fa197034e485_22 (e : Evidence) (cs : List Claim) :
    review check_fa197034e485_22 e cs = .matchesText ↔ applies check_fa197034e485_22 e cs :=
  matches_iff check_fa197034e485_22 e cs
example : tests check_fa197034e485_22 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（天津）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183cb0c674e6ffe
原文节选
第二十三条（节选）　支持自贸试验区建设创新创业特区，聚集高水平创新创业资源，构建完善的创新创业体系，营造大众创业、万众创新的环境。
政策表述与事项
-/
def check_fa197034e485_23 : Rule := ⟨"", [.support], .none, "自贸试验区建设创新创业特区，聚集高水平创新创业资源，构建完善的创新创业体系，营造大众创业、万众创新的环境"⟩
theorem rule_fa197034e485_23 (e : Evidence) (cs : List Claim) :
    review check_fa197034e485_23 e cs = .matchesText ↔ applies check_fa197034e485_23 e cs :=
  matches_iff check_fa197034e485_23 e cs
example : tests check_fa197034e485_23 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（天津）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183cb0c674e6ffe
原文节选
第三十七条（节选）　鼓励各类金融机构根据国家规定，在自贸试验区进行金融产品、业务、服务和风险管理等方面的创新。
政策表述与事项
-/
def check_fa197034e485_37 : Rule := ⟨"", [.encourage], .none, "各类金融机构根据国家规定，在自贸试验区进行金融产品、业务、服务和风险管理等方面的创新"⟩
theorem rule_fa197034e485_37 (e : Evidence) (cs : List Claim) :
    review check_fa197034e485_37 e cs = .matchesText ↔ applies check_fa197034e485_37 e cs :=
  matches_iff check_fa197034e485_37 e cs
example : tests check_fa197034e485_37 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（天津）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183cb0c674e6ffe
原文节选
第三十九条（节选）　支持银行探索离岸转手买卖的真实性管理创新，为企业在自贸试验区开展真实合规离岸贸易业务提供优质金融服务。
政策表述与事项
-/
def check_fa197034e485_39 : Rule := ⟨"", [.support], .none, "银行探索离岸转手买卖的真实性管理创新，为企业在自贸试验区开展真实合规离岸贸易业务提供优质金融服务"⟩
theorem rule_fa197034e485_39 (e : Evidence) (cs : List Claim) :
    review check_fa197034e485_39 e cs = .matchesText ↔ applies check_fa197034e485_39 e cs :=
  matches_iff check_fa197034e485_39 e cs
example : tests check_fa197034e485_39 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（天津）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183cb0c674e6ffe
原文节选
第四十五条（节选）　支持绿色金融评级机构发展，参与制定和应用国际领先的绿色金融标准。
政策表述与事项
-/
def check_fa197034e485_45 : Rule := ⟨"", [.support], .none, "绿色金融评级机构发展，参与制定和应用国际领先的绿色金融标准"⟩
theorem rule_fa197034e485_45 (e : Evidence) (cs : List Claim) :
    review check_fa197034e485_45 e cs = .matchesText ↔ applies check_fa197034e485_45 e cs :=
  matches_iff check_fa197034e485_45 e cs
example : tests check_fa197034e485_45 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（天津）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183cb0c674e6ffe
原文节选
第四十八条（节选）　支持优化内陆营销网络布局，按照国家规定实施启运港退税政策。
政策表述与事项
-/
def check_fa197034e485_48 : Rule := ⟨"", [.support], .none, "优化内陆营销网络布局，按照国家规定实施启运港退税政策"⟩
theorem rule_fa197034e485_48 (e : Evidence) (cs : List Claim) :
    review check_fa197034e485_48 e cs = .matchesText ↔ applies check_fa197034e485_48 e cs :=
  matches_iff check_fa197034e485_48 e cs
example : tests check_fa197034e485_48 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（天津）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183cb0c674e6ffe
原文节选
第五十一条（节选）　支持京津冀地区金融机构在自贸试验区开展跨区域金融协同创新与合作，优化金融资源配置。
政策表述与事项
-/
def check_fa197034e485_51 : Rule := ⟨"", [.support], .none, "京津冀地区金融机构在自贸试验区开展跨区域金融协同创新与合作，优化金融资源配置"⟩
theorem rule_fa197034e485_51 (e : Evidence) (cs : List Claim) :
    review check_fa197034e485_51 e cs = .matchesText ↔ applies check_fa197034e485_51 e cs :=
  matches_iff check_fa197034e485_51 e cs
example : tests check_fa197034e485_51 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（天津）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183cb0c674e6ffe
原文节选
第五十三条（节选）　鼓励京津冀三地产权交易市场、技术交易市场、排污权交易市场和碳排放权交易市场在自贸试验区内开展合作，促进区域排污权指标有偿分配使用。
政策表述与事项
-/
def check_fa197034e485_53 : Rule := ⟨"", [.encourage], .none, "京津冀三地产权交易市场、技术交易市场、排污权交易市场和碳排放权交易市场在自贸试验区内开展合作，促进区域排污权指标有偿分配使用"⟩
theorem rule_fa197034e485_53 (e : Evidence) (cs : List Claim) :
    review check_fa197034e485_53 e cs = .matchesText ↔ applies check_fa197034e485_53 e cs :=
  matches_iff check_fa197034e485_53 e cs
example : tests check_fa197034e485_53 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（天津）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183cb0c674e6ffe
原文节选
第六十四条（节选）　支持中国国际经济贸易仲裁委员会、中国海事仲裁委员会、天津仲裁委员会等仲裁机构，在自贸试验区设立机构，开展仲裁业务。
政策表述与事项
-/
def check_fa197034e485_64 : Rule := ⟨"", [.support], .none, "中国国际经济贸易仲裁委员会、中国海事仲裁委员会、天津仲裁委员会等仲裁机构，在自贸试验区设立机构，开展仲裁业务"⟩
theorem rule_fa197034e485_64 (e : Evidence) (cs : List Claim) :
    review check_fa197034e485_64 e cs = .matchesText ↔ applies check_fa197034e485_64 e cs :=
  matches_iff check_fa197034e485_64 e cs
example : tests check_fa197034e485_64 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（天津）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183cb0c674e6ffe
原文节选
第六十五条（节选）　鼓励律师事务所、会计师事务所和知识产权服务、报关报检、检验检测、认证、船舶船员代理、评估、公证、司法鉴定、信用服务等专业服务机构，在自贸试验区开展业务。
政策表述与事项
-/
def check_fa197034e485_65 : Rule := ⟨"", [.encourage], .none, "律师事务所、会计师事务所和知识产权服务、报关报检、检验检测、认证、船舶船员代理、评估、公证、司法鉴定、信用服务等专业服务机构，在自贸试验区开展业务"⟩
theorem rule_fa197034e485_65 (e : Evidence) (cs : List Claim) :
    review check_fa197034e485_65 e cs = .matchesText ↔ applies check_fa197034e485_65 e cs :=
  matches_iff check_fa197034e485_65 e cs
example : tests check_fa197034e485_65 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ec8e3282235
原文节选
第二十一条（节选）　鼓励高等学校、研究开发机构在示范区组建知识产权运营机构，进行知识产权资产管理，开展科技成果转移转化；
政策表述与事项
-/
def check_3a3560ea55e1_21 : Rule := ⟨"", [.encourage], .none, "高等学校、研究开发机构在示范区组建知识产权运营机构，进行知识产权资产管理，开展科技成果转移转化"⟩
theorem rule_3a3560ea55e1_21 (e : Evidence) (cs : List Claim) :
    review check_3a3560ea55e1_21 e cs = .matchesText ↔ applies check_3a3560ea55e1_21 e cs :=
  matches_iff check_3a3560ea55e1_21 e cs
example : tests check_3a3560ea55e1_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ec8e3282235
原文节选
第二十三条（节选）　鼓励在示范区设立科技成果转移转化服务机构，开展科技成果转移转化活动。
政策表述与事项
-/
def check_3a3560ea55e1_23 : Rule := ⟨"", [.encourage], .none, "在示范区设立科技成果转移转化服务机构，开展科技成果转移转化活动"⟩
theorem rule_3a3560ea55e1_23 (e : Evidence) (cs : List Claim) :
    review check_3a3560ea55e1_23 e cs = .matchesText ↔ applies check_3a3560ea55e1_23 e cs :=
  matches_iff check_3a3560ea55e1_23 e cs
example : tests check_3a3560ea55e1_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ec8e3282235
原文节选
第三十条（节选）　支持国内外知名企业、高等学校、研究开发机构、高端研究咨询机构在示范区内建立人才培养机构，探索创新人才合作、人力资源服务模式。
政策表述与事项
-/
def check_3a3560ea55e1_30 : Rule := ⟨"", [.support], .none, "国内外知名企业、高等学校、研究开发机构、高端研究咨询机构在示范区内建立人才培养机构，探索创新人才合作、人力资源服务模式"⟩
theorem rule_3a3560ea55e1_30 (e : Evidence) (cs : List Claim) :
    review check_3a3560ea55e1_30 e cs = .matchesText ↔ applies check_3a3560ea55e1_30 e cs :=
  matches_iff check_3a3560ea55e1_30 e cs
example : tests check_3a3560ea55e1_30 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ec8e3282235
原文节选
第三十六条（节选）　支持在示范区创新服务京津冀协同发展的体制机制，优化区域科技协同创新能力，聚集和利用高端创新资源，积极开展科技项目研发合作，打造自主创新的重要源头和原始创新的主要策源地。
政策表述与事项
-/
def check_3a3560ea55e1_36 : Rule := ⟨"", [.support], .none, "在示范区创新服务京津冀协同发展的体制机制，优化区域科技协同创新能力，聚集和利用高端创新资源，积极开展科技项目研发合作，打造自主创新的重要源头和原始创新的主要策源地"⟩
theorem rule_3a3560ea55e1_36 (e : Evidence) (cs : List Claim) :
    review check_3a3560ea55e1_36 e cs = .matchesText ↔ applies check_3a3560ea55e1_36 e cs :=
  matches_iff check_3a3560ea55e1_36 e cs
example : tests check_3a3560ea55e1_36 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ec8e3282235
原文节选
第三十七条（节选）　支持建立中国（天津）自由贸易试验区与示范区发展联动机制，合作开展改革创新工作，推动自贸试验区改革试点经验在示范区率先复制。
政策表述与事项
-/
def check_3a3560ea55e1_37 : Rule := ⟨"", [.support], .none, "建立中国（天津）自由贸易试验区与示范区发展联动机制，合作开展改革创新工作，推动自贸试验区改革试点经验在示范区率先复制"⟩
theorem rule_3a3560ea55e1_37 (e : Evidence) (cs : List Claim) :
    review check_3a3560ea55e1_37 e cs = .matchesText ↔ applies check_3a3560ea55e1_37 e cs :=
  matches_iff check_3a3560ea55e1_37 e cs
example : tests check_3a3560ea55e1_37 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市专利促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199d21b2f4c6224
原文节选
第五条（节选）　本市支持中国（天津）自由贸易试验区、天津经济技术开发区、天津港保税区、天津滨海高新技术产业开发区、天开高教科创园等依照国家授权和本市有关规定，探索专利促进的改革创新措施，创造可复制推广的经验。
政策表述与事项
-/
def check_2e1a026705c4_5 : Rule := ⟨"本市", [.support], .none, "中国（天津）自由贸易试验区、天津经济技术开发区、天津港保税区、天津滨海高新技术产业开发区、天开高教科创园等依照国家授权和本市有关规定，探索专利促进的改革创新措施，创造可复制推广的经验"⟩
theorem rule_2e1a026705c4_5 (e : Evidence) (cs : List Claim) :
    review check_2e1a026705c4_5 e cs = .matchesText ↔ applies check_2e1a026705c4_5 e cs :=
  matches_iff check_2e1a026705c4_5 e cs
example : tests check_2e1a026705c4_5 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市专利促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199d21b2f4c6224
原文节选
第十条（节选）　支持和引导企业、高等学校、科研机构、医疗卫生机构等，通过原始创新、集成创新、引进消化吸收再创新等方式，培育和形成高价值专利、专利组合和专利密集型产品。
政策表述与事项
-/
def check_2e1a026705c4_10 : Rule := ⟨"", [.support, .guide], .none, "企业、高等学校、科研机构、医疗卫生机构等，通过原始创新、集成创新、引进消化吸收再创新等方式，培育和形成高价值专利、专利组合和专利密集型产品"⟩
theorem rule_2e1a026705c4_10 (e : Evidence) (cs : List Claim) :
    review check_2e1a026705c4_10 e cs = .matchesText ↔ applies check_2e1a026705c4_10 e cs :=
  matches_iff check_2e1a026705c4_10 e cs
example : tests check_2e1a026705c4_10 =
    [.notStated, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市专利促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199d21b2f4c6224
原文节选
第二十四条（节选）　鼓励被授予专利权的单位通过制定专利技术转化管理规定或者与发明人、设计人书面约定的方式，明确职务发明的收益分配比例、转化决策机制、转化费用分担、专利维持费用等内容。
政策表述与事项
-/
def check_2e1a026705c4_24 : Rule := ⟨"", [.encourage], .none, "被授予专利权的单位通过制定专利技术转化管理规定或者与发明人、设计人书面约定的方式，明确职务发明的收益分配比例、转化决策机制、转化费用分担、专利维持费用等内容"⟩
theorem rule_2e1a026705c4_24 (e : Evidence) (cs : List Claim) :
    review check_2e1a026705c4_24 e cs = .matchesText ↔ applies check_2e1a026705c4_24 e cs :=
  matches_iff check_2e1a026705c4_24 e cs
example : tests check_2e1a026705c4_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市专利促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199d21b2f4c6224
原文节选
第二十九条（节选）　鼓励高等学校、科研机构、医疗卫生机构以基本许可费加提成的方式计算专利许可费，降低企业产业化成本。
政策表述与事项
-/
def check_2e1a026705c4_29 : Rule := ⟨"", [.encourage], .none, "高等学校、科研机构、医疗卫生机构以基本许可费加提成的方式计算专利许可费，降低企业产业化成本"⟩
theorem rule_2e1a026705c4_29 (e : Evidence) (cs : List Claim) :
    review check_2e1a026705c4_29 e cs = .matchesText ↔ applies check_2e1a026705c4_29 e cs :=
  matches_iff check_2e1a026705c4_29 e cs
example : tests check_2e1a026705c4_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市专利促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199d21b2f4c6224
原文节选
第三十条（节选）　鼓励和引导高等学校、科研机构按照先使用后付费方式把科技成果许可给中小微企业使用。
政策表述与事项
-/
def check_2e1a026705c4_30 : Rule := ⟨"", [.encourage, .guide], .none, "高等学校、科研机构按照先使用后付费方式把科技成果许可给中小微企业使用"⟩
theorem rule_2e1a026705c4_30 (e : Evidence) (cs : List Claim) :
    review check_2e1a026705c4_30 e cs = .matchesText ↔ applies check_2e1a026705c4_30 e cs :=
  matches_iff check_2e1a026705c4_30 e cs
example : tests check_2e1a026705c4_30 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c73d560972242
原文节选
第十一条（节选）　鼓励医疗机构依托中医优势病种和特色疗法等，提升中医药服务水平。
政策表述与事项
-/
def check_fe8bfe3d2452_11 : Rule := ⟨"", [.encourage], .none, "医疗机构依托中医优势病种和特色疗法等，提升中医药服务水平"⟩
theorem rule_fe8bfe3d2452_11 (e : Evidence) (cs : List Claim) :
    review check_fe8bfe3d2452_11 e cs = .matchesText ↔ applies check_fe8bfe3d2452_11 e cs :=
  matches_iff check_fe8bfe3d2452_11 e cs
example : tests check_fe8bfe3d2452_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c73d560972242
原文节选
第二十一条（节选）　本市支持综合医院、专科医院等医疗机构开展中西医协作诊疗模式，建立中西医多学科诊疗体系。
政策表述与事项
-/
def check_fe8bfe3d2452_21 : Rule := ⟨"本市", [.support], .none, "综合医院、专科医院等医疗机构开展中西医协作诊疗模式，建立中西医多学科诊疗体系"⟩
theorem rule_fe8bfe3d2452_21 (e : Evidence) (cs : List Claim) :
    review check_fe8bfe3d2452_21 e cs = .matchesText ↔ applies check_fe8bfe3d2452_21 e cs :=
  matches_iff check_fe8bfe3d2452_21 e cs
example : tests check_fe8bfe3d2452_21 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c73d560972242
原文节选
第二十三条（节选）　支持中药生产企业装备升级、技术集成和工艺创新，推动中药生产工艺和流程标准化、现代化、智能化，促进中药产业高质量发展。
政策表述与事项
-/
def check_fe8bfe3d2452_23 : Rule := ⟨"", [.support], .none, "中药生产企业装备升级、技术集成和工艺创新，推动中药生产工艺和流程标准化、现代化、智能化，促进中药产业高质量发展"⟩
theorem rule_fe8bfe3d2452_23 (e : Evidence) (cs : List Claim) :
    review check_fe8bfe3d2452_23 e cs = .matchesText ↔ applies check_fe8bfe3d2452_23 e cs :=
  matches_iff check_fe8bfe3d2452_23 e cs
example : tests check_fe8bfe3d2452_23 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c73d560972242
原文节选
第三十一条（节选）　本市鼓励中医药与养老、文化、旅游、体育等产业融合发展，开发推广特色中医药健康产品和服务项目。
政策表述与事项
-/
def check_fe8bfe3d2452_31 : Rule := ⟨"本市", [.encourage], .none, "中医药与养老、文化、旅游、体育等产业融合发展，开发推广特色中医药健康产品和服务项目"⟩
theorem rule_fe8bfe3d2452_31 (e : Evidence) (cs : List Claim) :
    review check_fe8bfe3d2452_31 e cs = .matchesText ↔ applies check_fe8bfe3d2452_31 e cs :=
  matches_iff check_fe8bfe3d2452_31 e cs
example : tests check_fe8bfe3d2452_31 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c790cc9d66537
原文节选
第六十条（节选）　鼓励在符合国土空间规划前提下，通过村庄整治、宅基地整理等方式节约建设用地，有效利用农村零星分散的存量建设用地；
政策表述与事项
-/
def check_a8975c7c9aa4_60 : Rule := ⟨"", [.encourage], .none, "在符合国土空间规划前提下，通过村庄整治、宅基地整理等方式节约建设用地，有效利用农村零星分散的存量建设用地"⟩
theorem rule_a8975c7c9aa4_60 (e : Evidence) (cs : List Claim) :
    review check_a8975c7c9aa4_60 e cs = .matchesText ↔ applies check_a8975c7c9aa4_60 e cs :=
  matches_iff check_a8975c7c9aa4_60 e cs
example : tests check_a8975c7c9aa4_60 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d72fff0ec10dd
原文节选
第九条（节选）　本市支持天开高教科创园、滨海新区等先行先试，推进人才发展工作改革，创造可复制推广的经验。
政策表述与事项
-/
def check_78f151ec4977_9 : Rule := ⟨"本市", [.support], .none, "天开高教科创园、滨海新区等先行先试，推进人才发展工作改革，创造可复制推广的经验"⟩
theorem rule_78f151ec4977_9 (e : Evidence) (cs : List Claim) :
    review check_78f151ec4977_9 e cs = .matchesText ↔ applies check_78f151ec4977_9 e cs :=
  matches_iff check_78f151ec4977_9 e cs
example : tests check_78f151ec4977_9 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d72fff0ec10dd
原文节选
第十五条（节选）　本市支持开展国际学术交流活动，组织高水平人才出国（境）开展学习培训、学术交流等活动。
政策表述与事项
-/
def check_78f151ec4977_15 : Rule := ⟨"本市", [.support], .none, "开展国际学术交流活动，组织高水平人才出国（境）开展学习培训、学术交流等活动"⟩
theorem rule_78f151ec4977_15 (e : Evidence) (cs : List Claim) :
    review check_78f151ec4977_15 e cs = .matchesText ↔ applies check_78f151ec4977_15 e cs :=
  matches_iff check_78f151ec4977_15 e cs
example : tests check_78f151ec4977_15 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d72fff0ec10dd
原文节选
第二十八条（节选）　本市鼓励高等学校、科研机构、企业事业单位、社会组织与相关区人民政府共建留学回国人员创业园、海外人才离岸创新创业基地等载体，创新网络招聘、海外招聘、以才荐才等形式，畅通留学回国人员来津创新创业渠道。
政策表述与事项
-/
def check_78f151ec4977_28 : Rule := ⟨"本市", [.encourage], .none, "高等学校、科研机构、企业事业单位、社会组织与相关区人民政府共建留学回国人员创业园、海外人才离岸创新创业基地等载体，创新网络招聘、海外招聘、以才荐才等形式，畅通留学回国人员来津创新创业渠道"⟩
theorem rule_78f151ec4977_28 (e : Evidence) (cs : List Claim) :
    review check_78f151ec4977_28 e cs = .matchesText ↔ applies check_78f151ec4977_28 e cs :=
  matches_iff check_78f151ec4977_28 e cs
example : tests check_78f151ec4977_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d72fff0ec10dd
原文节选
第三十三条（节选）　本市鼓励高等学校、科研机构设置一定比例的流动岗位，引进有创新实践经验的企业家和企业科技人员兼职从事教学和科研工作。
政策表述与事项
-/
def check_78f151ec4977_33 : Rule := ⟨"本市", [.encourage], .none, "高等学校、科研机构设置一定比例的流动岗位，引进有创新实践经验的企业家和企业科技人员兼职从事教学和科研工作"⟩
theorem rule_78f151ec4977_33 (e : Evidence) (cs : List Claim) :
    review check_78f151ec4977_33 e cs = .matchesText ↔ applies check_78f151ec4977_33 e cs :=
  matches_iff check_78f151ec4977_33 e cs
example : tests check_78f151ec4977_33 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d72fff0ec10dd
原文节选
第三十九条（节选）　本市鼓励高等学校、科研机构等事业单位科研人员，通过离岗创办企业、兼职创新、在职创办企业、到企业工作或者参与项目合作等方式创新创业。
政策表述与事项
-/
def check_78f151ec4977_39 : Rule := ⟨"本市", [.encourage], .none, "高等学校、科研机构等事业单位科研人员，通过离岗创办企业、兼职创新、在职创办企业、到企业工作或者参与项目合作等方式创新创业"⟩
theorem rule_78f151ec4977_39 (e : Evidence) (cs : List Claim) :
    review check_78f151ec4977_39 e cs = .matchesText ↔ applies check_78f151ec4977_39 e cs :=
  matches_iff check_78f151ec4977_39 e cs
example : tests check_78f151ec4977_39 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d72fff0ec10dd
原文节选
第四十二条（节选）　本市鼓励国有企业事业单位采用年薪制、协议工资制、项目工资等方式，合理确定高层次和急需紧缺人才的薪酬。
政策表述与事项
-/
def check_78f151ec4977_42 : Rule := ⟨"本市", [.encourage], .none, "国有企业事业单位采用年薪制、协议工资制、项目工资等方式，合理确定高层次和急需紧缺人才的薪酬"⟩
theorem rule_78f151ec4977_42 (e : Evidence) (cs : List Claim) :
    review check_78f151ec4977_42 e cs = .matchesText ↔ applies check_78f151ec4977_42 e cs :=
  matches_iff check_78f151ec4977_42 e cs
example : tests check_78f151ec4977_42 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d72fff0ec10dd
原文节选
第四十四条（节选）　本市鼓励企业事业单位设立首席研究员、首席科学家、首席工程师、首席技师等岗位，并根据其实际贡献给予相应待遇。
政策表述与事项
-/
def check_78f151ec4977_44 : Rule := ⟨"本市", [.encourage], .none, "企业事业单位设立首席研究员、首席科学家、首席工程师、首席技师等岗位，并根据其实际贡献给予相应待遇"⟩
theorem rule_78f151ec4977_44 (e : Evidence) (cs : List Claim) :
    review check_78f151ec4977_44 e cs = .matchesText ↔ applies check_78f151ec4977_44 e cs :=
  matches_iff check_78f151ec4977_44 e cs
example : tests check_78f151ec4977_44 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a2a994d3fa8
原文节选
第三十条（节选）　鼓励和支持高等学校、科研院所、行业协会和商会等面向企业家开展政策法规、管理知识、科技创新等培训，增强企业家发现机会、整合资源、创造价值、回馈社会的能力。
政策表述与事项
-/
def check_f1fa9058ea0b_30 : Rule := ⟨"", [.encourage, .support], .none, "高等学校、科研院所、行业协会和商会等面向企业家开展政策法规、管理知识、科技创新等培训，增强企业家发现机会、整合资源、创造价值、回馈社会的能力"⟩
theorem rule_f1fa9058ea0b_30 (e : Evidence) (cs : List Claim) :
    review check_f1fa9058ea0b_30 e cs = .matchesText ↔ applies check_f1fa9058ea0b_30 e cs :=
  matches_iff check_f1fa9058ea0b_30 e cs
example : tests check_f1fa9058ea0b_30 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6249d06f1
原文节选
第十四条（节选）　鼓励各类资本在重点产业集聚区和功能区以及利用存量国有建设用地、闲置商务楼宇和工业厂房等，建设、改造小型微型企业创业基地。
政策表述与事项
-/
def check_fd08311c2ccb_14 : Rule := ⟨"", [.encourage], .none, "各类资本在重点产业集聚区和功能区以及利用存量国有建设用地、闲置商务楼宇和工业厂房等，建设、改造小型微型企业创业基地"⟩
theorem rule_fd08311c2ccb_14 (e : Evidence) (cs : List Claim) :
    review check_fd08311c2ccb_14 e cs = .matchesText ↔ applies check_fd08311c2ccb_14 e cs :=
  matches_iff check_fd08311c2ccb_14 e cs
example : tests check_fd08311c2ccb_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6249d06f1
原文节选
第二十二条（节选）　引导中小企业及各类社会组织出资设立或者参与互助性担保机构。
政策表述与事项
-/
def check_fd08311c2ccb_22 : Rule := ⟨"", [.guide], .none, "中小企业及各类社会组织出资设立或者参与互助性担保机构"⟩
theorem rule_fd08311c2ccb_22 (e : Evidence) (cs : List Claim) :
    review check_fd08311c2ccb_22 e cs = .matchesText ↔ applies check_fd08311c2ccb_22 e cs :=
  matches_iff check_fd08311c2ccb_22 e cs
example : tests check_fd08311c2ccb_22 =
    [.notStated, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6249d06f1
原文节选
第二十六条（节选）　鼓励中小企业开展创新活动，加大科技研发投入，开发和应用先进的技术、生产工艺和设备，开发研制新产品，创新企业管理。
政策表述与事项
-/
def check_fd08311c2ccb_26 : Rule := ⟨"", [.encourage], .none, "中小企业开展创新活动，加大科技研发投入，开发和应用先进的技术、生产工艺和设备，开发研制新产品，创新企业管理"⟩
theorem rule_fd08311c2ccb_26 (e : Evidence) (cs : List Claim) :
    review check_fd08311c2ccb_26 e cs = .matchesText ↔ applies check_fd08311c2ccb_26 e cs :=
  matches_iff check_fd08311c2ccb_26 e cs
example : tests check_fd08311c2ccb_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6249d06f1
原文节选
第三十条（节选）　鼓励和支持中小企业与高等学校、科研院所加强产学研协同创新和项目交流合作，开展关键技术联合攻关，加快科技成果向企业转移，促进现有中小企业转型，发展科技型中小企业。
政策表述与事项
-/
def check_fd08311c2ccb_30 : Rule := ⟨"", [.encourage, .support], .none, "中小企业与高等学校、科研院所加强产学研协同创新和项目交流合作，开展关键技术联合攻关，加快科技成果向企业转移，促进现有中小企业转型，发展科技型中小企业"⟩
theorem rule_fd08311c2ccb_30 (e : Evidence) (cs : List Claim) :
    review check_fd08311c2ccb_30 e cs = .matchesText ↔ applies check_fd08311c2ccb_30 e cs :=
  matches_iff check_fd08311c2ccb_30 e cs
example : tests check_fd08311c2ccb_30 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6249d06f1
原文节选
第三十五条（节选）　鼓励和支持中小企业实施清洁生产、资源综合利用、节能环保等技术改造项目，实现绿色、循环、低碳发展。
政策表述与事项
-/
def check_fd08311c2ccb_35 : Rule := ⟨"", [.encourage, .support], .none, "中小企业实施清洁生产、资源综合利用、节能环保等技术改造项目，实现绿色、循环、低碳发展"⟩
theorem rule_fd08311c2ccb_35 (e : Evidence) (cs : List Claim) :
    review check_fd08311c2ccb_35 e cs = .matchesText ↔ applies check_fd08311c2ccb_35 e cs :=
  matches_iff check_fd08311c2ccb_35 e cs
example : tests check_fd08311c2ccb_35 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6249d06f1
原文节选
第三十八条（节选）　支持引导中小企业开拓国内外市场，参加境内外展览展销等商务活动；
政策表述与事项
-/
def check_fd08311c2ccb_38 : Rule := ⟨"", [.support, .guide], .none, "中小企业开拓国内外市场，参加境内外展览展销等商务活动"⟩
theorem rule_fd08311c2ccb_38 (e : Evidence) (cs : List Claim) :
    review check_fd08311c2ccb_38 e cs = .matchesText ↔ applies check_fd08311c2ccb_38 e cs :=
  matches_iff check_fd08311c2ccb_38 e cs
example : tests check_fd08311c2ccb_38 =
    [.notStated, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6249d06f1
原文节选
第四十一条（节选）　支持中小企业提高质量管理水平，落实企业产品质量主体责任。
政策表述与事项
-/
def check_fd08311c2ccb_41 : Rule := ⟨"", [.support], .none, "中小企业提高质量管理水平，落实企业产品质量主体责任"⟩
theorem rule_fd08311c2ccb_41 (e : Evidence) (cs : List Claim) :
    review check_fd08311c2ccb_41 e cs = .matchesText ↔ applies check_fd08311c2ccb_41 e cs :=
  matches_iff check_fd08311c2ccb_41 e cs
example : tests check_fd08311c2ccb_41 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6249d06f1
原文节选
第四十二条（节选）　鼓励和支持信息技术企业开发和建立行业信息技术应用平台，为中小企业信息化提供软硬件工具、项目外包、工业设计等服务。
政策表述与事项
-/
def check_fd08311c2ccb_42 : Rule := ⟨"", [.encourage, .support], .none, "信息技术企业开发和建立行业信息技术应用平台，为中小企业信息化提供软硬件工具、项目外包、工业设计等服务"⟩
theorem rule_fd08311c2ccb_42 (e : Evidence) (cs : List Claim) :
    review check_fd08311c2ccb_42 e cs = .matchesText ↔ applies check_fd08311c2ccb_42 e cs :=
  matches_iff check_fd08311c2ccb_42 e cs
example : tests check_fd08311c2ccb_42 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市促进会展业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192797037a11097
原文节选
第二十三条（节选）　支持会展企业运用现代信息技术举办网上会展活动，推动线上线下双线融合创新发展。
政策表述与事项
-/
def check_cadd6af4b158_23 : Rule := ⟨"", [.support], .none, "会展企业运用现代信息技术举办网上会展活动，推动线上线下双线融合创新发展"⟩
theorem rule_cadd6af4b158_23 (e : Evidence) (cs : List Claim) :
    review check_cadd6af4b158_23 e cs = .matchesText ↔ applies check_cadd6af4b158_23 e cs :=
  matches_iff check_cadd6af4b158_23 e cs
example : tests check_cadd6af4b158_23 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市促进会展业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192797037a11097
原文节选
第三十六条（节选）　鼓励行业组织、企业事业单位积极参与国际会展行业标准认证，推行会展行业标准化运营，推动建立会展管理和服务领域相关标准。
政策表述与事项
-/
def check_cadd6af4b158_36 : Rule := ⟨"", [.encourage], .none, "行业组织、企业事业单位积极参与国际会展行业标准认证，推行会展行业标准化运营，推动建立会展管理和服务领域相关标准"⟩
theorem rule_cadd6af4b158_36 (e : Evidence) (cs : List Claim) :
    review check_cadd6af4b158_36 e cs = .matchesText ↔ applies check_cadd6af4b158_36 e cs :=
  matches_iff check_cadd6af4b158_36 e cs
example : tests check_cadd6af4b158_36 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市促进商业发展若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c635f10704
原文节选
第十一条（节选）　本市鼓励各类投资主体按照商业布局规划，建设和改造居民生活必备的商业设施。
政策表述与事项
-/
def check_40171d116b14_11 : Rule := ⟨"本市", [.encourage], .none, "各类投资主体按照商业布局规划，建设和改造居民生活必备的商业设施"⟩
theorem rule_40171d116b14_11 (e : Evidence) (cs : List Claim) :
    review check_40171d116b14_11 e cs = .matchesText ↔ applies check_40171d116b14_11 e cs :=
  matches_iff check_40171d116b14_11 e cs
example : tests check_40171d116b14_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市促进商业发展若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c635f10704
原文节选
第十二条（节选）　本市支持商业企业提升综合服务功能，完善服务体系。
政策表述与事项
-/
def check_40171d116b14_12 : Rule := ⟨"本市", [.support], .none, "商业企业提升综合服务功能，完善服务体系"⟩
theorem rule_40171d116b14_12 (e : Evidence) (cs : List Claim) :
    review check_40171d116b14_12 e cs = .matchesText ↔ applies check_40171d116b14_12 e cs :=
  matches_iff check_40171d116b14_12 e cs
example : tests check_40171d116b14_12 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市促进商业发展若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c635f10704
原文节选
第二十条（节选）　本市鼓励发展绿色低碳商业，减少一次性用品使用，遏制商品过度包装，推进以旧换新、收旧售新、旧货流通、再生资源回收等循环流通网络建设。
政策表述与事项
-/
def check_40171d116b14_20 : Rule := ⟨"本市", [.encourage], .none, "发展绿色低碳商业，减少一次性用品使用，遏制商品过度包装，推进以旧换新、收旧售新、旧货流通、再生资源回收等循环流通网络建设"⟩
theorem rule_40171d116b14_20 (e : Evidence) (cs : List Claim) :
    review check_40171d116b14_20 e cs = .matchesText ↔ applies check_40171d116b14_20 e cs :=
  matches_iff check_40171d116b14_20 e cs
example : tests check_40171d116b14_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市促进大数据发展应用条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ee680a6e49d3
原文节选
第二十六条（节选）　鼓励、支持公民、法人和其他组织利用政务数据创新产品和技术，发挥数据资源的经济价值和社会效益。
政策表述与事项
-/
def check_2523c83fab3b_26 : Rule := ⟨"", [.encourage, .support], .none, "公民、法人和其他组织利用政务数据创新产品和技术，发挥数据资源的经济价值和社会效益"⟩
theorem rule_2523c83fab3b_26 (e : Evidence) (cs : List Claim) :
    review check_2523c83fab3b_26 e cs = .matchesText ↔ applies check_2523c83fab3b_26 e cs :=
  matches_iff check_2523c83fab3b_26 e cs
example : tests check_2523c83fab3b_26 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市促进大数据发展应用条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ee680a6e49d3
原文节选
第二十七条（节选）　鼓励行业协会、学会、商会等组织以及从事供水、供电、供气、供热、公共交通等公共服务的企业依法收集、存储相关数据，按照本市有关规定向市和区政务数据平台提供，用于数据的共享和开放。
政策表述与事项
-/
def check_2523c83fab3b_27 : Rule := ⟨"", [.encourage], .none, "行业协会、学会、商会等组织以及从事供水、供电、供气、供热、公共交通等公共服务的企业依法收集、存储相关数据，按照本市有关规定向市和区政务数据平台提供，用于数据的共享和开放"⟩
theorem rule_2523c83fab3b_27 (e : Evidence) (cs : List Claim) :
    review check_2523c83fab3b_27 e cs = .matchesText ↔ applies check_2523c83fab3b_27 e cs :=
  matches_iff check_2523c83fab3b_27 e cs
example : tests check_2523c83fab3b_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市促进天开高教科创园发展条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019111fc108e1bc2
原文节选
第十六条（节选）　支持天开高教科创园企业承担国家和本市重大科技任务，联合科研院所、高等学校及产业链上下游企业等，协同开展产业关键核心技术、前沿技术攻关等活动。
政策表述与事项
-/
def check_02801c824f6b_16 : Rule := ⟨"", [.support], .none, "天开高教科创园企业承担国家和本市重大科技任务，联合科研院所、高等学校及产业链上下游企业等，协同开展产业关键核心技术、前沿技术攻关等活动"⟩
theorem rule_02801c824f6b_16 (e : Evidence) (cs : List Claim) :
    review check_02801c824f6b_16 e cs = .matchesText ↔ applies check_02801c824f6b_16 e cs :=
  matches_iff check_02801c824f6b_16 e cs
example : tests check_02801c824f6b_16 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市促进天开高教科创园发展条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019111fc108e1bc2
原文节选
第十七条（节选）　支持天开高教科创园构建学科、人才与产业融合的创新发展模式，依托高等学校凝聚智慧、汇聚人才、集聚产业。
政策表述与事项
-/
def check_02801c824f6b_17 : Rule := ⟨"", [.support], .none, "天开高教科创园构建学科、人才与产业融合的创新发展模式，依托高等学校凝聚智慧、汇聚人才、集聚产业"⟩
theorem rule_02801c824f6b_17 (e : Evidence) (cs : List Claim) :
    review check_02801c824f6b_17 e cs = .matchesText ↔ applies check_02801c824f6b_17 e cs :=
  matches_iff check_02801c824f6b_17 e cs
example : tests check_02801c824f6b_17 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市促进天开高教科创园发展条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019111fc108e1bc2
原文节选
第二十四条（节选）　鼓励高等学校、科研院所等的科研人员利用横向科研项目结余经费在天开高教科创园创办科技企业，促进科技成果转化。
政策表述与事项
-/
def check_02801c824f6b_24 : Rule := ⟨"", [.encourage], .none, "高等学校、科研院所等的科研人员利用横向科研项目结余经费在天开高教科创园创办科技企业，促进科技成果转化"⟩
theorem rule_02801c824f6b_24 (e : Evidence) (cs : List Claim) :
    review check_02801c824f6b_24 e cs = .matchesText ↔ applies check_02801c824f6b_24 e cs :=
  matches_iff check_02801c824f6b_24 e cs
example : tests check_02801c824f6b_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市促进天开高教科创园发展条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019111fc108e1bc2
原文节选
第二十五条（节选）　支持获得国家级、省部级技术发明奖、科技进步奖、专利奖等的科技成果，以及国家级创新创业大赛获奖项目在天开高教科创园落地转化。
政策表述与事项
-/
def check_02801c824f6b_25 : Rule := ⟨"", [.support], .none, "获得国家级、省部级技术发明奖、科技进步奖、专利奖等的科技成果，以及国家级创新创业大赛获奖项目在天开高教科创园落地转化"⟩
theorem rule_02801c824f6b_25 (e : Evidence) (cs : List Claim) :
    review check_02801c824f6b_25 e cs = .matchesText ↔ applies check_02801c824f6b_25 e cs :=
  matches_iff check_02801c824f6b_25 e cs
example : tests check_02801c824f6b_25 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市促进天开高教科创园发展条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019111fc108e1bc2
原文节选
第三十条（节选）　支持天开高教科创园加强众创空间、科技企业孵化器等孵化载体建设，构建全生命周期的科技企业孵化育成体系。
政策表述与事项
-/
def check_02801c824f6b_30 : Rule := ⟨"", [.support], .none, "天开高教科创园加强众创空间、科技企业孵化器等孵化载体建设，构建全生命周期的科技企业孵化育成体系"⟩
theorem rule_02801c824f6b_30 (e : Evidence) (cs : List Claim) :
    review check_02801c824f6b_30 e cs = .matchesText ↔ applies check_02801c824f6b_30 e cs :=
  matches_iff check_02801c824f6b_30 e cs
example : tests check_02801c824f6b_30 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市促进天开高教科创园发展条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019111fc108e1bc2
原文节选
第三十二条（节选）　支持打造与本市资源禀赋相关联的创新型产业集群，培育形成引领全国的产业新赛道，以科技成果服务支撑产业高质量发展。
政策表述与事项
-/
def check_02801c824f6b_32 : Rule := ⟨"", [.support], .none, "打造与本市资源禀赋相关联的创新型产业集群，培育形成引领全国的产业新赛道，以科技成果服务支撑产业高质量发展"⟩
theorem rule_02801c824f6b_32 (e : Evidence) (cs : List Claim) :
    review check_02801c824f6b_32 e cs = .matchesText ↔ applies check_02801c824f6b_32 e cs :=
  matches_iff check_02801c824f6b_32 e cs
example : tests check_02801c824f6b_32 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市促进天开高教科创园发展条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019111fc108e1bc2
原文节选
第三十三条（节选）　本市支持天开高教科创园先行先试，实施更加积极、更加开放、更加有效的人才政策，创新人才工作机制，引育高端人才，打造人才聚集高地。
政策表述与事项
-/
def check_02801c824f6b_33 : Rule := ⟨"本市", [.support], .none, "天开高教科创园先行先试，实施更加积极、更加开放、更加有效的人才政策，创新人才工作机制，引育高端人才，打造人才聚集高地"⟩
theorem rule_02801c824f6b_33 (e : Evidence) (cs : List Claim) :
    review check_02801c824f6b_33 e cs = .matchesText ↔ applies check_02801c824f6b_33 e cs :=
  matches_iff check_02801c824f6b_33 e cs
example : tests check_02801c824f6b_33 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市促进天开高教科创园发展条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019111fc108e1bc2
原文节选
第三十五条（节选）　鼓励高等学校、科研院所等事业单位科研人员，通过离岗创办企业、兼职创新、在职创办企业、到企业工作或者参与项目合作等方式到天开高教科创园创新创业。
政策表述与事项
-/
def check_02801c824f6b_35 : Rule := ⟨"", [.encourage], .none, "高等学校、科研院所等事业单位科研人员，通过离岗创办企业、兼职创新、在职创办企业、到企业工作或者参与项目合作等方式到天开高教科创园创新创业"⟩
theorem rule_02801c824f6b_35 (e : Evidence) (cs : List Claim) :
    review check_02801c824f6b_35 e cs = .matchesText ↔ applies check_02801c824f6b_35 e cs :=
  matches_iff check_02801c824f6b_35 e cs
example : tests check_02801c824f6b_35 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市促进天开高教科创园发展条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019111fc108e1bc2
原文节选
第四十条（节选）　支持天开高教科创园高标准建设京津冀国家技术创新中心天津中心，遴选原创性、颠覆性技术成果，开展关键核心技术联合攻关，提升科技创新增长引擎能力。
政策表述与事项
-/
def check_02801c824f6b_40 : Rule := ⟨"", [.support], .none, "天开高教科创园高标准建设京津冀国家技术创新中心天津中心，遴选原创性、颠覆性技术成果，开展关键核心技术联合攻关，提升科技创新增长引擎能力"⟩
theorem rule_02801c824f6b_40 (e : Evidence) (cs : List Claim) :
    review check_02801c824f6b_40 e cs = .matchesText ↔ applies check_02801c824f6b_40 e cs :=
  matches_iff check_02801c824f6b_40 e cs
example : tests check_02801c824f6b_40 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市促进天开高教科创园发展条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019111fc108e1bc2
原文节选
第四十三条（节选）　支持天开高教科创园优化科创服务生态，聚集政务服务、科创服务、金融服务、商务服务、知识服务等服务资源，完善集约高效服务体系，提升服务能级，营造促进成果转化和便利创新创业的营商环境。
政策表述与事项
-/
def check_02801c824f6b_43 : Rule := ⟨"", [.support], .none, "天开高教科创园优化科创服务生态，聚集政务服务、科创服务、金融服务、商务服务、知识服务等服务资源，完善集约高效服务体系，提升服务能级，营造促进成果转化和便利创新创业的营商环境"⟩
theorem rule_02801c824f6b_43 (e : Evidence) (cs : List Claim) :
    review check_02801c824f6b_43 e cs = .matchesText ↔ applies check_02801c824f6b_43 e cs :=
  matches_iff check_02801c824f6b_43 e cs
example : tests check_02801c824f6b_43 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市促进天开高教科创园发展条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019111fc108e1bc2
原文节选
第四十五条（节选）　鼓励科创服务机构创新服务业态、服务模式，为天开高教科创园创新主体提供专业化服务。
政策表述与事项
-/
def check_02801c824f6b_45 : Rule := ⟨"", [.encourage], .none, "科创服务机构创新服务业态、服务模式，为天开高教科创园创新主体提供专业化服务"⟩
theorem rule_02801c824f6b_45 (e : Evidence) (cs : List Claim) :
    review check_02801c824f6b_45 e cs = .matchesText ↔ applies check_02801c824f6b_45 e cs :=
  matches_iff check_02801c824f6b_45 e cs
example : tests check_02801c824f6b_45 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市促进天开高教科创园发展条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019111fc108e1bc2
原文节选
第四十六条（节选）　支持银行、保险、基金、证券、金融租赁、政府性融资担保机构等金融机构和地方金融组织，开发符合天开高教科创园特色的科技金融产品，探索符合科技创新规律的全生命周期金融综合服务模式，完善天开高教科创园科技金融生态。
政策表述与事项
-/
def check_02801c824f6b_46 : Rule := ⟨"", [.support], .none, "银行、保险、基金、证券、金融租赁、政府性融资担保机构等金融机构和地方金融组织，开发符合天开高教科创园特色的科技金融产品，探索符合科技创新规律的全生命周期金融综合服务模式，完善天开高教科创园科技金融生态"⟩
theorem rule_02801c824f6b_46 (e : Evidence) (cs : List Claim) :
    review check_02801c824f6b_46 e cs = .matchesText ↔ applies check_02801c824f6b_46 e cs :=
  matches_iff check_02801c824f6b_46 e cs
example : tests check_02801c824f6b_46 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市促进天开高教科创园发展条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019111fc108e1bc2
原文节选
第五十条（节选）　鼓励企业、高等学校、科研院所、学术团体、行业协会等在天开高教科创园举办大赛、论坛、沙龙、路演等创新创业活动，促进各类创新要素和人才资源向天开高教科创园聚集，营造近悦远来的创新生态，厚植科技创新沃土。
政策表述与事项
-/
def check_02801c824f6b_50 : Rule := ⟨"", [.encourage], .none, "企业、高等学校、科研院所、学术团体、行业协会等在天开高教科创园举办大赛、论坛、沙龙、路演等创新创业活动，促进各类创新要素和人才资源向天开高教科创园聚集，营造近悦远来的创新生态，厚植科技创新沃土"⟩
theorem rule_02801c824f6b_50 (e : Evidence) (cs : List Claim) :
    review check_02801c824f6b_50 e cs = .matchesText ↔ applies check_02801c824f6b_50 e cs :=
  matches_iff check_02801c824f6b_50 e cs
example : tests check_02801c824f6b_50 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市促进智能制造发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73c049ed0298
原文节选
第十二条（节选）　鼓励企业加速研制和升级智能制造装备，研制国际先进的新型智能制造装备。
政策表述与事项
-/
def check_e318fffd971c_12 : Rule := ⟨"", [.encourage], .none, "企业加速研制和升级智能制造装备，研制国际先进的新型智能制造装备"⟩
theorem rule_e318fffd971c_12 (e : Evidence) (cs : List Claim) :
    review check_e318fffd971c_12 e cs = .matchesText ↔ applies check_e318fffd971c_12 e cs :=
  matches_iff check_e318fffd971c_12 e cs
example : tests check_e318fffd971c_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市促进智能制造发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73c049ed0298
原文节选
第十三条（节选）　鼓励企业开发推广智能立（卧）式五轴加工中心、车铣复合加工中心、高精度数控磨床等高端工业母机，发展面向航空航天、汽车等领域的高性能专用数控机床以及相关数控系统。
政策表述与事项
-/
def check_e318fffd971c_13 : Rule := ⟨"", [.encourage], .none, "企业开发推广智能立（卧）式五轴加工中心、车铣复合加工中心、高精度数控磨床等高端工业母机，发展面向航空航天、汽车等领域的高性能专用数控机床以及相关数控系统"⟩
theorem rule_e318fffd971c_13 (e : Evidence) (cs : List Claim) :
    review check_e318fffd971c_13 e cs = .matchesText ↔ applies check_e318fffd971c_13 e cs :=
  matches_iff check_e318fffd971c_13 e cs
example : tests check_e318fffd971c_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市促进智能制造发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73c049ed0298
原文节选
第十五条（节选）　鼓励智能制造系统解决方案供应商与用户加强供需互动、联合创新，开发面向典型场景和细分行业的解决方案。
政策表述与事项
-/
def check_e318fffd971c_15 : Rule := ⟨"", [.encourage], .none, "智能制造系统解决方案供应商与用户加强供需互动、联合创新，开发面向典型场景和细分行业的解决方案"⟩
theorem rule_e318fffd971c_15 (e : Evidence) (cs : List Claim) :
    review check_e318fffd971c_15 e cs = .matchesText ↔ applies check_e318fffd971c_15 e cs :=
  matches_iff check_e318fffd971c_15 e cs
example : tests check_e318fffd971c_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市促进智能制造发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73c049ed0298
原文节选
第十八条（节选）　鼓励中小企业开展智能化改造升级，提升设计能力，增强专业优势，提高数字化、网络化、智能化水平。
政策表述与事项
-/
def check_e318fffd971c_18 : Rule := ⟨"", [.encourage], .none, "中小企业开展智能化改造升级，提升设计能力，增强专业优势，提高数字化、网络化、智能化水平"⟩
theorem rule_e318fffd971c_18 (e : Evidence) (cs : List Claim) :
    review check_e318fffd971c_18 e cs = .matchesText ↔ applies check_e318fffd971c_18 e cs :=
  matches_iff check_e318fffd971c_18 e cs
example : tests check_e318fffd971c_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市促进智能制造发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73c049ed0298
原文节选
第十九条（节选）　支持智能制造企业打通研发、采购、生产、物流、服务等环节，推动上下游企业业务链条贯通，提升产业链供应链一体化管控能力。
政策表述与事项
-/
def check_e318fffd971c_19 : Rule := ⟨"", [.support], .none, "智能制造企业打通研发、采购、生产、物流、服务等环节，推动上下游企业业务链条贯通，提升产业链供应链一体化管控能力"⟩
theorem rule_e318fffd971c_19 (e : Evidence) (cs : List Claim) :
    review check_e318fffd971c_19 e cs = .matchesText ↔ applies check_e318fffd971c_19 e cs :=
  matches_iff check_e318fffd971c_19 e cs
example : tests check_e318fffd971c_19 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市促进智能制造发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73c049ed0298
原文节选
第三十三条（节选）　支持承担国家和本市重点项目、创新人才集聚的智能制造领域企业事业单位，在符合有关规定的前提下建设人才公寓。
政策表述与事项
-/
def check_e318fffd971c_33 : Rule := ⟨"", [.support], .none, "承担国家和本市重点项目、创新人才集聚的智能制造领域企业事业单位，在符合有关规定的前提下建设人才公寓"⟩
theorem rule_e318fffd971c_33 (e : Evidence) (cs : List Claim) :
    review check_e318fffd971c_33 e cs = .matchesText ↔ applies check_e318fffd971c_33 e cs :=
  matches_iff check_e318fffd971c_33 e cs
example : tests check_e318fffd971c_33 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市促进智能制造发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73c049ed0298
原文节选
第三十六条（节选）　鼓励和支持企业加强智能制造领域知识产权创造和储备，强化知识产权保护机制建设，提高知识产权全链条保护能力。
政策表述与事项
-/
def check_e318fffd971c_36 : Rule := ⟨"", [.encourage, .support], .none, "企业加强智能制造领域知识产权创造和储备，强化知识产权保护机制建设，提高知识产权全链条保护能力"⟩
theorem rule_e318fffd971c_36 (e : Evidence) (cs : List Claim) :
    review check_e318fffd971c_36 e cs = .matchesText ↔ applies check_e318fffd971c_36 e cs :=
  matches_iff check_e318fffd971c_36 e cs
example : tests check_e318fffd971c_36 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市促进智能网联汽车发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019ae84088b23c6f
原文节选
第七条（节选）　鼓励新闻媒体、智能网联汽车相关行业协会、商会、学会、企业等开展智能网联汽车宣传，推动智能网联汽车科普和应用体验，营造智能网联汽车发展良好氛围。
政策表述与事项
-/
def check_2deb94a4c7e5_7 : Rule := ⟨"", [.encourage], .none, "新闻媒体、智能网联汽车相关行业协会、商会、学会、企业等开展智能网联汽车宣传，推动智能网联汽车科普和应用体验，营造智能网联汽车发展良好氛围"⟩
theorem rule_2deb94a4c7e5_7 (e : Evidence) (cs : List Claim) :
    review check_2deb94a4c7e5_7 e cs = .matchesText ↔ applies check_2deb94a4c7e5_7 e cs :=
  matches_iff check_2deb94a4c7e5_7 e cs
example : tests check_2deb94a4c7e5_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市促进智能网联汽车发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019ae84088b23c6f
原文节选
第十二条（节选）　支持企业、高等学校、科研院所和行业协会制定或者参与制定智能网联汽车相关企业标准、团体标准，参与制定相关国际标准、国家标准、行业标准和地方标准。
政策表述与事项
-/
def check_2deb94a4c7e5_12 : Rule := ⟨"", [.support], .none, "企业、高等学校、科研院所和行业协会制定或者参与制定智能网联汽车相关企业标准、团体标准，参与制定相关国际标准、国家标准、行业标准和地方标准"⟩
theorem rule_2deb94a4c7e5_12 (e : Evidence) (cs : List Claim) :
    review check_2deb94a4c7e5_12 e cs = .matchesText ↔ applies check_2deb94a4c7e5_12 e cs :=
  matches_iff check_2deb94a4c7e5_12 e cs
example : tests check_2deb94a4c7e5_12 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市促进智能网联汽车发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019ae84088b23c6f
原文节选
第十三条（节选）　本市支持智能网联汽车检验检测产业发展，提升智能网联汽车及关键零部件的测试评价与检测认证能力。
政策表述与事项
-/
def check_2deb94a4c7e5_13 : Rule := ⟨"本市", [.support], .none, "智能网联汽车检验检测产业发展，提升智能网联汽车及关键零部件的测试评价与检测认证能力"⟩
theorem rule_2deb94a4c7e5_13 (e : Evidence) (cs : List Claim) :
    review check_2deb94a4c7e5_13 e cs = .matchesText ↔ applies check_2deb94a4c7e5_13 e cs :=
  matches_iff check_2deb94a4c7e5_13 e cs
example : tests check_2deb94a4c7e5_13 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市促进智能网联汽车发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019ae84088b23c6f
原文节选
第十八条（节选）　支持智能网联汽车产业各类参与主体依法使用智能网联汽车有关数据，建立数据开发利用合作机制，开发数据服务产品，提供市场化、社会化的应用和服务。
政策表述与事项
-/
def check_2deb94a4c7e5_18 : Rule := ⟨"", [.support], .none, "智能网联汽车产业各类参与主体依法使用智能网联汽车有关数据，建立数据开发利用合作机制，开发数据服务产品，提供市场化、社会化的应用和服务"⟩
theorem rule_2deb94a4c7e5_18 (e : Evidence) (cs : List Claim) :
    review check_2deb94a4c7e5_18 e cs = .matchesText ↔ applies check_2deb94a4c7e5_18 e cs :=
  matches_iff check_2deb94a4c7e5_18 e cs
example : tests check_2deb94a4c7e5_18 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市促进智能网联汽车发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019ae84088b23c6f
原文节选
第二十三条（节选）　鼓励和支持通信运营企业按照国家和本市有关规定，建设适应智能网联汽车需求的低时延、高可靠的通信网络。
政策表述与事项
-/
def check_2deb94a4c7e5_23 : Rule := ⟨"", [.encourage, .support], .none, "通信运营企业按照国家和本市有关规定，建设适应智能网联汽车需求的低时延、高可靠的通信网络"⟩
theorem rule_2deb94a4c7e5_23 (e : Evidence) (cs : List Claim) :
    review check_2deb94a4c7e5_23 e cs = .matchesText ↔ applies check_2deb94a4c7e5_23 e cs :=
  matches_iff check_2deb94a4c7e5_23 e cs
example : tests check_2deb94a4c7e5_23 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市促进智能网联汽车发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019ae84088b23c6f
原文节选
第三十四条（节选）　鼓励保险机构开发适应智能网联汽车特点的保险产品，为智能网联汽车相关企业和消费者提供保险服务。
政策表述与事项
-/
def check_2deb94a4c7e5_34 : Rule := ⟨"", [.encourage], .none, "保险机构开发适应智能网联汽车特点的保险产品，为智能网联汽车相关企业和消费者提供保险服务"⟩
theorem rule_2deb94a4c7e5_34 (e : Evidence) (cs : List Claim) :
    review check_2deb94a4c7e5_34 e cs = .matchesText ↔ applies check_2deb94a4c7e5_34 e cs :=
  matches_iff check_2deb94a4c7e5_34 e cs
example : tests check_2deb94a4c7e5_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市促进海水淡化产业发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e6c008bee6910
原文节选
第十一条（节选）　鼓励海水淡化企业、科研机构和高等院校开展国际交流合作，推动海水淡化技术标准互认，促进海水淡化工艺装备的应用和推广，打造国际合作竞争优势。
政策表述与事项
-/
def check_7dd19bbaff8f_11 : Rule := ⟨"", [.encourage], .none, "海水淡化企业、科研机构和高等院校开展国际交流合作，推动海水淡化技术标准互认，促进海水淡化工艺装备的应用和推广，打造国际合作竞争优势"⟩
theorem rule_7dd19bbaff8f_11 (e : Evidence) (cs : List Claim) :
    review check_7dd19bbaff8f_11 e cs = .matchesText ↔ applies check_7dd19bbaff8f_11 e cs :=
  matches_iff check_7dd19bbaff8f_11 e cs
example : tests check_7dd19bbaff8f_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市促进海水淡化产业发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e6c008bee6910
原文节选
第二十条（节选）　鼓励和支持企业加强海水淡化利用知识产权创造和储备，强化知识产权保护机制建设，提高知识产权全链条保护能力。
政策表述与事项
-/
def check_7dd19bbaff8f_20 : Rule := ⟨"", [.encourage, .support], .none, "企业加强海水淡化利用知识产权创造和储备，强化知识产权保护机制建设，提高知识产权全链条保护能力"⟩
theorem rule_7dd19bbaff8f_20 (e : Evidence) (cs : List Claim) :
    review check_7dd19bbaff8f_20 e cs = .matchesText ↔ applies check_7dd19bbaff8f_20 e cs :=
  matches_iff check_7dd19bbaff8f_20 e cs
example : tests check_7dd19bbaff8f_20 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ea884aa2085
原文节选
第十三条（节选）　鼓励利用非财政资金设立的科技项目的承担者，将科技成果和相关知识产权信息汇交到科技成果信息库。
政策表述与事项
-/
def check_6fa23c517bf7_13 : Rule := ⟨"", [.encourage], .none, "利用非财政资金设立的科技项目的承担者，将科技成果和相关知识产权信息汇交到科技成果信息库"⟩
theorem rule_6fa23c517bf7_13 (e : Evidence) (cs : List Claim) :
    review check_6fa23c517bf7_13 e cs = .matchesText ↔ applies check_6fa23c517bf7_13 e cs :=
  matches_iff check_6fa23c517bf7_13 e cs
example : tests check_6fa23c517bf7_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ea884aa2085
原文节选
第三十二条（节选）　本市鼓励企业建立并完善科技成果转化的奖励机制，利用股权出售、股权奖励、股票期权、项目收益分红、岗位分红等方式激励科技人员开展科技成果转化。
政策表述与事项
-/
def check_6fa23c517bf7_32 : Rule := ⟨"本市", [.encourage], .none, "企业建立并完善科技成果转化的奖励机制，利用股权出售、股权奖励、股票期权、项目收益分红、岗位分红等方式激励科技人员开展科技成果转化"⟩
theorem rule_6fa23c517bf7_32 (e : Evidence) (cs : List Claim) :
    review check_6fa23c517bf7_32 e cs = .matchesText ↔ applies check_6fa23c517bf7_32 e cs :=
  matches_iff check_6fa23c517bf7_32 e cs
example : tests check_6fa23c517bf7_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ea884aa2085
原文节选
第三十四条（节选）　本市鼓励企业与研究开发机构、高等院校构建产学研联合体，形成优势互补、利益共享、风险分担的产学研相结合的市场化协同创新机制，通过企业创新联盟、博士后工作站等产学研合作方式，共同开展研究开发、成果应用与推广、标准研究与制定等活动。
政策表述与事项
-/
def check_6fa23c517bf7_34 : Rule := ⟨"本市", [.encourage], .none, "企业与研究开发机构、高等院校构建产学研联合体，形成优势互补、利益共享、风险分担的产学研相结合的市场化协同创新机制，通过企业创新联盟、博士后工作站等产学研合作方式，共同开展研究开发、成果应用与推广、标准研究与制定等活动"⟩
theorem rule_6fa23c517bf7_34 (e : Evidence) (cs : List Claim) :
    review check_6fa23c517bf7_34 e cs = .matchesText ↔ applies check_6fa23c517bf7_34 e cs :=
  matches_iff check_6fa23c517bf7_34 e cs
example : tests check_6fa23c517bf7_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585ca3aa415ee
原文节选
第三十九条（节选）　本市鼓励学校依托优势体育项目，建设高水平运动队，发展青少年体育俱乐部，加强体育后备人才培养。
政策表述与事项
-/
def check_ccea61a72eec_39 : Rule := ⟨"本市", [.encourage], .none, "学校依托优势体育项目，建设高水平运动队，发展青少年体育俱乐部，加强体育后备人才培养"⟩
theorem rule_ccea61a72eec_39 (e : Evidence) (cs : List Claim) :
    review check_ccea61a72eec_39 e cs = .matchesText ↔ applies check_ccea61a72eec_39 e cs :=
  matches_iff check_ccea61a72eec_39 e cs
example : tests check_ccea61a72eec_39 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585ca3aa415ee
原文节选
第四十五条（节选）　鼓励运用大数据、云计算、区块链等科学技术手段，培育全民健身消费新模式，推进智慧健身园、智慧健身步道、智慧健身中心、智慧体育公园等建设，提升全民健身智慧化水平。
政策表述与事项
-/
def check_ccea61a72eec_45 : Rule := ⟨"", [.encourage], .none, "运用大数据、云计算、区块链等科学技术手段，培育全民健身消费新模式，推进智慧健身园、智慧健身步道、智慧健身中心、智慧体育公园等建设，提升全民健身智慧化水平"⟩
theorem rule_ccea61a72eec_45 (e : Evidence) (cs : List Claim) :
    review check_ccea61a72eec_45 e cs = .matchesText ↔ applies check_ccea61a72eec_45 e cs :=
  matches_iff check_ccea61a72eec_45 e cs
example : tests check_ccea61a72eec_45 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c661829cb383e
原文节选
第二十二条（节选）　鼓励实体书店开展读书讲座、阅读分享、演讲诵读等阅读推广活动，提供阅读指导、推荐优秀读物、培训阅读服务志愿者等服务。
政策表述与事项
-/
def check_9bfd96fc31c7_22 : Rule := ⟨"", [.encourage], .none, "实体书店开展读书讲座、阅读分享、演讲诵读等阅读推广活动，提供阅读指导、推荐优秀读物、培训阅读服务志愿者等服务"⟩
theorem rule_9bfd96fc31c7_22 (e : Evidence) (cs : List Claim) :
    review check_9bfd96fc31c7_22 e cs = .matchesText ↔ applies check_9bfd96fc31c7_22 e cs :=
  matches_iff check_9bfd96fc31c7_22 e cs
example : tests check_9bfd96fc31c7_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c661829cb383e
原文节选
第二十三条（节选）　鼓励和支持公民、法人和其他组织开展出版物的交换、捐赠等活动，推动阅读资源共享。
政策表述与事项
-/
def check_9bfd96fc31c7_23 : Rule := ⟨"", [.encourage, .support], .none, "公民、法人和其他组织开展出版物的交换、捐赠等活动，推动阅读资源共享"⟩
theorem rule_9bfd96fc31c7_23 (e : Evidence) (cs : List Claim) :
    review check_9bfd96fc31c7_23 e cs = .matchesText ↔ applies check_9bfd96fc31c7_23 e cs :=
  matches_iff check_9bfd96fc31c7_23 e cs
example : tests check_9bfd96fc31c7_23 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a55e84f906dc
原文节选
第四十二条（节选）　本市鼓励和支持自然人、法人和非法人组织通过兴办实体、资助项目、赞助活动、提供设施、捐赠产品等方式，参与提供公共文化服务。
政策表述与事项
-/
def check_41fc1e2ce7db_42 : Rule := ⟨"本市", [.encourage, .support], .none, "自然人、法人和非法人组织通过兴办实体、资助项目、赞助活动、提供设施、捐赠产品等方式，参与提供公共文化服务"⟩
theorem rule_41fc1e2ce7db_42 (e : Evidence) (cs : List Claim) :
    review check_41fc1e2ce7db_42 e cs = .matchesText ↔ applies check_41fc1e2ce7db_42 e cs :=
  matches_iff check_41fc1e2ce7db_42 e cs
example : tests check_41fc1e2ce7db_42 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a55e84f906dc
原文节选
第四十六条（节选）　本市鼓励和支持挖掘特色文化资源，开发文化创意产品，丰富文化产品和服务内容，提升公共文化服务能力，满足公众多层次、多样化文化需求。
政策表述与事项
-/
def check_41fc1e2ce7db_46 : Rule := ⟨"本市", [.encourage, .support], .none, "挖掘特色文化资源，开发文化创意产品，丰富文化产品和服务内容，提升公共文化服务能力，满足公众多层次、多样化文化需求"⟩
theorem rule_41fc1e2ce7db_46 (e : Evidence) (cs : List Claim) :
    review check_41fc1e2ce7db_46 e cs = .matchesText ↔ applies check_41fc1e2ce7db_46 e cs :=
  matches_iff check_41fc1e2ce7db_46 e cs
example : tests check_41fc1e2ce7db_46 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a55e84f906dc
原文节选
第四十七条（节选）　本市鼓励和引导社会各界开展与本行业相关的文化活动，推动红色文化、社区文化、校园文化、企业文化、乡土文化、军旅文化、家庭文化和网络文化等健康发展。
政策表述与事项
-/
def check_41fc1e2ce7db_47 : Rule := ⟨"本市", [.encourage, .guide], .none, "社会各界开展与本行业相关的文化活动，推动红色文化、社区文化、校园文化、企业文化、乡土文化、军旅文化、家庭文化和网络文化等健康发展"⟩
theorem rule_41fc1e2ce7db_47 (e : Evidence) (cs : List Claim) :
    review check_41fc1e2ce7db_47 e cs = .matchesText ↔ applies check_41fc1e2ce7db_47 e cs :=
  matches_iff check_41fc1e2ce7db_47 e cs
example : tests check_41fc1e2ce7db_47 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市公共消防设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181922895160192799bd23478c6
原文节选
第九条（节选）　鼓励公共交通枢纽、公共场所等设置消防公益广告宣传设施，开展消防安全宣传。
政策表述与事项
-/
def check_dfe24e93943f_9 : Rule := ⟨"", [.encourage], .none, "公共交通枢纽、公共场所等设置消防公益广告宣传设施，开展消防安全宣传"⟩
theorem rule_dfe24e93943f_9 (e : Evidence) (cs : List Claim) :
    review check_dfe24e93943f_9 e cs = .matchesText ↔ applies check_dfe24e93943f_9 e cs :=
  matches_iff check_dfe24e93943f_9 e cs
example : tests check_dfe24e93943f_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市公路管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016835beb3b10891
原文节选
第七条（节选）　本市鼓励加强公路科学技术研究，积极开发和引进先进公路技术和设备，提高公路管理的科学技术水平。
政策表述与事项
-/
def check_14204e7dde11_7 : Rule := ⟨"本市", [.encourage], .none, "加强公路科学技术研究，积极开发和引进先进公路技术和设备，提高公路管理的科学技术水平"⟩
theorem rule_14204e7dde11_7 (e : Evidence) (cs : List Claim) :
    review check_14204e7dde11_7 e cs = .matchesText ↔ applies check_14204e7dde11_7 e cs :=
  matches_iff check_14204e7dde11_7 e cs
example : tests check_14204e7dde11_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7cbadb628c
原文节选
第二十一条（节选）　鼓励、支持企业和社会组织运用信息化手段，创新养老服务模式，开发和推广居家社区智能终端产品和应用，为居家老年人提供家政预约、物品代购、费用代缴、服务转介、远程医疗、无线定位、安全监测、紧急呼叫等服务。
政策表述与事项
-/
def check_c1f051990a50_21 : Rule := ⟨"", [.encourage, .support], .none, "企业和社会组织运用信息化手段，创新养老服务模式，开发和推广居家社区智能终端产品和应用，为居家老年人提供家政预约、物品代购、费用代缴、服务转介、远程医疗、无线定位、安全监测、紧急呼叫等服务"⟩
theorem rule_c1f051990a50_21 (e : Evidence) (cs : List Claim) :
    review check_c1f051990a50_21 e cs = .matchesText ↔ applies check_c1f051990a50_21 e cs :=
  matches_iff check_c1f051990a50_21 e cs
example : tests check_c1f051990a50_21 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7cbadb628c
原文节选
第三十六条（节选）　鼓励基层医疗卫生机构、区级医院和老年病专科医院等医疗卫生机构与养老服务机构建立签约服务机制，为老年人提供便捷的医疗卫生服务。
政策表述与事项
-/
def check_c1f051990a50_36 : Rule := ⟨"", [.encourage], .none, "基层医疗卫生机构、区级医院和老年病专科医院等医疗卫生机构与养老服务机构建立签约服务机制，为老年人提供便捷的医疗卫生服务"⟩
theorem rule_c1f051990a50_36 (e : Evidence) (cs : List Claim) :
    review check_c1f051990a50_36 e cs = .matchesText ↔ applies check_c1f051990a50_36 e cs :=
  matches_iff check_c1f051990a50_36 e cs
example : tests check_c1f051990a50_36 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7cbadb628c
原文节选
第四十条（节选）　鼓励和支持高等院校、职业院校和职业培训机构，设置健康养老、老年医学、康复、护理等养老服务相关专业或者培训项目，在养老服务机构、医疗卫生机构设立教学实习基地，培养养老服务专业人才。
政策表述与事项
-/
def check_c1f051990a50_40 : Rule := ⟨"", [.encourage, .support], .none, "高等院校、职业院校和职业培训机构，设置健康养老、老年医学、康复、护理等养老服务相关专业或者培训项目，在养老服务机构、医疗卫生机构设立教学实习基地，培养养老服务专业人才"⟩
theorem rule_c1f051990a50_40 (e : Evidence) (cs : List Claim) :
    review check_c1f051990a50_40 e cs = .matchesText ↔ applies check_c1f051990a50_40 e cs :=
  matches_iff check_c1f051990a50_40 e cs
example : tests check_c1f051990a50_40 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7cbadb628c
原文节选
第四十八条（节选）　鼓励养老机构投保责任保险，对投保责任保险的，由市和所在地区人民政府给予保费补贴。
政策表述与事项
-/
def check_c1f051990a50_48 : Rule := ⟨"", [.encourage], .none, "养老机构投保责任保险，对投保责任保险的，由市和所在地区人民政府给予保费补贴"⟩
theorem rule_c1f051990a50_48 (e : Evidence) (cs : List Claim) :
    review check_c1f051990a50_48 e cs = .matchesText ↔ applies check_c1f051990a50_48 e cs :=
  matches_iff check_c1f051990a50_48 e cs
example : tests check_c1f051990a50_48 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae57063176c
原文节选
第十条（节选）　本市鼓励农业机械生产者增加投入，进行技术、设备升级改造和自主创新，开发节能、绿色、安全和适应现代都市型农业发展的农业机械新技术、新工艺、新产品。
政策表述与事项
-/
def check_140d55b85f46_10 : Rule := ⟨"本市", [.encourage], .none, "农业机械生产者增加投入，进行技术、设备升级改造和自主创新，开发节能、绿色、安全和适应现代都市型农业发展的农业机械新技术、新工艺、新产品"⟩
theorem rule_140d55b85f46_10 (e : Evidence) (cs : List Claim) :
    review check_140d55b85f46_10 e cs = .matchesText ↔ applies check_140d55b85f46_10 e cs :=
  matches_iff check_140d55b85f46_10 e cs
example : tests check_140d55b85f46_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae57063176c
原文节选
第十四条（节选）　本市鼓励物联网、大数据、移动互联网、智能控制、卫星定位等信息技术在农业机械装备和农业机械作业上的应用，推进信息化与农业机械化融合，实现农业机械作业智能管理与服务，发展智慧农业。
政策表述与事项
-/
def check_140d55b85f46_14 : Rule := ⟨"本市", [.encourage], .none, "物联网、大数据、移动互联网、智能控制、卫星定位等信息技术在农业机械装备和农业机械作业上的应用，推进信息化与农业机械化融合，实现农业机械作业智能管理与服务，发展智慧农业"⟩
theorem rule_140d55b85f46_14 (e : Evidence) (cs : List Claim) :
    review check_140d55b85f46_14 e cs = .matchesText ↔ applies check_140d55b85f46_14 e cs :=
  matches_iff check_140d55b85f46_14 e cs
example : tests check_140d55b85f46_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae57063176c
原文节选
第二十五条（节选）　本市鼓励、支持农业机械生产者、销售者、维修者、使用者依法自愿成立行业组织，建立诚信体系，实行行业自律。
政策表述与事项
-/
def check_140d55b85f46_25 : Rule := ⟨"本市", [.encourage, .support], .none, "农业机械生产者、销售者、维修者、使用者依法自愿成立行业组织，建立诚信体系，实行行业自律"⟩
theorem rule_140d55b85f46_25 (e : Evidence) (cs : List Claim) :
    review check_140d55b85f46_25 e cs = .matchesText ↔ applies check_140d55b85f46_25 e cs :=
  matches_iff check_140d55b85f46_25 e cs
example : tests check_140d55b85f46_25 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae57063176c
原文节选
第二十九条（节选）　支持老旧农业机械装备报废更新，对按照规定进行报废更新的，给予补贴。
政策表述与事项
-/
def check_140d55b85f46_29 : Rule := ⟨"", [.support], .none, "老旧农业机械装备报废更新，对按照规定进行报废更新的，给予补贴"⟩
theorem rule_140d55b85f46_29 (e : Evidence) (cs : List Claim) :
    review check_140d55b85f46_29 e cs = .matchesText ↔ applies check_140d55b85f46_29 e cs :=
  matches_iff check_140d55b85f46_29 e cs
example : tests check_140d55b85f46_29 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae57063176c
原文节选
第三十七条（节选）　鼓励各类保险机构研究开发适合本市农业机械特点的保险产品，逐步扩大农业机械的保险范围。
政策表述与事项
-/
def check_140d55b85f46_37 : Rule := ⟨"", [.encourage], .none, "各类保险机构研究开发适合本市农业机械特点的保险产品，逐步扩大农业机械的保险范围"⟩
theorem rule_140d55b85f46_37 (e : Evidence) (cs : List Claim) :
    review check_140d55b85f46_37 e cs = .matchesText ↔ applies check_140d55b85f46_37 e cs :=
  matches_iff check_140d55b85f46_37 e cs
example : tests check_140d55b85f46_37 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市农民专业合作社促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c407a404ee
原文节选
第二十五条（节选）　鼓励商业保险机构按照国家有关规定，发展和推广农业生产经营和服务的相关保险业务，在农产品生产、加工、贮藏、运输、销售和农业机械作业等方面，为农民专业合作社提供保险服务。
政策表述与事项
-/
def check_d0155772349b_25 : Rule := ⟨"", [.encourage], .none, "商业保险机构按照国家有关规定，发展和推广农业生产经营和服务的相关保险业务，在农产品生产、加工、贮藏、运输、销售和农业机械作业等方面，为农民专业合作社提供保险服务"⟩
theorem rule_d0155772349b_25 (e : Evidence) (cs : List Claim) :
    review check_d0155772349b_25 e cs = .matchesText ↔ applies check_d0155772349b_25 e cs :=
  matches_iff check_d0155772349b_25 e cs
example : tests check_d0155772349b_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585bf79401a16
原文节选
第四条（节选）　本市鼓励和引导华侨在对外开展经济、社会、文化、科技、教育、环境保护等领域的合作交流和民间友好往来中发挥桥梁纽带作用。
政策表述与事项
-/
def check_afcb3a1cbe7d_4 : Rule := ⟨"本市", [.encourage, .guide], .none, "华侨在对外开展经济、社会、文化、科技、教育、环境保护等领域的合作交流和民间友好往来中发挥桥梁纽带作用"⟩
theorem rule_afcb3a1cbe7d_4 (e : Evidence) (cs : List Claim) :
    review check_afcb3a1cbe7d_4 e cs = .matchesText ↔ applies check_afcb3a1cbe7d_4 e cs :=
  matches_iff check_afcb3a1cbe7d_4 e cs
example : tests check_afcb3a1cbe7d_4 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585bf79401a16
原文节选
第二十五条（节选）　鼓励和引导华侨发挥人才、技术、资金等优势，在本市战略性新兴产业和先进制造业、现代服务业、现代都市型农业等领域创新创业。
政策表述与事项
-/
def check_afcb3a1cbe7d_25 : Rule := ⟨"", [.encourage, .guide], .none, "华侨发挥人才、技术、资金等优势，在本市战略性新兴产业和先进制造业、现代服务业、现代都市型农业等领域创新创业"⟩
theorem rule_afcb3a1cbe7d_25 (e : Evidence) (cs : List Claim) :
    review check_afcb3a1cbe7d_25 e cs = .matchesText ↔ applies check_afcb3a1cbe7d_25 e cs :=
  matches_iff check_afcb3a1cbe7d_25 e cs
example : tests check_afcb3a1cbe7d_25 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585bf79401a16
原文节选
第二十九条（节选）　鼓励和支持侨商会等侨商组织搭建平台，整合资源，服务华侨创新创业，依法维护华侨及华侨投资设立的企业的合法权益。
政策表述与事项
-/
def check_afcb3a1cbe7d_29 : Rule := ⟨"", [.encourage, .support], .none, "侨商会等侨商组织搭建平台，整合资源，服务华侨创新创业，依法维护华侨及华侨投资设立的企业的合法权益"⟩
theorem rule_afcb3a1cbe7d_29 (e : Evidence) (cs : List Claim) :
    review check_afcb3a1cbe7d_29 e cs = .matchesText ↔ applies check_afcb3a1cbe7d_29 e cs :=
  matches_iff check_afcb3a1cbe7d_29 e cs
example : tests check_afcb3a1cbe7d_29 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a156974ced439f
原文节选
第七条（节选）　鼓励企业事业单位、社会团体和个人依法通过捐赠、捐助、投资、提供保护线索、志愿服务、技术培训等方式，参与历史文化名城保护及其相关活动。
政策表述与事项
-/
def check_cb0a147a2168_7 : Rule := ⟨"", [.encourage], .none, "企业事业单位、社会团体和个人依法通过捐赠、捐助、投资、提供保护线索、志愿服务、技术培训等方式，参与历史文化名城保护及其相关活动"⟩
theorem rule_cb0a147a2168_7 (e : Evidence) (cs : List Claim) :
    review check_cb0a147a2168_7 e cs = .matchesText ↔ applies check_cb0a147a2168_7 e cs :=
  matches_iff check_cb0a147a2168_7 e cs
example : tests check_cb0a147a2168_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a156974ced439f
原文节选
第四十二条（节选）　鼓励运用大数据、人工智能、扩展现实等现代信息技术，加强虚拟展示、智慧导览、互动体验等产品和场景的开发创新，提升历史文化名城、名镇、名村、街区等传承利用数字化、智能化水平。
政策表述与事项
-/
def check_cb0a147a2168_42 : Rule := ⟨"", [.encourage], .none, "运用大数据、人工智能、扩展现实等现代信息技术，加强虚拟展示、智慧导览、互动体验等产品和场景的开发创新，提升历史文化名城、名镇、名村、街区等传承利用数字化、智能化水平"⟩
theorem rule_cb0a147a2168_42 (e : Evidence) (cs : List Claim) :
    review check_cb0a147a2168_42 e cs = .matchesText ↔ applies check_cb0a147a2168_42 e cs :=
  matches_iff check_cb0a147a2168_42 e cs
example : tests check_cb0a147a2168_42 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a156974ced439f
原文节选
第四十三条（节选）　鼓励和支持高等院校、职业学校开设具有地域历史文化特色的相关课程，推进相关学科专业建设，加强专业人才培养。
政策表述与事项
-/
def check_cb0a147a2168_43 : Rule := ⟨"", [.encourage, .support], .none, "高等院校、职业学校开设具有地域历史文化特色的相关课程，推进相关学科专业建设，加强专业人才培养"⟩
theorem rule_cb0a147a2168_43 (e : Evidence) (cs : List Claim) :
    review check_cb0a147a2168_43 e cs = .matchesText ↔ applies check_cb0a147a2168_43 e cs :=
  matches_iff check_cb0a147a2168_43 e cs
example : tests check_cb0a147a2168_43 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市反食品浪费若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a3dc5eb2617
原文节选
第三条（节选）　本市倡导文明、健康、节约资源、保护环境的消费方式，提倡简约适度、绿色低碳的生活方式。
政策表述与事项
-/
def check_6a6e1f1f0643_3 : Rule := ⟨"本市", [.advocate], .none, "文明、健康、节约资源、保护环境的消费方式，提倡简约适度、绿色低碳的生活方式"⟩
theorem rule_6a6e1f1f0643_3 (e : Evidence) (cs : List Claim) :
    review check_6a6e1f1f0643_3 e cs = .matchesText ↔ applies check_6a6e1f1f0643_3 e cs :=
  matches_iff check_6a6e1f1f0643_3 e cs
example : tests check_6a6e1f1f0643_3 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市反食品浪费若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a3dc5eb2617
原文节选
第十八条（节选）　鼓励发展中央厨房、集体用餐配送等经营模式，减少原材料浪费。
政策表述与事项
-/
def check_6a6e1f1f0643_18 : Rule := ⟨"", [.encourage], .none, "发展中央厨房、集体用餐配送等经营模式，减少原材料浪费"⟩
theorem rule_6a6e1f1f0643_18 (e : Evidence) (cs : List Claim) :
    review check_6a6e1f1f0643_18 e cs = .matchesText ↔ applies check_6a6e1f1f0643_18 e cs :=
  matches_iff check_6a6e1f1f0643_18 e cs
example : tests check_6a6e1f1f0643_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市反食品浪费若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a3dc5eb2617
原文节选
第二十三条（节选）　倡导家庭和个人按照实际需求采购食材食品，采用适当方式加工、储藏，减少食材食品浪费。
政策表述与事项
-/
def check_6a6e1f1f0643_23 : Rule := ⟨"", [.advocate], .none, "家庭和个人按照实际需求采购食材食品，采用适当方式加工、储藏，减少食材食品浪费"⟩
theorem rule_6a6e1f1f0643_23 (e : Evidence) (cs : List Claim) :
    review check_6a6e1f1f0643_23 e cs = .matchesText ↔ applies check_6a6e1f1f0643_23 e cs :=
  matches_iff check_6a6e1f1f0643_23 e cs
example : tests check_6a6e1f1f0643_23 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4da116f8
原文节选
第九条（节选）　鼓励和支持本市与北京市、河北省接壤的相关区，与北京市、河北省相关地区建立土壤污染防治会商、联动执法、信息共享等机制，联合排查与处置跨区域的土壤污染违法案件。
政策表述与事项
-/
def check_3edf90c2581f_9 : Rule := ⟨"", [.encourage, .support], .none, "本市与北京市、河北省接壤的相关区，与北京市、河北省相关地区建立土壤污染防治会商、联动执法、信息共享等机制，联合排查与处置跨区域的土壤污染违法案件"⟩
theorem rule_3edf90c2581f_9 (e : Evidence) (cs : List Claim) :
    review check_3edf90c2581f_9 e cs = .matchesText ↔ applies check_3edf90c2581f_9 e cs :=
  matches_iff check_3edf90c2581f_9 e cs
example : tests check_3edf90c2581f_9 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7e829db52567
原文节选
第十六条（节选）　鼓励区域性股权市场在合法合规、风险可控前提下，开展业务、产品、运营模式和服务方式创新，为中小微企业提供多样化、个性化服务。
政策表述与事项
-/
def check_c6df7d35eabf_16 : Rule := ⟨"", [.encourage], .none, "区域性股权市场在合法合规、风险可控前提下，开展业务、产品、运营模式和服务方式创新，为中小微企业提供多样化、个性化服务"⟩
theorem rule_c6df7d35eabf_16 (e : Evidence) (cs : List Claim) :
    review check_c6df7d35eabf_16 e cs = .matchesText ↔ applies check_c6df7d35eabf_16 e cs :=
  matches_iff check_c6df7d35eabf_16 e cs
example : tests check_c6df7d35eabf_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a4633a0256a
原文节选
第七条（节选）　鼓励国内外投资者投资建设城市供水设施，从事城市供水经营活动。
政策表述与事项
-/
def check_bbd99c4fbf77_7 : Rule := ⟨"", [.encourage], .none, "国内外投资者投资建设城市供水设施，从事城市供水经营活动"⟩
theorem rule_bbd99c4fbf77_7 (e : Evidence) (cs : List Claim) :
    review check_bbd99c4fbf77_7 e cs = .matchesText ↔ applies check_bbd99c4fbf77_7 e cs :=
  matches_iff check_bbd99c4fbf77_7 e cs
example : tests check_bbd99c4fbf77_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93ff5019ae84adbe23ab5
原文节选
第十条（节选）　本市鼓励公众通过多种方式参与城市更新，依法保障公众知情权、参与权、表达权和监督权。
政策表述与事项
-/
def check_b8083ba54a43_10 : Rule := ⟨"本市", [.encourage], .none, "公众通过多种方式参与城市更新，依法保障公众知情权、参与权、表达权和监督权"⟩
theorem rule_b8083ba54a43_10 (e : Evidence) (cs : List Claim) :
    review check_b8083ba54a43_10 e cs = .matchesText ↔ applies check_b8083ba54a43_10 e cs :=
  matches_iff check_b8083ba54a43_10 e cs
example : tests check_b8083ba54a43_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93ff5019ae84adbe23ab5
原文节选
第三十四条（节选）　鼓励在符合规范要求的情况下，开发利用地下空间，加强地上地下空间的统筹建设和复合利用。
政策表述与事项
-/
def check_b8083ba54a43_34 : Rule := ⟨"", [.encourage], .none, "在符合规范要求的情况下，开发利用地下空间，加强地上地下空间的统筹建设和复合利用"⟩
theorem rule_b8083ba54a43_34 (e : Evidence) (cs : List Claim) :
    review check_b8083ba54a43_34 e cs = .matchesText ↔ applies check_b8083ba54a43_34 e cs :=
  matches_iff check_b8083ba54a43_34 e cs
example : tests check_b8083ba54a43_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93ff5019ae84adbe23ab5
原文节选
第三十九条（节选）　本市鼓励具有专业能力的社会机构参与城市更新和城市体检评估等工作，为城市更新工作提供专业技术服务。
政策表述与事项
-/
def check_b8083ba54a43_39 : Rule := ⟨"本市", [.encourage], .none, "具有专业能力的社会机构参与城市更新和城市体检评估等工作，为城市更新工作提供专业技术服务"⟩
theorem rule_b8083ba54a43_39 (e : Evidence) (cs : List Claim) :
    review check_b8083ba54a43_39 e cs = .matchesText ↔ applies check_b8083ba54a43_39 e cs :=
  matches_iff check_b8083ba54a43_39 e cs
example : tests check_b8083ba54a43_39 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市城镇排水和再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1a9db5470a
原文节选
第三十三条（节选）　本市鼓励将处置后符合国家、行业和地方标准的污泥产品，作为土壤改良剂等，用于国土绿化、园林建设、废弃矿场以及非农用的盐碱地和沙化地。
政策表述与事项
-/
def check_4973dc53ebc4_33 : Rule := ⟨"本市", [.encourage], .none, "将处置后符合国家、行业和地方标准的污泥产品，作为土壤改良剂等，用于国土绿化、园林建设、废弃矿场以及非农用的盐碱地和沙化地"⟩
theorem rule_4973dc53ebc4_33 (e : Evidence) (cs : List Claim) :
    review check_4973dc53ebc4_33 e cs = .matchesText ↔ applies check_4973dc53ebc4_33 e cs :=
  matches_iff check_4973dc53ebc4_33 e cs
example : tests check_4973dc53ebc4_33 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市城镇排水和再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1a9db5470a
原文节选
第三十八条（节选）　本市鼓励城镇污水处理再生利用，将再生水纳入全市水资源统一配置体系，实行地表水、地下水、外调水、再生水、海水淡化水等统一配置、统一调度。
政策表述与事项
-/
def check_4973dc53ebc4_38 : Rule := ⟨"本市", [.encourage], .none, "城镇污水处理再生利用，将再生水纳入全市水资源统一配置体系，实行地表水、地下水、外调水、再生水、海水淡化水等统一配置、统一调度"⟩
theorem rule_4973dc53ebc4_38 (e : Evidence) (cs : List Claim) :
    review check_4973dc53ebc4_38 e cs = .matchesText ↔ applies check_4973dc53ebc4_38 e cs :=
  matches_iff check_4973dc53ebc4_38 e cs
example : tests check_4973dc53ebc4_38 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市基因和细胞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dd3d0189aac3d3ef5681
原文节选
第五十五条（节选）　支持在中国（天津）自由贸易试验区开展国际合作，引进国际多中心临床试验，与国外机构同步开展重大疾病新药临床试验。
政策表述与事项
-/
def check_1b004e01d568_55 : Rule := ⟨"", [.support], .none, "在中国（天津）自由贸易试验区开展国际合作，引进国际多中心临床试验，与国外机构同步开展重大疾病新药临床试验"⟩
theorem rule_1b004e01d568_55 (e : Evidence) (cs : List Claim) :
    review check_1b004e01d568_55 e cs = .matchesText ↔ applies check_1b004e01d568_55 e cs :=
  matches_iff check_1b004e01d568_55 e cs
example : tests check_1b004e01d568_55 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a2acf62edd
原文节选
第七条（节选）　鼓励单位和个人进行基本农田开发，其合法权益受法律保护。
政策表述与事项
-/
def check_b05ff8383ac8_7 : Rule := ⟨"", [.encourage], .none, "单位和个人进行基本农田开发，其合法权益受法律保护"⟩
theorem rule_b05ff8383ac8_7 (e : Evidence) (cs : List Claim) :
    review check_b05ff8383ac8_7 e cs = .matchesText ↔ applies check_b05ff8383ac8_7 e cs :=
  matches_iff check_b05ff8383ac8_7 e cs
example : tests check_b05ff8383ac8_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市大运河文化遗产保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601948d1f98200706
原文节选
第八条（节选）　本市鼓励单位和个人通过捐赠、资助、志愿服务等方式，参与大运河文化遗产保护、传承和利用工作。
政策表述与事项
-/
def check_3456a7933764_8 : Rule := ⟨"本市", [.encourage], .none, "单位和个人通过捐赠、资助、志愿服务等方式，参与大运河文化遗产保护、传承和利用工作"⟩
theorem rule_3456a7933764_8 (e : Evidence) (cs : List Claim) :
    review check_3456a7933764_8 e cs = .matchesText ↔ applies check_3456a7933764_8 e cs :=
  matches_iff check_3456a7933764_8 e cs
example : tests check_3456a7933764_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市大运河文化遗产保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601948d1f98200706
原文节选
第二十八条（节选）　鼓励大运河沿线区人民政府结合本行政区域的文化遗产和文化特色，打造专题博物馆、陈列馆、运河公园等展示场所，展现区域特色大运河文化。
政策表述与事项
-/
def check_3456a7933764_28 : Rule := ⟨"", [.encourage], .none, "大运河沿线区人民政府结合本行政区域的文化遗产和文化特色，打造专题博物馆、陈列馆、运河公园等展示场所，展现区域特色大运河文化"⟩
theorem rule_3456a7933764_28 (e : Evidence) (cs : List Claim) :
    review check_3456a7933764_28 e cs = .matchesText ↔ applies check_3456a7933764_28 e cs :=
  matches_iff check_3456a7933764_28 e cs
example : tests check_3456a7933764_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市大运河文化遗产保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601948d1f98200706
原文节选
第二十九条（节选）　鼓励进行大运河文化遗产线上展示，利用大数据、人工智能等技术，开发虚拟展示、智慧导览、沉浸式互动式体验等数字化产品，拓展大运河文化遗产的宣传展示场景。
政策表述与事项
-/
def check_3456a7933764_29 : Rule := ⟨"", [.encourage], .none, "进行大运河文化遗产线上展示，利用大数据、人工智能等技术，开发虚拟展示、智慧导览、沉浸式互动式体验等数字化产品，拓展大运河文化遗产的宣传展示场景"⟩
theorem rule_3456a7933764_29 (e : Evidence) (cs : List Claim) :
    review check_3456a7933764_29 e cs = .matchesText ↔ applies check_3456a7933764_29 e cs :=
  matches_iff check_3456a7933764_29 e cs
example : tests check_3456a7933764_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市大运河文化遗产保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601948d1f98200706
原文节选
第三十二条（节选）　鼓励依法利用大运河沿线历史遗留的老作坊、旧厂房等工业设施，探索活化利用模式，打造具有生产流程体验、历史人文与科普教育、特色产品推广等功能的大运河工业旅游项目，展示和宣传大运河文化遗产。
政策表述与事项
-/
def check_3456a7933764_32 : Rule := ⟨"", [.encourage], .none, "依法利用大运河沿线历史遗留的老作坊、旧厂房等工业设施，探索活化利用模式，打造具有生产流程体验、历史人文与科普教育、特色产品推广等功能的大运河工业旅游项目，展示和宣传大运河文化遗产"⟩
theorem rule_3456a7933764_32 (e : Evidence) (cs : List Claim) :
    review check_3456a7933764_32 e cs = .matchesText ↔ applies check_3456a7933764_32 e cs :=
  matches_iff check_3456a7933764_32 e cs
example : tests check_3456a7933764_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市大运河文化遗产保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601948d1f98200706
原文节选
第三十七条（节选）　鼓励合理利用大运河文化遗产，培育壮大与大运河文化密切相关的创意设计服务、内容创作生产、文化投资运营、文化娱乐休闲服务等重点领域文化产业，开发具有地方特色和市场潜力的文创产品和服务。
政策表述与事项
-/
def check_3456a7933764_37 : Rule := ⟨"", [.encourage], .none, "合理利用大运河文化遗产，培育壮大与大运河文化密切相关的创意设计服务、内容创作生产、文化投资运营、文化娱乐休闲服务等重点领域文化产业，开发具有地方特色和市场潜力的文创产品和服务"⟩
theorem rule_3456a7933764_37 (e : Evidence) (cs : List Claim) :
    review check_3456a7933764_37 e cs = .matchesText ↔ applies check_3456a7933764_37 e cs :=
  matches_iff check_3456a7933764_37 e cs
example : tests check_3456a7933764_37 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市大运河文化遗产保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601948d1f98200706
原文节选
第三十九条（节选）　鼓励高等学校及相关研究机构开展河道本体、水工设施、运河故道、名人故居、运河沉船、粮仓遗址等相关遗产的挖掘评估和研究保护，开展与大运河密切相关的历史、艺术、科学、文化和社会研究，挖掘大运河蕴含的丰富价值和深刻内涵。
政策表述与事项
-/
def check_3456a7933764_39 : Rule := ⟨"", [.encourage], .none, "高等学校及相关研究机构开展河道本体、水工设施、运河故道、名人故居、运河沉船、粮仓遗址等相关遗产的挖掘评估和研究保护，开展与大运河密切相关的历史、艺术、科学、文化和社会研究，挖掘大运河蕴含的丰富价值和深刻内涵"⟩
theorem rule_3456a7933764_39 (e : Evidence) (cs : List Claim) :
    review check_3456a7933764_39 e cs = .matchesText ↔ applies check_3456a7933764_39 e cs :=
  matches_iff check_3456a7933764_39 e cs
example : tests check_3456a7933764_39 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市大运河文化遗产保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601948d1f98200706
原文节选
第四十条（节选）　鼓励开展以大运河文化为主题的戏曲、曲艺、文学、影视、书法、美术等领域的文艺创作、展演展播活动，打造大运河文化艺术品牌，弘扬传播大运河文化。
政策表述与事项
-/
def check_3456a7933764_40 : Rule := ⟨"", [.encourage], .none, "开展以大运河文化为主题的戏曲、曲艺、文学、影视、书法、美术等领域的文艺创作、展演展播活动，打造大运河文化艺术品牌，弘扬传播大运河文化"⟩
theorem rule_3456a7933764_40 (e : Evidence) (cs : List Claim) :
    review check_3456a7933764_40 e cs = .matchesText ↔ applies check_3456a7933764_40 e cs :=
  matches_iff check_3456a7933764_40 e cs
example : tests check_3456a7933764_40 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市大运河文化遗产保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601948d1f98200706
原文节选
第四十二条（节选）　鼓励单位和个人依法设立非物质文化遗产展示场馆或者体验设施，为大运河非物质文化遗产代表性项目的保存、研究、宣传、展示提供场所。
政策表述与事项
-/
def check_3456a7933764_42 : Rule := ⟨"", [.encourage], .none, "单位和个人依法设立非物质文化遗产展示场馆或者体验设施，为大运河非物质文化遗产代表性项目的保存、研究、宣传、展示提供场所"⟩
theorem rule_3456a7933764_42 (e : Evidence) (cs : List Claim) :
    review check_3456a7933764_42 e cs = .matchesText ↔ applies check_3456a7933764_42 e cs :=
  matches_iff check_3456a7933764_42 e cs
example : tests check_3456a7933764_42 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市大运河文化遗产保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601948d1f98200706
原文节选
第四十三条（节选）　本市鼓励在有效保护的前提下，推动大运河相关非物质文化遗产代表性项目与展览、展卖、展演等活动相结合，实现创造性转化、创新性发展。
政策表述与事项
-/
def check_3456a7933764_43 : Rule := ⟨"本市", [.encourage], .none, "在有效保护的前提下，推动大运河相关非物质文化遗产代表性项目与展览、展卖、展演等活动相结合，实现创造性转化、创新性发展"⟩
theorem rule_3456a7933764_43 (e : Evidence) (cs : List Claim) :
    review check_3456a7933764_43 e cs = .matchesText ↔ applies check_3456a7933764_43 e cs :=
  matches_iff check_3456a7933764_43 e cs
example : tests check_3456a7933764_43 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d21f9c946099
原文节选
第七条（节选）　本市鼓励妇女自尊、自信、自立、自强，运用法律维护自身合法权益。
政策表述与事项
-/
def check_a245b9d067f2_7 : Rule := ⟨"本市", [.encourage], .none, "妇女自尊、自信、自立、自强，运用法律维护自身合法权益"⟩
theorem rule_a245b9d067f2_7 (e : Evidence) (cs : List Claim) :
    review check_a245b9d067f2_7 e cs = .matchesText ↔ applies check_a245b9d067f2_7 e cs :=
  matches_iff check_a245b9d067f2_7 e cs
example : tests check_a245b9d067f2_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c019279ba0c5f5017
原文节选
第五十五条（节选）　本市鼓励生产经营单位在遴选供应商和合作方时，综合考核供应商、合作方的安全生产条件、安全生产标准化建设水平以及风险管控情况，带动上下游生产经营单位安全生产管理水平的提升。
政策表述与事项
-/
def check_7628bfb9f148_55 : Rule := ⟨"本市", [.encourage], .none, "生产经营单位在遴选供应商和合作方时，综合考核供应商、合作方的安全生产条件、安全生产标准化建设水平以及风险管控情况，带动上下游生产经营单位安全生产管理水平的提升"⟩
theorem rule_7628bfb9f148_55 (e : Evidence) (cs : List Claim) :
    review check_7628bfb9f148_55 e cs = .matchesText ↔ applies check_7628bfb9f148_55 e cs :=
  matches_iff check_7628bfb9f148_55 e cs
example : tests check_7628bfb9f148_55 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cf2f37c6a
原文节选
第三条（节选）　本市支持农业技术推广事业发展，坚持依靠科技进步，加快农业科研成果和实用技术的推广应用，发展高产、优质、高效、生态、安全农业。
政策表述与事项
-/
def check_dbe5e9489fa4_3 : Rule := ⟨"本市", [.support], .none, "农业技术推广事业发展，坚持依靠科技进步，加快农业科研成果和实用技术的推广应用，发展高产、优质、高效、生态、安全农业"⟩
theorem rule_dbe5e9489fa4_3 (e : Evidence) (cs : List Claim) :
    review check_dbe5e9489fa4_3 e cs = .matchesText ↔ applies check_dbe5e9489fa4_3 e cs :=
  matches_iff check_dbe5e9489fa4_3 e cs
example : tests check_dbe5e9489fa4_3 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cf2f37c6a
原文节选
第十条（节选）　本市鼓励和支持供销合作社、其他企业事业单位、社会团体以及社会各界的科技人员，开展农业技术推广服务。
政策表述与事项
-/
def check_dbe5e9489fa4_10 : Rule := ⟨"本市", [.encourage, .support], .none, "供销合作社、其他企业事业单位、社会团体以及社会各界的科技人员，开展农业技术推广服务"⟩
theorem rule_dbe5e9489fa4_10 (e : Evidence) (cs : List Claim) :
    review check_dbe5e9489fa4_10 e cs = .matchesText ↔ applies check_dbe5e9489fa4_10 e cs :=
  matches_iff check_dbe5e9489fa4_10 e cs
example : tests check_dbe5e9489fa4_10 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cf2f37c6a
原文节选
第二十三条（节选）　本市鼓励和支持农民专业合作社、涉农企业、家庭农场、群众性科技组织和农民技术人员，发挥自身信息、技术、市场等优势，采取多种形式，为农民应用先进农业技术提供服务。
政策表述与事项
-/
def check_dbe5e9489fa4_23 : Rule := ⟨"本市", [.encourage, .support], .none, "农民专业合作社、涉农企业、家庭农场、群众性科技组织和农民技术人员，发挥自身信息、技术、市场等优势，采取多种形式，为农民应用先进农业技术提供服务"⟩
theorem rule_dbe5e9489fa4_23 (e : Evidence) (cs : List Claim) :
    review check_dbe5e9489fa4_23 e cs = .matchesText ↔ applies check_dbe5e9489fa4_23 e cs :=
  matches_iff check_dbe5e9489fa4_23 e cs
example : tests check_dbe5e9489fa4_23 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8b939e82f5c
原文节选
第六条（节选）　鼓励有能力的农户、城镇居民、科技人员、私营企业主、外国投资者、企业事业单位和机关团体的干部职工等各种社会主体跨所有制、跨行业、跨地区投资林业建设，发展非公有制林业，其合法权益受法律保护。
政策表述与事项
-/
def check_2e2c415bb730_6 : Rule := ⟨"", [.encourage], .none, "有能力的农户、城镇居民、科技人员、私营企业主、外国投资者、企业事业单位和机关团体的干部职工等各种社会主体跨所有制、跨行业、跨地区投资林业建设，发展非公有制林业，其合法权益受法律保护"⟩
theorem rule_2e2c415bb730_6 (e : Evidence) (cs : List Claim) :
    review check_2e2c415bb730_6 e cs = .matchesText ↔ applies check_2e2c415bb730_6 e cs :=
  matches_iff check_2e2c415bb730_6 e cs
example : tests check_2e2c415bb730_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市家庭医生签约服务若干规定》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585a095061538
原文节选
第四条（节选）　本市鼓励有条件的基层医疗卫生机构为行动不便、失能失智的老年人、残疾人等确有需求的签约居民，按照国家和本市有关规定提供可及、便捷的诊疗、护理、康复、健康指导以及家庭病床等服务。
政策表述与资格
-/
def check_6fb6a990c229_4 : Rule := ⟨"本市", [.encourage], .qualification "有条件的", "基层医疗卫生机构为行动不便、失能失智的老年人、残疾人等确有需求的签约居民，按照国家和本市有关规定提供可及、便捷的诊疗、护理、康复、健康指导以及家庭病床等服务"⟩
theorem rule_6fb6a990c229_4 (e : Evidence) (cs : List Claim) :
    review check_6fb6a990c229_4 e cs = .matchesText ↔ applies check_6fb6a990c229_4 e cs :=
  matches_iff check_6fb6a990c229_4 e cs
example : tests check_6fb6a990c229_4 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189b036c3a87c12
原文节选
第三十六条（节选）　鼓励高等学校、科研机构等开展家庭教育理论和实践研究，积极推进家庭教育专家队伍建设。
政策表述与事项
-/
def check_c3fd5a83cc88_36 : Rule := ⟨"", [.encourage], .none, "高等学校、科研机构等开展家庭教育理论和实践研究，积极推进家庭教育专家队伍建设"⟩
theorem rule_c3fd5a83cc88_36 (e : Evidence) (cs : List Claim) :
    review check_c3fd5a83cc88_36 e cs = .matchesText ↔ applies check_c3fd5a83cc88_36 e cs :=
  matches_iff check_c3fd5a83cc88_36 e cs
example : tests check_c3fd5a83cc88_36 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189b036c3a87c12
原文节选
第四十一条（节选）　鼓励和支持建设家风馆、家风文化广场等家教家风基地和场所，开展家教家风宣传教育和实践活动。
政策表述与事项
-/
def check_c3fd5a83cc88_41 : Rule := ⟨"", [.encourage, .support], .none, "建设家风馆、家风文化广场等家教家风基地和场所，开展家教家风宣传教育和实践活动"⟩
theorem rule_c3fd5a83cc88_41 (e : Evidence) (cs : List Claim) :
    review check_c3fd5a83cc88_41 e cs = .matchesText ↔ applies check_c3fd5a83cc88_41 e cs :=
  matches_iff check_c3fd5a83cc88_41 e cs
example : tests check_c3fd5a83cc88_41 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5cf3514dca
原文节选
第八条（节选）　本市鼓励各类企业通过兴办产业或者拓展经营，增加就业岗位，吸纳劳动者就业。
政策表述与事项
-/
def check_afe5a4bb5fd6_8 : Rule := ⟨"本市", [.encourage], .none, "各类企业通过兴办产业或者拓展经营，增加就业岗位，吸纳劳动者就业"⟩
theorem rule_afe5a4bb5fd6_8 (e : Evidence) (cs : List Claim) :
    review check_afe5a4bb5fd6_8 e cs = .matchesText ↔ applies check_afe5a4bb5fd6_8 e cs :=
  matches_iff check_afe5a4bb5fd6_8 e cs
example : tests check_afe5a4bb5fd6_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d763f9dab684e
原文节选
第六十七条（节选）　鼓励居民委员会、村民委员会将市容和环境卫生相关内容纳入居民公约、村规民约，动员居民、村民积极参加市容和环境卫生治理。
政策表述与事项
-/
def check_d33e5e249ba3_67 : Rule := ⟨"", [.encourage], .none, "居民委员会、村民委员会将市容和环境卫生相关内容纳入居民公约、村规民约，动员居民、村民积极参加市容和环境卫生治理"⟩
theorem rule_d33e5e249ba3_67 (e : Evidence) (cs : List Claim) :
    review check_d33e5e249ba3_67 e cs = .matchesText ↔ applies check_d33e5e249ba3_67 e cs :=
  matches_iff check_d33e5e249ba3_67 e cs
example : tests check_d33e5e249ba3_67 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天津市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d763f9dab684e
原文节选
第六十八条（节选）　鼓励市容和环境卫生相关行业协会通过制定行业自律规范、开展行业培训和评价等多种方式，共同推进市容和环境卫生管理工作。
政策表述与事项
-/
def check_d33e5e249ba3_68 : Rule := ⟨"", [.encourage], .none, "市容和环境卫生相关行业协会通过制定行业自律规范、开展行业培训和评价等多种方式，共同推进市容和环境卫生管理工作"⟩
theorem rule_d33e5e249ba3_68 (e : Evidence) (cs : List Claim) :
    review check_d33e5e249ba3_68 e cs = .matchesText ↔ applies check_d33e5e249ba3_68 e cs :=
  matches_iff check_d33e5e249ba3_68 e cs
example : tests check_d33e5e249ba3_68 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
