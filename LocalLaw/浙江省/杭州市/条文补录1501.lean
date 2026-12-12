import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《杭州之江国家旅游度假区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cb59e1bf1
原文节选
第四条（节选）　鼓励境内外的公司、企业、其他组织和个人在度假区内投资开发建设旅游设施（包括基础设施）和经营旅游项目。
鼓励事项
-/
def check_c878bac02b72_4 : Rule := ⟨.encourage, "", none, "境内外的公司、企业、其他组织和个人在度假区内投资开发建设旅游设施（包括基础设施）和经营旅游项目"⟩
theorem rule_c878bac02b72_4 (e : Evidence) (c : Claim) :
    review check_c878bac02b72_4 e c = .matchesText ↔ applies check_c878bac02b72_4 e c :=
  matches_iff check_c878bac02b72_4 e c
example : tests check_c878bac02b72_4 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州城西科创大走廊条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a8694bf46b3
原文节选
第八条（节选）　鼓励在大走廊开展战略性、前瞻性、系统性基础研究。
鼓励事项
-/
def check_22c08332ab1d_8 : Rule := ⟨.encourage, "", none, "在大走廊开展战略性、前瞻性、系统性基础研究"⟩
theorem rule_22c08332ab1d_8 (e : Evidence) (c : Claim) :
    review check_22c08332ab1d_8 e c = .matchesText ↔ applies check_22c08332ab1d_8 e c :=
  matches_iff check_22c08332ab1d_8 e c
example : tests check_22c08332ab1d_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州城西科创大走廊条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a8694bf46b3
原文节选
第十条（节选）　鼓励大走廊内的高等院校、研究开发机构建立健全市场导向的科技项目立项机制、过程管理机制和项目评价机制；
鼓励事项
-/
def check_22c08332ab1d_10 : Rule := ⟨.encourage, "", none, "大走廊内的高等院校、研究开发机构建立健全市场导向的科技项目立项机制、过程管理机制和项目评价机制"⟩
theorem rule_22c08332ab1d_10 (e : Evidence) (c : Claim) :
    review check_22c08332ab1d_10 e c = .matchesText ↔ applies check_22c08332ab1d_10 e c :=
  matches_iff check_22c08332ab1d_10 e c
example : tests check_22c08332ab1d_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州城西科创大走廊条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a8694bf46b3
原文节选
第十二条（节选）　支持高等院校、研究开发机构、企业、社会组织、个人等在大走廊参与概念验证、小试中试、检验检测等科技成果转化活动。
支持事项
-/
def check_22c08332ab1d_12 : Rule := ⟨.support, "", none, "高等院校、研究开发机构、企业、社会组织、个人等在大走廊参与概念验证、小试中试、检验检测等科技成果转化活动"⟩
theorem rule_22c08332ab1d_12 (e : Evidence) (c : Claim) :
    review check_22c08332ab1d_12 e c = .matchesText ↔ applies check_22c08332ab1d_12 e c :=
  matches_iff check_22c08332ab1d_12 e c
example : tests check_22c08332ab1d_12 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州城西科创大走廊条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a8694bf46b3
原文节选
第十四条（节选）　鼓励保险公司创新科技保险产品和服务。
鼓励事项
-/
def check_22c08332ab1d_14 : Rule := ⟨.encourage, "", none, "保险公司创新科技保险产品和服务"⟩
theorem rule_22c08332ab1d_14 (e : Evidence) (c : Claim) :
    review check_22c08332ab1d_14 e c = .matchesText ↔ applies check_22c08332ab1d_14 e c :=
  matches_iff check_22c08332ab1d_14 e c
example : tests check_22c08332ab1d_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州城西科创大走廊条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a8694bf46b3
原文节选
第二十四条（节选）　鼓励在数据产权结构性分置和数据要素流通交易、收益分配以及安全治理等方面进行探索。
鼓励事项
-/
def check_22c08332ab1d_24 : Rule := ⟨.encourage, "", none, "在数据产权结构性分置和数据要素流通交易、收益分配以及安全治理等方面进行探索"⟩
theorem rule_22c08332ab1d_24 (e : Evidence) (c : Claim) :
    review check_22c08332ab1d_24 e c = .matchesText ↔ applies check_22c08332ab1d_24 e c :=
  matches_iff check_22c08332ab1d_24 e c
example : tests check_22c08332ab1d_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900b22afd284a
原文节选
第三十三条（节选）　鼓励建设装配式农村住房。
鼓励事项
-/
def check_b5495c42a799_33 : Rule := ⟨.encourage, "", none, "建设装配式农村住房"⟩
theorem rule_b5495c42a799_33 (e : Evidence) (c : Claim) :
    review check_b5495c42a799_33 e c = .matchesText ↔ applies check_b5495c42a799_33 e c :=
  matches_iff check_b5495c42a799_33 e c
example : tests check_b5495c42a799_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900b22afd284a
原文节选
第四十三条（节选）　鼓励传统村落的住房建设采用乡土材料和传统工艺。
鼓励事项
-/
def check_b5495c42a799_43 : Rule := ⟨.encourage, "", none, "传统村落的住房建设采用乡土材料和传统工艺"⟩
theorem rule_b5495c42a799_43 (e : Evidence) (c : Claim) :
    review check_b5495c42a799_43 e c = .matchesText ↔ applies check_b5495c42a799_43 e c :=
  matches_iff check_b5495c42a799_43 e c
example : tests check_b5495c42a799_43 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900b22afd284a
原文节选
第四十六条（节选）　鼓励和支持银行、保险机构在依法合规前提下为乡村建设提供定制融资、保险产品和服务。
鼓励与支持事项
-/
def check_b5495c42a799_46 : Rule := ⟨.both, "", none, "银行、保险机构在依法合规前提下为乡村建设提供定制融资、保险产品和服务"⟩
theorem rule_b5495c42a799_46 (e : Evidence) (c : Claim) :
    review check_b5495c42a799_46 e c = .matchesText ↔ applies check_b5495c42a799_46 e c :=
  matches_iff check_b5495c42a799_46 e c
example : tests check_b5495c42a799_46 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市会展业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d981670de
原文节选
第十七条（节选）　鼓励会展从业人员参加国际会展专业培训。
鼓励事项
-/
def check_4334ea68a10f_17 : Rule := ⟨.encourage, "", none, "会展从业人员参加国际会展专业培训"⟩
theorem rule_4334ea68a10f_17 (e : Evidence) (c : Claim) :
    review check_4334ea68a10f_17 e c = .matchesText ↔ applies check_4334ea68a10f_17 e c :=
  matches_iff check_4334ea68a10f_17 e c
example : tests check_4334ea68a10f_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市促进具身智能机器人产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdb255083187
原文节选
第十条（节选）　鼓励和支持企业、高等院校、科研机构、行业协会、产业联盟等在学术研究、技术合作、产业发展、国际标准制定、人才流动与培养、伦理与安全框架共识等方面开展国际交流与合作。
鼓励与支持事项
-/
def check_abe2750c26eb_10 : Rule := ⟨.both, "", none, "企业、高等院校、科研机构、行业协会、产业联盟等在学术研究、技术合作、产业发展、国际标准制定、人才流动与培养、伦理与安全框架共识等方面开展国际交流与合作"⟩
theorem rule_abe2750c26eb_10 (e : Evidence) (c : Claim) :
    review check_abe2750c26eb_10 e c = .matchesText ↔ applies check_abe2750c26eb_10 e c :=
  matches_iff check_abe2750c26eb_10 e c
example : tests check_abe2750c26eb_10 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市促进具身智能机器人产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdb255083187
原文节选
第二十二条（节选）　支持企业、高等院校、科研机构和其他组织开展具身智能机器人领域可信数据空间和高质量训练数据集的建设和运营。
支持事项
-/
def check_abe2750c26eb_22 : Rule := ⟨.support, "", none, "企业、高等院校、科研机构和其他组织开展具身智能机器人领域可信数据空间和高质量训练数据集的建设和运营"⟩
theorem rule_abe2750c26eb_22 (e : Evidence) (c : Claim) :
    review check_abe2750c26eb_22 e c = .matchesText ↔ applies check_abe2750c26eb_22 e c :=
  matches_iff check_abe2750c26eb_22 e c
example : tests check_abe2750c26eb_22 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市促进具身智能机器人产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdb255083187
原文节选
第二十三条（节选）　支持建设国家具身智能应用中试基地。
支持事项
-/
def check_abe2750c26eb_23 : Rule := ⟨.support, "", none, "建设国家具身智能应用中试基地"⟩
theorem rule_abe2750c26eb_23 (e : Evidence) (c : Claim) :
    review check_abe2750c26eb_23 e c = .matchesText ↔ applies check_abe2750c26eb_23 e c :=
  matches_iff check_abe2750c26eb_23 e c
example : tests check_abe2750c26eb_23 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市促进具身智能机器人产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdb255083187
原文节选
第四十四条（节选）　鼓励行业协会、产业联盟等根据国家有关规定制定具身智能机器人领域科技伦理规范。
鼓励事项
-/
def check_abe2750c26eb_44 : Rule := ⟨.encourage, "", none, "行业协会、产业联盟等根据国家有关规定制定具身智能机器人领域科技伦理规范"⟩
theorem rule_abe2750c26eb_44 (e : Evidence) (c : Claim) :
    review check_abe2750c26eb_44 e c = .matchesText ↔ applies check_abe2750c26eb_44 e c :=
  matches_iff check_abe2750c26eb_44 e c
example : tests check_abe2750c26eb_44 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市全民健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b91f19ffe50b8
原文节选
第二十五条（节选）　鼓励社会资金参与健康促进事业。
鼓励事项
-/
def check_f7979d994ea1_25 : Rule := ⟨.encourage, "", none, "社会资金参与健康促进事业"⟩
theorem rule_f7979d994ea1_25 (e : Evidence) (c : Claim) :
    review check_f7979d994ea1_25 e c = .matchesText ↔ applies check_f7979d994ea1_25 e c :=
  matches_iff check_f7979d994ea1_25 e c
example : tests check_f7979d994ea1_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市全民健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b91f19ffe50b8
原文节选
第三十四条（节选）　鼓励食品经营者开设低盐、低脂、低糖食品专柜；
鼓励事项
-/
def check_f7979d994ea1_34 : Rule := ⟨.encourage, "", none, "食品经营者开设低盐、低脂、低糖食品专柜"⟩
theorem rule_f7979d994ea1_34 (e : Evidence) (c : Claim) :
    review check_f7979d994ea1_34 e c = .matchesText ↔ applies check_f7979d994ea1_34 e c :=
  matches_iff check_f7979d994ea1_34 e c
example : tests check_f7979d994ea1_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b96a62a12
原文节选
第二十四条（节选）　鼓励机关、企业事业单位、社会团体和个人兴办的体育设施向社会开放。
鼓励事项
-/
def check_30e8f663053d_24 : Rule := ⟨.encourage, "", none, "机关、企业事业单位、社会团体和个人兴办的体育设施向社会开放"⟩
theorem rule_30e8f663053d_24 (e : Evidence) (c : Claim) :
    review check_30e8f663053d_24 e c = .matchesText ↔ applies check_30e8f663053d_24 e c :=
  matches_iff check_30e8f663053d_24 e c
example : tests check_30e8f663053d_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae1301670727af52145f
原文节选
第十五条（节选）　鼓励、支持志愿者组织、其他社会组织和志愿者开展控制吸烟宣传教育、劝阻违法吸烟行为、监督场所的经营者和管理者开展控制吸烟工作、提供戒烟服务等活动。
鼓励与支持事项
-/
def check_7fbaf7880c02_15 : Rule := ⟨.both, "", none, "志愿者组织、其他社会组织和志愿者开展控制吸烟宣传教育、劝阻违法吸烟行为、监督场所的经营者和管理者开展控制吸烟工作、提供戒烟服务等活动"⟩
theorem rule_7fbaf7880c02_15 (e : Evidence) (c : Claim) :
    review check_7fbaf7880c02_15 e c = .matchesText ↔ applies check_7fbaf7880c02_15 e c :=
  matches_iff check_7fbaf7880c02_15 e c
example : tests check_7fbaf7880c02_15 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecbb722c79
原文节选
第六条（节选）　鼓励和支持在公共汽车客运领域应用先进的科学技术及管理方法；
鼓励与支持事项
-/
def check_817154cf3755_6 : Rule := ⟨.both, "", none, "在公共汽车客运领域应用先进的科学技术及管理方法"⟩
theorem rule_817154cf3755_6 (e : Evidence) (c : Claim) :
    review check_817154cf3755_6 e c = .matchesText ↔ applies check_817154cf3755_6 e c :=
  matches_iff check_817154cf3755_6 e c
example : tests check_817154cf3755_6 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cbef81bf9
原文节选
第五条（节选）　鼓励公民、法人和其他组织捐赠资金用于公园的建设、管理和养护。
鼓励事项
-/
def check_f8c0ebd8656b_5 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织捐赠资金用于公园的建设、管理和养护"⟩
theorem rule_f8c0ebd8656b_5 (e : Evidence) (c : Claim) :
    review check_f8c0ebd8656b_5 e c = .matchesText ↔ applies check_f8c0ebd8656b_5 e c :=
  matches_iff check_f8c0ebd8656b_5 e c
example : tests check_f8c0ebd8656b_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5300475b632c
原文节选
第十八条（节选）　鼓励农村公路沿线村民参与监督。
鼓励事项
-/
def check_70255d153d62_18 : Rule := ⟨.encourage, "", none, "农村公路沿线村民参与监督"⟩
theorem rule_70255d153d62_18 (e : Evidence) (c : Claim) :
    review check_70255d153d62_18 e c = .matchesText ↔ applies check_70255d153d62_18 e c :=
  matches_iff check_70255d153d62_18 e c
example : tests check_70255d153d62_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5300475b632c
原文节选
第三十四条（节选）　鼓励投保农村公路公众责任保险、农村公路灾毁财产保险等。
鼓励事项
-/
def check_70255d153d62_34 : Rule := ⟨.encourage, "", none, "投保农村公路公众责任保险、农村公路灾毁财产保险等"⟩
theorem rule_70255d153d62_34 (e : Evidence) (c : Claim) :
    review check_70255d153d62_34 e c = .matchesText ↔ applies check_70255d153d62_34 e c :=
  matches_iff check_70255d153d62_34 e c
example : tests check_70255d153d62_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900ad00fe280e
原文节选
第十一条（节选）　鼓励和支持企业、社会组织和个人依法开展有利于促进城市国际化的经济、社会、科技、文化等领域的交流合作。
鼓励与支持事项
-/
def check_b7fbb9fe4361_11 : Rule := ⟨.both, "", none, "企业、社会组织和个人依法开展有利于促进城市国际化的经济、社会、科技、文化等领域的交流合作"⟩
theorem rule_b7fbb9fe4361_11 (e : Evidence) (c : Claim) :
    review check_b7fbb9fe4361_11 e c = .matchesText ↔ applies check_b7fbb9fe4361_11 e c :=
  matches_iff check_b7fbb9fe4361_11 e c
example : tests check_b7fbb9fe4361_11 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900ad00fe280e
原文节选
第三十四条（节选）　鼓励和支持建设国际人才创新创业园。
鼓励与支持事项
-/
def check_b7fbb9fe4361_34 : Rule := ⟨.both, "", none, "建设国际人才创新创业园"⟩
theorem rule_b7fbb9fe4361_34 (e : Evidence) (c : Claim) :
    review check_b7fbb9fe4361_34 e c = .matchesText ↔ applies check_b7fbb9fe4361_34 e c :=
  matches_iff check_b7fbb9fe4361_34 e c
example : tests check_b7fbb9fe4361_34 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900ad00fe280e
原文节选
第三十五条（节选）　鼓励和支持开展教育国际交流与合作；
鼓励与支持事项
-/
def check_b7fbb9fe4361_35 : Rule := ⟨.both, "", none, "开展教育国际交流与合作"⟩
theorem rule_b7fbb9fe4361_35 (e : Evidence) (c : Claim) :
    review check_b7fbb9fe4361_35 e c = .matchesText ↔ applies check_b7fbb9fe4361_35 e c :=
  matches_iff check_b7fbb9fe4361_35 e c
example : tests check_b7fbb9fe4361_35 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900ad00fe280e
原文节选
第三十六条（节选）　鼓励本市医院与境外医学院校、医疗机构和医学研究机构合作组建国际医疗机构。
鼓励事项
-/
def check_b7fbb9fe4361_36 : Rule := ⟨.encourage, "", none, "本市医院与境外医学院校、医疗机构和医学研究机构合作组建国际医疗机构"⟩
theorem rule_b7fbb9fe4361_36 (e : Evidence) (c : Claim) :
    review check_b7fbb9fe4361_36 e c = .matchesText ↔ applies check_b7fbb9fe4361_36 e c :=
  matches_iff check_b7fbb9fe4361_36 e c
example : tests check_b7fbb9fe4361_36 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900ad00fe280e
原文节选
第五十七条（节选）　鼓励开展城市国际化探索实践。
鼓励事项
-/
def check_b7fbb9fe4361_57 : Rule := ⟨.encourage, "", none, "开展城市国际化探索实践"⟩
theorem rule_b7fbb9fe4361_57 (e : Evidence) (c : Claim) :
    review check_b7fbb9fe4361_57 e c = .matchesText ↔ applies check_b7fbb9fe4361_57 e c :=
  matches_iff check_b7fbb9fe4361_57 e c
example : tests check_b7fbb9fe4361_57 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市城市地下管线建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bbb20e74b79
原文节选
第六条（节选）　鼓励新技术、新材料、新工艺、新设备在城市地下管线建设管理中的推广应用。
鼓励事项
-/
def check_1173fc86e5ae_6 : Rule := ⟨.encourage, "", none, "新技术、新材料、新工艺、新设备在城市地下管线建设管理中的推广应用"⟩
theorem rule_1173fc86e5ae_6 (e : Evidence) (c : Claim) :
    review check_1173fc86e5ae_6 e c = .matchesText ↔ applies check_1173fc86e5ae_6 e c :=
  matches_iff check_1173fc86e5ae_6 e c
example : tests check_1173fc86e5ae_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f7dc0a9b57ae
原文节选
第八条（节选）　鼓励通过社会捐赠等方式筹集大运河遗产保护资金。
鼓励事项
-/
def check_51c721a75d5f_8 : Rule := ⟨.encourage, "", none, "通过社会捐赠等方式筹集大运河遗产保护资金"⟩
theorem rule_51c721a75d5f_8 (e : Evidence) (c : Claim) :
    review check_51c721a75d5f_8 e c = .matchesText ↔ applies check_51c721a75d5f_8 e c :=
  matches_iff check_51c721a75d5f_8 e c
example : tests check_51c721a75d5f_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe87790705b
原文节选
第四条（节选）　鼓励客运出租汽车行业规模化、集约化发展。
鼓励事项
-/
def check_4aceeae286f2_4 : Rule := ⟨.encourage, "", none, "客运出租汽车行业规模化、集约化发展"⟩
theorem rule_4aceeae286f2_4 (e : Evidence) (c : Claim) :
    review check_4aceeae286f2_4 e c = .matchesText ↔ applies check_4aceeae286f2_4 e c :=
  matches_iff check_4aceeae286f2_4 e c
example : tests check_4aceeae286f2_4 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080817355b387017356f7360906cf
原文节选
第十八条（节选）　鼓励物业服务企业、家政服务企业等为居家老年人提供送餐、上门照护、定期巡访、紧急呼叫等服务。
鼓励事项
-/
def check_c8036594617d_18 : Rule := ⟨.encourage, "", none, "物业服务企业、家政服务企业等为居家老年人提供送餐、上门照护、定期巡访、紧急呼叫等服务"⟩
theorem rule_c8036594617d_18 (e : Evidence) (c : Claim) :
    review check_c8036594617d_18 e c = .matchesText ↔ applies check_c8036594617d_18 e c :=
  matches_iff check_c8036594617d_18 e c
example : tests check_c8036594617d_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080817355b387017356f7360906cf
原文节选
第十九条（节选）　支持养老机构或者居家养老服务机构设置家庭养老床位。
支持事项
-/
def check_c8036594617d_19 : Rule := ⟨.support, "", none, "养老机构或者居家养老服务机构设置家庭养老床位"⟩
theorem rule_c8036594617d_19 (e : Evidence) (c : Claim) :
    review check_c8036594617d_19 e c = .matchesText ↔ applies check_c8036594617d_19 e c :=
  matches_iff check_c8036594617d_19 e c
example : tests check_c8036594617d_19 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080817355b387017356f7360906cf
原文节选
第二十七条（节选）　鼓励有条件的各类医疗机构、医养结合机构通过开展家庭医生签约服务等形式参与家庭病床服务。
鼓励事项
-/
def check_c8036594617d_27 : Rule := ⟨.encourage, "", some "有条件的", "各类医疗机构、医养结合机构通过开展家庭医生签约服务等形式参与家庭病床服务"⟩
theorem rule_c8036594617d_27 (e : Evidence) (c : Claim) :
    review check_c8036594617d_27 e c = .matchesText ↔ applies check_c8036594617d_27 e c :=
  matches_iff check_c8036594617d_27 e c
example : tests check_c8036594617d_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080817355b387017356f7360906cf
原文节选
第三十七条（节选）　本市支持居家养老服务机构规模化、连锁化发展。
支持事项
-/
def check_c8036594617d_37 : Rule := ⟨.support, "本市", none, "居家养老服务机构规模化、连锁化发展"⟩
theorem rule_c8036594617d_37 (e : Evidence) (c : Claim) :
    review check_c8036594617d_37 e c = .matchesText ↔ applies check_c8036594617d_37 e c :=
  matches_iff check_c8036594617d_37 e c
example : tests check_c8036594617d_37 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市市政公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec99982c51
原文节选
第六条（节选）　鼓励跨区域的市政公用设施共享。
鼓励事项
-/
def check_e7856c8760e3_6 : Rule := ⟨.encourage, "", none, "跨区域的市政公用设施共享"⟩
theorem rule_e7856c8760e3_6 (e : Evidence) (c : Claim) :
    review check_e7856c8760e3_6 e c = .matchesText ↔ applies check_e7856c8760e3_6 e c :=
  matches_iff check_e7856c8760e3_6 e c
example : tests check_e7856c8760e3_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964819a2242388
原文节选
第三十三条（节选）　支持科研院校、生产企业研发建筑垃圾资源化利用技术。
支持事项
-/
def check_e93747391600_33 : Rule := ⟨.support, "", none, "科研院校、生产企业研发建筑垃圾资源化利用技术"⟩
theorem rule_e93747391600_33 (e : Evidence) (c : Claim) :
    review check_e93747391600_33 e c = .matchesText ↔ applies check_e93747391600_33 e c :=
  matches_iff check_e93747391600_33 e c
example : tests check_e93747391600_33 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市建设工程消防管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944a91d50c1632
原文节选
第十一条（节选）　鼓励新建住宅的建设单位按户配置家庭消防应急救援箱；
鼓励事项
-/
def check_6c3ca6275f7b_11 : Rule := ⟨.encourage, "", none, "新建住宅的建设单位按户配置家庭消防应急救援箱"⟩
theorem rule_6c3ca6275f7b_11 (e : Evidence) (c : Claim) :
    review check_6c3ca6275f7b_11 e c = .matchesText ↔ applies check_6c3ca6275f7b_11 e c :=
  matches_iff check_6c3ca6275f7b_11 e c
example : tests check_6c3ca6275f7b_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7421b37bf
原文节选
第二十四条（节选）　鼓励自然人、法人和其他组织对志愿服务活动进行捐赠、资助。
鼓励事项
-/
def check_1798c800d825_24 : Rule := ⟨.encourage, "", none, "自然人、法人和其他组织对志愿服务活动进行捐赠、资助"⟩
theorem rule_1798c800d825_24 (e : Evidence) (c : Claim) :
    review check_1798c800d825_24 e c = .matchesText ↔ applies check_1798c800d825_24 e c :=
  matches_iff check_1798c800d825_24 e c
example : tests check_1798c800d825_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市慈善促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ce59ef84453f
原文节选
第八条（节选）　鼓励和支持成立慈善行业组织。
鼓励与支持事项
-/
def check_c8125479719f_8 : Rule := ⟨.both, "", none, "成立慈善行业组织"⟩
theorem rule_c8125479719f_8 (e : Evidence) (c : Claim) :
    review check_c8125479719f_8 e c = .matchesText ↔ applies check_c8125479719f_8 e c :=
  matches_iff check_c8125479719f_8 e c
example : tests check_c8125479719f_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市慈善促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ce59ef84453f
原文节选
第九条（节选）　鼓励自然人、法人和非法人组织依法参与慈善活动、实施慈善捐赠。
鼓励事项
-/
def check_c8125479719f_9 : Rule := ⟨.encourage, "", none, "自然人、法人和非法人组织依法参与慈善活动、实施慈善捐赠"⟩
theorem rule_c8125479719f_9 (e : Evidence) (c : Claim) :
    review check_c8125479719f_9 e c = .matchesText ↔ applies check_c8125479719f_9 e c :=
  matches_iff check_c8125479719f_9 e c
example : tests check_c8125479719f_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市慈善促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ce59ef84453f
原文节选
第十条（节选）　鼓励和支持以货币、实物、房屋、有价证券、股权、知识产权等多种形式设立慈善信托。
鼓励与支持事项
-/
def check_c8125479719f_10 : Rule := ⟨.both, "", none, "以货币、实物、房屋、有价证券、股权、知识产权等多种形式设立慈善信托"⟩
theorem rule_c8125479719f_10 (e : Evidence) (c : Claim) :
    review check_c8125479719f_10 e c = .matchesText ↔ applies check_c8125479719f_10 e c :=
  matches_iff check_c8125479719f_10 e c
example : tests check_c8125479719f_10 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市慈善促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ce59ef84453f
原文节选
第十一条（节选）　鼓励慈善组织和信托公司共同担任受托人。
鼓励事项
-/
def check_c8125479719f_11 : Rule := ⟨.encourage, "", none, "慈善组织和信托公司共同担任受托人"⟩
theorem rule_c8125479719f_11 (e : Evidence) (c : Claim) :
    review check_c8125479719f_11 e c = .matchesText ↔ applies check_c8125479719f_11 e c :=
  matches_iff check_c8125479719f_11 e c
example : tests check_c8125479719f_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市慈善促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ce59ef84453f
原文节选
第十三条（节选）　鼓励有意愿、有能力的自然人、法人和非法人组织通过捐赠财产或者提供志愿服务等方式参与慈善服务场所建设。
鼓励事项
-/
def check_c8125479719f_13 : Rule := ⟨.encourage, "", none, "有意愿、有能力的自然人、法人和非法人组织通过捐赠财产或者提供志愿服务等方式参与慈善服务场所建设"⟩
theorem rule_c8125479719f_13 (e : Evidence) (c : Claim) :
    review check_c8125479719f_13 e c = .matchesText ↔ applies check_c8125479719f_13 e c :=
  matches_iff check_c8125479719f_13 e c
example : tests check_c8125479719f_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市慈善促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ce59ef84453f
原文节选
第十九条（节选）　鼓励慈善组织在经济、教育、科学、文化、卫生、体育、生态环境等领域和赈灾救灾等方面依法依规开展慈善国际交流与合作。
鼓励事项
-/
def check_c8125479719f_19 : Rule := ⟨.encourage, "", none, "慈善组织在经济、教育、科学、文化、卫生、体育、生态环境等领域和赈灾救灾等方面依法依规开展慈善国际交流与合作"⟩
theorem rule_c8125479719f_19 (e : Evidence) (c : Claim) :
    review check_c8125479719f_19 e c = .matchesText ↔ applies check_c8125479719f_19 e c :=
  matches_iff check_c8125479719f_19 e c
example : tests check_c8125479719f_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市数字贸易促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cabed9d319b
原文节选
第九条（节选）　支持数字金融、视觉智能、智慧医疗、智慧物流、在线教育、远程办公等数字服务贸易发展。
支持事项
-/
def check_eb661f87f076_9 : Rule := ⟨.support, "", none, "数字金融、视觉智能、智慧医疗、智慧物流、在线教育、远程办公等数字服务贸易发展"⟩
theorem rule_eb661f87f076_9 (e : Evidence) (c : Claim) :
    review check_eb661f87f076_9 e c = .matchesText ↔ applies check_eb661f87f076_9 e c :=
  matches_iff check_eb661f87f076_9 e c
example : tests check_eb661f87f076_9 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市数字贸易促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cabed9d319b
原文节选
第十四条（节选）　鼓励境内外数字贸易市场主体在本市设立总部或者区域总部、研发中心、数据中心等。
鼓励事项
-/
def check_eb661f87f076_14 : Rule := ⟨.encourage, "", none, "境内外数字贸易市场主体在本市设立总部或者区域总部、研发中心、数据中心等"⟩
theorem rule_eb661f87f076_14 (e : Evidence) (c : Claim) :
    review check_eb661f87f076_14 e c = .matchesText ↔ applies check_eb661f87f076_14 e c :=
  matches_iff check_eb661f87f076_14 e c
example : tests check_eb661f87f076_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市数字贸易促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cabed9d319b
原文节选
第十八条（节选）　鼓励数据交易主体应用区块链、隐私计算等技术探索建立多元化数据流通模式。
鼓励事项
-/
def check_eb661f87f076_18 : Rule := ⟨.encourage, "", none, "数据交易主体应用区块链、隐私计算等技术探索建立多元化数据流通模式"⟩
theorem rule_eb661f87f076_18 (e : Evidence) (c : Claim) :
    review check_eb661f87f076_18 e c = .matchesText ↔ applies check_eb661f87f076_18 e c :=
  matches_iff check_eb661f87f076_18 e c
example : tests check_eb661f87f076_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市数字贸易促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cabed9d319b
原文节选
第十九条（节选）　支持数据经纪、合规认证、安全审计、数据标注、数据保险、数据托管、资产评估等数字贸易领域专业服务机构发展。
支持事项
-/
def check_eb661f87f076_19 : Rule := ⟨.support, "", none, "数据经纪、合规认证、安全审计、数据标注、数据保险、数据托管、资产评估等数字贸易领域专业服务机构发展"⟩
theorem rule_eb661f87f076_19 (e : Evidence) (c : Claim) :
    review check_eb661f87f076_19 e c = .matchesText ↔ applies check_eb661f87f076_19 e c :=
  matches_iff check_eb661f87f076_19 e c
example : tests check_eb661f87f076_19 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市数字贸易促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cabed9d319b
原文节选
第二十三条（节选）　支持国际版权登记机构在本市开展业务。
支持事项
-/
def check_eb661f87f076_23 : Rule := ⟨.support, "", none, "国际版权登记机构在本市开展业务"⟩
theorem rule_eb661f87f076_23 (e : Evidence) (c : Claim) :
    review check_eb661f87f076_23 e c = .matchesText ↔ applies check_eb661f87f076_23 e c :=
  matches_iff check_eb661f87f076_23 e c
example : tests check_eb661f87f076_23 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市数字贸易促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cabed9d319b
原文节选
第三十一条（节选）　鼓励数字贸易市场主体通过并购、设立分支机构或者研发中心等加强与其他国家和地区的合作。
鼓励事项
-/
def check_eb661f87f076_31 : Rule := ⟨.encourage, "", none, "数字贸易市场主体通过并购、设立分支机构或者研发中心等加强与其他国家和地区的合作"⟩
theorem rule_eb661f87f076_31 (e : Evidence) (c : Claim) :
    review check_eb661f87f076_31 e c = .matchesText ↔ applies check_eb661f87f076_31 e c :=
  matches_iff check_eb661f87f076_31 e c
example : tests check_eb661f87f076_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市数字贸易促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cabed9d319b
原文节选
第四十条（节选）　鼓励各类金融机构为数字贸易市场主体提供科技信贷、科技保险、融资担保、融资租赁等创业金融服务。
鼓励事项
-/
def check_eb661f87f076_40 : Rule := ⟨.encourage, "", none, "各类金融机构为数字贸易市场主体提供科技信贷、科技保险、融资担保、融资租赁等创业金融服务"⟩
theorem rule_eb661f87f076_40 (e : Evidence) (c : Claim) :
    review check_eb661f87f076_40 e c = .matchesText ↔ applies check_eb661f87f076_40 e c :=
  matches_iff check_eb661f87f076_40 e c
example : tests check_eb661f87f076_40 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市数据流通交易促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944a53f2c10bf0
原文节选
第十七条（节选）　鼓励探索企业数据授权使用分享收益新模式。
鼓励事项
-/
def check_920313a43a78_17 : Rule := ⟨.encourage, "", none, "探索企业数据授权使用分享收益新模式"⟩
theorem rule_920313a43a78_17 (e : Evidence) (c : Claim) :
    review check_920313a43a78_17 e c = .matchesText ↔ applies check_920313a43a78_17 e c :=
  matches_iff check_920313a43a78_17 e c
example : tests check_920313a43a78_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市数据流通交易促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944a53f2c10bf0
原文节选
第二十条（节选）　鼓励市场主体探索构建数据流通交易技术信任体系。
鼓励事项
-/
def check_920313a43a78_20 : Rule := ⟨.encourage, "", none, "市场主体探索构建数据流通交易技术信任体系"⟩
theorem rule_920313a43a78_20 (e : Evidence) (c : Claim) :
    review check_920313a43a78_20 e c = .matchesText ↔ applies check_920313a43a78_20 e c :=
  matches_iff check_920313a43a78_20 e c
example : tests check_920313a43a78_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市数据流通交易促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944a53f2c10bf0
原文节选
第二十二条（节选）　支持培育为数据交易双方提供数据产品开发、发布、承销和数据资产的合规化、标准化、增值化服务的数据商。
支持事项
-/
def check_920313a43a78_22 : Rule := ⟨.support, "", none, "培育为数据交易双方提供数据产品开发、发布、承销和数据资产的合规化、标准化、增值化服务的数据商"⟩
theorem rule_920313a43a78_22 (e : Evidence) (c : Claim) :
    review check_920313a43a78_22 e c = .matchesText ↔ applies check_920313a43a78_22 e c :=
  matches_iff check_920313a43a78_22 e c
example : tests check_920313a43a78_22 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市数据流通交易促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944a53f2c10bf0
原文节选
第三十条（节选）　支持行业组织、平台企业等举办专业交流活动促进数据要素产业合作。
支持事项
-/
def check_920313a43a78_30 : Rule := ⟨.support, "", none, "行业组织、平台企业等举办专业交流活动促进数据要素产业合作"⟩
theorem rule_920313a43a78_30 (e : Evidence) (c : Claim) :
    review check_920313a43a78_30 e c = .matchesText ↔ applies check_920313a43a78_30 e c :=
  matches_iff check_920313a43a78_30 e c
example : tests check_920313a43a78_30 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市数据流通交易促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944a53f2c10bf0
原文节选
第三十四条（节选）　鼓励行政机关在不危害国家和公共安全、不违背公序良俗的前提下就数据流通交易管理开展探索和改革创新。
鼓励事项
-/
def check_920313a43a78_34 : Rule := ⟨.encourage, "", none, "行政机关在不危害国家和公共安全、不违背公序良俗的前提下就数据流通交易管理开展探索和改革创新"⟩
theorem rule_920313a43a78_34 (e : Evidence) (c : Claim) :
    review check_920313a43a78_34 e c = .matchesText ↔ applies check_920313a43a78_34 e c :=
  matches_iff check_920313a43a78_34 e c
example : tests check_920313a43a78_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5fe61cd32456
原文节选
第十六条（节选）　鼓励自愿对遭遇困难的人以适当方式提供帮助。
鼓励事项
-/
def check_6f77528500ac_16 : Rule := ⟨.encourage, "", none, "自愿对遭遇困难的人以适当方式提供帮助"⟩
theorem rule_6f77528500ac_16 (e : Evidence) (c : Claim) :
    review check_6f77528500ac_16 e c = .matchesText ↔ applies check_6f77528500ac_16 e c :=
  matches_iff check_6f77528500ac_16 e c
example : tests check_6f77528500ac_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd62273e65
原文节选
第十七条（节选）　鼓励旅游经营者开发和培育具有影响力、公众参与性强的特色节庆活动；
鼓励事项
-/
def check_03816d55ea45_17 : Rule := ⟨.encourage, "", none, "旅游经营者开发和培育具有影响力、公众参与性强的特色节庆活动"⟩
theorem rule_03816d55ea45_17 (e : Evidence) (c : Claim) :
    review check_03816d55ea45_17 e c = .matchesText ↔ applies check_03816d55ea45_17 e c :=
  matches_iff check_03816d55ea45_17 e c
example : tests check_03816d55ea45_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd62273e65
原文节选
第十八条（节选）　鼓励旅游经营者开发自驾旅游产品。
鼓励事项
-/
def check_03816d55ea45_18 : Rule := ⟨.encourage, "", none, "旅游经营者开发自驾旅游产品"⟩
theorem rule_03816d55ea45_18 (e : Evidence) (c : Claim) :
    review check_03816d55ea45_18 e c = .matchesText ↔ applies check_03816d55ea45_18 e c :=
  matches_iff check_03816d55ea45_18 e c
example : tests check_03816d55ea45_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd62273e65
原文节选
第二十条（节选）　鼓励金融机构开发旅游信贷产品；
鼓励事项
-/
def check_03816d55ea45_20 : Rule := ⟨.encourage, "", none, "金融机构开发旅游信贷产品"⟩
theorem rule_03816d55ea45_20 (e : Evidence) (c : Claim) :
    review check_03816d55ea45_20 e c = .matchesText ↔ applies check_03816d55ea45_20 e c :=
  matches_iff check_03816d55ea45_20 e c
example : tests check_03816d55ea45_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市机关运行资产管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06a6f348a2e85
原文节选
第十八条（节选）　鼓励有条件的地区通过公物仓统一配置、统一处置机关运行资产。
鼓励事项
-/
def check_12d462e179fe_18 : Rule := ⟨.encourage, "", some "有条件的", "地区通过公物仓统一配置、统一处置机关运行资产"⟩
theorem rule_12d462e179fe_18 (e : Evidence) (c : Claim) :
    review check_12d462e179fe_18 e c = .matchesText ↔ applies check_12d462e179fe_18 e c :=
  matches_iff check_12d462e179fe_18 e c
example : tests check_12d462e179fe_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市机动车驾驶员培训管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06a73d79609c1
原文节选
第十一条（节选）　鼓励机动车驾驶员培训实行计时收费模式。
鼓励事项
-/
def check_fd259e612740_11 : Rule := ⟨.encourage, "", none, "机动车驾驶员培训实行计时收费模式"⟩
theorem rule_fd259e612740_11 (e : Evidence) (c : Claim) :
    review check_fd259e612740_11 e c = .matchesText ↔ applies check_fd259e612740_11 e c :=
  matches_iff check_fd259e612740_11 e c
example : tests check_fd259e612740_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eca1eb2c59
原文节选
第十六条（节选）　鼓励社会组织和个人向综合档案馆寄存或捐赠名人档案资料和实物档案。
鼓励事项
-/
def check_36b6f5904303_16 : Rule := ⟨.encourage, "", none, "社会组织和个人向综合档案馆寄存或捐赠名人档案资料和实物档案"⟩
theorem rule_36b6f5904303_16 (e : Evidence) (c : Claim) :
    review check_36b6f5904303_16 e c = .matchesText ↔ applies check_36b6f5904303_16 e c :=
  matches_iff check_36b6f5904303_16 e c
example : tests check_36b6f5904303_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944a93d2ab1637
原文节选
第五条（节选）　鼓励民用建筑实施屋顶绿化、垂直绿化。
鼓励事项
-/
def check_847d4b1e5572_5 : Rule := ⟨.encourage, "", none, "民用建筑实施屋顶绿化、垂直绿化"⟩
theorem rule_847d4b1e5572_5 (e : Evidence) (c : Claim) :
    review check_847d4b1e5572_5 e c = .matchesText ↔ applies check_847d4b1e5572_5 e c :=
  matches_iff check_847d4b1e5572_5 e c
example : tests check_847d4b1e5572_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944a93d2ab1637
原文节选
第十一条（节选）　鼓励新建民用建筑建设工程优先选用列入推广目录的节能技术、工艺、材料和设备。
鼓励事项
-/
def check_847d4b1e5572_11 : Rule := ⟨.encourage, "", none, "新建民用建筑建设工程优先选用列入推广目录的节能技术、工艺、材料和设备"⟩
theorem rule_847d4b1e5572_11 (e : Evidence) (c : Claim) :
    review check_847d4b1e5572_11 e c = .matchesText ↔ applies check_847d4b1e5572_11 e c :=
  matches_iff check_847d4b1e5572_11 e c
example : tests check_847d4b1e5572_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944a93d2ab1637
原文节选
第二十八条（节选）　鼓励对民用建筑的屋顶、外墙面等部位实施绿化和光伏发电。
鼓励事项
-/
def check_847d4b1e5572_28 : Rule := ⟨.encourage, "", none, "对民用建筑的屋顶、外墙面等部位实施绿化和光伏发电"⟩
theorem rule_847d4b1e5572_28 (e : Evidence) (c : Claim) :
    review check_847d4b1e5572_28 e c = .matchesText ↔ applies check_847d4b1e5572_28 e c :=
  matches_iff check_847d4b1e5572_28 e c
example : tests check_847d4b1e5572_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市水上交通发展与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a13e5cd513254
原文节选
第二十三条（节选）　支持依法开展水上游览观光、休闲娱乐、体育比赛等活动。
支持事项
-/
def check_c5fc6d525c75_23 : Rule := ⟨.support, "", none, "依法开展水上游览观光、休闲娱乐、体育比赛等活动"⟩
theorem rule_c5fc6d525c75_23 (e : Evidence) (c : Claim) :
    review check_c5fc6d525c75_23 e c = .matchesText ↔ applies check_c5fc6d525c75_23 e c :=
  matches_iff check_c5fc6d525c75_23 e c
example : tests check_c5fc6d525c75_23 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市水上交通发展与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a13e5cd513254
原文节选
第二十九条（节选）　支持游艇俱乐部依法使用游艇开展游览观光、休闲娱乐等水上活动。
支持事项
-/
def check_c5fc6d525c75_29 : Rule := ⟨.support, "", none, "游艇俱乐部依法使用游艇开展游览观光、休闲娱乐等水上活动"⟩
theorem rule_c5fc6d525c75_29 (e : Evidence) (c : Claim) :
    review check_c5fc6d525c75_29 e c = .matchesText ↔ applies check_c5fc6d525c75_29 e c :=
  matches_iff check_c5fc6d525c75_29 e c
example : tests check_c5fc6d525c75_29 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市河湖保护治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b32583f613c
原文节选
第三十五条（节选）　鼓励滨水活动参与者参加人身意外伤害保险。
鼓励事项
-/
def check_71edcb100373_35 : Rule := ⟨.encourage, "", none, "滨水活动参与者参加人身意外伤害保险"⟩
theorem rule_71edcb100373_35 (e : Evidence) (c : Claim) :
    review check_71edcb100373_35 e c = .matchesText ↔ applies check_71edcb100373_35 e c :=
  matches_iff check_71edcb100373_35 e c
example : tests check_71edcb100373_35 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市流动人口服务管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fbd40dd3595b
原文节选
第八条（节选）　鼓励社会力量参与流动人口居住登记和服务管理的相关工作。
鼓励事项
-/
def check_d2bfdacd0b66_8 : Rule := ⟨.encourage, "", none, "社会力量参与流动人口居住登记和服务管理的相关工作"⟩
theorem rule_d2bfdacd0b66_8 (e : Evidence) (c : Claim) :
    review check_d2bfdacd0b66_8 e c = .matchesText ↔ applies check_d2bfdacd0b66_8 e c :=
  matches_iff check_d2bfdacd0b66_8 e c
example : tests check_d2bfdacd0b66_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128531d3912bf
原文节选
第九条（节选）　鼓励公民、法人和其他组织对爱国卫生工作进行资助、捐赠。
鼓励事项
-/
def check_e7f66d2f8b24_9 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织对爱国卫生工作进行资助、捐赠"⟩
theorem rule_e7f66d2f8b24_9 (e : Evidence) (c : Claim) :
    review check_e7f66d2f8b24_9 e c = .matchesText ↔ applies check_e7f66d2f8b24_9 e c :=
  matches_iff check_e7f66d2f8b24_9 e c
example : tests check_e7f66d2f8b24_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09
原文节选
第六条（节选）　鼓励通过和解、调解等途径解决物业管理活动纠纷。
鼓励事项
-/
def check_2b7f3803d975_6 : Rule := ⟨.encourage, "", none, "通过和解、调解等途径解决物业管理活动纠纷"⟩
theorem rule_2b7f3803d975_6 (e : Evidence) (c : Claim) :
    review check_2b7f3803d975_6 e c = .matchesText ↔ applies check_2b7f3803d975_6 e c :=
  matches_iff check_2b7f3803d975_6 e c
example : tests check_2b7f3803d975_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09
原文节选
第六十七条（节选）　鼓励通过公开招标方式选聘施工单位实施对共有部分的维修、更新、改造。
鼓励事项
-/
def check_2b7f3803d975_67 : Rule := ⟨.encourage, "", none, "通过公开招标方式选聘施工单位实施对共有部分的维修、更新、改造"⟩
theorem rule_2b7f3803d975_67 (e : Evidence) (c : Claim) :
    review check_2b7f3803d975_67 e c = .matchesText ↔ applies check_2b7f3803d975_67 e c :=
  matches_iff check_2b7f3803d975_67 e c
example : tests check_2b7f3803d975_67 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市环境噪声管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f7df1fa13014
原文节选
第八条（节选）　鼓励、支持研究开发和推广应用低噪声生产经营设施、设备和工艺。
鼓励与支持事项
-/
def check_3c3f403e91cb_8 : Rule := ⟨.both, "", none, "研究开发和推广应用低噪声生产经营设施、设备和工艺"⟩
theorem rule_3c3f403e91cb_8 (e : Evidence) (c : Claim) :
    review check_3c3f403e91cb_8 e c = .matchesText ↔ applies check_3c3f403e91cb_8 e c :=
  matches_iff check_3c3f403e91cb_8 e c
example : tests check_3c3f403e91cb_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市生态文明之都建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e027055609e6
原文节选
第二十六条（节选）　支持建材、纺织化纤、化工等重点行业企业建立原料优化、能源梯级利用、废弃物循环利用、中水回用的绿色微循环。
支持事项
-/
def check_f0b4232fc984_26 : Rule := ⟨.support, "", none, "建材、纺织化纤、化工等重点行业企业建立原料优化、能源梯级利用、废弃物循环利用、中水回用的绿色微循环"⟩
theorem rule_f0b4232fc984_26 (e : Evidence) (c : Claim) :
    review check_f0b4232fc984_26 e c = .matchesText ↔ applies check_f0b4232fc984_26 e c :=
  matches_iff check_f0b4232fc984_26 e c
example : tests check_f0b4232fc984_26 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市生态文明之都建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e027055609e6
原文节选
第五十条（节选）　鼓励采取对口协作、产业转移、人才培训、共建园区、购买生态产品和服务等方式进行生态保护补偿。
鼓励事项
-/
def check_f0b4232fc984_50 : Rule := ⟨.encourage, "", none, "采取对口协作、产业转移、人才培训、共建园区、购买生态产品和服务等方式进行生态保护补偿"⟩
theorem rule_f0b4232fc984_50 (e : Evidence) (c : Claim) :
    review check_f0b4232fc984_50 e c = .matchesText ↔ applies check_f0b4232fc984_50 e c :=
  matches_iff check_f0b4232fc984_50 e c
example : tests check_f0b4232fc984_50 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bb405d84b28
原文节选
第二十八条（节选）　鼓励商场、超市、便利店等经营者或者管理者就地设立便民回收点。
鼓励事项
-/
def check_29d522835563_28 : Rule := ⟨.encourage, "", none, "商场、超市、便利店等经营者或者管理者就地设立便民回收点"⟩
theorem rule_29d522835563_28 (e : Evidence) (c : Claim) :
    review check_29d522835563_28 e c = .matchesText ↔ applies check_29d522835563_28 e c :=
  matches_iff check_29d522835563_28 e c
example : tests check_29d522835563_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bb405d84b28
原文节选
第五十二条（节选）　鼓励社会各界向生活垃圾分类投放、收集、运输和处理事业捐助资金和设施、设备。
鼓励事项
-/
def check_29d522835563_52 : Rule := ⟨.encourage, "", none, "社会各界向生活垃圾分类投放、收集、运输和处理事业捐助资金和设施、设备"⟩
theorem rule_29d522835563_52 (e : Evidence) (c : Claim) :
    review check_29d522835563_52 e c = .matchesText ↔ applies check_29d522835563_52 e c :=
  matches_iff check_29d522835563_52 e c
example : tests check_29d522835563_52 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a62ee6529b8
原文节选
第六条（节选）　鼓励电梯使用单位联合或者单独投保电梯安全责任保险。
鼓励事项
-/
def check_def53be66664_6 : Rule := ⟨.encourage, "", none, "电梯使用单位联合或者单独投保电梯安全责任保险"⟩
theorem rule_def53be66664_6 (e : Evidence) (c : Claim) :
    review check_def53be66664_6 e c = .matchesText ↔ applies check_def53be66664_6 e c :=
  matches_iff check_def53be66664_6 e c
example : tests check_def53be66664_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a7079e03835
原文节选
第三十一条（节选）　鼓励在民商事合同示范文本中将仲裁作为合同争议解决方式的选项。
鼓励事项
-/
def check_903ecd00d8eb_31 : Rule := ⟨.encourage, "", none, "在民商事合同示范文本中将仲裁作为合同争议解决方式的选项"⟩
theorem rule_903ecd00d8eb_31 (e : Evidence) (c : Claim) :
    review check_903ecd00d8eb_31 e c = .matchesText ↔ applies check_903ecd00d8eb_31 e c :=
  matches_iff check_903ecd00d8eb_31 e c
example : tests check_903ecd00d8eb_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a7079e03835
原文节选
第四十二条（节选）　鼓励和支持公道正派、热心调解、群众认可的社会人士、专业人员和有法律工作经历的退休人员担任调解员。
鼓励与支持事项
-/
def check_903ecd00d8eb_42 : Rule := ⟨.both, "", none, "公道正派、热心调解、群众认可的社会人士、专业人员和有法律工作经历的退休人员担任调解员"⟩
theorem rule_903ecd00d8eb_42 (e : Evidence) (c : Claim) :
    review check_903ecd00d8eb_42 e c = .matchesText ↔ applies check_903ecd00d8eb_42 e c :=
  matches_iff check_903ecd00d8eb_42 e c
example : tests check_903ecd00d8eb_42 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448fd99460a8d
原文节选
第三十一条（节选）　鼓励和支持企业、行业组织等开展境外知识产权维权。
鼓励与支持事项
-/
def check_4b9eec68d12d_31 : Rule := ⟨.both, "", none, "企业、行业组织等开展境外知识产权维权"⟩
theorem rule_4b9eec68d12d_31 (e : Evidence) (c : Claim) :
    review check_4b9eec68d12d_31 e c = .matchesText ↔ applies check_4b9eec68d12d_31 e c :=
  matches_iff check_4b9eec68d12d_31 e c
example : tests check_4b9eec68d12d_31 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6a3173707
原文节选
第十二条（节选）　鼓励有条件的企业、行业建立独立的研究开发中心、院士工作站、中间试验基地和产业化基地等各类科学技术成果产业化实验基地和高端人才集聚平台。
鼓励事项
-/
def check_36a13ff6c870_12 : Rule := ⟨.encourage, "", some "有条件的", "企业、行业建立独立的研究开发中心、院士工作站、中间试验基地和产业化基地等各类科学技术成果产业化实验基地和高端人才集聚平台"⟩
theorem rule_36a13ff6c870_12 (e : Evidence) (c : Claim) :
    review check_36a13ff6c870_12 e c = .matchesText ↔ applies check_36a13ff6c870_12 e c :=
  matches_iff check_36a13ff6c870_12 e c
example : tests check_36a13ff6c870_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6a3173707
原文节选
第二十七条（节选）　支持建立多种形式的农村群众性科学技术组织。
支持事项
-/
def check_36a13ff6c870_27 : Rule := ⟨.support, "", none, "建立多种形式的农村群众性科学技术组织"⟩
theorem rule_36a13ff6c870_27 (e : Evidence) (c : Claim) :
    review check_36a13ff6c870_27 e c = .matchesText ↔ applies check_36a13ff6c870_27 e c :=
  matches_iff check_36a13ff6c870_27 e c
example : tests check_36a13ff6c870_27 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市良渚古城遗址世界文化遗产保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdb84f872a15
原文节选
第三十条（节选）　鼓励依托良渚古城遗址遗产资源开展教育教学、研学旅游等活动；
鼓励事项
-/
def check_89cebb83f849_30 : Rule := ⟨.encourage, "", none, "依托良渚古城遗址遗产资源开展教育教学、研学旅游等活动"⟩
theorem rule_89cebb83f849_30 (e : Evidence) (c : Claim) :
    review check_89cebb83f849_30 e c = .matchesText ↔ applies check_89cebb83f849_30 e c :=
  matches_iff check_89cebb83f849_30 e c
example : tests check_89cebb83f849_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市西湖龙井茶保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de13ac6612c47
原文节选
第十六条（节选）　鼓励西湖龙井茶产业与非物质文化遗产以及其他民间技艺、乡风民俗、村落文化、美丽乡村等融合发展。
鼓励事项
-/
def check_102a912afffd_16 : Rule := ⟨.encourage, "", none, "西湖龙井茶产业与非物质文化遗产以及其他民间技艺、乡风民俗、村落文化、美丽乡村等融合发展"⟩
theorem rule_102a912afffd_16 (e : Evidence) (c : Claim) :
    review check_102a912afffd_16 e c = .matchesText ↔ applies check_102a912afffd_16 e c :=
  matches_iff check_102a912afffd_16 e c
example : tests check_102a912afffd_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市西湖龙井茶保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de13ac6612c47
原文节选
第十七条（节选）　鼓励金融机构开发有利于西湖龙井茶产业健康发展的产品和服务；
鼓励事项
-/
def check_102a912afffd_17 : Rule := ⟨.encourage, "", none, "金融机构开发有利于西湖龙井茶产业健康发展的产品和服务"⟩
theorem rule_102a912afffd_17 (e : Evidence) (c : Claim) :
    review check_102a912afffd_17 e c = .matchesText ↔ applies check_102a912afffd_17 e c :=
  matches_iff check_102a912afffd_17 e c
example : tests check_102a912afffd_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市西湖龙井茶保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de13ac6612c47
原文节选
第二十条（节选）　鼓励西湖龙井茶生产者选用龙井群体种。
鼓励事项
-/
def check_102a912afffd_20 : Rule := ⟨.encourage, "", none, "西湖龙井茶生产者选用龙井群体种"⟩
theorem rule_102a912afffd_20 (e : Evidence) (c : Claim) :
    review check_102a912afffd_20 e c = .matchesText ↔ applies check_102a912afffd_20 e c :=
  matches_iff check_102a912afffd_20 e c
example : tests check_102a912afffd_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市西湖龙井茶保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de13ac6612c47
原文节选
第二十六条（节选）　鼓励和支持西湖龙井茶生产经营者开展品牌建设。
鼓励与支持事项
-/
def check_102a912afffd_26 : Rule := ⟨.both, "", none, "西湖龙井茶生产经营者开展品牌建设"⟩
theorem rule_102a912afffd_26 (e : Evidence) (c : Claim) :
    review check_102a912afffd_26 e c = .matchesText ↔ applies check_102a912afffd_26 e c :=
  matches_iff check_102a912afffd_26 e c
example : tests check_102a912afffd_26 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市跨境电子商务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128088e214a88
原文节选
第二十八条（节选）　支持物流企业开展高端智能化服务。
支持事项
-/
def check_1397956036ca_28 : Rule := ⟨.support, "", none, "物流企业开展高端智能化服务"⟩
theorem rule_1397956036ca_28 (e : Evidence) (c : Claim) :
    review check_1397956036ca_28 e c = .matchesText ↔ applies check_1397956036ca_28 e c :=
  matches_iff check_1397956036ca_28 e c
example : tests check_1397956036ca_28 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市跨境电子商务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128088e214a88
原文节选
第二十九条（节选）　支持传统物流仓储企业向配送运营中心和专业化、规模化的第三方跨境物流企业转型升级。
支持事项
-/
def check_1397956036ca_29 : Rule := ⟨.support, "", none, "传统物流仓储企业向配送运营中心和专业化、规模化的第三方跨境物流企业转型升级"⟩
theorem rule_1397956036ca_29 (e : Evidence) (c : Claim) :
    review check_1397956036ca_29 e c = .matchesText ↔ applies check_1397956036ca_29 e c :=
  matches_iff check_1397956036ca_29 e c
example : tests check_1397956036ca_29 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市跨境电子商务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128088e214a88
原文节选
第四十四条（节选）　鼓励跨境电子商务外贸综合服务企业提供融资、通关、物流、退税、外汇等一体化服务。
鼓励事项
-/
def check_1397956036ca_44 : Rule := ⟨.encourage, "", none, "跨境电子商务外贸综合服务企业提供融资、通关、物流、退税、外汇等一体化服务"⟩
theorem rule_1397956036ca_44 (e : Evidence) (c : Claim) :
    review check_1397956036ca_44 e c = .matchesText ↔ applies check_1397956036ca_44 e c :=
  matches_iff check_1397956036ca_44 e c
example : tests check_1397956036ca_44 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdc4f38d332a
原文节选
第十六条（节选）　鼓励非机动车所有人或者管理人投保第三者责任保险、人身伤害保险和财产损失保险。
鼓励事项
-/
def check_77762c64847f_16 : Rule := ⟨.encourage, "", none, "非机动车所有人或者管理人投保第三者责任保险、人身伤害保险和财产损失保险"⟩
theorem rule_77762c64847f_16 (e : Evidence) (c : Claim) :
    review check_77762c64847f_16 e c = .matchesText ↔ applies check_77762c64847f_16 e c :=
  matches_iff check_77762c64847f_16 e c
example : tests check_77762c64847f_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdc4f38d332a
原文节选
第二十七条（节选）　鼓励国家机关、企事业单位、居住区采取错时停车等方式向社会开放其所属的停车场（库）。
鼓励事项
-/
def check_77762c64847f_27 : Rule := ⟨.encourage, "", none, "国家机关、企事业单位、居住区采取错时停车等方式向社会开放其所属的停车场（库）"⟩
theorem rule_77762c64847f_27 (e : Evidence) (c : Claim) :
    review check_77762c64847f_27 e c = .matchesText ↔ applies check_77762c64847f_27 e c :=
  matches_iff check_77762c64847f_27 e c
example : tests check_77762c64847f_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06a7950772ef8
原文节选
第三十一条（节选）　鼓励个人接受急救培训。
鼓励事项
-/
def check_599f0ad5879f_31 : Rule := ⟨.encourage, "", none, "个人接受急救培训"⟩
theorem rule_599f0ad5879f_31 (e : Evidence) (c : Claim) :
    review check_599f0ad5879f_31 e c = .matchesText ↔ applies check_599f0ad5879f_31 e c :=
  matches_iff check_599f0ad5879f_31 e c
example : tests check_599f0ad5879f_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7577f37d3
原文节选
第二十七条（节选）　鼓励和支持公民、法人或其他组织为预防和制止家庭暴力工作提供捐赠。
鼓励与支持事项
-/
def check_2b9df8162897_27 : Rule := ⟨.both, "", none, "公民、法人或其他组织为预防和制止家庭暴力工作提供捐赠"⟩
theorem rule_2b9df8162897_27 (e : Evidence) (c : Claim) :
    review check_2b9df8162897_27 e c = .matchesText ↔ applies check_2b9df8162897_27 e c :=
  matches_iff check_2b9df8162897_27 e c
example : tests check_2b9df8162897_27 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州老字号传承与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905da4968d52bf
原文节选
第十六条（节选）　鼓励杭州老字号市场主体建立传统技艺传承人、技术骨干人员培养制度。
鼓励事项
-/
def check_c161619ed6b6_16 : Rule := ⟨.encourage, "", none, "杭州老字号市场主体建立传统技艺传承人、技术骨干人员培养制度"⟩
theorem rule_c161619ed6b6_16 (e : Evidence) (c : Claim) :
    review check_c161619ed6b6_16 e c = .matchesText ↔ applies check_c161619ed6b6_16 e c :=
  matches_iff check_c161619ed6b6_16 e c
example : tests check_c161619ed6b6_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州西湖文化景观保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6a01e3703
原文节选
第五条（节选）　鼓励通过社会捐赠、国际援助等形式筹集西湖文化景观保护管理资金。
鼓励事项
-/
def check_e0a9b96423fb_5 : Rule := ⟨.encourage, "", none, "通过社会捐赠、国际援助等形式筹集西湖文化景观保护管理资金"⟩
theorem rule_e0a9b96423fb_5 (e : Evidence) (c : Claim) :
    review check_e0a9b96423fb_5 e c = .matchesText ↔ applies check_e0a9b96423fb_5 e c :=
  matches_iff check_e0a9b96423fb_5 e c
example : tests check_e0a9b96423fb_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3bbf078337c0
原文节选
第五条（节选）　支持高新区内的单位和个人依法与境外机构开展经济、技术、人才交流与合作。
支持事项
-/
def check_d85438399aa2_5 : Rule := ⟨.support, "", none, "高新区内的单位和个人依法与境外机构开展经济、技术、人才交流与合作"⟩
theorem rule_d85438399aa2_5 (e : Evidence) (c : Claim) :
    review check_d85438399aa2_5 e c = .matchesText ↔ applies check_d85438399aa2_5 e c :=
  matches_iff check_d85438399aa2_5 e c
example : tests check_d85438399aa2_5 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3bbf078337c0
原文节选
第十八条（节选）　鼓励高等院校、科研院所、新型研发机构的科学技术人员按照国家和省的有关规定到高新区进行离岗创业、在岗创业或者到高新区企业兼职从事科技成果转化活动。
鼓励事项
-/
def check_d85438399aa2_18 : Rule := ⟨.encourage, "", none, "高等院校、科研院所、新型研发机构的科学技术人员按照国家和省的有关规定到高新区进行离岗创业、在岗创业或者到高新区企业兼职从事科技成果转化活动"⟩
theorem rule_d85438399aa2_18 (e : Evidence) (c : Claim) :
    review check_d85438399aa2_18 e c = .matchesText ↔ applies check_d85438399aa2_18 e c :=
  matches_iff check_d85438399aa2_18 e c
example : tests check_d85438399aa2_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《杭州高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3bbf078337c0
原文节选
第三十二条（节选）　支持调解组织、仲裁机构参与知识产权纠纷解决；
支持事项
-/
def check_d85438399aa2_32 : Rule := ⟨.support, "", none, "调解组织、仲裁机构参与知识产权纠纷解决"⟩
theorem rule_d85438399aa2_32 (e : Evidence) (c : Claim) :
    review check_d85438399aa2_32 e c = .matchesText ↔ applies check_d85438399aa2_32 e c :=
  matches_iff check_d85438399aa2_32 e c
example : tests check_d85438399aa2_32 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
