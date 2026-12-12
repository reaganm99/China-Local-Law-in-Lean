import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《绍兴古城保护利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685adc47650fea
原文节选
第三十条（节选）　倡导慢行交通，合理增设慢行区和慢行道，构建适合非机动车和行人通行的街巷环境。
政策表述与事项
-/
def check_d94837381a7b_30 : Rule := ⟨"", [.advocate], .none, "慢行交通，合理增设慢行区和慢行道，构建适合非机动车和行人通行的街巷环境"⟩
theorem rule_d94837381a7b_30 (e : Evidence) (cs : List Claim) :
    review check_d94837381a7b_30 e cs = .matchesText ↔ applies check_d94837381a7b_30 e cs :=
  matches_iff check_d94837381a7b_30 e cs
example : tests check_d94837381a7b_30 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《绍兴古城保护利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685adc47650fea
原文节选
第三十六条（节选）　鼓励利用传统民居展示古城传统生活形态和民俗文化，依法从事与古城保护相适应的经营活动。
政策表述与事项
-/
def check_d94837381a7b_36 : Rule := ⟨"", [.encourage], .none, "利用传统民居展示古城传统生活形态和民俗文化，依法从事与古城保护相适应的经营活动"⟩
theorem rule_d94837381a7b_36 (e : Evidence) (cs : List Claim) :
    review check_d94837381a7b_36 e cs = .matchesText ↔ applies check_d94837381a7b_36 e cs :=
  matches_iff check_d94837381a7b_36 e cs
example : tests check_d94837381a7b_36 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《绍兴市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cc854cf4001
原文节选
第三十七条（节选）　支持和鼓励用人单位通过分红、期权、股权激励等方式，激发人才创新创业活力。
政策表述与事项
-/
def check_cfb2d66d102a_37 : Rule := ⟨"", [.support, .encourage], .none, "用人单位通过分红、期权、股权激励等方式，激发人才创新创业活力"⟩
theorem rule_cfb2d66d102a_37 (e : Evidence) (cs : List Claim) :
    review check_cfb2d66d102a_37 e cs = .matchesText ↔ applies check_cfb2d66d102a_37 e cs :=
  matches_iff check_cfb2d66d102a_37 e cs
example : tests check_cfb2d66d102a_37 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《绍兴市名人文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a13f3b020637d
原文节选
第二十六条（节选）　鼓励利用名人文化资源开发文化创意产品，将取得的收入用于名人文化资源保护利用、藏品征集、继续投入开发等。
政策表述与事项
-/
def check_2a953d9968cd_26 : Rule := ⟨"", [.encourage], .none, "利用名人文化资源开发文化创意产品，将取得的收入用于名人文化资源保护利用、藏品征集、继续投入开发等"⟩
theorem rule_2a953d9968cd_26 (e : Evidence) (cs : List Claim) :
    review check_2a953d9968cd_26 e cs = .matchesText ↔ applies check_2a953d9968cd_26 e cs :=
  matches_iff check_2a953d9968cd_26 e cs
example : tests check_2a953d9968cd_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《绍兴市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc0ba561f1b52
原文节选
第十三条（节选）　鼓励和引导老年人家庭根据老年人身体状况、康复辅助器具需求、居住环境等特点，对住宅以及日常生活设施进行适老化、无障碍改造。
政策表述与事项
-/
def check_289913d1a614_13 : Rule := ⟨"", [.encourage, .guide], .none, "老年人家庭根据老年人身体状况、康复辅助器具需求、居住环境等特点，对住宅以及日常生活设施进行适老化、无障碍改造"⟩
theorem rule_289913d1a614_13 (e : Evidence) (cs : List Claim) :
    review check_289913d1a614_13 e cs = .matchesText ↔ applies check_289913d1a614_13 e cs :=
  matches_iff check_289913d1a614_13 e cs
example : tests check_289913d1a614_13 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《绍兴市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f18c17287
原文节选
第十六条（节选）　鼓励和支持扶老、助残、济困、助学、赈灾、医疗救助等慈善公益和红十字活动，依法保护慈善和红十字活动参与者的合法权益。
政策表述与事项
-/
def check_77715e9478cf_16 : Rule := ⟨"", [.encourage, .support], .none, "扶老、助残、济困、助学、赈灾、医疗救助等慈善公益和红十字活动，依法保护慈善和红十字活动参与者的合法权益"⟩
theorem rule_77715e9478cf_16 (e : Evidence) (cs : List Claim) :
    review check_77715e9478cf_16 e cs = .matchesText ↔ applies check_77715e9478cf_16 e cs :=
  matches_iff check_77715e9478cf_16 e cs
example : tests check_77715e9478cf_16 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《绍兴市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f18c17287
原文节选
第二十条（节选）　鼓励和支持国家机关、企事业单位、社会团体和基层群众性自治组织利用本单位场所设立避暑点、母婴室等爱心服务区，积极创造条件向社会开放停车场、运动场所和内部厕所。
政策表述与事项
-/
def check_77715e9478cf_20 : Rule := ⟨"", [.encourage, .support], .none, "国家机关、企事业单位、社会团体和基层群众性自治组织利用本单位场所设立避暑点、母婴室等爱心服务区，积极创造条件向社会开放停车场、运动场所和内部厕所"⟩
theorem rule_77715e9478cf_20 (e : Evidence) (cs : List Claim) :
    review check_77715e9478cf_20 e cs = .matchesText ↔ applies check_77715e9478cf_20 e cs :=
  matches_iff check_77715e9478cf_20 e cs
example : tests check_77715e9478cf_20 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《绍兴市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b914dc8c14388
原文节选
第十二条（节选）　支持公证机构拓展知识产权公证业务，创新公证服务方式，运用电子签名、数据加密、区块链等技术，为知识产权创造运用、纠纷解决、权益保护等提供公证服务。
政策表述与事项
-/
def check_aeebc9a1b2d1_12 : Rule := ⟨"", [.support], .none, "公证机构拓展知识产权公证业务，创新公证服务方式，运用电子签名、数据加密、区块链等技术，为知识产权创造运用、纠纷解决、权益保护等提供公证服务"⟩
theorem rule_aeebc9a1b2d1_12 (e : Evidence) (cs : List Claim) :
    review check_aeebc9a1b2d1_12 e cs = .matchesText ↔ applies check_aeebc9a1b2d1_12 e cs :=
  matches_iff check_aeebc9a1b2d1_12 e cs
example : tests check_aeebc9a1b2d1_12 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《绍兴市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b914dc8c14388
原文节选
第二十七条（节选）　鼓励和支持创新主体对依法获取的、经过一定规则或者算法加工处理形成的、具有实用价值和智力成果属性的数据集合，按照有关规定申请权益登记。
政策表述与事项
-/
def check_aeebc9a1b2d1_27 : Rule := ⟨"", [.encourage, .support], .none, "创新主体对依法获取的、经过一定规则或者算法加工处理形成的、具有实用价值和智力成果属性的数据集合，按照有关规定申请权益登记"⟩
theorem rule_aeebc9a1b2d1_27 (e : Evidence) (cs : List Claim) :
    review check_aeebc9a1b2d1_27 e cs = .matchesText ↔ applies check_aeebc9a1b2d1_27 e cs :=
  matches_iff check_aeebc9a1b2d1_27 e cs
example : tests check_aeebc9a1b2d1_27 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《绍兴市越剧保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f1a0d49b4353
原文节选
第七条（节选）　鼓励和支持自然人、法人、非法人组织依法设立越剧研究会、越剧表演团体、越剧戏迷组织，开展越剧演出演绎、理论研究、学术交流、史料捐赠、志愿服务等活动。
政策表述与事项
-/
def check_da67583dbcee_7 : Rule := ⟨"", [.encourage, .support], .none, "自然人、法人、非法人组织依法设立越剧研究会、越剧表演团体、越剧戏迷组织，开展越剧演出演绎、理论研究、学术交流、史料捐赠、志愿服务等活动"⟩
theorem rule_da67583dbcee_7 (e : Evidence) (cs : List Claim) :
    review check_da67583dbcee_7 e cs = .matchesText ↔ applies check_da67583dbcee_7 e cs :=
  matches_iff check_da67583dbcee_7 e cs
example : tests check_da67583dbcee_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《绍兴市越剧保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f1a0d49b4353
原文节选
第十四条（节选）　鼓励符合条件的越剧表演团体和高等院校、职业学校，面向社会开展多种形式培训，推动多层次越剧人才培养。
政策表述与资格
-/
def check_da67583dbcee_14 : Rule := ⟨"", [.encourage], .qualification "符合条件的", "越剧表演团体和高等院校、职业学校，面向社会开展多种形式培训，推动多层次越剧人才培养"⟩
theorem rule_da67583dbcee_14 (e : Evidence) (cs : List Claim) :
    review check_da67583dbcee_14 e cs = .matchesText ↔ applies check_da67583dbcee_14 e cs :=
  matches_iff check_da67583dbcee_14 e cs
example : tests check_da67583dbcee_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《绍兴市越剧保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f1a0d49b4353
原文节选
第十七条（节选）　鼓励越剧表演团体开拓演出市场，创新越剧演出形式和呈现载体，创作、编排、演出适合各类消费群体观演需求的优秀剧目。
政策表述与事项
-/
def check_da67583dbcee_17 : Rule := ⟨"", [.encourage], .none, "越剧表演团体开拓演出市场，创新越剧演出形式和呈现载体，创作、编排、演出适合各类消费群体观演需求的优秀剧目"⟩
theorem rule_da67583dbcee_17 (e : Evidence) (cs : List Claim) :
    review check_da67583dbcee_17 e cs = .matchesText ↔ applies check_da67583dbcee_17 e cs :=
  matches_iff check_da67583dbcee_17 e cs
example : tests check_da67583dbcee_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《绍兴老字号保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965795959156c3
原文节选
第六条（节选）　支持绍兴老字号相关行业协会组织制定团体标准，加强行业自律管理，为绍兴老字号市场主体提供信息咨询、权益保护、纠纷处理等服务。
政策表述与事项
-/
def check_bb72ebc40a63_6 : Rule := ⟨"", [.support], .none, "绍兴老字号相关行业协会组织制定团体标准，加强行业自律管理，为绍兴老字号市场主体提供信息咨询、权益保护、纠纷处理等服务"⟩
theorem rule_bb72ebc40a63_6 (e : Evidence) (cs : List Claim) :
    review check_bb72ebc40a63_6 e cs = .matchesText ↔ applies check_bb72ebc40a63_6 e cs :=
  matches_iff check_bb72ebc40a63_6 e cs
example : tests check_bb72ebc40a63_6 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《绍兴老字号保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965795959156c3
原文节选
第十八条（节选）　鼓励绍兴老字号市场主体开办各类技艺展示馆和传习所，加大对已经失传和濒临失传的老字号技艺、工艺的研发与保护。
政策表述与事项
-/
def check_bb72ebc40a63_18 : Rule := ⟨"", [.encourage], .none, "绍兴老字号市场主体开办各类技艺展示馆和传习所，加大对已经失传和濒临失传的老字号技艺、工艺的研发与保护"⟩
theorem rule_bb72ebc40a63_18 (e : Evidence) (cs : List Claim) :
    review check_bb72ebc40a63_18 e cs = .matchesText ↔ applies check_bb72ebc40a63_18 e cs :=
  matches_iff check_bb72ebc40a63_18 e cs
example : tests check_bb72ebc40a63_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《绍兴老字号保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965795959156c3
原文节选
第十九条（节选）　鼓励高等院校、职业学校与绍兴老字号市场主体合作，开设传统技艺、工艺专业课程，共同建设就业实习基地。
政策表述与事项
-/
def check_bb72ebc40a63_19 : Rule := ⟨"", [.encourage], .none, "高等院校、职业学校与绍兴老字号市场主体合作，开设传统技艺、工艺专业课程，共同建设就业实习基地"⟩
theorem rule_bb72ebc40a63_19 (e : Evidence) (cs : List Claim) :
    review check_bb72ebc40a63_19 e cs = .matchesText ↔ applies check_bb72ebc40a63_19 e cs :=
  matches_iff check_bb72ebc40a63_19 e cs
example : tests check_bb72ebc40a63_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《绍兴老字号保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965795959156c3
原文节选
第二十三条（节选）　支持绍兴老字号市场主体参加境内外专业展会，宣传推广绍兴老字号品牌，扩大品牌认知度与影响力。
政策表述与事项
-/
def check_bb72ebc40a63_23 : Rule := ⟨"", [.support], .none, "绍兴老字号市场主体参加境内外专业展会，宣传推广绍兴老字号品牌，扩大品牌认知度与影响力"⟩
theorem rule_bb72ebc40a63_23 (e : Evidence) (cs : List Claim) :
    review check_bb72ebc40a63_23 e cs = .matchesText ↔ applies check_bb72ebc40a63_23 e cs :=
  matches_iff check_bb72ebc40a63_23 e cs
example : tests check_bb72ebc40a63_23 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《绍兴老字号保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965795959156c3
原文节选
第二十五条（节选）　支持绍兴老字号市场主体、其他社会组织设立绍兴老字号博物馆、展览馆，开展展示展销和文化体验活动。
政策表述与事项
-/
def check_bb72ebc40a63_25 : Rule := ⟨"", [.support], .none, "绍兴老字号市场主体、其他社会组织设立绍兴老字号博物馆、展览馆，开展展示展销和文化体验活动"⟩
theorem rule_bb72ebc40a63_25 (e : Evidence) (cs : List Claim) :
    review check_bb72ebc40a63_25 e cs = .matchesText ↔ applies check_bb72ebc40a63_25 e cs :=
  matches_iff check_bb72ebc40a63_25 e cs
example : tests check_bb72ebc40a63_25 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《绍兴黄酒保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5ef7dcd04bbd
原文节选
第八条（节选）　鼓励绍兴黄酒酿制技艺等非物质文化遗产代表性项目的保护责任单位和传承基地组织开展常态化传承培训和技能实践教学活动，培养传承人才，夯实传承基础。
政策表述与事项
-/
def check_6d4f9e0783da_8 : Rule := ⟨"", [.encourage], .none, "绍兴黄酒酿制技艺等非物质文化遗产代表性项目的保护责任单位和传承基地组织开展常态化传承培训和技能实践教学活动，培养传承人才，夯实传承基础"⟩
theorem rule_6d4f9e0783da_8 (e : Evidence) (cs : List Claim) :
    review check_6d4f9e0783da_8 e cs = .matchesText ↔ applies check_6d4f9e0783da_8 e cs :=
  matches_iff check_6d4f9e0783da_8 e cs
example : tests check_6d4f9e0783da_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《绍兴黄酒保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5ef7dcd04bbd
原文节选
第十八条（节选）　鼓励绍兴黄酒生产企业研发适应不同消费需求的新型黄酒和功能性黄酒，开发黄酒衍生产品，加快新包装材料、新包装容器在黄酒包装上的应用和形象上的塑造，推进绍兴黄酒产品多样化发展和品质化提升，拓展消费群体和消费区域。
政策表述与事项
-/
def check_6d4f9e0783da_18 : Rule := ⟨"", [.encourage], .none, "绍兴黄酒生产企业研发适应不同消费需求的新型黄酒和功能性黄酒，开发黄酒衍生产品，加快新包装材料、新包装容器在黄酒包装上的应用和形象上的塑造，推进绍兴黄酒产品多样化发展和品质化提升，拓展消费群体和消费区域"⟩
theorem rule_6d4f9e0783da_18 (e : Evidence) (cs : List Claim) :
    review check_6d4f9e0783da_18 e cs = .matchesText ↔ applies check_6d4f9e0783da_18 e cs :=
  matches_iff check_6d4f9e0783da_18 e cs
example : tests check_6d4f9e0783da_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《绍兴黄酒保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5ef7dcd04bbd
原文节选
第十九条（节选）　支持绍兴黄酒生产企业和经营者、行业协会在大中型以上城市设立绍兴黄酒品鉴馆、旗舰店，依托重大节会活动整体推介绍兴黄酒。
政策表述与事项
-/
def check_6d4f9e0783da_19 : Rule := ⟨"", [.support], .none, "绍兴黄酒生产企业和经营者、行业协会在大中型以上城市设立绍兴黄酒品鉴馆、旗舰店，依托重大节会活动整体推介绍兴黄酒"⟩
theorem rule_6d4f9e0783da_19 (e : Evidence) (cs : List Claim) :
    review check_6d4f9e0783da_19 e cs = .matchesText ↔ applies check_6d4f9e0783da_19 e cs :=
  matches_iff check_6d4f9e0783da_19 e cs
example : tests check_6d4f9e0783da_19 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《绍兴黄酒保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5ef7dcd04bbd
原文节选
第二十八条（节选）　鼓励和支持单位和个人参与绍兴黄酒质量安全、知识产权、环境保护等监督，畅通投诉渠道，落实举报奖励。
政策表述与事项
-/
def check_6d4f9e0783da_28 : Rule := ⟨"", [.encourage, .support], .none, "单位和个人参与绍兴黄酒质量安全、知识产权、环境保护等监督，畅通投诉渠道，落实举报奖励"⟩
theorem rule_6d4f9e0783da_28 (e : Evidence) (cs : List Claim) :
    review check_6d4f9e0783da_28 e cs = .matchesText ↔ applies check_6d4f9e0783da_28 e cs :=
  matches_iff check_6d4f9e0783da_28 e cs
example : tests check_6d4f9e0783da_28 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
