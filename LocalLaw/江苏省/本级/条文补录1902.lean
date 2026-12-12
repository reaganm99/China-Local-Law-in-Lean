import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《江苏省检验检测条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a51ed98ec0c08
原文节选
第三十八条（节选）　鼓励检验检测机构联合高等学校、科研机构和企业开展检验检测领域基础研究、应用研究，提升自主创新能力，促进创新成果转化应用。
政策表述与事项
-/
def check_b8e7e3acf88d_38 : Rule := ⟨"", [.encourage], .none, "检验检测机构联合高等学校、科研机构和企业开展检验检测领域基础研究、应用研究，提升自主创新能力，促进创新成果转化应用"⟩
theorem rule_b8e7e3acf88d_38 (e : Evidence) (cs : List Claim) :
    review check_b8e7e3acf88d_38 e cs = .matchesText ↔ applies check_b8e7e3acf88d_38 e cs :=
  matches_iff check_b8e7e3acf88d_38 e cs
example : tests check_b8e7e3acf88d_38 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省检验检测条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a51ed98ec0c08
原文节选
第三十九条（节选）　鼓励和支持检验检测机构应用物联网、互联网、云计算、大数据、人工智能、虚拟现实、区块链等现代信息技术手段，加快检验检测技术升级、装备更新，推进数字化、智能化建设。
政策表述与事项
-/
def check_b8e7e3acf88d_39 : Rule := ⟨"", [.encourage, .support], .none, "检验检测机构应用物联网、互联网、云计算、大数据、人工智能、虚拟现实、区块链等现代信息技术手段，加快检验检测技术升级、装备更新，推进数字化、智能化建设"⟩
theorem rule_b8e7e3acf88d_39 (e : Evidence) (cs : List Claim) :
    review check_b8e7e3acf88d_39 e cs = .matchesText ↔ applies check_b8e7e3acf88d_39 e cs :=
  matches_iff check_b8e7e3acf88d_39 e cs
example : tests check_b8e7e3acf88d_39 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省民用航空条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825f0a06862
原文节选
第三十九条（节选）　鼓励符合条件的高速公路服务区、医院、学校、体育场、城市核心商务区、一百米以上高层建筑、重点交通枢纽等，按照全省通用机场布局规划要求，根据实际需要设立直升机起降点。
政策表述与资格
-/
def check_7995fee0d640_39 : Rule := ⟨"", [.encourage], .qualification "符合条件的", "高速公路服务区、医院、学校、体育场、城市核心商务区、一百米以上高层建筑、重点交通枢纽等，按照全省通用机场布局规划要求，根据实际需要设立直升机起降点"⟩
theorem rule_7995fee0d640_39 (e : Evidence) (cs : List Claim) :
    review check_7995fee0d640_39 e cs = .matchesText ↔ applies check_7995fee0d640_39 e cs :=
  matches_iff check_7995fee0d640_39 e cs
example : tests check_7995fee0d640_39 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省民用航空条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825f0a06862
原文节选
第四十八条（节选）　鼓励、支持机场管理机构合理利用运输机场资源，引进基地航空公司，开拓本区域航空市场，推进航线开辟和航班加密，满足经济社会发展和人民群众出行需要。
政策表述与事项
-/
def check_7995fee0d640_48 : Rule := ⟨"", [.encourage, .support], .none, "机场管理机构合理利用运输机场资源，引进基地航空公司，开拓本区域航空市场，推进航线开辟和航班加密，满足经济社会发展和人民群众出行需要"⟩
theorem rule_7995fee0d640_48 (e : Evidence) (cs : List Claim) :
    review check_7995fee0d640_48 e cs = .matchesText ↔ applies check_7995fee0d640_48 e cs :=
  matches_iff check_7995fee0d640_48 e cs
example : tests check_7995fee0d640_48 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省民用航空条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825f0a06862
原文节选
第五十八条（节选）　鼓励中介机构围绕民用航空发展，开展技术交易、航空物流、会展交流、项目管理、培训教育、人才引进等服务活动。
政策表述与事项
-/
def check_7995fee0d640_58 : Rule := ⟨"", [.encourage], .none, "中介机构围绕民用航空发展，开展技术交易、航空物流、会展交流、项目管理、培训教育、人才引进等服务活动"⟩
theorem rule_7995fee0d640_58 (e : Evidence) (cs : List Claim) :
    review check_7995fee0d640_58 e cs = .matchesText ↔ applies check_7995fee0d640_58 e cs :=
  matches_iff check_7995fee0d640_58 e cs
example : tests check_7995fee0d640_58 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c97c7c12638b6
原文节选
第三十六条（节选）　支持本省区域性股权市场建设专精特新专板、私募基金和创业投资份额转让平台，为民营经济组织科技创新提供投融资服务。
政策表述与事项
-/
def check_4db926376db4_36 : Rule := ⟨"", [.support], .none, "本省区域性股权市场建设专精特新专板、私募基金和创业投资份额转让平台，为民营经济组织科技创新提供投融资服务"⟩
theorem rule_4db926376db4_36 (e : Evidence) (cs : List Claim) :
    review check_4db926376db4_36 e cs = .matchesText ↔ applies check_4db926376db4_36 e cs :=
  matches_iff check_4db926376db4_36 e cs
example : tests check_4db926376db4_36 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c97c7c12638b6
原文节选
第三十七条（节选）　支持民营经济组织研发拥有自主知识产权的技术和产品，通过产业化实施、许可转让、作价入股等方式开展知识产权转移转化。
政策表述与事项
-/
def check_4db926376db4_37 : Rule := ⟨"", [.support], .none, "民营经济组织研发拥有自主知识产权的技术和产品，通过产业化实施、许可转让、作价入股等方式开展知识产权转移转化"⟩
theorem rule_4db926376db4_37 (e : Evidence) (cs : List Claim) :
    review check_4db926376db4_37 e cs = .matchesText ↔ applies check_4db926376db4_37 e cs :=
  matches_iff check_4db926376db4_37 e cs
example : tests check_4db926376db4_37 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128807b623a18
原文节选
第三十条（节选）　鼓励和支持单位和个人安装、使用太阳能供热、采暖和制冷，太阳能热水工程，小型光伏发电系统等太阳能利用系统。
政策表述与事项
-/
def check_e79c9ce463b2_30 : Rule := ⟨"", [.encourage, .support], .none, "单位和个人安装、使用太阳能供热、采暖和制冷，太阳能热水工程，小型光伏发电系统等太阳能利用系统"⟩
theorem rule_e79c9ce463b2_30 (e : Evidence) (cs : List Claim) :
    review check_e79c9ce463b2_30 e cs = .matchesText ↔ applies check_e79c9ce463b2_30 e cs :=
  matches_iff check_e79c9ce463b2_30 e cs
example : tests check_e79c9ce463b2_30 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7f46801885
原文节选
第五十五条（节选）　鼓励港口经营人和水路运输经营人通过兼并重组等方式，实行规模化、集约化经营。
政策表述与事项
-/
def check_cea0c0e1bcaa_55 : Rule := ⟨"", [.encourage], .none, "港口经营人和水路运输经营人通过兼并重组等方式，实行规模化、集约化经营"⟩
theorem rule_cea0c0e1bcaa_55 (e : Evidence) (cs : List Claim) :
    review check_cea0c0e1bcaa_55 e cs = .matchesText ↔ applies check_cea0c0e1bcaa_55 e cs :=
  matches_iff check_cea0c0e1bcaa_55 e cs
example : tests check_cea0c0e1bcaa_55 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f7ae1a077c
原文节选
第八条（节选）　鼓励和支持群团组织、事业单位、社会组织在司法行政部门指导下，依法提供法律援助。
政策表述与事项
-/
def check_32614bfcebe5_8 : Rule := ⟨"", [.encourage, .support], .none, "群团组织、事业单位、社会组织在司法行政部门指导下，依法提供法律援助"⟩
theorem rule_32614bfcebe5_8 (e : Evidence) (cs : List Claim) :
    review check_32614bfcebe5_8 e cs = .matchesText ↔ applies check_32614bfcebe5_8 e cs :=
  matches_iff check_32614bfcebe5_8 e cs
example : tests check_32614bfcebe5_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a6731f94606e9
原文节选
第十四条（节选）　鼓励沿海地区根据各自比较优势，利用临海区位条件，建设临港产业区，发展临港产业。
政策表述与事项
-/
def check_0a7fe08d0cdf_14 : Rule := ⟨"", [.encourage], .none, "沿海地区根据各自比较优势，利用临海区位条件，建设临港产业区，发展临港产业"⟩
theorem rule_0a7fe08d0cdf_14 (e : Evidence) (cs : List Claim) :
    review check_0a7fe08d0cdf_14 e cs = .matchesText ↔ applies check_0a7fe08d0cdf_14 e cs :=
  matches_iff check_0a7fe08d0cdf_14 e cs
example : tests check_0a7fe08d0cdf_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc67bb04853
原文节选
第二十六条（节选）　鼓励单位和个人结合本地区人文元素、历史文化、自然景观等，开展符合湿地保护要求的生态旅游、生态农业、生态教育、自然体验等活动，拓展湿地生态产品价值实现路径。
政策表述与事项
-/
def check_76bd6ac33b75_26 : Rule := ⟨"", [.encourage], .none, "单位和个人结合本地区人文元素、历史文化、自然景观等，开展符合湿地保护要求的生态旅游、生态农业、生态教育、自然体验等活动，拓展湿地生态产品价值实现路径"⟩
theorem rule_76bd6ac33b75_26 (e : Evidence) (cs : List Claim) :
    review check_76bd6ac33b75_26 e cs = .matchesText ↔ applies check_76bd6ac33b75_26 e cs :=
  matches_iff check_76bd6ac33b75_26 e cs
example : tests check_76bd6ac33b75_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06ba78e1b1563
原文节选
第六十九条（节选）　鼓励、支持设区的市、县级人民政府通过多元化方式投资配建可供市场主体共享使用的环境保护公共设施，实现污染物统一收集、集中治理、稳定达标排放。
政策表述与事项
-/
def check_494db03361b4_69 : Rule := ⟨"", [.encourage, .support], .none, "设区的市、县级人民政府通过多元化方式投资配建可供市场主体共享使用的环境保护公共设施，实现污染物统一收集、集中治理、稳定达标排放"⟩
theorem rule_494db03361b4_69 (e : Evidence) (cs : List Claim) :
    review check_494db03361b4_69 e cs = .matchesText ↔ applies check_494db03361b4_69 e cs :=
  matches_iff check_494db03361b4_69 e cs
example : tests check_494db03361b4_69 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb5e763668f8
原文节选
第十二条（节选）　鼓励企业加强商标品牌海外布局，运用商标品牌参与国际竞争，提升商标品牌国际影响力。
政策表述与事项
-/
def check_62f02681b3e1_12 : Rule := ⟨"", [.encourage], .none, "企业加强商标品牌海外布局，运用商标品牌参与国际竞争，提升商标品牌国际影响力"⟩
theorem rule_62f02681b3e1_12 (e : Evidence) (cs : List Claim) :
    review check_62f02681b3e1_12 e cs = .matchesText ↔ applies check_62f02681b3e1_12 e cs :=
  matches_iff check_62f02681b3e1_12 e cs
example : tests check_62f02681b3e1_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb5e763668f8
原文节选
第十三条（节选）　支持地理标志商标注册、产品登记，建立优质地理标志培育机制，推动地理标志与特色产业绿色发展、历史文化传承以及乡村振兴有机融合，提升地理标志品牌影响力和产品附加值。
政策表述与事项
-/
def check_62f02681b3e1_13 : Rule := ⟨"", [.support], .none, "地理标志商标注册、产品登记，建立优质地理标志培育机制，推动地理标志与特色产业绿色发展、历史文化传承以及乡村振兴有机融合，提升地理标志品牌影响力和产品附加值"⟩
theorem rule_62f02681b3e1_13 (e : Evidence) (cs : List Claim) :
    review check_62f02681b3e1_13 e cs = .matchesText ↔ applies check_62f02681b3e1_13 e cs :=
  matches_iff check_62f02681b3e1_13 e cs
example : tests check_62f02681b3e1_13 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb5e763668f8
原文节选
第十八条（节选）　鼓励有关组织和个人对技术类科技成果技术价值、市场前景等进行知识产权申请前评估，提升知识产权质量。
政策表述与事项
-/
def check_62f02681b3e1_18 : Rule := ⟨"", [.encourage], .none, "有关组织和个人对技术类科技成果技术价值、市场前景等进行知识产权申请前评估，提升知识产权质量"⟩
theorem rule_62f02681b3e1_18 (e : Evidence) (cs : List Claim) :
    review check_62f02681b3e1_18 e cs = .matchesText ↔ applies check_62f02681b3e1_18 e cs :=
  matches_iff check_62f02681b3e1_18 e cs
example : tests check_62f02681b3e1_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb5e763668f8
原文节选
第二十二条（节选）　鼓励有条件的地方人民政府、企业依法设立知识产权基金，促进知识产权创造和运用。
政策表述与资格
-/
def check_62f02681b3e1_22 : Rule := ⟨"", [.encourage], .qualification "有条件的", "地方人民政府、企业依法设立知识产权基金，促进知识产权创造和运用"⟩
theorem rule_62f02681b3e1_22 (e : Evidence) (cs : List Claim) :
    review check_62f02681b3e1_22 e cs = .matchesText ↔ applies check_62f02681b3e1_22 e cs :=
  matches_iff check_62f02681b3e1_22 e cs
example : tests check_62f02681b3e1_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb5e763668f8
原文节选
第二十四条（节选）　鼓励中国（江苏）自由贸易试验区、苏南国家自主创新示范区、南京江北新区等在知识产权创造质量提高、运营模式创新、服务业对外开放、跨境电商知识产权保护等方面开展先行先试，进行制度创新，形成可复制、可推广的改革创新经验和成果。
政策表述与事项
-/
def check_62f02681b3e1_24 : Rule := ⟨"", [.encourage], .none, "中国（江苏）自由贸易试验区、苏南国家自主创新示范区、南京江北新区等在知识产权创造质量提高、运营模式创新、服务业对外开放、跨境电商知识产权保护等方面开展先行先试，进行制度创新，形成可复制、可推广的改革创新经验和成果"⟩
theorem rule_62f02681b3e1_24 (e : Evidence) (cs : List Claim) :
    review check_62f02681b3e1_24 e cs = .matchesText ↔ applies check_62f02681b3e1_24 e cs :=
  matches_iff check_62f02681b3e1_24 e cs
example : tests check_62f02681b3e1_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb5e763668f8
原文节选
第三十八条（节选）　鼓励公证机构创新公证服务方式，优化公证流程，运用电子签名、数据加密、区块链等技术，为知识产权创造运用、权利救济、纠纷解决、域外保护等提供公证服务。
政策表述与事项
-/
def check_62f02681b3e1_38 : Rule := ⟨"", [.encourage], .none, "公证机构创新公证服务方式，优化公证流程，运用电子签名、数据加密、区块链等技术，为知识产权创造运用、权利救济、纠纷解决、域外保护等提供公证服务"⟩
theorem rule_62f02681b3e1_38 (e : Evidence) (cs : List Claim) :
    review check_62f02681b3e1_38 e cs = .matchesText ↔ applies check_62f02681b3e1_38 e cs :=
  matches_iff check_62f02681b3e1_38 e cs
example : tests check_62f02681b3e1_38 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c237e762036
原文节选
第四十九条（节选）　鼓励市场主体对信用状况良好的主体采取给予优惠便利、增加交易机会、降低交易成本等措施，对信用状况不良的主体采取取消优惠便利、减少交易机会、增加交易成本等措施。
政策表述与事项
-/
def check_1e7b9c7ee0a1_49 : Rule := ⟨"", [.encourage], .none, "市场主体对信用状况良好的主体采取给予优惠便利、增加交易机会、降低交易成本等措施，对信用状况不良的主体采取取消优惠便利、减少交易机会、增加交易成本等措施"⟩
theorem rule_1e7b9c7ee0a1_49 (e : Evidence) (cs : List Claim) :
    review check_1e7b9c7ee0a1_49 e cs = .matchesText ↔ applies check_1e7b9c7ee0a1_49 e cs :=
  matches_iff check_1e7b9c7ee0a1_49 e cs
example : tests check_1e7b9c7ee0a1_49 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c237e762036
原文节选
第五十三条（节选）　鼓励和支持信用服务机构开发具有自主知识产权的信用产品，拓展信用应用服务领域，提供多样化、定制化的信用产品和服务。
政策表述与事项
-/
def check_1e7b9c7ee0a1_53 : Rule := ⟨"", [.encourage, .support], .none, "信用服务机构开发具有自主知识产权的信用产品，拓展信用应用服务领域，提供多样化、定制化的信用产品和服务"⟩
theorem rule_1e7b9c7ee0a1_53 (e : Evidence) (cs : List Claim) :
    review check_1e7b9c7ee0a1_53 e cs = .matchesText ↔ applies check_1e7b9c7ee0a1_53 e cs :=
  matches_iff check_1e7b9c7ee0a1_53 e cs
example : tests check_1e7b9c7ee0a1_53 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c237e762036
原文节选
第五十七条（节选）　鼓励成立信用服务行业组织，加强行业自律管理，推动制定信用服务相关标准、技术规范和管理规范，编制、发布行业发展报告。
政策表述与事项
-/
def check_1e7b9c7ee0a1_57 : Rule := ⟨"", [.encourage], .none, "成立信用服务行业组织，加强行业自律管理，推动制定信用服务相关标准、技术规范和管理规范，编制、发布行业发展报告"⟩
theorem rule_1e7b9c7ee0a1_57 (e : Evidence) (cs : List Claim) :
    review check_1e7b9c7ee0a1_57 e cs = .matchesText ↔ applies check_1e7b9c7ee0a1_57 e cs :=
  matches_iff check_1e7b9c7ee0a1_57 e cs
example : tests check_1e7b9c7ee0a1_57 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省社会科学普及促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5735e0648
原文节选
第四条（节选）　鼓励和支持社会力量依法开展社会科学普及活动，推动社会科学普及工作对外交流与合作。
政策表述与事项
-/
def check_7c737ddaa256_4 : Rule := ⟨"", [.encourage, .support], .none, "社会力量依法开展社会科学普及活动，推动社会科学普及工作对外交流与合作"⟩
theorem rule_7c737ddaa256_4 (e : Evidence) (cs : List Claim) :
    review check_7c737ddaa256_4 e cs = .matchesText ↔ applies check_7c737ddaa256_4 e cs :=
  matches_iff check_7c737ddaa256_4 e cs
example : tests check_7c737ddaa256_4 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653febf5f4fd2
原文节选
第四条（节选）　鼓励科学技术研究开发，推动应用科学技术培育战略性新兴产业、改造提升传统产业、发展高新技术产业和社会事业，支撑实现碳达峰碳中和目标，催生发展新动能，实现高质量发展。
政策表述与事项
-/
def check_1ee820d50066_4 : Rule := ⟨"", [.encourage], .none, "科学技术研究开发，推动应用科学技术培育战略性新兴产业、改造提升传统产业、发展高新技术产业和社会事业，支撑实现碳达峰碳中和目标，催生发展新动能，实现高质量发展"⟩
theorem rule_1ee820d50066_4 (e : Evidence) (cs : List Claim) :
    review check_1ee820d50066_4 e cs = .matchesText ↔ applies check_1ee820d50066_4 e cs :=
  matches_iff check_1ee820d50066_4 e cs
example : tests check_1ee820d50066_4 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653febf5f4fd2
原文节选
第十四条（节选）　支持高等学校完善学科布局，推进学科交叉融合，强化基础研究基地建设，加大基础研究人才培养力度，增强基础研究自主布局能力。
政策表述与事项
-/
def check_1ee820d50066_14 : Rule := ⟨"", [.support], .none, "高等学校完善学科布局，推进学科交叉融合，强化基础研究基地建设，加大基础研究人才培养力度，增强基础研究自主布局能力"⟩
theorem rule_1ee820d50066_14 (e : Evidence) (cs : List Claim) :
    review check_1ee820d50066_14 e cs = .matchesText ↔ applies check_1ee820d50066_14 e cs :=
  matches_iff check_1ee820d50066_14 e cs
example : tests check_1ee820d50066_14 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653febf5f4fd2
原文节选
第十九条（节选）　支持企业、科学技术研究开发机构、高等学校和其他组织建立优势互补、分工明确、成果共享、风险共担的合作机制，按照市场机制联合组建研究开发平台、技术创新联盟、创新联合体等，协同推进研究开发与科技成果转化，提高科技成果转移转化成效。
政策表述与事项
-/
def check_1ee820d50066_19 : Rule := ⟨"", [.support], .none, "企业、科学技术研究开发机构、高等学校和其他组织建立优势互补、分工明确、成果共享、风险共担的合作机制，按照市场机制联合组建研究开发平台、技术创新联盟、创新联合体等，协同推进研究开发与科技成果转化，提高科技成果转移转化成效"⟩
theorem rule_1ee820d50066_19 (e : Evidence) (cs : List Claim) :
    review check_1ee820d50066_19 e cs = .matchesText ↔ applies check_1ee820d50066_19 e cs :=
  matches_iff check_1ee820d50066_19 e cs
example : tests check_1ee820d50066_19 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653febf5f4fd2
原文节选
第二十七条（节选）　鼓励和支持企业与科学技术研究开发机构、高等学校、职业学校开展多层次、多形式的产学研合作，构建长效合作机制。
政策表述与事项
-/
def check_1ee820d50066_27 : Rule := ⟨"", [.encourage, .support], .none, "企业与科学技术研究开发机构、高等学校、职业学校开展多层次、多形式的产学研合作，构建长效合作机制"⟩
theorem rule_1ee820d50066_27 (e : Evidence) (cs : List Claim) :
    review check_1ee820d50066_27 e cs = .matchesText ↔ applies check_1ee820d50066_27 e cs :=
  matches_iff check_1ee820d50066_27 e cs
example : tests check_1ee820d50066_27 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653febf5f4fd2
原文节选
第三十七条（节选）　鼓励社会力量依法设立的科学技术研究开发机构和技术服务机构，在合理范围内实行科学技术资源开放共享。
政策表述与事项
-/
def check_1ee820d50066_37 : Rule := ⟨"", [.encourage], .none, "社会力量依法设立的科学技术研究开发机构和技术服务机构，在合理范围内实行科学技术资源开放共享"⟩
theorem rule_1ee820d50066_37 (e : Evidence) (cs : List Claim) :
    review check_1ee820d50066_37 e cs = .matchesText ↔ applies check_1ee820d50066_37 e cs :=
  matches_iff check_1ee820d50066_37 e cs
example : tests check_1ee820d50066_37 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653febf5f4fd2
原文节选
第五十八条（节选）　省人民政府支持有条件的地方建设综合性国家科学中心和区域科技创新中心，发挥辐射带动、深化创新改革和参与全球科技合作的作用。
政策表述与资格
-/
def check_1ee820d50066_58 : Rule := ⟨"省人民政府", [.support], .qualification "有条件的", "地方建设综合性国家科学中心和区域科技创新中心，发挥辐射带动、深化创新改革和参与全球科技合作的作用"⟩
theorem rule_1ee820d50066_58 (e : Evidence) (cs : List Claim) :
    review check_1ee820d50066_58 e cs = .matchesText ↔ applies check_1ee820d50066_58 e cs :=
  matches_iff check_1ee820d50066_58 e cs
example : tests check_1ee820d50066_58 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653febf5f4fd2
原文节选
第五十九条（节选）　省人民政府支持苏南国家自主创新示范区加快提升自主创新能力，推进科技体制机制改革，提升一体化发展水平，建设创新驱动发展引领区、深化科技体制机制改革试验区、区域创新一体化先行区和具有国际竞争力的创新型经济发展高地。
政策表述与事项
-/
def check_1ee820d50066_59 : Rule := ⟨"省人民政府", [.support], .none, "苏南国家自主创新示范区加快提升自主创新能力，推进科技体制机制改革，提升一体化发展水平，建设创新驱动发展引领区、深化科技体制机制改革试验区、区域创新一体化先行区和具有国际竞争力的创新型经济发展高地"⟩
theorem rule_1ee820d50066_59 (e : Evidence) (cs : List Claim) :
    review check_1ee820d50066_59 e cs = .matchesText ↔ applies check_1ee820d50066_59 e cs :=
  matches_iff check_1ee820d50066_59 e cs
example : tests check_1ee820d50066_59 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653febf5f4fd2
原文节选
第六十条（节选）　鼓励地方各级人民政府以及有关部门开展跨区域创新合作，促进各类创新要素合理流动和高效集聚。
政策表述与事项
-/
def check_1ee820d50066_60 : Rule := ⟨"", [.encourage], .none, "地方各级人民政府以及有关部门开展跨区域创新合作，促进各类创新要素合理流动和高效集聚"⟩
theorem rule_1ee820d50066_60 (e : Evidence) (cs : List Claim) :
    review check_1ee820d50066_60 e cs = .matchesText ↔ applies check_1ee820d50066_60 e cs :=
  matches_iff check_1ee820d50066_60 e cs
example : tests check_1ee820d50066_60 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省粮食流通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c26e57f2101
原文节选
第三十六条（节选）　支持特色粮食基地建设，培育名特优粮食品牌，强化粮食地理标志和商标保护，推进粮食质量追溯管理，提升产品市场竞争力。
政策表述与事项
-/
def check_41ab8e815aa6_36 : Rule := ⟨"", [.support], .none, "特色粮食基地建设，培育名特优粮食品牌，强化粮食地理标志和商标保护，推进粮食质量追溯管理，提升产品市场竞争力"⟩
theorem rule_41ab8e815aa6_36 (e : Evidence) (cs : List Claim) :
    review check_41ab8e815aa6_36 e cs = .matchesText ↔ applies check_41ab8e815aa6_36 e cs :=
  matches_iff check_41ab8e815aa6_36 e cs
example : tests check_41ab8e815aa6_36 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省粮食流通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c26e57f2101
原文节选
第三十七条（节选）　鼓励和支持粮食收储企业推广应用现代信息技术、先进适用装备和生态储粮技术，实现粮库自动化、智能化管理。
政策表述与事项
-/
def check_41ab8e815aa6_37 : Rule := ⟨"", [.encourage, .support], .none, "粮食收储企业推广应用现代信息技术、先进适用装备和生态储粮技术，实现粮库自动化、智能化管理"⟩
theorem rule_41ab8e815aa6_37 (e : Evidence) (cs : List Claim) :
    review check_41ab8e815aa6_37 e cs = .matchesText ↔ applies check_41ab8e815aa6_37 e cs :=
  matches_iff check_41ab8e815aa6_37 e cs
example : tests check_41ab8e815aa6_37 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省粮食流通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c26e57f2101
原文节选
第三十八条（节选）　鼓励粮食企业利用仓储、烘干等设施，为粮食生产者提供代清理、代干燥、代储存、代加工、代销售等专业化产后服务。
政策表述与事项
-/
def check_41ab8e815aa6_38 : Rule := ⟨"", [.encourage], .none, "粮食企业利用仓储、烘干等设施，为粮食生产者提供代清理、代干燥、代储存、代加工、代销售等专业化产后服务"⟩
theorem rule_41ab8e815aa6_38 (e : Evidence) (cs : List Claim) :
    review check_41ab8e815aa6_38 e cs = .matchesText ↔ applies check_41ab8e815aa6_38 e cs :=
  matches_iff check_41ab8e815aa6_38 e cs
example : tests check_41ab8e815aa6_38 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818f69ba6e0058
原文节选
第八条（节选）　鼓励和支持开展精神卫生科学技术研究，提高精神障碍预防、诊断、治疗、康复的科学技术水平。
政策表述与事项
-/
def check_ac36e71ba5c1_8 : Rule := ⟨"", [.encourage, .support], .none, "开展精神卫生科学技术研究，提高精神障碍预防、诊断、治疗、康复的科学技术水平"⟩
theorem rule_ac36e71ba5c1_8 (e : Evidence) (cs : List Claim) :
    review check_ac36e71ba5c1_8 e cs = .matchesText ↔ applies check_ac36e71ba5c1_8 e cs :=
  matches_iff check_ac36e71ba5c1_8 e cs
example : tests check_ac36e71ba5c1_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4165a521a35
原文节选
第四十条（节选）　鼓励和引导各类市场主体利用红色资源开发文化创意产品，促进红色资源的传承弘扬和保护利用。
政策表述与事项
-/
def check_0b778cd6cc46_40 : Rule := ⟨"", [.encourage, .guide], .none, "各类市场主体利用红色资源开发文化创意产品，促进红色资源的传承弘扬和保护利用"⟩
theorem rule_0b778cd6cc46_40 (e : Evidence) (cs : List Claim) :
    review check_0b778cd6cc46_40 e cs = .matchesText ↔ applies check_0b778cd6cc46_40 e cs :=
  matches_iff check_0b778cd6cc46_40 e cs
example : tests check_0b778cd6cc46_40 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c288b012159
原文节选
第四十五条（节选）　鼓励建设绿色交通、绿色照明、绿色市政等城市基础设施，积极开发利用地下空间。
政策表述与事项
-/
def check_8714c60de370_45 : Rule := ⟨"", [.encourage], .none, "建设绿色交通、绿色照明、绿色市政等城市基础设施，积极开发利用地下空间"⟩
theorem rule_8714c60de370_45 (e : Evidence) (cs : List Claim) :
    review check_8714c60de370_45 e cs = .matchesText ↔ applies check_8714c60de370_45 e cs :=
  matches_iff check_8714c60de370_45 e cs
example : tests check_8714c60de370_45 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c288b012159
原文节选
第五十条（节选）　鼓励、支持发展建筑节能服务产业，建立健全建筑节能服务体系，提升建筑节能服务机构的科技创新能力和服务水平。
政策表述与事项
-/
def check_8714c60de370_50 : Rule := ⟨"", [.encourage, .support], .none, "发展建筑节能服务产业，建立健全建筑节能服务体系，提升建筑节能服务机构的科技创新能力和服务水平"⟩
theorem rule_8714c60de370_50 (e : Evidence) (cs : List Claim) :
    review check_8714c60de370_50 e cs = .matchesText ↔ applies check_8714c60de370_50 e cs :=
  matches_iff check_8714c60de370_50 e cs
example : tests check_8714c60de370_50 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c21dae01fc7
原文节选
第三十五条（节选）　支持和鼓励社会资本投资兴办老年公寓、老年康复中心、托老所、老年护理院等养老服务机构，提供养老服务。
政策表述与事项
-/
def check_a0eebf2a4b94_35 : Rule := ⟨"", [.support, .encourage], .none, "社会资本投资兴办老年公寓、老年康复中心、托老所、老年护理院等养老服务机构，提供养老服务"⟩
theorem rule_a0eebf2a4b94_35 (e : Evidence) (cs : List Claim) :
    review check_a0eebf2a4b94_35 e cs = .matchesText ↔ applies check_a0eebf2a4b94_35 e cs :=
  matches_iff check_a0eebf2a4b94_35 e cs
example : tests check_a0eebf2a4b94_35 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a67bf710406a4
原文节选
第三十三条（节选）　鼓励学校教师、专业技术人员和学生创新创业，开展面向企业的技术开发、技术转让、技术咨询、技术服务等活动。
政策表述与事项
-/
def check_0b90049f13c7_33 : Rule := ⟨"", [.encourage], .none, "学校教师、专业技术人员和学生创新创业，开展面向企业的技术开发、技术转让、技术咨询、技术服务等活动"⟩
theorem rule_0b90049f13c7_33 (e : Evidence) (cs : List Claim) :
    review check_0b90049f13c7_33 e cs = .matchesText ↔ applies check_0b90049f13c7_33 e cs :=
  matches_iff check_0b90049f13c7_33 e cs
example : tests check_0b90049f13c7_33 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccaeaee704d2c
原文节选
第四十三条（节选）　鼓励、支持发展节能服务产业，建立健全节能服务体系，提升节能服务机构的科技创新能力和服务水平。
政策表述与事项
-/
def check_aab5993d91c1_43 : Rule := ⟨"", [.encourage, .support], .none, "发展节能服务产业，建立健全节能服务体系，提升节能服务机构的科技创新能力和服务水平"⟩
theorem rule_aab5993d91c1_43 (e : Evidence) (cs : List Claim) :
    review check_aab5993d91c1_43 e cs = .matchesText ↔ applies check_aab5993d91c1_43 e cs :=
  matches_iff check_aab5993d91c1_43 e cs
example : tests check_aab5993d91c1_43 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省软件产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953b1bcbdc3413
原文节选
第十二条（节选）　鼓励软件企业创新软件开发服务新模式，实施智能化、平台化、服务化升级；
政策表述与事项
-/
def check_07f71b14e6f5_12 : Rule := ⟨"", [.encourage], .none, "软件企业创新软件开发服务新模式，实施智能化、平台化、服务化升级"⟩
theorem rule_07f71b14e6f5_12 (e : Evidence) (cs : List Claim) :
    review check_07f71b14e6f5_12 e cs = .matchesText ↔ applies check_07f71b14e6f5_12 e cs :=
  matches_iff check_07f71b14e6f5_12 e cs
example : tests check_07f71b14e6f5_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省软件产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953b1bcbdc3413
原文节选
第十五条（节选）　支持围绕人工智能、量子科技、未来网络、虚拟现实等领域开展软件关键核心技术自主创新和开源生态发展，增强软件产品和服务供给，促进战略性新兴产业和未来产业发展。
政策表述与事项
-/
def check_07f71b14e6f5_15 : Rule := ⟨"", [.support], .none, "围绕人工智能、量子科技、未来网络、虚拟现实等领域开展软件关键核心技术自主创新和开源生态发展，增强软件产品和服务供给，促进战略性新兴产业和未来产业发展"⟩
theorem rule_07f71b14e6f5_15 (e : Evidence) (cs : List Claim) :
    review check_07f71b14e6f5_15 e cs = .matchesText ↔ applies check_07f71b14e6f5_15 e cs :=
  matches_iff check_07f71b14e6f5_15 e cs
example : tests check_07f71b14e6f5_15 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省软件产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953b1bcbdc3413
原文节选
第十九条（节选）　鼓励软件企业、行业协会开展软件技术创新国际交流合作，举办或者参加软件产业高端展会，建立境外营销网络和研发中心，推动测试认证国际互认。
政策表述与事项
-/
def check_07f71b14e6f5_19 : Rule := ⟨"", [.encourage], .none, "软件企业、行业协会开展软件技术创新国际交流合作，举办或者参加软件产业高端展会，建立境外营销网络和研发中心，推动测试认证国际互认"⟩
theorem rule_07f71b14e6f5_19 (e : Evidence) (cs : List Claim) :
    review check_07f71b14e6f5_19 e cs = .matchesText ↔ applies check_07f71b14e6f5_19 e cs :=
  matches_iff check_07f71b14e6f5_19 e cs
example : tests check_07f71b14e6f5_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省软件产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953b1bcbdc3413
原文节选
第二十六条（节选）　鼓励集成能力强的企业与基础软硬件企业、应用系统和平台软件开发企业联合开展适配攻关，进行生态整合，共同建设完善具有较强市场竞争力的软件生态。
政策表述与事项
-/
def check_07f71b14e6f5_26 : Rule := ⟨"", [.encourage], .none, "集成能力强的企业与基础软硬件企业、应用系统和平台软件开发企业联合开展适配攻关，进行生态整合，共同建设完善具有较强市场竞争力的软件生态"⟩
theorem rule_07f71b14e6f5_26 (e : Evidence) (cs : List Claim) :
    review check_07f71b14e6f5_26 e cs = .matchesText ↔ applies check_07f71b14e6f5_26 e cs :=
  matches_iff check_07f71b14e6f5_26 e cs
example : tests check_07f71b14e6f5_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省软件产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953b1bcbdc3413
原文节选
第三十条（节选）　支持软件企业、科研机构、高等学校加强知识产权运用，依法采取知识产权入股、科技成果收益分成等方式对软件研发人员和经营管理人员进行激励，推动自主创新成果转化与产业化。
政策表述与事项
-/
def check_07f71b14e6f5_30 : Rule := ⟨"", [.support], .none, "软件企业、科研机构、高等学校加强知识产权运用，依法采取知识产权入股、科技成果收益分成等方式对软件研发人员和经营管理人员进行激励，推动自主创新成果转化与产业化"⟩
theorem rule_07f71b14e6f5_30 (e : Evidence) (cs : List Claim) :
    review check_07f71b14e6f5_30 e cs = .matchesText ↔ applies check_07f71b14e6f5_30 e cs :=
  matches_iff check_07f71b14e6f5_30 e cs
example : tests check_07f71b14e6f5_30 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省软件产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953b1bcbdc3413
原文节选
第三十九条（节选）　鼓励本省高等学校设立软件学院，设置软件产业相关交叉学科专业。
政策表述与事项
-/
def check_07f71b14e6f5_39 : Rule := ⟨"", [.encourage], .none, "本省高等学校设立软件学院，设置软件产业相关交叉学科专业"⟩
theorem rule_07f71b14e6f5_39 (e : Evidence) (cs : List Claim) :
    review check_07f71b14e6f5_39 e cs = .matchesText ↔ applies check_07f71b14e6f5_39 e cs :=
  matches_iff check_07f71b14e6f5_39 e cs
example : tests check_07f71b14e6f5_39 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c853c10eec
原文节选
第十二条（节选）　鼓励县级以上地方人民政府在组织对住宅小区、住宅楼房进行改造、出新时，将信报箱升级为智能信包箱。
政策表述与事项
-/
def check_9bfbcb0f3f29_12 : Rule := ⟨"", [.encourage], .none, "县级以上地方人民政府在组织对住宅小区、住宅楼房进行改造、出新时，将信报箱升级为智能信包箱"⟩
theorem rule_9bfbcb0f3f29_12 (e : Evidence) (cs : List Claim) :
    review check_9bfbcb0f3f29_12 e cs = .matchesText ↔ applies check_9bfbcb0f3f29_12 e cs :=
  matches_iff check_9bfbcb0f3f29_12 e cs
example : tests check_9bfbcb0f3f29_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c853c10eec
原文节选
第四十条（节选）　鼓励机关、企业事业单位以及住宅小区通过设立快件集中代收代投服务点、设置自助服务终端等形式，为快件投递提供便利和安全保障。
政策表述与事项
-/
def check_9bfbcb0f3f29_40 : Rule := ⟨"", [.encourage], .none, "机关、企业事业单位以及住宅小区通过设立快件集中代收代投服务点、设置自助服务终端等形式，为快件投递提供便利和安全保障"⟩
theorem rule_9bfbcb0f3f29_40 (e : Evidence) (cs : List Claim) :
    review check_9bfbcb0f3f29_40 e cs = .matchesText ↔ applies check_9bfbcb0f3f29_40 e cs :=
  matches_iff check_9bfbcb0f3f29_40 e cs
example : tests check_9bfbcb0f3f29_40 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc764374857
原文节选
第十八条（节选）　鼓励散装液体危险货物货主、码头建立选船机制，通过选船检查和评估，选择安全技术标准高的船舶。
政策表述与事项
-/
def check_f7c43b52ef60_18 : Rule := ⟨"", [.encourage], .none, "散装液体危险货物货主、码头建立选船机制，通过选船检查和评估，选择安全技术标准高的船舶"⟩
theorem rule_f7c43b52ef60_18 (e : Evidence) (cs : List Claim) :
    review check_f7c43b52ef60_18 e cs = .matchesText ↔ applies check_f7c43b52ef60_18 e cs :=
  matches_iff check_f7c43b52ef60_18 e cs
example : tests check_f7c43b52ef60_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804af30c916634
原文节选
第十四条（节选）　鼓励具备医疗急救专业技能的人员在急救人员到达前，实施紧急现场救护。
政策表述与事项
-/
def check_5104edbc44a2_14 : Rule := ⟨"", [.encourage], .none, "具备医疗急救专业技能的人员在急救人员到达前，实施紧急现场救护"⟩
theorem rule_5104edbc44a2_14 (e : Evidence) (cs : List Claim) :
    review check_5104edbc44a2_14 e cs = .matchesText ↔ applies check_5104edbc44a2_14 e cs :=
  matches_iff check_5104edbc44a2_14 e cs
example : tests check_5104edbc44a2_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836de547662
原文节选
第三十八条（节选）　鼓励和支持公民、法人和其他组织成立非物质文化遗产研究机构，兴办专题博物馆、展览馆和传习所，展示、传承、传播和研究非物质文化遗产代表性项目。
政策表述与事项
-/
def check_3790a84de09f_38 : Rule := ⟨"", [.encourage, .support], .none, "公民、法人和其他组织成立非物质文化遗产研究机构，兴办专题博物馆、展览馆和传习所，展示、传承、传播和研究非物质文化遗产代表性项目"⟩
theorem rule_3790a84de09f_38 (e : Evidence) (cs : List Claim) :
    review check_3790a84de09f_38 e cs = .matchesText ↔ applies check_3790a84de09f_38 e cs :=
  matches_iff check_3790a84de09f_38 e cs
example : tests check_3790a84de09f_38 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836de547662
原文节选
第五十条（节选）　鼓励和支持公民、法人和其他组织开展与非物质文化遗产有关的科学技术研究和非物质文化遗产保护方法研究，非物质文化遗产保护工作的地区和国际交流与合作，以及非物质文化遗产代表性项目文献、典籍、资料的整理、研究和出版工作。
政策表述与事项
-/
def check_3790a84de09f_50 : Rule := ⟨"", [.encourage, .support], .none, "公民、法人和其他组织开展与非物质文化遗产有关的科学技术研究和非物质文化遗产保护方法研究，非物质文化遗产保护工作的地区和国际交流与合作，以及非物质文化遗产代表性项目文献、典籍、资料的整理、研究和出版工作"⟩
theorem rule_3790a84de09f_50 (e : Evidence) (cs : List Claim) :
    review check_3790a84de09f_50 e cs = .matchesText ↔ applies check_3790a84de09f_50 e cs :=
  matches_iff check_3790a84de09f_50 e cs
example : tests check_3790a84de09f_50 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省预防化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3baea9809ad
原文节选
第二十六条（节选）　鼓励在贸易、投资、金融、工程建设、技术转让、数据流通、知识产权、海事等领域设立专业性商事调解组织，培育商事调解服务品牌，开展国际商事调解。
政策表述与事项
-/
def check_bfddedf5b047_26 : Rule := ⟨"", [.encourage], .none, "在贸易、投资、金融、工程建设、技术转让、数据流通、知识产权、海事等领域设立专业性商事调解组织，培育商事调解服务品牌，开展国际商事调解"⟩
theorem rule_bfddedf5b047_26 (e : Evidence) (cs : List Claim) :
    review check_bfddedf5b047_26 e cs = .matchesText ↔ applies check_bfddedf5b047_26 e cs :=
  matches_iff check_bfddedf5b047_26 e cs
example : tests check_bfddedf5b047_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江苏省预防化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3baea9809ad
原文节选
第二十七条（节选）　鼓励律师协会和律师事务所组织律师参与各类调解，在司法行政机关指导和监督下提供调解服务。
政策表述与事项
-/
def check_bfddedf5b047_27 : Rule := ⟨"", [.encourage], .none, "律师协会和律师事务所组织律师参与各类调解，在司法行政机关指导和监督下提供调解服务"⟩
theorem rule_bfddedf5b047_27 (e : Evidence) (cs : List Claim) :
    review check_bfddedf5b047_27 e cs = .matchesText ↔ applies check_bfddedf5b047_27 e cs :=
  matches_iff check_bfddedf5b047_27 e cs
example : tests check_bfddedf5b047_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《苏南国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f24147294
原文节选
第二十五条（节选）　鼓励高等院校、研究开发机构组建知识产权运营机构，进行知识产权资产管理，开展科技成果转移转化。
政策表述与事项
-/
def check_b469cd6bb122_25 : Rule := ⟨"", [.encourage], .none, "高等院校、研究开发机构组建知识产权运营机构，进行知识产权资产管理，开展科技成果转移转化"⟩
theorem rule_b469cd6bb122_25 (e : Evidence) (cs : List Claim) :
    review check_b469cd6bb122_25 e cs = .matchesText ↔ applies check_b469cd6bb122_25 e cs :=
  matches_iff check_b469cd6bb122_25 e cs
example : tests check_b469cd6bb122_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《苏南国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f24147294
原文节选
第三十一条（节选）　鼓励民间资本设立或者参与发起设立产业技术研究开发机构发展基金，参与示范区内产业技术研究开发机构的建设和运营。
政策表述与事项
-/
def check_b469cd6bb122_31 : Rule := ⟨"", [.encourage], .none, "民间资本设立或者参与发起设立产业技术研究开发机构发展基金，参与示范区内产业技术研究开发机构的建设和运营"⟩
theorem rule_b469cd6bb122_31 (e : Evidence) (cs : List Claim) :
    review check_b469cd6bb122_31 e cs = .matchesText ↔ applies check_b469cd6bb122_31 e cs :=
  matches_iff check_b469cd6bb122_31 e cs
example : tests check_b469cd6bb122_31 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《苏南国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f24147294
原文节选
第四十六条（节选）　支持银行业金融机构在示范区内设立科技金融专营机构，开展知识产权质押、股权质押等信贷业务。
政策表述与事项
-/
def check_b469cd6bb122_46 : Rule := ⟨"", [.support], .none, "银行业金融机构在示范区内设立科技金融专营机构，开展知识产权质押、股权质押等信贷业务"⟩
theorem rule_b469cd6bb122_46 (e : Evidence) (cs : List Claim) :
    review check_b469cd6bb122_46 e cs = .matchesText ↔ applies check_b469cd6bb122_46 e cs :=
  matches_iff check_b469cd6bb122_46 e cs
example : tests check_b469cd6bb122_46 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
