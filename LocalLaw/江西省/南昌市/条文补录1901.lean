import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《南昌市低碳发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452bd8863109a
原文节选
第二十五条（节选）　鼓励种植固碳优势树种，加强森林抚育和低产低效林改造，增加森林蓄积量，推进植树植草、封山育林、退耕还林和生态湿地建设，增强森林、草地、湿地储碳能力。
政策表述与事项
-/
def check_ee196aaff2f9_25 : Rule := ⟨"", [.encourage], .none, "种植固碳优势树种，加强森林抚育和低产低效林改造，增加森林蓄积量，推进植树植草、封山育林、退耕还林和生态湿地建设，增强森林、草地、湿地储碳能力"⟩
theorem rule_ee196aaff2f9_25 (e : Evidence) (cs : List Claim) :
    review check_ee196aaff2f9_25 e cs = .matchesText ↔ applies check_ee196aaff2f9_25 e cs :=
  matches_iff check_ee196aaff2f9_25 e cs
example : tests check_ee196aaff2f9_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南昌市低碳发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452bd8863109a
原文节选
第二十九条（节选）　鼓励新区、公共建筑和居民小区规划建设再生水回用设施，扩大再生水处理规模，推动再生水市场的有效供给。
政策表述与事项
-/
def check_ee196aaff2f9_29 : Rule := ⟨"", [.encourage], .none, "新区、公共建筑和居民小区规划建设再生水回用设施，扩大再生水处理规模，推动再生水市场的有效供给"⟩
theorem rule_ee196aaff2f9_29 (e : Evidence) (cs : List Claim) :
    review check_ee196aaff2f9_29 e cs = .matchesText ↔ applies check_ee196aaff2f9_29 e cs :=
  matches_iff check_ee196aaff2f9_29 e cs
example : tests check_ee196aaff2f9_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南昌市低碳发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452bd8863109a
原文节选
第三十二条（节选）　倡导市民选择公共交通、非机动车、步行等绿色出行方式。
政策表述与事项
-/
def check_ee196aaff2f9_32 : Rule := ⟨"", [.advocate], .none, "市民选择公共交通、非机动车、步行等绿色出行方式"⟩
theorem rule_ee196aaff2f9_32 (e : Evidence) (cs : List Claim) :
    review check_ee196aaff2f9_32 e cs = .matchesText ↔ applies check_ee196aaff2f9_32 e cs :=
  matches_iff check_ee196aaff2f9_32 e cs
example : tests check_ee196aaff2f9_32 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南昌市低碳发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452bd8863109a
原文节选
第三十三条（节选）　鼓励和引导市民使用低碳认证以及节能、节水、节材和有利于保护环境的产品，减少一次性用品的使用。
政策表述与事项
-/
def check_ee196aaff2f9_33 : Rule := ⟨"", [.encourage, .guide], .none, "市民使用低碳认证以及节能、节水、节材和有利于保护环境的产品，减少一次性用品的使用"⟩
theorem rule_ee196aaff2f9_33 (e : Evidence) (cs : List Claim) :
    review check_ee196aaff2f9_33 e cs = .matchesText ↔ applies check_ee196aaff2f9_33 e cs :=
  matches_iff check_ee196aaff2f9_33 e cs
example : tests check_ee196aaff2f9_33 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南昌市低碳发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452bd8863109a
原文节选
第三十九条（节选）　鼓励市民合理控制室内空调、地暖等设施的温度，节约照明用电。
政策表述与事项
-/
def check_ee196aaff2f9_39 : Rule := ⟨"", [.encourage], .none, "市民合理控制室内空调、地暖等设施的温度，节约照明用电"⟩
theorem rule_ee196aaff2f9_39 (e : Evidence) (cs : List Claim) :
    review check_ee196aaff2f9_39 e cs = .matchesText ↔ applies check_ee196aaff2f9_39 e cs :=
  matches_iff check_ee196aaff2f9_39 e cs
example : tests check_ee196aaff2f9_39 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南昌市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019ddd6c78ee32ef
原文节选
第七条（节选）　鼓励开展地下管线科学技术研究和创新，推广使用新技术、新材料和新工艺，提高地下管线管理水平。
政策表述与事项
-/
def check_34d68d0bc6cb_7 : Rule := ⟨"", [.encourage], .none, "开展地下管线科学技术研究和创新，推广使用新技术、新材料和新工艺，提高地下管线管理水平"⟩
theorem rule_34d68d0bc6cb_7 (e : Evidence) (cs : List Claim) :
    review check_34d68d0bc6cb_7 e cs = .matchesText ↔ applies check_34d68d0bc6cb_7 e cs :=
  matches_iff check_34d68d0bc6cb_7 e cs
example : tests check_34d68d0bc6cb_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南昌市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281bb7065ce2
原文节选
第十条（节选）　鼓励新建、改建、扩建的各类工程项目在保证工程质量的前提下，优先使用建筑垃圾综合利用产品。
政策表述与事项
-/
def check_d6e0ab594e11_10 : Rule := ⟨"", [.encourage], .none, "新建、改建、扩建的各类工程项目在保证工程质量的前提下，优先使用建筑垃圾综合利用产品"⟩
theorem rule_d6e0ab594e11_10 (e : Evidence) (cs : List Claim) :
    review check_d6e0ab594e11_10 e cs = .matchesText ↔ applies check_d6e0ab594e11_10 e cs :=
  matches_iff check_d6e0ab594e11_10 e cs
example : tests check_d6e0ab594e11_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南昌市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170f0b27dce526f
原文节选
第十七条（节选）　鼓励通过多种方式吸引民间资本建设居家养老服务设施用房，参与居家养老服务。
政策表述与事项
-/
def check_4883b5fc2504_17 : Rule := ⟨"", [.encourage], .none, "通过多种方式吸引民间资本建设居家养老服务设施用房，参与居家养老服务"⟩
theorem rule_4883b5fc2504_17 (e : Evidence) (cs : List Claim) :
    review check_4883b5fc2504_17 e cs = .matchesText ↔ applies check_4883b5fc2504_17 e cs :=
  matches_iff check_4883b5fc2504_17 e cs
example : tests check_4883b5fc2504_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南昌市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170f0b27dce526f
原文节选
第二十三条（节选）　鼓励企业事业单位、社会组织或者个人兴办居家养老服务机构，为居家老年人提供上门护理、日托、短期全托、助餐、集中照料等服务。
政策表述与事项
-/
def check_4883b5fc2504_23 : Rule := ⟨"", [.encourage], .none, "企业事业单位、社会组织或者个人兴办居家养老服务机构，为居家老年人提供上门护理、日托、短期全托、助餐、集中照料等服务"⟩
theorem rule_4883b5fc2504_23 (e : Evidence) (cs : List Claim) :
    review check_4883b5fc2504_23 e cs = .matchesText ↔ applies check_4883b5fc2504_23 e cs :=
  matches_iff check_4883b5fc2504_23 e cs
example : tests check_4883b5fc2504_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南昌市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170f0b27dce526f
原文节选
第三十三条（节选）　鼓励和支持高等院校、职业院校开设养老服务专业和课程，培养居家养老服务专业人才。
政策表述与事项
-/
def check_4883b5fc2504_33 : Rule := ⟨"", [.encourage, .support], .none, "高等院校、职业院校开设养老服务专业和课程，培养居家养老服务专业人才"⟩
theorem rule_4883b5fc2504_33 (e : Evidence) (cs : List Claim) :
    review check_4883b5fc2504_33 e cs = .matchesText ↔ applies check_4883b5fc2504_33 e cs :=
  matches_iff check_4883b5fc2504_33 e cs
example : tests check_4883b5fc2504_33 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南昌市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170f0b27dce526f
原文节选
第四十条（节选）　引导居家养老服务机构建立行业协会，推进居家养老行业标准化建设，加强行业自律和诚信建设。
政策表述与事项
-/
def check_4883b5fc2504_40 : Rule := ⟨"", [.guide], .none, "居家养老服务机构建立行业协会，推进居家养老行业标准化建设，加强行业自律和诚信建设"⟩
theorem rule_4883b5fc2504_40 (e : Evidence) (cs : List Claim) :
    review check_4883b5fc2504_40 e cs = .matchesText ↔ applies check_4883b5fc2504_40 e cs :=
  matches_iff check_4883b5fc2504_40 e cs
example : tests check_4883b5fc2504_40 =
    [.notStated, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南昌市拥军优属条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128756498334d
原文节选
第三十五条（节选）　鼓励通过社会捐赠、赞助等方式筹集拥军优属保障资金，解决优抚对象的特殊困难。
政策表述与事项
-/
def check_608bec242744_35 : Rule := ⟨"", [.encourage], .none, "通过社会捐赠、赞助等方式筹集拥军优属保障资金，解决优抚对象的特殊困难"⟩
theorem rule_608bec242744_35 (e : Evidence) (cs : List Claim) :
    review check_608bec242744_35 e cs = .matchesText ↔ applies check_608bec242744_35 e cs :=
  matches_iff check_608bec242744_35 e cs
example : tests check_608bec242744_35 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南昌市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f77485b25e99
原文节选
第九条（节选）　鼓励成立数字经济行业协会和产业联盟，发挥行业治理和产业规范作用。
政策表述与事项
-/
def check_807617607413_9 : Rule := ⟨"", [.encourage], .none, "成立数字经济行业协会和产业联盟，发挥行业治理和产业规范作用"⟩
theorem rule_807617607413_9 (e : Evidence) (cs : List Claim) :
    review check_807617607413_9 e cs = .matchesText ↔ applies check_807617607413_9 e cs :=
  matches_iff check_807617607413_9 e cs
example : tests check_807617607413_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南昌市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f77485b25e99
原文节选
第三十三条（节选）　本市支持会计、审计、税务、人力资源、法律服务、科技服务、知识产权服务、检验检测认证、工程设计咨询等专业性服务业数字化转型，培育新型服务模式。
政策表述与事项
-/
def check_807617607413_33 : Rule := ⟨"本市", [.support], .none, "会计、审计、税务、人力资源、法律服务、科技服务、知识产权服务、检验检测认证、工程设计咨询等专业性服务业数字化转型，培育新型服务模式"⟩
theorem rule_807617607413_33 (e : Evidence) (cs : List Claim) :
    review check_807617607413_33 e cs = .matchesText ↔ applies check_807617607413_33 e cs :=
  matches_iff check_807617607413_33 e cs
example : tests check_807617607413_33 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南昌市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f77485b25e99
原文节选
第四十五条（节选）　鼓励企业建立首席数据官制度，由企业相关负责人担任首席数据官，推动企业构建数据驱动的生产方式和管理模式。
政策表述与事项
-/
def check_807617607413_45 : Rule := ⟨"", [.encourage], .none, "企业建立首席数据官制度，由企业相关负责人担任首席数据官，推动企业构建数据驱动的生产方式和管理模式"⟩
theorem rule_807617607413_45 (e : Evidence) (cs : List Claim) :
    review check_807617607413_45 e cs = .matchesText ↔ applies check_807617607413_45 e cs :=
  matches_iff check_807617607413_45 e cs
example : tests check_807617607413_45 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南昌市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f77485b25e99
原文节选
第六十五条（节选）　鼓励企业开放数字化应用场景，培育宣传数字经济文化。
政策表述与事项
-/
def check_807617607413_65 : Rule := ⟨"", [.encourage], .none, "企业开放数字化应用场景，培育宣传数字经济文化"⟩
theorem rule_807617607413_65 (e : Evidence) (cs : List Claim) :
    review check_807617607413_65 e cs = .matchesText ↔ applies check_807617607413_65 e cs :=
  matches_iff check_807617607413_65 e cs
example : tests check_807617607413_65 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南昌市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b11205c25
原文节选
第十六条（节选）　倡导高层建筑的管理人或者使用人配备缓降器、软梯、救生袋和防毒面具等避难救生设施。
政策表述与事项
-/
def check_41fd782ea5b0_16 : Rule := ⟨"", [.advocate], .none, "高层建筑的管理人或者使用人配备缓降器、软梯、救生袋和防毒面具等避难救生设施"⟩
theorem rule_41fd782ea5b0_16 (e : Evidence) (cs : List Claim) :
    review check_41fd782ea5b0_16 e cs = .matchesText ↔ applies check_41fd782ea5b0_16 e cs :=
  matches_iff check_41fd782ea5b0_16 e cs
example : tests check_41fd782ea5b0_16 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南昌市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a60ec7604076
原文节选
第二十八条（节选）　鼓励电梯维护保养单位主动向社会公开服务事项、收费标准和电梯主要部件价格，公开承诺服务质量。
政策表述与事项
-/
def check_0b990ed5de5e_28 : Rule := ⟨"", [.encourage], .none, "电梯维护保养单位主动向社会公开服务事项、收费标准和电梯主要部件价格，公开承诺服务质量"⟩
theorem rule_0b990ed5de5e_28 (e : Evidence) (cs : List Claim) :
    review check_0b990ed5de5e_28 e cs = .matchesText ↔ applies check_0b990ed5de5e_28 e cs :=
  matches_iff check_0b990ed5de5e_28 e cs
example : tests check_0b990ed5de5e_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南昌市科学技术投入条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174533a5d9f11ea
原文节选
第四条（节选）　引导、鼓励企事业单位增加科学技术投入，使其逐步成为科学技术投入的主体。
政策表述与事项
-/
def check_6314b74d9d4b_4 : Rule := ⟨"", [.guide, .encourage], .none, "企事业单位增加科学技术投入，使其逐步成为科学技术投入的主体"⟩
theorem rule_6314b74d9d4b_4 (e : Evidence) (cs : List Claim) :
    review check_6314b74d9d4b_4 e cs = .matchesText ↔ applies check_6314b74d9d4b_4 e cs :=
  matches_iff check_6314b74d9d4b_4 e cs
example : tests check_6314b74d9d4b_4 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南昌市科学技术投入条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174533a5d9f11ea
原文节选
第十五条（节选）　鼓励金融机构增加科学技术贷款，提高科学技术贷款比例，优先安排对科学技术计划项目的贷款。
政策表述与事项
-/
def check_6314b74d9d4b_15 : Rule := ⟨"", [.encourage], .none, "金融机构增加科学技术贷款，提高科学技术贷款比例，优先安排对科学技术计划项目的贷款"⟩
theorem rule_6314b74d9d4b_15 (e : Evidence) (cs : List Claim) :
    review check_6314b74d9d4b_15 e cs = .matchesText ↔ applies check_6314b74d9d4b_15 e cs :=
  matches_iff check_6314b74d9d4b_15 e cs
example : tests check_6314b74d9d4b_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南昌市科学技术投入条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174533a5d9f11ea
原文节选
第十八条（节选）　鼓励企事业单位、境内外组织和个人设立各类科学技术基金，资助科学技术研究开发。
政策表述与事项
-/
def check_6314b74d9d4b_18 : Rule := ⟨"", [.encourage], .none, "企事业单位、境内外组织和个人设立各类科学技术基金，资助科学技术研究开发"⟩
theorem rule_6314b74d9d4b_18 (e : Evidence) (cs : List Claim) :
    review check_6314b74d9d4b_18 e cs = .matchesText ↔ applies check_6314b74d9d4b_18 e cs :=
  matches_iff check_6314b74d9d4b_18 e cs
example : tests check_6314b74d9d4b_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
