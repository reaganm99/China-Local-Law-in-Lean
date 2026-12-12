import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《乌鲁木齐市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d675d45ec2bdb
原文节选
第七条（节选）　鼓励城市供水科学技术研究，推广先进技术，提高水的重复利用率。
政策表述与事项
-/
def check_59caad0b5898_7 : Rule := ⟨"", [.encourage], .none, "城市供水科学技术研究，推广先进技术，提高水的重复利用率"⟩
theorem rule_59caad0b5898_7 (e : Evidence) (cs : List Claim) :
    review check_59caad0b5898_7 e cs = .matchesText ↔ applies check_59caad0b5898_7 e cs :=
  matches_iff check_59caad0b5898_7 e cs
example : tests check_59caad0b5898_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《乌鲁木齐市城市热力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862217e2136
原文节选
第六条（节选）　本市鼓励和支持供热科学技术研究，推广先进供热、用热节能环保技术，加强供热信息化建设，逐步推行供热能耗定额管理，提高供热科学技术和管理水平。
政策表述与事项
-/
def check_b5316fb27c78_6 : Rule := ⟨"本市", [.encourage, .support], .none, "供热科学技术研究，推广先进供热、用热节能环保技术，加强供热信息化建设，逐步推行供热能耗定额管理，提高供热科学技术和管理水平"⟩
theorem rule_b5316fb27c78_6 (e : Evidence) (cs : List Claim) :
    review check_b5316fb27c78_6 e cs = .matchesText ↔ applies check_b5316fb27c78_6 e cs :=
  matches_iff check_b5316fb27c78_6 e cs
example : tests check_b5316fb27c78_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《乌鲁木齐市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2227791c026b
原文节选
第六条（节选）　鼓励节约用水科学研究，推广节约用水先进技术。
政策表述与事项
-/
def check_e2be91c522d3_6 : Rule := ⟨"", [.encourage], .none, "节约用水科学研究，推广节约用水先进技术"⟩
theorem rule_e2be91c522d3_6 (e : Evidence) (cs : List Claim) :
    review check_e2be91c522d3_6 e cs = .matchesText ↔ applies check_e2be91c522d3_6 e cs :=
  matches_iff check_e2be91c522d3_6 e cs
example : tests check_e2be91c522d3_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《乌鲁木齐市城市道路照明设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288213443b2f
原文节选
第六条（节选）　鼓励和支持城市道路照明设施的科学技术研究，推广新光源、新技术、新设备。
政策表述与事项
-/
def check_8486c41c8afe_6 : Rule := ⟨"", [.encourage, .support], .none, "城市道路照明设施的科学技术研究，推广新光源、新技术、新设备"⟩
theorem rule_8486c41c8afe_6 (e : Evidence) (cs : List Claim) :
    review check_8486c41c8afe_6 e cs = .matchesText ↔ applies check_8486c41c8afe_6 e cs :=
  matches_iff check_8486c41c8afe_6 e cs
example : tests check_8486c41c8afe_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《乌鲁木齐市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fc2576142
原文节选
第十八条（节选）　鼓励社会力量加入居家养老服务网络平台，建立养老服务专业团队，为居家老年人提供个性化、专业化养老服务。
政策表述与事项
-/
def check_8bd8b17d80c3_18 : Rule := ⟨"", [.encourage], .none, "社会力量加入居家养老服务网络平台，建立养老服务专业团队，为居家老年人提供个性化、专业化养老服务"⟩
theorem rule_8bd8b17d80c3_18 (e : Evidence) (cs : List Claim) :
    review check_8bd8b17d80c3_18 e cs = .matchesText ↔ applies check_8bd8b17d80c3_18 e cs :=
  matches_iff check_8bd8b17d80c3_18 e cs
example : tests check_8bd8b17d80c3_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《乌鲁木齐市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194023407661fed
原文节选
第六条（节选）　鼓励单位和个人参与消防公益事业，参加消防志愿服务活动。
政策表述与事项
-/
def check_1750f1c76530_6 : Rule := ⟨"", [.encourage], .none, "单位和个人参与消防公益事业，参加消防志愿服务活动"⟩
theorem rule_1750f1c76530_6 (e : Evidence) (cs : List Claim) :
    review check_1750f1c76530_6 e cs = .matchesText ↔ applies check_1750f1c76530_6 e cs :=
  matches_iff check_1750f1c76530_6 e cs
example : tests check_1750f1c76530_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《乌鲁木齐市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cda35a9a56297
原文节选
第四十二条（节选）　鼓励支持志愿者按照市、区（县）人民政府及其有关部门的统一协调，积极参与突发公共卫生事件志愿服务。
政策表述与事项
-/
def check_69ddfbab9c65_42 : Rule := ⟨"", [.encourage, .support], .none, "志愿者按照市、区（县）人民政府及其有关部门的统一协调，积极参与突发公共卫生事件志愿服务"⟩
theorem rule_69ddfbab9c65_42 (e : Evidence) (cs : List Claim) :
    review check_69ddfbab9c65_42 e cs = .matchesText ↔ applies check_69ddfbab9c65_42 e cs :=
  matches_iff check_69ddfbab9c65_42 e cs
example : tests check_69ddfbab9c65_42 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《乌鲁木齐市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2f293274b06
原文节选
第三十六条（节选）　鼓励现有城市基础设施、建筑物产权单位或者管理单位，改造建设再生水利用设施和雨（雪）水收集利用设施。
政策表述与事项
-/
def check_6ecc7719b904_36 : Rule := ⟨"", [.encourage], .none, "现有城市基础设施、建筑物产权单位或者管理单位，改造建设再生水利用设施和雨（雪）水收集利用设施"⟩
theorem rule_6ecc7719b904_36 (e : Evidence) (cs : List Claim) :
    review check_6ecc7719b904_36 e cs = .matchesText ↔ applies check_6ecc7719b904_36 e cs :=
  matches_iff check_6ecc7719b904_36 e cs
example : tests check_6ecc7719b904_36 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《乌鲁木齐市邮政管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc5bb9d41fef
原文节选
第十七条（节选）　鼓励邮政企业、快递企业发展低碳快递和智能快递，为用户提供绿色便捷的服务。
政策表述与事项
-/
def check_eb4dafc7cff9_17 : Rule := ⟨"", [.encourage], .none, "邮政企业、快递企业发展低碳快递和智能快递，为用户提供绿色便捷的服务"⟩
theorem rule_eb4dafc7cff9_17 (e : Evidence) (cs : List Claim) :
    review check_eb4dafc7cff9_17 e cs = .matchesText ↔ applies check_eb4dafc7cff9_17 e cs :=
  matches_iff check_eb4dafc7cff9_17 e cs
example : tests check_eb4dafc7cff9_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《乌鲁木齐甘泉堡经济技术开发区（工业区）条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818abeb43a5d3b
原文节选
第十六条（节选）　鼓励各类投资基金和金融机构在开发区设立分支机构，开展金融投资服务。
政策表述与事项
-/
def check_e5b16929f94c_16 : Rule := ⟨"", [.encourage], .none, "各类投资基金和金融机构在开发区设立分支机构，开展金融投资服务"⟩
theorem rule_e5b16929f94c_16 (e : Evidence) (cs : List Claim) :
    review check_e5b16929f94c_16 e cs = .matchesText ↔ applies check_e5b16929f94c_16 e cs :=
  matches_iff check_e5b16929f94c_16 e cs
example : tests check_e5b16929f94c_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《乌鲁木齐甘泉堡经济技术开发区（工业区）条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818abeb43a5d3b
原文节选
第十七条（节选）　鼓励在开发区内设立金融服务、法律服务、资产评估、信用评级、投资咨询、知识产权交易、人才资源服务等中介服务机构，为开发区的生产经营和创新创业活动提供服务。
政策表述与事项
-/
def check_e5b16929f94c_17 : Rule := ⟨"", [.encourage], .none, "在开发区内设立金融服务、法律服务、资产评估、信用评级、投资咨询、知识产权交易、人才资源服务等中介服务机构，为开发区的生产经营和创新创业活动提供服务"⟩
theorem rule_e5b16929f94c_17 (e : Evidence) (cs : List Claim) :
    review check_e5b16929f94c_17 e cs = .matchesText ↔ applies check_e5b16929f94c_17 e cs :=
  matches_iff check_e5b16929f94c_17 e cs
example : tests check_e5b16929f94c_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《乌鲁木齐甘泉堡经济技术开发区（工业区）条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818abeb43a5d3b
原文节选
第十八条（节选）　鼓励企业、高等院校、科研机构以及其他组织和个人，在开发区投资兴办科技创新园区、科技研发机构，开展技术创新和科技服务。
政策表述与事项
-/
def check_e5b16929f94c_18 : Rule := ⟨"", [.encourage], .none, "企业、高等院校、科研机构以及其他组织和个人，在开发区投资兴办科技创新园区、科技研发机构，开展技术创新和科技服务"⟩
theorem rule_e5b16929f94c_18 (e : Evidence) (cs : List Claim) :
    review check_e5b16929f94c_18 e cs = .matchesText ↔ applies check_e5b16929f94c_18 e cs :=
  matches_iff check_e5b16929f94c_18 e cs
example : tests check_e5b16929f94c_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《乌鲁木齐经济技术开发区管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017627435d0b5665
原文节选
第七条（节选）　鼓励经开区先行先试，探索制度创新，建立容错免责机制。
政策表述与事项
-/
def check_ffcc97c95ed1_7 : Rule := ⟨"", [.encourage], .none, "经开区先行先试，探索制度创新，建立容错免责机制"⟩
theorem rule_ffcc97c95ed1_7 (e : Evidence) (cs : List Claim) :
    review check_ffcc97c95ed1_7 e cs = .matchesText ↔ applies check_ffcc97c95ed1_7 e cs :=
  matches_iff check_ffcc97c95ed1_7 e cs
example : tests check_ffcc97c95ed1_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《乌鲁木齐高新技术产业开发区管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017627495d074a3d
原文节选
第七条（节选）　鼓励高新区先行先试，探索制度创新，建立容错免责机制。
政策表述与事项
-/
def check_b3838dfe8653_7 : Rule := ⟨"", [.encourage], .none, "高新区先行先试，探索制度创新，建立容错免责机制"⟩
theorem rule_b3838dfe8653_7 (e : Evidence) (cs : List Claim) :
    review check_b3838dfe8653_7 e cs = .matchesText ↔ applies check_b3838dfe8653_7 e cs :=
  matches_iff check_b3838dfe8653_7 e cs
example : tests check_b3838dfe8653_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《乌鲁木齐高新技术产业开发区管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017627495d074a3d
原文节选
第十九条（节选）　鼓励引进国内外银行和证券、保险、信托、金融租赁、商业保理等各类金融机构在高新区设立总部或分支机构，开展金融产品创新和金融服务。
政策表述与事项
-/
def check_b3838dfe8653_19 : Rule := ⟨"", [.encourage], .none, "引进国内外银行和证券、保险、信托、金融租赁、商业保理等各类金融机构在高新区设立总部或分支机构，开展金融产品创新和金融服务"⟩
theorem rule_b3838dfe8653_19 (e : Evidence) (cs : List Claim) :
    review check_b3838dfe8653_19 e cs = .matchesText ↔ applies check_b3838dfe8653_19 e cs :=
  matches_iff check_b3838dfe8653_19 e cs
example : tests check_b3838dfe8653_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《乌鲁木齐高新技术产业开发区管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017627495d074a3d
原文节选
第二十一条（节选）　市人民政府支持高新区整合对外交流和经贸合作资源，建设开放战略通道和对外合作平台，建立与国际贸易投资、对外国际科技合作通行规则相衔接的制度体系和监管服务模式。
政策表述与事项
-/
def check_b3838dfe8653_21 : Rule := ⟨"市人民政府", [.support], .none, "高新区整合对外交流和经贸合作资源，建设开放战略通道和对外合作平台，建立与国际贸易投资、对外国际科技合作通行规则相衔接的制度体系和监管服务模式"⟩
theorem rule_b3838dfe8653_21 (e : Evidence) (cs : List Claim) :
    review check_b3838dfe8653_21 e cs = .matchesText ↔ applies check_b3838dfe8653_21 e cs :=
  matches_iff check_b3838dfe8653_21 e cs
example : tests check_b3838dfe8653_21 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
