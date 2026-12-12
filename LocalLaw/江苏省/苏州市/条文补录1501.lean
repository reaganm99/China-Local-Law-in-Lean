import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《苏州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc53651ce6eb0
原文节选
第四十七条（节选）　鼓励村民按照国家和省有关规定使用绿色建材建房或者建设装配式住房。
鼓励事项
-/
def check_c2dd2bc45fb5_47 : Rule := ⟨.encourage, "", none, "村民按照国家和省有关规定使用绿色建材建房或者建设装配式住房"⟩
theorem rule_c2dd2bc45fb5_47 (e : Evidence) (c : Claim) :
    review check_c2dd2bc45fb5_47 e c = .matchesText ↔ applies check_c2dd2bc45fb5_47 e c :=
  matches_iff check_c2dd2bc45fb5_47 e c
example : tests check_c2dd2bc45fb5_47 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc53651ce6eb0
原文节选
第五十一条（节选）　鼓励发展休闲农业、创意农业、乡村旅游、餐饮民宿、健康养生、文化体验、电子商务等乡村产业。
鼓励事项
-/
def check_c2dd2bc45fb5_51 : Rule := ⟨.encourage, "", none, "发展休闲农业、创意农业、乡村旅游、餐饮民宿、健康养生、文化体验、电子商务等乡村产业"⟩
theorem rule_c2dd2bc45fb5_51 (e : Evidence) (c : Claim) :
    review check_c2dd2bc45fb5_51 e c = .matchesText ↔ applies check_c2dd2bc45fb5_51 e c :=
  matches_iff check_c2dd2bc45fb5_51 e c
example : tests check_c2dd2bc45fb5_51 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc53651ce6eb0
原文节选
第五十四条（节选）　鼓励企业、科研机构等开展乡村建设领域新技术、新产品研发、应用。
鼓励事项
-/
def check_c2dd2bc45fb5_54 : Rule := ⟨.encourage, "", none, "企业、科研机构等开展乡村建设领域新技术、新产品研发、应用"⟩
theorem rule_c2dd2bc45fb5_54 (e : Evidence) (c : Claim) :
    review check_c2dd2bc45fb5_54 e c = .matchesText ↔ applies check_c2dd2bc45fb5_54 e c :=
  matches_iff check_c2dd2bc45fb5_54 e c
example : tests check_c2dd2bc45fb5_54 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市人工智能产业发展和应用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1577a47c40
原文节选
第十二条（节选）　支持开展模型机理、人工智能可解释性、复杂系统智能建模等前沿基础理论研究。
支持事项
-/
def check_0bcad175eeac_12 : Rule := ⟨.support, "", none, "开展模型机理、人工智能可解释性、复杂系统智能建模等前沿基础理论研究"⟩
theorem rule_0bcad175eeac_12 (e : Evidence) (c : Claim) :
    review check_0bcad175eeac_12 e c = .matchesText ↔ applies check_0bcad175eeac_12 e c :=
  matches_iff check_0bcad175eeac_12 e c
example : tests check_0bcad175eeac_12 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市人工智能产业发展和应用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1577a47c40
原文节选
第十四条（节选）　支持数据中心通过新能源集成式发展、绿电绿证交易和绿电直连等方式提升绿色电力的使用比例。
支持事项
-/
def check_0bcad175eeac_14 : Rule := ⟨.support, "", none, "数据中心通过新能源集成式发展、绿电绿证交易和绿电直连等方式提升绿色电力的使用比例"⟩
theorem rule_0bcad175eeac_14 (e : Evidence) (c : Claim) :
    review check_0bcad175eeac_14 e c = .matchesText ↔ applies check_0bcad175eeac_14 e c :=
  matches_iff check_0bcad175eeac_14 e c
example : tests check_0bcad175eeac_14 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市人工智能产业发展和应用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1577a47c40
原文节选
第二十五条（节选）　鼓励软件企业向人工智能服务企业、智能原生企业转型。
鼓励事项
-/
def check_0bcad175eeac_25 : Rule := ⟨.encourage, "", none, "软件企业向人工智能服务企业、智能原生企业转型"⟩
theorem rule_0bcad175eeac_25 (e : Evidence) (c : Claim) :
    review check_0bcad175eeac_25 e c = .matchesText ↔ applies check_0bcad175eeac_25 e c :=
  matches_iff check_0bcad175eeac_25 e c
example : tests check_0bcad175eeac_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市人工智能产业发展和应用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1577a47c40
原文节选
第二十八条（节选）　支持有条件的企业、高等学校、科研机构和其他组织在数据、算法、算力、人才等方面依法开展国际交流合作。
支持事项
-/
def check_0bcad175eeac_28 : Rule := ⟨.support, "", some "有条件的", "企业、高等学校、科研机构和其他组织在数据、算法、算力、人才等方面依法开展国际交流合作"⟩
theorem rule_0bcad175eeac_28 (e : Evidence) (c : Claim) :
    review check_0bcad175eeac_28 e c = .matchesText ↔ applies check_0bcad175eeac_28 e c :=
  matches_iff check_0bcad175eeac_28 e c
example : tests check_0bcad175eeac_28 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市人工智能产业发展和应用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1577a47c40
原文节选
第三十三条（节选）　鼓励碳达峰碳中和领域模型算法创新发展。
鼓励事项
-/
def check_0bcad175eeac_33 : Rule := ⟨.encourage, "", none, "碳达峰碳中和领域模型算法创新发展"⟩
theorem rule_0bcad175eeac_33 (e : Evidence) (c : Claim) :
    review check_0bcad175eeac_33 e c = .matchesText ↔ applies check_0bcad175eeac_33 e c :=
  matches_iff check_0bcad175eeac_33 e c
example : tests check_0bcad175eeac_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市人工智能产业发展和应用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1577a47c40
原文节选
第三十七条（节选）　支持人工智能在金融服务、风险防控、金融监管等领域的应用。
支持事项
-/
def check_0bcad175eeac_37 : Rule := ⟨.support, "", none, "人工智能在金融服务、风险防控、金融监管等领域的应用"⟩
theorem rule_0bcad175eeac_37 (e : Evidence) (c : Claim) :
    review check_0bcad175eeac_37 e c = .matchesText ↔ applies check_0bcad175eeac_37 e c :=
  matches_iff check_0bcad175eeac_37 e c
example : tests check_0bcad175eeac_37 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市人工智能产业发展和应用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1577a47c40
原文节选
第四十四条（节选）　支持应用人工智能对食品生产加工和流通储存、餐饮服务等关键环节开展非现场智能监管。
支持事项
-/
def check_0bcad175eeac_44 : Rule := ⟨.support, "", none, "应用人工智能对食品生产加工和流通储存、餐饮服务等关键环节开展非现场智能监管"⟩
theorem rule_0bcad175eeac_44 (e : Evidence) (c : Claim) :
    review check_0bcad175eeac_44 e c = .matchesText ↔ applies check_0bcad175eeac_44 e c :=
  matches_iff check_0bcad175eeac_44 e c
example : tests check_0bcad175eeac_44 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市人工智能产业发展和应用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1577a47c40
原文节选
第五十三条（节选）　鼓励法律服务机构开展人工智能领域涉外诉讼、国际仲裁、商事调解、司法鉴定等相关法律服务。
鼓励事项
-/
def check_0bcad175eeac_53 : Rule := ⟨.encourage, "", none, "法律服务机构开展人工智能领域涉外诉讼、国际仲裁、商事调解、司法鉴定等相关法律服务"⟩
theorem rule_0bcad175eeac_53 (e : Evidence) (c : Claim) :
    review check_0bcad175eeac_53 e c = .matchesText ↔ applies check_0bcad175eeac_53 e c :=
  matches_iff check_0bcad175eeac_53 e c
example : tests check_0bcad175eeac_53 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bd42f9e4c03
原文节选
第二十条（节选）　支持投保知识产权保险。
支持事项
-/
def check_2395f509a9ed_20 : Rule := ⟨.support, "", none, "投保知识产权保险"⟩
theorem rule_2395f509a9ed_20 (e : Evidence) (c : Claim) :
    review check_2395f509a9ed_20 e c = .matchesText ↔ applies check_2395f509a9ed_20 e c :=
  matches_iff check_2395f509a9ed_20 e c
example : tests check_2395f509a9ed_20 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bd42f9e4c03
原文节选
第四十八条（节选）　鼓励社会资本参与住房保障项目的建设、筹集、运营和管理。
鼓励事项
-/
def check_2395f509a9ed_48 : Rule := ⟨.encourage, "", none, "社会资本参与住房保障项目的建设、筹集、运营和管理"⟩
theorem rule_2395f509a9ed_48 (e : Evidence) (c : Claim) :
    review check_2395f509a9ed_48 e c = .matchesText ↔ applies check_2395f509a9ed_48 e c :=
  matches_iff check_2395f509a9ed_48 e c
example : tests check_2395f509a9ed_48 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bd42f9e4c03
原文节选
第五十一条（节选）　鼓励第三方参与公平竞争审查工作。
鼓励事项
-/
def check_2395f509a9ed_51 : Rule := ⟨.encourage, "", none, "第三方参与公平竞争审查工作"⟩
theorem rule_2395f509a9ed_51 (e : Evidence) (c : Claim) :
    review check_2395f509a9ed_51 e c = .matchesText ↔ applies check_2395f509a9ed_51 e c :=
  matches_iff check_2395f509a9ed_51 e c
example : tests check_2395f509a9ed_51 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市低空经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f39fb7e5694f
原文节选
第十八条（节选）　鼓励依托低空航空器试飞测试基地开展通信、导航、监视、气象等低空飞行服务保障设施测试。
鼓励事项
-/
def check_5960372a926a_18 : Rule := ⟨.encourage, "", none, "依托低空航空器试飞测试基地开展通信、导航、监视、气象等低空飞行服务保障设施测试"⟩
theorem rule_5960372a926a_18 (e : Evidence) (c : Claim) :
    review check_5960372a926a_18 e c = .matchesText ↔ applies check_5960372a926a_18 e c :=
  matches_iff check_5960372a926a_18 e c
example : tests check_5960372a926a_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市低空经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f39fb7e5694f
原文节选
第三十八条（节选）　支持中、大型载货低空航空器在异地货站驳运、航运物资补给中的应用。
支持事项
-/
def check_5960372a926a_38 : Rule := ⟨.support, "", none, "中、大型载货低空航空器在异地货站驳运、航运物资补给中的应用"⟩
theorem rule_5960372a926a_38 (e : Evidence) (c : Claim) :
    review check_5960372a926a_38 e c = .matchesText ↔ applies check_5960372a926a_38 e c :=
  matches_iff check_5960372a926a_38 e c
example : tests check_5960372a926a_38 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市低空经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f39fb7e5694f
原文节选
第四十三条（节选）　支持企业、高等学校、职业学校开展低空航空器操控作业、检测维修、空中交通管理等职业培训。
支持事项
-/
def check_5960372a926a_43 : Rule := ⟨.support, "", none, "企业、高等学校、职业学校开展低空航空器操控作业、检测维修、空中交通管理等职业培训"⟩
theorem rule_5960372a926a_43 (e : Evidence) (c : Claim) :
    review check_5960372a926a_43 e c = .matchesText ↔ applies check_5960372a926a_43 e c :=
  matches_iff check_5960372a926a_43 e c
example : tests check_5960372a926a_43 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市低空经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f39fb7e5694f
原文节选
第四十九条（节选）　鼓励开展低空飞行活动的单位或者个人投保其他商业保险。
鼓励事项
-/
def check_5960372a926a_49 : Rule := ⟨.encourage, "", none, "开展低空飞行活动的单位或者个人投保其他商业保险"⟩
theorem rule_5960372a926a_49 (e : Evidence) (c : Claim) :
    review check_5960372a926a_49 e c = .matchesText ↔ applies check_5960372a926a_49 e c :=
  matches_iff check_5960372a926a_49 e c
example : tests check_5960372a926a_49 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a87150e287d
原文节选
第四十二条（节选）　鼓励业主大会通过公开招投标方式选聘品牌优质、信用良好的物业服务企业。
鼓励事项
-/
def check_fe2ad679a073_42 : Rule := ⟨.encourage, "", none, "业主大会通过公开招投标方式选聘品牌优质、信用良好的物业服务企业"⟩
theorem rule_fe2ad679a073_42 (e : Evidence) (c : Claim) :
    review check_fe2ad679a073_42 e c = .matchesText ↔ applies check_fe2ad679a073_42 e c :=
  matches_iff check_fe2ad679a073_42 e c
example : tests check_fe2ad679a073_42 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f020bb10f6b
原文节选
第四十七条（节选）　鼓励社会资本依法参与场站建设。
鼓励事项
-/
def check_b348a4d7de94_47 : Rule := ⟨.encourage, "", none, "社会资本依法参与场站建设"⟩
theorem rule_b348a4d7de94_47 (e : Evidence) (c : Claim) :
    review check_b348a4d7de94_47 e c = .matchesText ↔ applies check_b348a4d7de94_47 e c :=
  matches_iff check_b348a4d7de94_47 e c
example : tests check_b348a4d7de94_47 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f18ce28a0634
原文节选
第八条（节选）　鼓励志愿者组织和志愿者参与养犬宣传教育和监督活动。
鼓励事项
-/
def check_62377885dc7e_8 : Rule := ⟨.encourage, "", none, "志愿者组织和志愿者参与养犬宣传教育和监督活动"⟩
theorem rule_62377885dc7e_8 (e : Evidence) (c : Claim) :
    review check_62377885dc7e_8 e c = .matchesText ↔ applies check_62377885dc7e_8 e c :=
  matches_iff check_62377885dc7e_8 e c
example : tests check_62377885dc7e_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市古建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018435dc71fa1905
原文节选
第十八条（节选）　鼓励单位和个人资助古建筑的保护。
鼓励事项
-/
def check_f7da12695197_18 : Rule := ⟨.encourage, "", none, "单位和个人资助古建筑的保护"⟩
theorem rule_f7da12695197_18 (e : Evidence) (c : Claim) :
    review check_f7da12695197_18 e c = .matchesText ↔ applies check_f7da12695197_18 e c :=
  matches_iff check_f7da12695197_18 e c
example : tests check_f7da12695197_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca420dd965682
原文节选
第十九条（节选）　鼓励建设搭载照明、通信、交通指示标识、治安监控等设施的多功能智能杆。
鼓励事项
-/
def check_de15729894bf_19 : Rule := ⟨.encourage, "", none, "建设搭载照明、通信、交通指示标识、治安监控等设施的多功能智能杆"⟩
theorem rule_de15729894bf_19 (e : Evidence) (c : Claim) :
    review check_de15729894bf_19 e c = .matchesText ↔ applies check_de15729894bf_19 e c :=
  matches_iff check_de15729894bf_19 e c
example : tests check_de15729894bf_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca420dd965682
原文节选
第二十八条（节选）　鼓励城市景观照明设施采用新型节能技术和节能产品。
鼓励事项
-/
def check_de15729894bf_28 : Rule := ⟨.encourage, "", none, "城市景观照明设施采用新型节能技术和节能产品"⟩
theorem rule_de15729894bf_28 (e : Evidence) (c : Claim) :
    review check_de15729894bf_28 e c = .matchesText ↔ applies check_de15729894bf_28 e c :=
  matches_iff check_de15729894bf_28 e c
example : tests check_de15729894bf_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bbd20661b9c
原文节选
第七条（节选）　鼓励市场主体通过投资、建设、运营城市更新项目等方式参与城市更新活动。
鼓励事项
-/
def check_58fa8103b34b_7 : Rule := ⟨.encourage, "", none, "市场主体通过投资、建设、运营城市更新项目等方式参与城市更新活动"⟩
theorem rule_58fa8103b34b_7 (e : Evidence) (c : Claim) :
    review check_58fa8103b34b_7 e c = .matchesText ↔ applies check_58fa8103b34b_7 e c :=
  matches_iff check_58fa8103b34b_7 e c
example : tests check_58fa8103b34b_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bbd20661b9c
原文节选
第八条（节选）　支持咨询、策划、规划、设计、建设、运营、法律等领域专业人员为城市更新活动提供诉求采集、技术指导、沟通协调等服务。
支持事项
-/
def check_58fa8103b34b_8 : Rule := ⟨.support, "", none, "咨询、策划、规划、设计、建设、运营、法律等领域专业人员为城市更新活动提供诉求采集、技术指导、沟通协调等服务"⟩
theorem rule_58fa8103b34b_8 (e : Evidence) (c : Claim) :
    review check_58fa8103b34b_8 e c = .matchesText ↔ applies check_58fa8103b34b_8 e c :=
  matches_iff check_58fa8103b34b_8 e c
example : tests check_58fa8103b34b_8 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bbd20661b9c
原文节选
第三十二条（节选）　鼓励相邻低效产业用地、难以独立开发的零星地块集中成片更新。
鼓励事项
-/
def check_58fa8103b34b_32 : Rule := ⟨.encourage, "", none, "相邻低效产业用地、难以独立开发的零星地块集中成片更新"⟩
theorem rule_58fa8103b34b_32 (e : Evidence) (c : Claim) :
    review check_58fa8103b34b_32 e c = .matchesText ↔ applies check_58fa8103b34b_32 e c :=
  matches_iff check_58fa8103b34b_32 e c
example : tests check_58fa8103b34b_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bbd20661b9c
原文节选
第三十三条（节选）　鼓励在城市更新中按照有关规定建设使用高标准厂房。
鼓励事项
-/
def check_58fa8103b34b_33 : Rule := ⟨.encourage, "", none, "在城市更新中按照有关规定建设使用高标准厂房"⟩
theorem rule_58fa8103b34b_33 (e : Evidence) (c : Claim) :
    review check_58fa8103b34b_33 e c = .matchesText ↔ applies check_58fa8103b34b_33 e c :=
  matches_iff check_58fa8103b34b_33 e c
example : tests check_58fa8103b34b_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市基层法治建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bc331e64b75
原文节选
第二十三条（节选）　鼓励打造具有苏州特色的基层社会矛盾纠纷预防调处化解工作品牌。
鼓励事项
-/
def check_e1b40d7d1d8a_23 : Rule := ⟨.encourage, "", none, "打造具有苏州特色的基层社会矛盾纠纷预防调处化解工作品牌"⟩
theorem rule_e1b40d7d1d8a_23 (e : Evidence) (c : Claim) :
    review check_e1b40d7d1d8a_23 e c = .matchesText ↔ applies check_e1b40d7d1d8a_23 e c :=
  matches_iff check_e1b40d7d1d8a_23 e c
example : tests check_e1b40d7d1d8a_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市基层法治建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bc331e64b75
原文节选
第三十五条（节选）　支持区域性法治文化集群建设。
支持事项
-/
def check_e1b40d7d1d8a_35 : Rule := ⟨.support, "", none, "区域性法治文化集群建设"⟩
theorem rule_e1b40d7d1d8a_35 (e : Evidence) (c : Claim) :
    review check_e1b40d7d1d8a_35 e c = .matchesText ↔ applies check_e1b40d7d1d8a_35 e c :=
  matches_iff check_e1b40d7d1d8a_35 e c
example : tests check_e1b40d7d1d8a_35 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市基层法治建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bc331e64b75
原文节选
第三十六条（节选）　鼓励镇人民政府、街道办事处领导班子配备具有法律专业知识或者相关工作背景的成员。
鼓励事项
-/
def check_e1b40d7d1d8a_36 : Rule := ⟨.encourage, "", none, "镇人民政府、街道办事处领导班子配备具有法律专业知识或者相关工作背景的成员"⟩
theorem rule_e1b40d7d1d8a_36 (e : Evidence) (c : Claim) :
    review check_e1b40d7d1d8a_36 e c = .matchesText ↔ applies check_e1b40d7d1d8a_36 e c :=
  matches_iff check_e1b40d7d1d8a_36 e c
example : tests check_e1b40d7d1d8a_36 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市大运河文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186582004a068ff
原文节选
第三十五条（节选）　鼓励将具有大运河文化特色的经典性元素、标志性符号合理应用于公共建筑、公共场所、交通设施等的设计、装饰或者命名。
鼓励事项
-/
def check_f080900bd144_35 : Rule := ⟨.encourage, "", none, "将具有大运河文化特色的经典性元素、标志性符号合理应用于公共建筑、公共场所、交通设施等的设计、装饰或者命名"⟩
theorem rule_f080900bd144_35 (e : Evidence) (c : Claim) :
    review check_f080900bd144_35 e c = .matchesText ↔ applies check_f080900bd144_35 e c :=
  matches_iff check_f080900bd144_35 e c
example : tests check_f080900bd144_35 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0ca8d500150
原文节选
第八条（节选）　鼓励公民、法人和其他组织依法开展捐资助学、教育培训、扶贫救助、公益慈善、法律援助等各种保障妇女权益的活动。
鼓励事项
-/
def check_d1d6580b7926_8 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织依法开展捐资助学、教育培训、扶贫救助、公益慈善、法律援助等各种保障妇女权益的活动"⟩
theorem rule_d1d6580b7926_8 (e : Evidence) (c : Claim) :
    review check_d1d6580b7926_8 e c = .matchesText ↔ applies check_d1d6580b7926_8 e c :=
  matches_iff check_d1d6580b7926_8 e c
example : tests check_d1d6580b7926_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0ca8d500150
原文节选
第三十四条（节选）　鼓励有条件的公共场所建设第三卫生间。
鼓励事项
-/
def check_d1d6580b7926_34 : Rule := ⟨.encourage, "", some "有条件的", "公共场所建设第三卫生间"⟩
theorem rule_d1d6580b7926_34 (e : Evidence) (c : Claim) :
    review check_d1d6580b7926_34 e c = .matchesText ↔ applies check_d1d6580b7926_34 e c :=
  matches_iff check_d1d6580b7926_34 e c
example : tests check_d1d6580b7926_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195414601162524
原文节选
第三十二条（节选）　鼓励从事安全生产监管的人员、工业企业安全生产专职网格员以及生产经营单位安全生产管理人员按照规定取得注册安全工程师资格。
鼓励事项
-/
def check_a9176b608e05_32 : Rule := ⟨.encourage, "", none, "从事安全生产监管的人员、工业企业安全生产专职网格员以及生产经营单位安全生产管理人员按照规定取得注册安全工程师资格"⟩
theorem rule_a9176b608e05_32 (e : Evidence) (c : Claim) :
    review check_a9176b608e05_32 e c = .matchesText ↔ applies check_a9176b608e05_32 e c :=
  matches_iff check_a9176b608e05_32 e c
example : tests check_a9176b608e05_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9410fdf0377d
原文节选
第七条（节选）　鼓励巡游车和网约车融合发展。
鼓励事项
-/
def check_b777bb285ffe_7 : Rule := ⟨.encourage, "", none, "巡游车和网约车融合发展"⟩
theorem rule_b777bb285ffe_7 (e : Evidence) (c : Claim) :
    review check_b777bb285ffe_7 e c = .matchesText ↔ applies check_b777bb285ffe_7 e c :=
  matches_iff check_b777bb285ffe_7 e c
example : tests check_b777bb285ffe_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9410fdf0377d
原文节选
第八条（节选）　鼓励符合国家标准的智能驾驶技术在客运出租汽车上的安全应用。
鼓励事项
-/
def check_b777bb285ffe_8 : Rule := ⟨.encourage, "", none, "符合国家标准的智能驾驶技术在客运出租汽车上的安全应用"⟩
theorem rule_b777bb285ffe_8 (e : Evidence) (c : Claim) :
    review check_b777bb285ffe_8 e c = .matchesText ↔ applies check_b777bb285ffe_8 e c :=
  matches_iff check_b777bb285ffe_8 e c
example : tests check_b777bb285ffe_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9410fdf0377d
原文节选
第十九条（节选）　鼓励客运出租汽车经营者为国际乘客提供涉外出行服务和外语翻译便利服务。
鼓励事项
-/
def check_b777bb285ffe_19 : Rule := ⟨.encourage, "", none, "客运出租汽车经营者为国际乘客提供涉外出行服务和外语翻译便利服务"⟩
theorem rule_b777bb285ffe_19 (e : Evidence) (c : Claim) :
    review check_b777bb285ffe_19 e c = .matchesText ↔ applies check_b777bb285ffe_19 e c :=
  matches_iff check_b777bb285ffe_19 e c
example : tests check_b777bb285ffe_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9410fdf0377d
原文节选
第三十条（节选）　支持客运出租汽车经营者按照有关规定为驾驶员办理社会保险。
支持事项
-/
def check_b777bb285ffe_30 : Rule := ⟨.support, "", none, "客运出租汽车经营者按照有关规定为驾驶员办理社会保险"⟩
theorem rule_b777bb285ffe_30 (e : Evidence) (c : Claim) :
    review check_b777bb285ffe_30 e c = .matchesText ↔ applies check_b777bb285ffe_30 e c :=
  matches_iff check_b777bb285ffe_30 e c
example : tests check_b777bb285ffe_30 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5774f1ca4
原文节选
第十六条（节选）　鼓励引导当事人优先选择非诉讼方式化解矛盾纠纷。
鼓励事项
-/
def check_9dab65973c46_16 : Rule := ⟨.encourage, "", none, "引导当事人优先选择非诉讼方式化解矛盾纠纷"⟩
theorem rule_9dab65973c46_16 (e : Evidence) (c : Claim) :
    review check_9dab65973c46_16 e c = .matchesText ↔ applies check_9dab65973c46_16 e c :=
  matches_iff check_9dab65973c46_16 e c
example : tests check_9dab65973c46_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5774f1ca4
原文节选
第三十九条（节选）　鼓励支持符合条件的社会组织参与社区治理、矛盾调处、纠纷化解、社区禁毒、社区矫正、困难救助、心理疏导等平安建设工作。
鼓励与支持事项
-/
def check_9dab65973c46_39 : Rule := ⟨.both, "", some "符合条件的", "社会组织参与社区治理、矛盾调处、纠纷化解、社区禁毒、社区矫正、困难救助、心理疏导等平安建设工作"⟩
theorem rule_9dab65973c46_39 (e : Evidence) (c : Claim) :
    review check_9dab65973c46_39 e c = .matchesText ↔ applies check_9dab65973c46_39 e c :=
  matches_iff check_9dab65973c46_39 e c
example : tests check_9dab65973c46_39 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5774f1ca4
原文节选
第四十一条（节选）　鼓励和支持志愿服务组织和志愿者参与平安建设。
鼓励与支持事项
-/
def check_9dab65973c46_41 : Rule := ⟨.both, "", none, "志愿服务组织和志愿者参与平安建设"⟩
theorem rule_9dab65973c46_41 (e : Evidence) (c : Claim) :
    review check_9dab65973c46_41 e c = .matchesText ↔ applies check_9dab65973c46_41 e c :=
  matches_iff check_9dab65973c46_41 e c
example : tests check_9dab65973c46_41 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市慈善促进条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072afef173c3f
原文节选
第十条（节选）　鼓励慈善组织依法成立行业组织。
鼓励事项
-/
def check_e5161a844eab_10 : Rule := ⟨.encourage, "", none, "慈善组织依法成立行业组织"⟩
theorem rule_e5161a844eab_10 (e : Evidence) (c : Claim) :
    review check_e5161a844eab_10 e c = .matchesText ↔ applies check_e5161a844eab_10 e c :=
  matches_iff check_e5161a844eab_10 e c
example : tests check_e5161a844eab_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市慈善促进条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072afef173c3f
原文节选
第十二条（节选）　鼓励自然人、法人和非法人组织通过冠名基金、项目、工程等方式开展慈善活动。
鼓励事项
-/
def check_e5161a844eab_12 : Rule := ⟨.encourage, "", none, "自然人、法人和非法人组织通过冠名基金、项目、工程等方式开展慈善活动"⟩
theorem rule_e5161a844eab_12 (e : Evidence) (c : Claim) :
    review check_e5161a844eab_12 e c = .matchesText ↔ applies check_e5161a844eab_12 e c :=
  matches_iff check_e5161a844eab_12 e c
example : tests check_e5161a844eab_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市慈善促进条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072afef173c3f
原文节选
第十三条（节选）　鼓励设立慈善信托。
鼓励事项
-/
def check_e5161a844eab_13 : Rule := ⟨.encourage, "", none, "设立慈善信托"⟩
theorem rule_e5161a844eab_13 (e : Evidence) (c : Claim) :
    review check_e5161a844eab_13 e c = .matchesText ↔ applies check_e5161a844eab_13 e c :=
  matches_iff check_e5161a844eab_13 e c
example : tests check_e5161a844eab_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市慈善促进条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072afef173c3f
原文节选
第十四条（节选）　鼓励商业保险公司将慈善保险产品的收益捐赠慈善事业。
鼓励事项
-/
def check_e5161a844eab_14 : Rule := ⟨.encourage, "", none, "商业保险公司将慈善保险产品的收益捐赠慈善事业"⟩
theorem rule_e5161a844eab_14 (e : Evidence) (c : Claim) :
    review check_e5161a844eab_14 e c = .matchesText ↔ applies check_e5161a844eab_14 e c :=
  matches_iff check_e5161a844eab_14 e c
example : tests check_e5161a844eab_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市慈善促进条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072afef173c3f
原文节选
第十七条（节选）　支持社区与社会组织、社会工作者、社区志愿者、社会慈善资源建立联动机制。
支持事项
-/
def check_e5161a844eab_17 : Rule := ⟨.support, "", none, "社区与社会组织、社会工作者、社区志愿者、社会慈善资源建立联动机制"⟩
theorem rule_e5161a844eab_17 (e : Evidence) (c : Claim) :
    review check_e5161a844eab_17 e c = .matchesText ↔ applies check_e5161a844eab_17 e c :=
  matches_iff check_e5161a844eab_17 e c
example : tests check_e5161a844eab_17 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市慈善促进条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072afef173c3f
原文节选
第二十一条（节选）　鼓励慈善组织在慈善月集中组织开展慈善募捐活动。
鼓励事项
-/
def check_e5161a844eab_21 : Rule := ⟨.encourage, "", none, "慈善组织在慈善月集中组织开展慈善募捐活动"⟩
theorem rule_e5161a844eab_21 (e : Evidence) (c : Claim) :
    review check_e5161a844eab_21 e c = .matchesText ↔ applies check_e5161a844eab_21 e c :=
  matches_iff check_e5161a844eab_21 e c
example : tests check_e5161a844eab_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市慈善促进条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072afef173c3f
原文节选
第二十二条（节选）　鼓励具有公开募捐资格的慈善组织开展慈善晚会、义演、义赛、义展等慈善文化活动。
鼓励事项
-/
def check_e5161a844eab_22 : Rule := ⟨.encourage, "", none, "具有公开募捐资格的慈善组织开展慈善晚会、义演、义赛、义展等慈善文化活动"⟩
theorem rule_e5161a844eab_22 (e : Evidence) (c : Claim) :
    review check_e5161a844eab_22 e c = .matchesText ↔ applies check_e5161a844eab_22 e c :=
  matches_iff check_e5161a844eab_22 e c
example : tests check_e5161a844eab_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f63d76114b
原文节选
第二十八条（节选）　鼓励工业企业参与工业互联网数据权属确定、价值评估、资源交换、应用创新、效益共享等机制研究。
鼓励事项
-/
def check_d4fabcc0b2f3_28 : Rule := ⟨.encourage, "", none, "工业企业参与工业互联网数据权属确定、价值评估、资源交换、应用创新、效益共享等机制研究"⟩
theorem rule_d4fabcc0b2f3_28 (e : Evidence) (c : Claim) :
    review check_d4fabcc0b2f3_28 e c = .matchesText ↔ applies check_d4fabcc0b2f3_28 e c :=
  matches_iff check_d4fabcc0b2f3_28 e c
example : tests check_d4fabcc0b2f3_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f63d76114b
原文节选
第三十条（节选）　支持自然人、法人和非法人组织通过合法、正当的方式加工和利用数据。
支持事项
-/
def check_d4fabcc0b2f3_30 : Rule := ⟨.support, "", none, "自然人、法人和非法人组织通过合法、正当的方式加工和利用数据"⟩
theorem rule_d4fabcc0b2f3_30 (e : Evidence) (c : Claim) :
    review check_d4fabcc0b2f3_30 e c = .matchesText ↔ applies check_d4fabcc0b2f3_30 e c :=
  matches_iff check_d4fabcc0b2f3_30 e c
example : tests check_d4fabcc0b2f3_30 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f63d76114b
原文节选
第三十二条（节选）　鼓励企业、科研机构、行业协会、产业联盟等组织参与数据要素市场建设。
鼓励事项
-/
def check_d4fabcc0b2f3_32 : Rule := ⟨.encourage, "", none, "企业、科研机构、行业协会、产业联盟等组织参与数据要素市场建设"⟩
theorem rule_d4fabcc0b2f3_32 (e : Evidence) (c : Claim) :
    review check_d4fabcc0b2f3_32 e c = .matchesText ↔ applies check_d4fabcc0b2f3_32 e c :=
  matches_iff check_d4fabcc0b2f3_32 e c
example : tests check_d4fabcc0b2f3_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f63d76114b
原文节选
第四十六条（节选）　鼓励企事业单位建立首席数据官制度。
鼓励事项
-/
def check_d4fabcc0b2f3_46 : Rule := ⟨.encourage, "", none, "企事业单位建立首席数据官制度"⟩
theorem rule_d4fabcc0b2f3_46 (e : Evidence) (c : Claim) :
    review check_d4fabcc0b2f3_46 e c = .matchesText ↔ applies check_d4fabcc0b2f3_46 e c :=
  matches_iff check_d4fabcc0b2f3_46 e c
example : tests check_d4fabcc0b2f3_46 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f63d76114b
原文节选
第四十八条（节选）　支持数据相关行业协会、产业联盟等组织的建设和发展。
支持事项
-/
def check_d4fabcc0b2f3_48 : Rule := ⟨.support, "", none, "数据相关行业协会、产业联盟等组织的建设和发展"⟩
theorem rule_d4fabcc0b2f3_48 (e : Evidence) (c : Claim) :
    review check_d4fabcc0b2f3_48 e c = .matchesText ↔ applies check_d4fabcc0b2f3_48 e c :=
  matches_iff check_d4fabcc0b2f3_48 e c
example : tests check_d4fabcc0b2f3_48 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市旅游条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfc281ab433b
原文节选
第二十四条（节选）　鼓励推行电子旅游行程单。
鼓励事项
-/
def check_9154d71e5356_24 : Rule := ⟨.encourage, "", none, "推行电子旅游行程单"⟩
theorem rule_9154d71e5356_24 (e : Evidence) (c : Claim) :
    review check_9154d71e5356_24 e c = .matchesText ↔ applies check_9154d71e5356_24 e c :=
  matches_iff check_9154d71e5356_24 e c
example : tests check_9154d71e5356_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市昆曲保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5eab406ba
原文节选
第十一条（节选）　鼓励、支持各类昆曲演出团体和曲社的组建。
鼓励与支持事项
-/
def check_32129975602c_11 : Rule := ⟨.both, "", none, "各类昆曲演出团体和曲社的组建"⟩
theorem rule_32129975602c_11 (e : Evidence) (c : Claim) :
    review check_32129975602c_11 e c = .matchesText ↔ applies check_32129975602c_11 e c :=
  matches_iff check_32129975602c_11 e c
example : tests check_32129975602c_11 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市昆曲保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5eab406ba
原文节选
第十二条（节选）　鼓励社会资金参与昆曲保护。
鼓励事项
-/
def check_32129975602c_12 : Rule := ⟨.encourage, "", none, "社会资金参与昆曲保护"⟩
theorem rule_32129975602c_12 (e : Evidence) (c : Claim) :
    review check_32129975602c_12 e c = .matchesText ↔ applies check_32129975602c_12 e c :=
  matches_iff check_32129975602c_12 e c
example : tests check_32129975602c_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市智能车联网发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6efdf11a0aef
原文节选
第八条（节选）　鼓励和支持智能车联网相关行业协会、商会等社会组织的建设和发展。
鼓励与支持事项
-/
def check_e722230d3549_8 : Rule := ⟨.both, "", none, "智能车联网相关行业协会、商会等社会组织的建设和发展"⟩
theorem rule_e722230d3549_8 (e : Evidence) (c : Claim) :
    review check_e722230d3549_8 e c = .matchesText ↔ applies check_e722230d3549_8 e c :=
  matches_iff check_e722230d3549_8 e c
example : tests check_e722230d3549_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市智能车联网发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6efdf11a0aef
原文节选
第三十四条（节选）　支持建立智能网联汽车自动驾驶功能委托检验报告互认机制。
支持事项
-/
def check_e722230d3549_34 : Rule := ⟨.support, "", none, "建立智能网联汽车自动驾驶功能委托检验报告互认机制"⟩
theorem rule_e722230d3549_34 (e : Evidence) (c : Claim) :
    review check_e722230d3549_34 e c = .matchesText ↔ applies check_e722230d3549_34 e c :=
  matches_iff check_e722230d3549_34 e c
example : tests check_e722230d3549_34 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市智能车联网发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6efdf11a0aef
原文节选
第三十六条（节选）　鼓励智能车联网企业探索多元化、可持续的商业模式。
鼓励事项
-/
def check_e722230d3549_36 : Rule := ⟨.encourage, "", none, "智能车联网企业探索多元化、可持续的商业模式"⟩
theorem rule_e722230d3549_36 (e : Evidence) (c : Claim) :
    review check_e722230d3549_36 e c = .matchesText ↔ applies check_e722230d3549_36 e c :=
  matches_iff check_e722230d3549_36 e c
example : tests check_e722230d3549_36 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市档案条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c65f3dae05ff
原文节选
第二十八条（节选）　鼓励公民建立个人（家庭）档案。
鼓励事项
-/
def check_3bcc3d766935_28 : Rule := ⟨.encourage, "", none, "公民建立个人（家庭）档案"⟩
theorem rule_3bcc3d766935_28 (e : Evidence) (c : Claim) :
    review check_3bcc3d766935_28 e c = .matchesText ↔ applies check_3bcc3d766935_28 e c :=
  matches_iff check_3bcc3d766935_28 e c
example : tests check_3bcc3d766935_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084004c7f1f7d
原文节选
第七条（节选）　鼓励志愿者组织和志愿者参与河道保护、宣传教育和监督活动。
鼓励事项
-/
def check_11feb2690c8f_7 : Rule := ⟨.encourage, "", none, "志愿者组织和志愿者参与河道保护、宣传教育和监督活动"⟩
theorem rule_11feb2690c8f_7 (e : Evidence) (c : Claim) :
    review check_11feb2690c8f_7 e c = .matchesText ↔ applies check_11feb2690c8f_7 e c :=
  matches_iff check_11feb2690c8f_7 e c
example : tests check_11feb2690c8f_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市洞庭山碧螺春茶保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc53b8f163023
原文节选
第十五条（节选）　鼓励金融机构开发、创新适合洞庭山碧螺春茶产业发展的贷款、保险等金融产品和服务。
鼓励事项
-/
def check_00c0b51e63f3_15 : Rule := ⟨.encourage, "", none, "金融机构开发、创新适合洞庭山碧螺春茶产业发展的贷款、保险等金融产品和服务"⟩
theorem rule_00c0b51e63f3_15 (e : Evidence) (c : Claim) :
    review check_00c0b51e63f3_15 e c = .matchesText ↔ applies check_00c0b51e63f3_15 e c :=
  matches_iff check_00c0b51e63f3_15 e c
example : tests check_00c0b51e63f3_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市洞庭山碧螺春茶保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc53b8f163023
原文节选
第十七条（节选）　支持洞庭山碧螺春茶制茶、评茶、茶艺等从业人员参加职业技能等级认定以及职业技能培训、竞赛等活动。
支持事项
-/
def check_00c0b51e63f3_17 : Rule := ⟨.support, "", none, "洞庭山碧螺春茶制茶、评茶、茶艺等从业人员参加职业技能等级认定以及职业技能培训、竞赛等活动"⟩
theorem rule_00c0b51e63f3_17 (e : Evidence) (c : Claim) :
    review check_00c0b51e63f3_17 e c = .matchesText ↔ applies check_00c0b51e63f3_17 e c :=
  matches_iff check_00c0b51e63f3_17 e c
example : tests check_00c0b51e63f3_17 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834e46a74ef
原文节选
第八条（节选）　鼓励、支持社会力量参与消防宣传、消防志愿服务和消防公益捐赠等公益活动。
鼓励与支持事项
-/
def check_cc9c866624d6_8 : Rule := ⟨.both, "", none, "社会力量参与消防宣传、消防志愿服务和消防公益捐赠等公益活动"⟩
theorem rule_cc9c866624d6_8 (e : Evidence) (c : Claim) :
    review check_cc9c866624d6_8 e c = .matchesText ↔ applies check_cc9c866624d6_8 e c :=
  matches_iff check_cc9c866624d6_8 e c
example : tests check_cc9c866624d6_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a54ef814060
原文节选
第七条（节选）　鼓励国家机关、企业事业单位和社会团体建立献血志愿服务组织。
鼓励事项
-/
def check_c99da1dd989b_7 : Rule := ⟨.encourage, "", none, "国家机关、企业事业单位和社会团体建立献血志愿服务组织"⟩
theorem rule_c99da1dd989b_7 (e : Evidence) (c : Claim) :
    review check_c99da1dd989b_7 e c = .matchesText ↔ applies check_c99da1dd989b_7 e c :=
  matches_iff check_c99da1dd989b_7 e c
example : tests check_c99da1dd989b_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a54ef814060
原文节选
第十七条（节选）　鼓励适龄健康的国家工作人员、现役军人、医务人员和教师每年献血。
鼓励事项
-/
def check_c99da1dd989b_17 : Rule := ⟨.encourage, "", none, "适龄健康的国家工作人员、现役军人、医务人员和教师每年献血"⟩
theorem rule_c99da1dd989b_17 (e : Evidence) (c : Claim) :
    review check_c99da1dd989b_17 e c = .matchesText ↔ applies check_c99da1dd989b_17 e c :=
  matches_iff check_c99da1dd989b_17 e c
example : tests check_c99da1dd989b_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f186651205b6
原文节选
第十条（节选）　鼓励生活垃圾减量化、资源化、无害化处置等方面新技术、新工艺、新材料、新装备的研发、引进和应用。
鼓励事项
-/
def check_bf401be61809_10 : Rule := ⟨.encourage, "", none, "生活垃圾减量化、资源化、无害化处置等方面新技术、新工艺、新材料、新装备的研发、引进和应用"⟩
theorem rule_bf401be61809_10 (e : Evidence) (c : Claim) :
    review check_bf401be61809_10 e c = .matchesText ↔ applies check_bf401be61809_10 e c :=
  matches_iff check_bf401be61809_10 e c
example : tests check_bf401be61809_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3131d0d747a
原文节选
第七条（节选）　鼓励报刊、广播、电视、网络等媒体通过多种形式开展知识产权公益宣传和舆论监督。
鼓励事项
-/
def check_8b84fdd07b63_7 : Rule := ⟨.encourage, "", none, "报刊、广播、电视、网络等媒体通过多种形式开展知识产权公益宣传和舆论监督"⟩
theorem rule_8b84fdd07b63_7 (e : Evidence) (c : Claim) :
    review check_8b84fdd07b63_7 e c = .matchesText ↔ applies check_8b84fdd07b63_7 e c :=
  matches_iff check_8b84fdd07b63_7 e c
example : tests check_8b84fdd07b63_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3131d0d747a
原文节选
第三十二条（节选）　鼓励知识产权服务机构、高等学校、科研院所向社会开放知识产权信息服务资源。
鼓励事项
-/
def check_8b84fdd07b63_32 : Rule := ⟨.encourage, "", none, "知识产权服务机构、高等学校、科研院所向社会开放知识产权信息服务资源"⟩
theorem rule_8b84fdd07b63_32 (e : Evidence) (c : Claim) :
    review check_8b84fdd07b63_32 e c = .matchesText ↔ applies check_8b84fdd07b63_32 e c :=
  matches_iff check_8b84fdd07b63_32 e c
example : tests check_8b84fdd07b63_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5cdcd1ca7
原文节选
第十五条（节选）　鼓励高等学校、科研机构、企业参与投资建设概念验证、中试熟化、检验检测等机构。
鼓励事项
-/
def check_89dce6e46fe9_15 : Rule := ⟨.encourage, "", none, "高等学校、科研机构、企业参与投资建设概念验证、中试熟化、检验检测等机构"⟩
theorem rule_89dce6e46fe9_15 (e : Evidence) (c : Claim) :
    review check_89dce6e46fe9_15 e c = .matchesText ↔ applies check_89dce6e46fe9_15 e c :=
  matches_iff check_89dce6e46fe9_15 e c
example : tests check_89dce6e46fe9_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5cdcd1ca7
原文节选
第十六条（节选）　支持技术交易、技术评估、技术经纪和技术咨询等科技中介机构发展。
支持事项
-/
def check_89dce6e46fe9_16 : Rule := ⟨.support, "", none, "技术交易、技术评估、技术经纪和技术咨询等科技中介机构发展"⟩
theorem rule_89dce6e46fe9_16 (e : Evidence) (c : Claim) :
    review check_89dce6e46fe9_16 e c = .matchesText ↔ applies check_89dce6e46fe9_16 e c :=
  matches_iff check_89dce6e46fe9_16 e c
example : tests check_89dce6e46fe9_16 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5cdcd1ca7
原文节选
第三十七条（节选）　鼓励科技人才按照国家和省有关规定兼职创新创业和离岗创办企业。
鼓励事项
-/
def check_89dce6e46fe9_37 : Rule := ⟨.encourage, "", none, "科技人才按照国家和省有关规定兼职创新创业和离岗创办企业"⟩
theorem rule_89dce6e46fe9_37 (e : Evidence) (c : Claim) :
    review check_89dce6e46fe9_37 e c = .matchesText ↔ applies check_89dce6e46fe9_37 e c :=
  matches_iff check_89dce6e46fe9_37 e c
example : tests check_89dce6e46fe9_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5cdcd1ca7
原文节选
第四十六条（节选）　支持符合条件的科技企业通过发行债券、短期融资券、中期票据、知识产权证券化等方式实现融资。
支持事项
-/
def check_89dce6e46fe9_46 : Rule := ⟨.support, "", some "符合条件的", "科技企业通过发行债券、短期融资券、中期票据、知识产权证券化等方式实现融资"⟩
theorem rule_89dce6e46fe9_46 (e : Evidence) (c : Claim) :
    review check_89dce6e46fe9_46 e c = .matchesText ↔ applies check_89dce6e46fe9_46 e c :=
  matches_iff check_89dce6e46fe9_46 e c
example : tests check_89dce6e46fe9_46 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5cdcd1ca7
原文节选
第五十六条（节选）　支持举办苏州科学家日、国际精英创业周、创新创业大赛等科技创新促进活动。
支持事项
-/
def check_89dce6e46fe9_56 : Rule := ⟨.support, "", none, "举办苏州科学家日、国际精英创业周、创新创业大赛等科技创新促进活动"⟩
theorem rule_89dce6e46fe9_56 (e : Evidence) (c : Claim) :
    review check_89dce6e46fe9_56 e c = .matchesText ↔ applies check_89dce6e46fe9_56 e c :=
  matches_iff check_89dce6e46fe9_56 e c
example : tests check_89dce6e46fe9_56 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市终身学习促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865814381968a8
原文节选
第三十一条（节选）　鼓励各级各类学校和其他教育机构向社区开放数字化学习资源及服务。
鼓励事项
-/
def check_20e22f94e454_31 : Rule := ⟨.encourage, "", none, "各级各类学校和其他教育机构向社区开放数字化学习资源及服务"⟩
theorem rule_20e22f94e454_31 (e : Evidence) (c : Claim) :
    review check_20e22f94e454_31 e c = .matchesText ↔ applies check_20e22f94e454_31 e c :=
  matches_iff check_20e22f94e454_31 e c
example : tests check_20e22f94e454_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市终身学习促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865814381968a8
原文节选
第三十四条（节选）　鼓励单位和个人积极参与终身学习志愿服务活动。
鼓励事项
-/
def check_20e22f94e454_34 : Rule := ⟨.encourage, "", none, "单位和个人积极参与终身学习志愿服务活动"⟩
theorem rule_20e22f94e454_34 (e : Evidence) (c : Claim) :
    review check_20e22f94e454_34 e c = .matchesText ↔ applies check_20e22f94e454_34 e c :=
  matches_iff check_20e22f94e454_34 e c
example : tests check_20e22f94e454_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市终身学习促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865814381968a8
原文节选
第三十五条（节选）　鼓励单位和个人通过捐赠、资助或者提供服务等方式参与终身学习促进工作。
鼓励事项
-/
def check_20e22f94e454_35 : Rule := ⟨.encourage, "", none, "单位和个人通过捐赠、资助或者提供服务等方式参与终身学习促进工作"⟩
theorem rule_20e22f94e454_35 (e : Evidence) (c : Claim) :
    review check_20e22f94e454_35 e c = .matchesText ↔ applies check_20e22f94e454_35 e c :=
  matches_iff check_20e22f94e454_35 e c
example : tests check_20e22f94e454_35 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市终身学习促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865814381968a8
原文节选
第三十八条（节选）　鼓励各类学习型组织开展本组织成员的终身学习活动。
鼓励事项
-/
def check_20e22f94e454_38 : Rule := ⟨.encourage, "", none, "各类学习型组织开展本组织成员的终身学习活动"⟩
theorem rule_20e22f94e454_38 (e : Evidence) (c : Claim) :
    review check_20e22f94e454_38 e c = .matchesText ↔ applies check_20e22f94e454_38 e c :=
  matches_iff check_20e22f94e454_38 e c
example : tests check_20e22f94e454_38 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《苏州市道路运输条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c6564c4d05e9
原文节选
第六条（节选）　鼓励发展甩挂运输、城市配送、多式联运、冷链物流等现代运输方式。
鼓励事项
-/
def check_03489d847355_6 : Rule := ⟨.encourage, "", none, "发展甩挂运输、城市配送、多式联运、冷链物流等现代运输方式"⟩
theorem rule_03489d847355_6 (e : Evidence) (c : Claim) :
    review check_03489d847355_6 e c = .matchesText ↔ applies check_03489d847355_6 e c :=
  matches_iff check_03489d847355_6 e c
example : tests check_03489d847355_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
