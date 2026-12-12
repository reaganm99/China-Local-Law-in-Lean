import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《潮州市促进茶产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967fae3a6b3ad4
原文节选
第十六条（节选）　鼓励和支持茶叶生产经营主体、印刷包装企业、茶器制作企业、非物质文化遗产传承人、相关传统手工艺大师工作室等参加各类涉茶展示展销活动。
鼓励与支持事项
-/
def check_11821b26a3c3_16 : Rule := ⟨.both, "", none, "茶叶生产经营主体、印刷包装企业、茶器制作企业、非物质文化遗产传承人、相关传统手工艺大师工作室等参加各类涉茶展示展销活动"⟩
theorem rule_11821b26a3c3_16 (e : Evidence) (c : Claim) :
    review check_11821b26a3c3_16 e c = .matchesText ↔ applies check_11821b26a3c3_16 e c :=
  matches_iff check_11821b26a3c3_16 e c
example : tests check_11821b26a3c3_16 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《潮州市促进茶产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967fae3a6b3ad4
原文节选
第十七条（节选）　鼓励引导金融机构开发、创新适合茶产业发展的金融产品和服务。
鼓励事项
-/
def check_11821b26a3c3_17 : Rule := ⟨.encourage, "", none, "引导金融机构开发、创新适合茶产业发展的金融产品和服务"⟩
theorem rule_11821b26a3c3_17 (e : Evidence) (c : Claim) :
    review check_11821b26a3c3_17 e c = .matchesText ↔ applies check_11821b26a3c3_17 e c :=
  matches_iff check_11821b26a3c3_17 e c
example : tests check_11821b26a3c3_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《潮州市促进茶产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967fae3a6b3ad4
原文节选
第二十二条（节选）　鼓励支持茶叶生产经营主体按照高于国家、行业、地方的质量标准生产加工茶叶。
鼓励与支持事项
-/
def check_11821b26a3c3_22 : Rule := ⟨.both, "", none, "茶叶生产经营主体按照高于国家、行业、地方的质量标准生产加工茶叶"⟩
theorem rule_11821b26a3c3_22 (e : Evidence) (c : Claim) :
    review check_11821b26a3c3_22 e c = .matchesText ↔ applies check_11821b26a3c3_22 e c :=
  matches_iff check_11821b26a3c3_22 e c
example : tests check_11821b26a3c3_22 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《潮州市促进茶产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967fae3a6b3ad4
原文节选
第三十五条（节选）　鼓励本市获中华老字号、证明商标、地理标志保护产品专用标志等的商品茶进入国内机场、铁路、酒店、旅游景区、高速公路服务区、连锁超市、市内外电商平台等进行推广、销售。
鼓励事项
-/
def check_11821b26a3c3_35 : Rule := ⟨.encourage, "", none, "本市获中华老字号、证明商标、地理标志保护产品专用标志等的商品茶进入国内机场、铁路、酒店、旅游景区、高速公路服务区、连锁超市、市内外电商平台等进行推广、销售"⟩
theorem rule_11821b26a3c3_35 (e : Evidence) (c : Claim) :
    review check_11821b26a3c3_35 e c = .matchesText ↔ applies check_11821b26a3c3_35 e c :=
  matches_iff check_11821b26a3c3_35 e c
example : tests check_11821b26a3c3_35 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《潮州市凤凰山区域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176930eae9f22eb
原文节选
第二十条（节选）　鼓励、支持单位和个人从事农业投入品废弃物的无害化处理和回收利用。
鼓励与支持事项
-/
def check_fcdadaa00a97_20 : Rule := ⟨.both, "", none, "单位和个人从事农业投入品废弃物的无害化处理和回收利用"⟩
theorem rule_fcdadaa00a97_20 (e : Evidence) (c : Claim) :
    review check_fcdadaa00a97_20 e c = .matchesText ↔ applies check_fcdadaa00a97_20 e c :=
  matches_iff check_fcdadaa00a97_20 e c
example : tests check_fcdadaa00a97_20 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《潮州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21039c7b17ebb
原文节选
第十一条（节选）　鼓励企业事业单位、社会组织和个人通过设立社会基金、捐赠、开展志愿者活动等形式参与历史文化名城的保护。
鼓励事项
-/
def check_c36883064121_11 : Rule := ⟨.encourage, "", none, "企业事业单位、社会组织和个人通过设立社会基金、捐赠、开展志愿者活动等形式参与历史文化名城的保护"⟩
theorem rule_c36883064121_11 (e : Evidence) (c : Claim) :
    review check_c36883064121_11 e c = .matchesText ↔ applies check_c36883064121_11 e c :=
  matches_iff check_c36883064121_11 e c
example : tests check_c36883064121_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《潮州市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde4a8dbb6618
原文节选
第十三条（节选）　鼓励企业和其他组织在同等条件下优先招用有良好志愿服务记录的志愿者。
鼓励事项
-/
def check_5a4520f509c9_13 : Rule := ⟨.encourage, "", none, "企业和其他组织在同等条件下优先招用有良好志愿服务记录的志愿者"⟩
theorem rule_5a4520f509c9_13 (e : Evidence) (c : Claim) :
    review check_5a4520f509c9_13 e c = .matchesText ↔ applies check_5a4520f509c9_13 e c :=
  matches_iff check_5a4520f509c9_13 e c
example : tests check_5a4520f509c9_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《潮州市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde4a8dbb6618
原文节选
第十五条（节选）　鼓励有条件的国家机关、企业事业单位、人民团体、群众团体为志愿者、志愿服务组织和提供志愿服务的其他组织开展志愿服务活动提供场所和其他便利条件。
鼓励事项
-/
def check_5a4520f509c9_15 : Rule := ⟨.encourage, "", some "有条件的", "国家机关、企业事业单位、人民团体、群众团体为志愿者、志愿服务组织和提供志愿服务的其他组织开展志愿服务活动提供场所和其他便利条件"⟩
theorem rule_5a4520f509c9_15 (e : Evidence) (c : Claim) :
    review check_5a4520f509c9_15 e c = .matchesText ↔ applies check_5a4520f509c9_15 e c :=
  matches_iff check_5a4520f509c9_15 e c
example : tests check_5a4520f509c9_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《潮州市文化旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d0de1a674ed
原文节选
第六条（节选）　鼓励具备条件的文化旅游企业通过多种形式和途径筹集资金投资文化旅游产业项目。
鼓励事项
-/
def check_2b4f352f131a_6 : Rule := ⟨.encourage, "", some "具备条件的", "文化旅游企业通过多种形式和途径筹集资金投资文化旅游产业项目"⟩
theorem rule_2b4f352f131a_6 (e : Evidence) (c : Claim) :
    review check_2b4f352f131a_6 e c = .matchesText ↔ applies check_2b4f352f131a_6 e c :=
  matches_iff check_2b4f352f131a_6 e c
example : tests check_2b4f352f131a_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《潮州市文化旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d0de1a674ed
原文节选
第十一条（节选）　鼓励和支持旅游业从业单位、人员依法成立旅游社会团体。
鼓励与支持事项
-/
def check_2b4f352f131a_11 : Rule := ⟨.both, "", none, "旅游业从业单位、人员依法成立旅游社会团体"⟩
theorem rule_2b4f352f131a_11 (e : Evidence) (c : Claim) :
    review check_2b4f352f131a_11 e c = .matchesText ↔ applies check_2b4f352f131a_11 e c :=
  matches_iff check_2b4f352f131a_11 e c
example : tests check_2b4f352f131a_11 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《潮州市文化旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d0de1a674ed
原文节选
第二十条（节选）　支持创意设计、广播影视、出版传媒、工艺美术、动漫游戏等文化产业和旅游产业融合发展；
支持事项
-/
def check_2b4f352f131a_20 : Rule := ⟨.support, "", none, "创意设计、广播影视、出版传媒、工艺美术、动漫游戏等文化产业和旅游产业融合发展"⟩
theorem rule_2b4f352f131a_20 (e : Evidence) (c : Claim) :
    review check_2b4f352f131a_20 e c = .matchesText ↔ applies check_2b4f352f131a_20 e c :=
  matches_iff check_2b4f352f131a_20 e c
example : tests check_2b4f352f131a_20 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《潮州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018556536beb2d7b
原文节选
第三十四条（节选）　鼓励和支持开展文明城市、文明村镇、文明单位、文明社区、文明校园、文明商户、文明小区、文明家庭等群众性精神文明创建活动。
鼓励与支持事项
-/
def check_16a035487d98_34 : Rule := ⟨.both, "", none, "开展文明城市、文明村镇、文明单位、文明社区、文明校园、文明商户、文明小区、文明家庭等群众性精神文明创建活动"⟩
theorem rule_16a035487d98_34 (e : Evidence) (c : Claim) :
    review check_16a035487d98_34 e c = .matchesText ↔ applies check_16a035487d98_34 e c :=
  matches_iff check_16a035487d98_34 e c
example : tests check_16a035487d98_34 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《潮州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018556536beb2d7b
原文节选
第三十五条（节选）　鼓励国家机关、企业事业单位和社会组织对其干部职工、会员的文明行为给予褒扬。
鼓励事项
-/
def check_16a035487d98_35 : Rule := ⟨.encourage, "", none, "国家机关、企业事业单位和社会组织对其干部职工、会员的文明行为给予褒扬"⟩
theorem rule_16a035487d98_35 (e : Evidence) (c : Claim) :
    review check_16a035487d98_35 e c = .matchesText ↔ applies check_16a035487d98_35 e c :=
  matches_iff check_16a035487d98_35 e c
example : tests check_16a035487d98_35 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《潮州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018556536beb2d7b
原文节选
第三十八条（节选）　鼓励国家机关、人民团体、企业事业单位和社会组织为志愿服务活动提供必要的场所和条件。
鼓励事项
-/
def check_16a035487d98_38 : Rule := ⟨.encourage, "", none, "国家机关、人民团体、企业事业单位和社会组织为志愿服务活动提供必要的场所和条件"⟩
theorem rule_16a035487d98_38 (e : Evidence) (c : Claim) :
    review check_16a035487d98_38 e c = .matchesText ↔ applies check_16a035487d98_38 e c :=
  matches_iff check_16a035487d98_38 e c
example : tests check_16a035487d98_38 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《潮州市潮剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e9569dd383537
原文节选
第十八条（节选）　鼓励有条件的潮剧演出团体为职工购买商业保险。
鼓励事项
-/
def check_6261a15caed8_18 : Rule := ⟨.encourage, "", some "有条件的", "潮剧演出团体为职工购买商业保险"⟩
theorem rule_6261a15caed8_18 (e : Evidence) (c : Claim) :
    review check_6261a15caed8_18 e c = .matchesText ↔ applies check_6261a15caed8_18 e c :=
  matches_iff check_6261a15caed8_18 e c
example : tests check_6261a15caed8_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《潮州市潮剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e9569dd383537
原文节选
第十九条（节选）　支持高等院校、职业技术院校开设潮剧专业和开展潮剧教育培训。
支持事项
-/
def check_6261a15caed8_19 : Rule := ⟨.support, "", none, "高等院校、职业技术院校开设潮剧专业和开展潮剧教育培训"⟩
theorem rule_6261a15caed8_19 (e : Evidence) (c : Claim) :
    review check_6261a15caed8_19 e c = .matchesText ↔ applies check_6261a15caed8_19 e c :=
  matches_iff check_6261a15caed8_19 e c
example : tests check_6261a15caed8_19 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《潮州市潮州菜传承与产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f95b17e60695
原文节选
第十条（节选）　支持高等学校、职业学校（含技工学校）加强潮州菜烹饪、预制菜生产、经营管理、市场营销、电子商务、餐饮服务、物流配送等多专业融合发展的学科建设。
支持事项
-/
def check_1958b54b07d0_10 : Rule := ⟨.support, "", none, "高等学校、职业学校（含技工学校）加强潮州菜烹饪、预制菜生产、经营管理、市场营销、电子商务、餐饮服务、物流配送等多专业融合发展的学科建设"⟩
theorem rule_1958b54b07d0_10 (e : Evidence) (c : Claim) :
    review check_1958b54b07d0_10 e c = .matchesText ↔ applies check_1958b54b07d0_10 e c :=
  matches_iff check_1958b54b07d0_10 e c
example : tests check_1958b54b07d0_10 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《潮州市畲族文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017979e0bd823b02
原文节选
第十条（节选）　鼓励和支持学术、艺术团体和个人从事畲族文化的研究和艺术创作。
鼓励与支持事项
-/
def check_87f4c2b0d161_10 : Rule := ⟨.both, "", none, "学术、艺术团体和个人从事畲族文化的研究和艺术创作"⟩
theorem rule_87f4c2b0d161_10 (e : Evidence) (c : Claim) :
    review check_87f4c2b0d161_10 e c = .matchesText ↔ applies check_87f4c2b0d161_10 e c :=
  matches_iff check_87f4c2b0d161_10 e c
example : tests check_87f4c2b0d161_10 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《潮州市畲族文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017979e0bd823b02
原文节选
第十五条（节选）　鼓励公民、法人和其他组织向文化主管部门或民族事务主管部门提供畲族文化资源信息。
鼓励事项
-/
def check_87f4c2b0d161_15 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织向文化主管部门或民族事务主管部门提供畲族文化资源信息"⟩
theorem rule_87f4c2b0d161_15 (e : Evidence) (c : Claim) :
    review check_87f4c2b0d161_15 e c = .matchesText ↔ applies check_87f4c2b0d161_15 e c :=
  matches_iff check_87f4c2b0d161_15 e c
example : tests check_87f4c2b0d161_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《潮州市畲族文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017979e0bd823b02
原文节选
第十九条（节选）　鼓励和支持列入畲族文化保护名录的建筑、文化生态区域申报历史建筑或传统文化村落。
鼓励与支持事项
-/
def check_87f4c2b0d161_19 : Rule := ⟨.both, "", none, "列入畲族文化保护名录的建筑、文化生态区域申报历史建筑或传统文化村落"⟩
theorem rule_87f4c2b0d161_19 (e : Evidence) (c : Claim) :
    review check_87f4c2b0d161_19 e c = .matchesText ↔ applies check_87f4c2b0d161_19 e c :=
  matches_iff check_87f4c2b0d161_19 e c
example : tests check_87f4c2b0d161_19 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《潮州市畲族文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017979e0bd823b02
原文节选
第二十三条（节选）　鼓励热心畲族文化的群众参与畲族语言、畲歌的传承、教学工作。
鼓励事项
-/
def check_87f4c2b0d161_23 : Rule := ⟨.encourage, "", none, "热心畲族文化的群众参与畲族语言、畲歌的传承、教学工作"⟩
theorem rule_87f4c2b0d161_23 (e : Evidence) (c : Claim) :
    review check_87f4c2b0d161_23 e c = .matchesText ↔ applies check_87f4c2b0d161_23 e c :=
  matches_iff check_87f4c2b0d161_23 e c
example : tests check_87f4c2b0d161_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《潮州市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e958986fe36b8
原文节选
第三十四条（节选）　鼓励社会各界开展与红色文化资源有关的理论研究、学术交流以及文化创意产品的研究开发。
鼓励事项
-/
def check_c27a8ab3f674_34 : Rule := ⟨.encourage, "", none, "社会各界开展与红色文化资源有关的理论研究、学术交流以及文化创意产品的研究开发"⟩
theorem rule_c27a8ab3f674_34 (e : Evidence) (c : Claim) :
    review check_c27a8ab3f674_34 e c = .matchesText ↔ applies check_c27a8ab3f674_34 e c :=
  matches_iff check_c27a8ab3f674_34 e c
example : tests check_c27a8ab3f674_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
