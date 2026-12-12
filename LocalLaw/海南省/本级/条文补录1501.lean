import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《海南国际旅游岛建设发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff603d409e
原文节选
第十九条（节选）　鼓励发展邮轮游艇产业。
鼓励事项
-/
def check_9227e2f3ffe9_19 : Rule := ⟨.encourage, "", none, "发展邮轮游艇产业"⟩
theorem rule_9227e2f3ffe9_19 (e : Evidence) (c : Claim) :
    review check_9227e2f3ffe9_19 e c = .matchesText ↔ applies check_9227e2f3ffe9_19 e c :=
  matches_iff check_9227e2f3ffe9_19 e c
example : tests check_9227e2f3ffe9_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海南国际旅游岛建设发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff603d409e
原文节选
第二十条（节选）　鼓励发展各类文化产业。
鼓励事项
-/
def check_9227e2f3ffe9_20 : Rule := ⟨.encourage, "", none, "发展各类文化产业"⟩
theorem rule_9227e2f3ffe9_20 (e : Evidence) (c : Claim) :
    review check_9227e2f3ffe9_20 e c = .matchesText ↔ applies check_9227e2f3ffe9_20 e c :=
  matches_iff check_9227e2f3ffe9_20 e c
example : tests check_9227e2f3ffe9_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海南国际旅游岛建设发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff603d409e
原文节选
第二十一条（节选）　鼓励发展体育健身业。
鼓励事项
-/
def check_9227e2f3ffe9_21 : Rule := ⟨.encourage, "", none, "发展体育健身业"⟩
theorem rule_9227e2f3ffe9_21 (e : Evidence) (c : Claim) :
    review check_9227e2f3ffe9_21 e c = .matchesText ↔ applies check_9227e2f3ffe9_21 e c :=
  matches_iff check_9227e2f3ffe9_21 e c
example : tests check_9227e2f3ffe9_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海南国际旅游岛建设发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff603d409e
原文节选
第二十三条（节选）　鼓励国内外航运公司的船舶挂靠本省港口；
鼓励事项
-/
def check_9227e2f3ffe9_23 : Rule := ⟨.encourage, "", none, "国内外航运公司的船舶挂靠本省港口"⟩
theorem rule_9227e2f3ffe9_23 (e : Evidence) (c : Claim) :
    review check_9227e2f3ffe9_23 e c = .matchesText ↔ applies check_9227e2f3ffe9_23 e c :=
  matches_iff check_9227e2f3ffe9_23 e c
example : tests check_9227e2f3ffe9_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海南国际旅游岛建设发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff603d409e
原文节选
第二十六条（节选）　鼓励发展热带现代特色农业；
鼓励事项
-/
def check_9227e2f3ffe9_26 : Rule := ⟨.encourage, "", none, "发展热带现代特色农业"⟩
theorem rule_9227e2f3ffe9_26 (e : Evidence) (c : Claim) :
    review check_9227e2f3ffe9_26 e c = .matchesText ↔ applies check_9227e2f3ffe9_26 e c :=
  matches_iff check_9227e2f3ffe9_26 e c
example : tests check_9227e2f3ffe9_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海南热带雨林国家公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c46d9a78b6aa6
原文节选
第三十二条（节选）　支持发展海南热带雨林国家公园林业碳汇。
支持事项
-/
def check_498efbd5e64d_32 : Rule := ⟨.support, "", none, "发展海南热带雨林国家公园林业碳汇"⟩
theorem rule_498efbd5e64d_32 (e : Evidence) (c : Claim) :
    review check_498efbd5e64d_32 e c = .matchesText ↔ applies check_498efbd5e64d_32 e c :=
  matches_iff check_498efbd5e64d_32 e c
example : tests check_498efbd5e64d_32 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海南热带雨林国家公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c46d9a78b6aa6
原文节选
第三十九条（节选）　鼓励企业事业单位、社会组织和个人等社会力量通过捐赠、资助等方式参与海南热带雨林国家公园的建设和保护。
鼓励事项
-/
def check_498efbd5e64d_39 : Rule := ⟨.encourage, "", none, "企业事业单位、社会组织和个人等社会力量通过捐赠、资助等方式参与海南热带雨林国家公园的建设和保护"⟩
theorem rule_498efbd5e64d_39 (e : Evidence) (c : Claim) :
    review check_498efbd5e64d_39 e c = .matchesText ↔ applies check_498efbd5e64d_39 e c :=
  matches_iff check_498efbd5e64d_39 e c
example : tests check_498efbd5e64d_39 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海南省万泉河流域生态环境保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162b7de50fe37d1
原文节选
第十七条（节选）　鼓励、支持公民、法人和其他组织投资经营城镇污水、垃圾集中处理设施等环境保护项目。
鼓励与支持事项
-/
def check_d858a1088755_17 : Rule := ⟨.both, "", none, "公民、法人和其他组织投资经营城镇污水、垃圾集中处理设施等环境保护项目"⟩
theorem rule_d858a1088755_17 (e : Evidence) (c : Claim) :
    review check_d858a1088755_17 e c = .matchesText ↔ applies check_d858a1088755_17 e c :=
  matches_iff check_d858a1088755_17 e c
example : tests check_d858a1088755_17 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海南省东坡文化保护发展规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb519470a6cc8
原文节选
第六条（节选）　鼓励社会力量通过投资、捐赠、资助、传播、志愿服务等方式参与东坡文化保护发展工作。
鼓励事项
-/
def check_bdd693a2f082_6 : Rule := ⟨.encourage, "", none, "社会力量通过投资、捐赠、资助、传播、志愿服务等方式参与东坡文化保护发展工作"⟩
theorem rule_bdd693a2f082_6 (e : Evidence) (c : Claim) :
    review check_bdd693a2f082_6 e c = .matchesText ↔ applies check_bdd693a2f082_6 e c :=
  matches_iff check_bdd693a2f082_6 e c
example : tests check_bdd693a2f082_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海南省东坡文化保护发展规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb519470a6cc8
原文节选
第八条（节选）　鼓励设立和发展东坡文化相关行业组织。
鼓励事项
-/
def check_bdd693a2f082_8 : Rule := ⟨.encourage, "", none, "设立和发展东坡文化相关行业组织"⟩
theorem rule_bdd693a2f082_8 (e : Evidence) (c : Claim) :
    review check_bdd693a2f082_8 e c = .matchesText ↔ applies check_bdd693a2f082_8 e c :=
  matches_iff check_bdd693a2f082_8 e c
example : tests check_bdd693a2f082_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海南省东坡文化保护发展规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb519470a6cc8
原文节选
第十九条（节选）　鼓励各级各类学校开展东坡文化研学实践教育、社会实践等活动。
鼓励事项
-/
def check_bdd693a2f082_19 : Rule := ⟨.encourage, "", none, "各级各类学校开展东坡文化研学实践教育、社会实践等活动"⟩
theorem rule_bdd693a2f082_19 (e : Evidence) (c : Claim) :
    review check_bdd693a2f082_19 e c = .matchesText ↔ applies check_bdd693a2f082_19 e c :=
  matches_iff check_bdd693a2f082_19 e c
example : tests check_bdd693a2f082_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海南省企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018272b5cc045921
原文节选
第二十条（节选）　鼓励和支持对侵害企业和企业经营者合法权益的行为进行社会监督。
鼓励与支持事项
-/
def check_a1b660aa61e4_20 : Rule := ⟨.both, "", none, "对侵害企业和企业经营者合法权益的行为进行社会监督"⟩
theorem rule_a1b660aa61e4_20 (e : Evidence) (c : Claim) :
    review check_a1b660aa61e4_20 e c = .matchesText ↔ applies check_a1b660aa61e4_20 e c :=
  matches_iff check_a1b660aa61e4_20 e c
example : tests check_a1b660aa61e4_20 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海南省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01976305225200ce
原文节选
第二十四条（节选）　鼓励党政机关、学校、医院、国有企业、园区、国家公园、街道（乡镇）等单位吸纳具有一定工作年限、表现优秀的辅警到内部安全保卫、安全检查、社区管理等岗位就业。
鼓励事项
-/
def check_1f63e24732fc_24 : Rule := ⟨.encourage, "", none, "党政机关、学校、医院、国有企业、园区、国家公园、街道（乡镇）等单位吸纳具有一定工作年限、表现优秀的辅警到内部安全保卫、安全检查、社区管理等岗位就业"⟩
theorem rule_1f63e24732fc_24 (e : Evidence) (c : Claim) :
    review check_1f63e24732fc_24 e c = .matchesText ↔ applies check_1f63e24732fc_24 e c :=
  matches_iff check_1f63e24732fc_24 e c
example : tests check_1f63e24732fc_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海南省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188ad596aad2f9f
原文节选
第十七条（节选）　支持农村特困供养服务机构对村级邻里互助点和居家养老家庭提供养老服务指导。
支持事项
-/
def check_0fd56186d8c8_17 : Rule := ⟨.support, "", none, "农村特困供养服务机构对村级邻里互助点和居家养老家庭提供养老服务指导"⟩
theorem rule_0fd56186d8c8_17 (e : Evidence) (c : Claim) :
    review check_0fd56186d8c8_17 e c = .matchesText ↔ applies check_0fd56186d8c8_17 e c :=
  matches_iff check_0fd56186d8c8_17 e c
example : tests check_0fd56186d8c8_17 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海南省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188ad596aad2f9f
原文节选
第十九条（节选）　鼓励探索相关机构养老床位和医疗床位按需规范转换机制。
鼓励事项
-/
def check_0fd56186d8c8_19 : Rule := ⟨.encourage, "", none, "探索相关机构养老床位和医疗床位按需规范转换机制"⟩
theorem rule_0fd56186d8c8_19 (e : Evidence) (c : Claim) :
    review check_0fd56186d8c8_19 e c = .matchesText ↔ applies check_0fd56186d8c8_19 e c :=
  matches_iff check_0fd56186d8c8_19 e c
example : tests check_0fd56186d8c8_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海南省养老机构管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb20473c0b
原文节选
第七条（节选）　鼓励和支持社会力量举办养老机构或者通过委托管理等方式运营公有产权的养老机构。
鼓励与支持事项
-/
def check_0d894aa28dd8_7 : Rule := ⟨.both, "", none, "社会力量举办养老机构或者通过委托管理等方式运营公有产权的养老机构"⟩
theorem rule_0d894aa28dd8_7 (e : Evidence) (c : Claim) :
    review check_0d894aa28dd8_7 e c = .matchesText ↔ applies check_0d894aa28dd8_7 e c :=
  matches_iff check_0d894aa28dd8_7 e c
example : tests check_0d894aa28dd8_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海南省养老机构管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb20473c0b
原文节选
第十七条（节选）　鼓励养老机构上门为居家老年人提供助餐、助浴、助洁、助医等定制服务。
鼓励事项
-/
def check_0d894aa28dd8_17 : Rule := ⟨.encourage, "", none, "养老机构上门为居家老年人提供助餐、助浴、助洁、助医等定制服务"⟩
theorem rule_0d894aa28dd8_17 (e : Evidence) (c : Claim) :
    review check_0d894aa28dd8_17 e c = .matchesText ↔ applies check_0d894aa28dd8_17 e c :=
  matches_iff check_0d894aa28dd8_17 e c
example : tests check_0d894aa28dd8_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海南省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301764b9ba21e6ccb
原文节选
第二十七条（节选）　鼓励和支持华侨以个人、企业或者其他经济组织的名义在本省投资创业。
鼓励与支持事项
-/
def check_ce186ae79d0c_27 : Rule := ⟨.both, "", none, "华侨以个人、企业或者其他经济组织的名义在本省投资创业"⟩
theorem rule_ce186ae79d0c_27 (e : Evidence) (c : Claim) :
    review check_ce186ae79d0c_27 e c = .matchesText ↔ applies check_ce186ae79d0c_27 e c :=
  matches_iff check_ce186ae79d0c_27 e c
example : tests check_ce186ae79d0c_27 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海南省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301764b9ba21e6ccb
原文节选
第三十一条（节选）　鼓励华侨及其投资的企业或者其他经济组织开展专利申请、商标注册和著作权登记等活动。
鼓励事项
-/
def check_ce186ae79d0c_31 : Rule := ⟨.encourage, "", none, "华侨及其投资的企业或者其他经济组织开展专利申请、商标注册和著作权登记等活动"⟩
theorem rule_ce186ae79d0c_31 (e : Evidence) (c : Claim) :
    review check_ce186ae79d0c_31 e c = .matchesText ↔ applies check_ce186ae79d0c_31 e c :=
  matches_iff check_ce186ae79d0c_31 e c
example : tests check_ce186ae79d0c_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海南省南渡江生态环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccc10a1385ff4
原文节选
第十条（节选）　鼓励、支持公民、法人和其他组织投资经营城镇污水、垃圾集中处理设施等环境污染治理和生态保护项目。
鼓励与支持事项
-/
def check_85a1932dad39_10 : Rule := ⟨.both, "", none, "公民、法人和其他组织投资经营城镇污水、垃圾集中处理设施等环境污染治理和生态保护项目"⟩
theorem rule_85a1932dad39_10 (e : Evidence) (c : Claim) :
    review check_85a1932dad39_10 e c = .matchesText ↔ applies check_85a1932dad39_10 e c :=
  matches_iff check_85a1932dad39_10 e c
example : tests check_85a1932dad39_10 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海南省地方志工作规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d412e4db7
原文节选
第二十条（节选）　鼓励组织编纂有助于经济社会发展的部门志、专业志以及乡镇（街道）志、村志等志书、年鉴或者其他地情文献。
鼓励事项
-/
def check_2cb58eb95cb1_20 : Rule := ⟨.encourage, "", none, "组织编纂有助于经济社会发展的部门志、专业志以及乡镇（街道）志、村志等志书、年鉴或者其他地情文献"⟩
theorem rule_2cb58eb95cb1_20 (e : Evidence) (c : Claim) :
    review check_2cb58eb95cb1_20 e c = .matchesText ↔ applies check_2cb58eb95cb1_20 e c :=
  matches_iff check_2cb58eb95cb1_20 e c
example : tests check_2cb58eb95cb1_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海南省城乡供水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f8d37081454d
原文节选
第九条（节选）　鼓励新建居民住宅预留高品质饮用水输送和处理设施空间。
鼓励事项
-/
def check_f50b929bac03_9 : Rule := ⟨.encourage, "", none, "新建居民住宅预留高品质饮用水输送和处理设施空间"⟩
theorem rule_f50b929bac03_9 (e : Evidence) (c : Claim) :
    review check_f50b929bac03_9 e c = .matchesText ↔ applies check_f50b929bac03_9 e c :=
  matches_iff check_f50b929bac03_9 e c
example : tests check_f50b929bac03_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海南省城镇从业人员基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101800322ee0f7598
原文节选
第五十五条（节选）　鼓励用人单位为其职工建立企业补充医疗保险。
鼓励事项
-/
def check_42f4603e0bfc_55 : Rule := ⟨.encourage, "", none, "用人单位为其职工建立企业补充医疗保险"⟩
theorem rule_42f4603e0bfc_55 (e : Evidence) (c : Claim) :
    review check_42f4603e0bfc_55 e c = .matchesText ↔ applies check_42f4603e0bfc_55 e c :=
  matches_iff check_42f4603e0bfc_55 e c
example : tests check_42f4603e0bfc_55 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海南省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017330f6deb00ba9
原文节选
第四条（节选）　鼓励和支持公道正派、群众认可的社会人士和其他社会力量依法参与化解纠纷。
鼓励与支持事项
-/
def check_efdd6ec6e3bf_4 : Rule := ⟨.both, "", none, "公道正派、群众认可的社会人士和其他社会力量依法参与化解纠纷"⟩
theorem rule_efdd6ec6e3bf_4 (e : Evidence) (c : Claim) :
    review check_efdd6ec6e3bf_4 e c = .matchesText ↔ applies check_efdd6ec6e3bf_4 e c :=
  matches_iff check_efdd6ec6e3bf_4 e c
example : tests check_efdd6ec6e3bf_4 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海南省大数据开发应用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd8bb2b814a5e
原文节选
第三十四条（节选）　鼓励公民、法人和其他组织利用国内外大数据资源创新大数据产品、技术和服务。
鼓励事项
-/
def check_9693e8ff41f2_34 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织利用国内外大数据资源创新大数据产品、技术和服务"⟩
theorem rule_9693e8ff41f2_34 (e : Evidence) (c : Claim) :
    review check_9693e8ff41f2_34 e c = .matchesText ↔ applies check_9693e8ff41f2_34 e c :=
  matches_iff check_9693e8ff41f2_34 e c
example : tests check_9693e8ff41f2_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海南省大数据开发应用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd8bb2b814a5e
原文节选
第三十五条（节选）　鼓励、支持符合条件的大数据企业依法进入资本市场融资。
鼓励与支持事项
-/
def check_9693e8ff41f2_35 : Rule := ⟨.both, "", some "符合条件的", "大数据企业依法进入资本市场融资"⟩
theorem rule_9693e8ff41f2_35 (e : Evidence) (c : Claim) :
    review check_9693e8ff41f2_35 e c = .matchesText ↔ applies check_9693e8ff41f2_35 e c :=
  matches_iff check_9693e8ff41f2_35 e c
example : tests check_9693e8ff41f2_35 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海南省大数据开发应用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd8bb2b814a5e
原文节选
第三十七条（节选）　鼓励引进国际和国家级大数据科研机构在本省设立研发中心。
鼓励事项
-/
def check_9693e8ff41f2_37 : Rule := ⟨.encourage, "", none, "引进国际和国家级大数据科研机构在本省设立研发中心"⟩
theorem rule_9693e8ff41f2_37 (e : Evidence) (c : Claim) :
    review check_9693e8ff41f2_37 e c = .matchesText ↔ applies check_9693e8ff41f2_37 e c :=
  matches_iff check_9693e8ff41f2_37 e c
example : tests check_9693e8ff41f2_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1348f1acd7c96
原文节选
第十九条（节选）　鼓励生产、进口、销售、使用低毒、低挥发性有机物含量的原辅材料和产品。
鼓励事项
-/
def check_2d7c3fc23df0_19 : Rule := ⟨.encourage, "", none, "生产、进口、销售、使用低毒、低挥发性有机物含量的原辅材料和产品"⟩
theorem rule_2d7c3fc23df0_19 (e : Evidence) (c : Claim) :
    review check_2d7c3fc23df0_19 e c = .matchesText ↔ applies check_2d7c3fc23df0_19 e c :=
  matches_iff check_2d7c3fc23df0_19 e c
example : tests check_2d7c3fc23df0_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海南省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601733305bd130fd9
原文节选
第五条（节选）　鼓励、支持组织和个人通过捐助、志愿服务、开展法律咨询、心理辅导等方式参与反家庭暴力工作。
鼓励与支持事项
-/
def check_e7f397a13336_5 : Rule := ⟨.both, "", none, "组织和个人通过捐助、志愿服务、开展法律咨询、心理辅导等方式参与反家庭暴力工作"⟩
theorem rule_e7f397a13336_5 (e : Evidence) (c : Claim) :
    review check_e7f397a13336_5 e c = .matchesText ↔ applies check_e7f397a13336_5 e c :=
  matches_iff check_e7f397a13336_5 e c
example : tests check_e7f397a13336_5 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海南省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f973553a2b
原文节选
第五条（节选）　鼓励公民、法人和其他组织参加推广普通话、推行规范汉字的宣传活动。
鼓励事项
-/
def check_93a2bf78f879_5 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织参加推广普通话、推行规范汉字的宣传活动"⟩
theorem rule_93a2bf78f879_5 (e : Evidence) (c : Claim) :
    review check_93a2bf78f879_5 e c = .matchesText ↔ applies check_93a2bf78f879_5 e c :=
  matches_iff check_93a2bf78f879_5 e c
example : tests check_93a2bf78f879_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海南省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f973553a2b
原文节选
第六条（节选）　鼓励少数民族学习和使用国家通用语言文字。
鼓励事项
-/
def check_93a2bf78f879_6 : Rule := ⟨.encourage, "", none, "少数民族学习和使用国家通用语言文字"⟩
theorem rule_93a2bf78f879_6 (e : Evidence) (c : Claim) :
    review check_93a2bf78f879_6 e c = .matchesText ↔ applies check_93a2bf78f879_6 e c :=
  matches_iff check_93a2bf78f879_6 e c
example : tests check_93a2bf78f879_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海南省实施《中华人民共和国家庭教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032f9cafb2c43
原文节选
第十六条（节选）　鼓励企业事业单位、社会组织及个人依法开展公益性家庭教育服务活动。
鼓励事项
-/
def check_99cf8c9b3150_16 : Rule := ⟨.encourage, "", none, "企业事业单位、社会组织及个人依法开展公益性家庭教育服务活动"⟩
theorem rule_99cf8c9b3150_16 (e : Evidence) (c : Claim) :
    review check_99cf8c9b3150_16 e c = .matchesText ↔ applies check_99cf8c9b3150_16 e c :=
  matches_iff check_99cf8c9b3150_16 e c
example : tests check_99cf8c9b3150_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海南省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869fc07288e
原文节选
第二十六条（节选）　鼓励社会组织或者个人向依法设立的奖励教师基金组织捐助资金或者在学校建立奖教基金。
鼓励事项
-/
def check_bc78baa2e6bb_26 : Rule := ⟨.encourage, "", none, "社会组织或者个人向依法设立的奖励教师基金组织捐助资金或者在学校建立奖教基金"⟩
theorem rule_bc78baa2e6bb_26 (e : Evidence) (c : Claim) :
    review check_bc78baa2e6bb_26 e c = .matchesText ↔ applies check_bc78baa2e6bb_26 e c :=
  matches_iff check_bc78baa2e6bb_26 e c
example : tests check_bc78baa2e6bb_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海南省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffbc6740f7
原文节选
第二十六条（节选）　鼓励企业事业单位专业技术人员、特殊技能人员担任职业教育机构的兼职教师或实习指导教师。
鼓励事项
-/
def check_467d15cffff0_26 : Rule := ⟨.encourage, "", none, "企业事业单位专业技术人员、特殊技能人员担任职业教育机构的兼职教师或实习指导教师"⟩
theorem rule_467d15cffff0_26 (e : Evidence) (c : Claim) :
    review check_467d15cffff0_26 e c = .matchesText ↔ applies check_467d15cffff0_26 e c :=
  matches_iff check_467d15cffff0_26 e c
example : tests check_467d15cffff0_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海南省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffbc6740f7
原文节选
第三十三条（节选）　鼓励社会力量及境外组织和个人对本省职业教育捐资助学。
鼓励事项
-/
def check_467d15cffff0_33 : Rule := ⟨.encourage, "", none, "社会力量及境外组织和个人对本省职业教育捐资助学"⟩
theorem rule_467d15cffff0_33 (e : Evidence) (c : Claim) :
    review check_467d15cffff0_33 e c = .matchesText ↔ applies check_467d15cffff0_33 e c :=
  matches_iff check_467d15cffff0_33 e c
example : tests check_467d15cffff0_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44a5f3461
原文节选
第二十四条（节选）　鼓励社会投资建设公共停车场（库）。
鼓励事项
-/
def check_e83476478a4d_24 : Rule := ⟨.encourage, "", none, "社会投资建设公共停车场（库）"⟩
theorem rule_e83476478a4d_24 (e : Evidence) (c : Claim) :
    review check_e83476478a4d_24 e c = .matchesText ↔ applies check_e83476478a4d_24 e c :=
  matches_iff check_e83476478a4d_24 e c
example : tests check_e83476478a4d_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海南省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756987c28c3ab2
原文节选
第二十条（节选）　鼓励和支持公民依法参加扶贫、济困、助学、助医、赈灾等慈善公益活动。
鼓励与支持事项
-/
def check_d75aef215379_20 : Rule := ⟨.both, "", none, "公民依法参加扶贫、济困、助学、助医、赈灾等慈善公益活动"⟩
theorem rule_d75aef215379_20 (e : Evidence) (c : Claim) :
    review check_d75aef215379_20 e c = .matchesText ↔ applies check_d75aef215379_20 e c :=
  matches_iff check_d75aef215379_20 e c
example : tests check_d75aef215379_20 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海南省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756987c28c3ab2
原文节选
第二十一条（节选）　支持红十字会、急救中心及专业人员依法开展公众急救知识、急救技能普及培训。
支持事项
-/
def check_d75aef215379_21 : Rule := ⟨.support, "", none, "红十字会、急救中心及专业人员依法开展公众急救知识、急救技能普及培训"⟩
theorem rule_d75aef215379_21 (e : Evidence) (c : Claim) :
    review check_d75aef215379_21 e c = .matchesText ↔ applies check_d75aef215379_21 e c :=
  matches_iff check_d75aef215379_21 e c
example : tests check_d75aef215379_21 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海南省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b349a0095c1b
原文节选
第二十一条（节选）　鼓励、支持培育以不可移动文物、博物馆为支撑的体验旅游、研学旅行和传统村落休闲旅游线路。
鼓励与支持事项
-/
def check_de2f62edfbfe_21 : Rule := ⟨.both, "", none, "培育以不可移动文物、博物馆为支撑的体验旅游、研学旅行和传统村落休闲旅游线路"⟩
theorem rule_de2f62edfbfe_21 (e : Evidence) (c : Claim) :
    review check_de2f62edfbfe_21 e c = .matchesText ↔ applies check_de2f62edfbfe_21 e c :=
  matches_iff check_de2f62edfbfe_21 e c
example : tests check_de2f62edfbfe_21 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海南省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b349a0095c1b
原文节选
第二十三条（节选）　鼓励国内外知名拍卖机构在海南国际文物艺术品交易中心开展业务。
鼓励事项
-/
def check_de2f62edfbfe_23 : Rule := ⟨.encourage, "", none, "国内外知名拍卖机构在海南国际文物艺术品交易中心开展业务"⟩
theorem rule_de2f62edfbfe_23 (e : Evidence) (c : Claim) :
    review check_de2f62edfbfe_23 e c = .matchesText ↔ applies check_de2f62edfbfe_23 e c :=
  matches_iff check_de2f62edfbfe_23 e c
example : tests check_de2f62edfbfe_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海南省旅游景区管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f424633435
原文节选
第六条（节选）　鼓励境内外各类经济组织及个人依法投资开发、经营旅游景区。
鼓励事项
-/
def check_1b2cdf90fd3b_6 : Rule := ⟨.encourage, "", none, "境内外各类经济组织及个人依法投资开发、经营旅游景区"⟩
theorem rule_1b2cdf90fd3b_6 (e : Evidence) (c : Claim) :
    review check_1b2cdf90fd3b_6 e c = .matchesText ↔ applies check_1b2cdf90fd3b_6 e c :=
  matches_iff check_1b2cdf90fd3b_6 e c
example : tests check_1b2cdf90fd3b_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海南省旅游景区管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f424633435
原文节选
第十五条（节选）　鼓励旅游景区使用各种新型讲解服务技术手段和装备。
鼓励事项
-/
def check_1b2cdf90fd3b_15 : Rule := ⟨.encourage, "", none, "旅游景区使用各种新型讲解服务技术手段和装备"⟩
theorem rule_1b2cdf90fd3b_15 (e : Evidence) (c : Claim) :
    review check_1b2cdf90fd3b_15 e c = .matchesText ↔ applies check_1b2cdf90fd3b_15 e c :=
  matches_iff check_1b2cdf90fd3b_15 e c
example : tests check_1b2cdf90fd3b_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海南省林长制规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c1c3578b679e
原文节选
第二十三条（节选）　鼓励社会力量参与林长制实施活动；
鼓励事项
-/
def check_6da3d22aaf0e_23 : Rule := ⟨.encourage, "", none, "社会力量参与林长制实施活动"⟩
theorem rule_6da3d22aaf0e_23 (e : Evidence) (c : Claim) :
    review check_6da3d22aaf0e_23 e c = .matchesText ↔ applies check_6da3d22aaf0e_23 e c :=
  matches_iff check_6da3d22aaf0e_23 e c
example : tests check_6da3d22aaf0e_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海南省沿海防护林建设与保护规定》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a3fd91883618
原文节选
第九条（节选）　鼓励公民、法人和其他组织以投资、捐资、认种、认养等方式参与沿海防护林建设和保护。
鼓励事项
-/
def check_8e65e8c1b75f_9 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织以投资、捐资、认种、认养等方式参与沿海防护林建设和保护"⟩
theorem rule_8e65e8c1b75f_9 (e : Evidence) (c : Claim) :
    review check_8e65e8c1b75f_9 e c = .matchesText ↔ applies check_8e65e8c1b75f_9 e c :=
  matches_iff check_8e65e8c1b75f_9 e c
example : tests check_8e65e8c1b75f_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海南省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee30802dff
原文节选
第三十二条（节选）　鼓励科研机构和相关单位加强海上公共安全科学研究和海上搜救技术开发。
鼓励事项
-/
def check_40a5c8f5e54a_32 : Rule := ⟨.encourage, "", none, "科研机构和相关单位加强海上公共安全科学研究和海上搜救技术开发"⟩
theorem rule_40a5c8f5e54a_32 (e : Evidence) (c : Claim) :
    review check_40a5c8f5e54a_32 e c = .matchesText ↔ applies check_40a5c8f5e54a_32 e c :=
  matches_iff check_40a5c8f5e54a_32 e c
example : tests check_40a5c8f5e54a_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海南省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee30802dff
原文节选
第三十五条（节选）　鼓励单位和个人向海上搜救机构及其成员单位进行捐赠。
鼓励事项
-/
def check_40a5c8f5e54a_35 : Rule := ⟨.encourage, "", none, "单位和个人向海上搜救机构及其成员单位进行捐赠"⟩
theorem rule_40a5c8f5e54a_35 (e : Evidence) (c : Claim) :
    review check_40a5c8f5e54a_35 e c = .matchesText ↔ applies check_40a5c8f5e54a_35 e c :=
  matches_iff check_40a5c8f5e54a_35 e c
example : tests check_40a5c8f5e54a_35 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海南省海岸治安管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03cf4e8d1f7c
原文节选
第四条（节选）　支持船舶协会、渔民协会等组织开展治安教育、服务、救援等活动。
支持事项
-/
def check_86af813c2d78_4 : Rule := ⟨.support, "", none, "船舶协会、渔民协会等组织开展治安教育、服务、救援等活动"⟩
theorem rule_86af813c2d78_4 (e : Evidence) (c : Claim) :
    review check_86af813c2d78_4 e c = .matchesText ↔ applies check_86af813c2d78_4 e c :=
  matches_iff check_86af813c2d78_4 e c
example : tests check_86af813c2d78_4 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193af6a146456ea
原文节选
第二十五条（节选）　鼓励瓶装燃气经营者对燃气用户所使用的连接管、减压阀进行维护、更新。
鼓励事项
-/
def check_1f668803a248_25 : Rule := ⟨.encourage, "", none, "瓶装燃气经营者对燃气用户所使用的连接管、减压阀进行维护、更新"⟩
theorem rule_1f668803a248_25 (e : Evidence) (c : Claim) :
    review check_1f668803a248_25 e c = .matchesText ↔ applies check_1f668803a248_25 e c :=
  matches_iff check_1f668803a248_25 e c
example : tests check_1f668803a248_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海南省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e9ee24efe
原文节选
第二十二条（节选）　鼓励和支持国内外组织和个人按有关规定资助、捐赠发展科学技术普及事业。
鼓励与支持事项
-/
def check_6ad3129aa173_22 : Rule := ⟨.both, "", none, "国内外组织和个人按有关规定资助、捐赠发展科学技术普及事业"⟩
theorem rule_6ad3129aa173_22 (e : Evidence) (c : Claim) :
    review check_6ad3129aa173_22 e c = .matchesText ↔ applies check_6ad3129aa173_22 e c :=
  matches_iff check_6ad3129aa173_22 e c
example : tests check_6ad3129aa173_22 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海南省红树林保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90aa306b7e74
原文节选
第五条（节选）　鼓励公民、法人和其他组织以投资、捐资、认种、认养等方式参与红树林的保护和建设。
鼓励事项
-/
def check_81c924884f23_5 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织以投资、捐资、认种、认养等方式参与红树林的保护和建设"⟩
theorem rule_81c924884f23_5 (e : Evidence) (c : Claim) :
    review check_81c924884f23_5 e c = .matchesText ↔ applies check_81c924884f23_5 e c :=
  matches_iff check_81c924884f23_5 e c
example : tests check_81c924884f23_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海南省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840e18fcf2044c
原文节选
第二十三条（节选）　鼓励企业、高等院校、科研机构、行业协会等研发推广适合高温、高湿、高盐、抗震设防烈度高、强台风地区的绿色低碳新技术、新工艺、新材料、新设备。
鼓励事项
-/
def check_6f95e019e52d_23 : Rule := ⟨.encourage, "", none, "企业、高等院校、科研机构、行业协会等研发推广适合高温、高湿、高盐、抗震设防烈度高、强台风地区的绿色低碳新技术、新工艺、新材料、新设备"⟩
theorem rule_6f95e019e52d_23 (e : Evidence) (c : Claim) :
    review check_6f95e019e52d_23 e c = .matchesText ↔ applies check_6f95e019e52d_23 e c :=
  matches_iff check_6f95e019e52d_23 e c
example : tests check_6f95e019e52d_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海南省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba49c0f5648f
原文节选
第六条（节选）　鼓励、支持开发和利用新能源、可再生能源。
鼓励与支持事项
-/
def check_2eb23fab9946_6 : Rule := ⟨.both, "", none, "开发和利用新能源、可再生能源"⟩
theorem rule_2eb23fab9946_6 (e : Evidence) (c : Claim) :
    review check_2eb23fab9946_6 e c = .matchesText ↔ applies check_2eb23fab9946_6 e c :=
  matches_iff check_2eb23fab9946_6 e c
example : tests check_2eb23fab9946_6 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海南省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba49c0f5648f
原文节选
第三十二条（节选）　支持企业开展节能产品认证。
支持事项
-/
def check_2eb23fab9946_32 : Rule := ⟨.support, "", none, "企业开展节能产品认证"⟩
theorem rule_2eb23fab9946_32 (e : Evidence) (c : Claim) :
    review check_2eb23fab9946_32 e c = .matchesText ↔ applies check_2eb23fab9946_32 e c :=
  matches_iff check_2eb23fab9946_32 e c
example : tests check_2eb23fab9946_32 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海南省院前医疗急救管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a30788e9028e8
原文节选
第二十三条（节选）　支持中医药诊疗技术和方法在院前医疗急救服务中推广和应用。
支持事项
-/
def check_8e86b1c274aa_23 : Rule := ⟨.support, "", none, "中医药诊疗技术和方法在院前医疗急救服务中推广和应用"⟩
theorem rule_8e86b1c274aa_23 (e : Evidence) (c : Claim) :
    review check_8e86b1c274aa_23 e c = .matchesText ↔ applies check_8e86b1c274aa_23 e c :=
  matches_iff check_8e86b1c274aa_23 e c
example : tests check_8e86b1c274aa_23 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海南省非物质文化遗产规定》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a482b7ce3455
原文节选
第十三条（节选）　鼓励公民、法人和其他组织合理利用非物质文化遗产创作开发动漫、游戏、演艺、影视、艺术品、文化创意产品等特色文化产品和服务。
鼓励事项
-/
def check_bd265aa28a01_13 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织合理利用非物质文化遗产创作开发动漫、游戏、演艺、影视、艺术品、文化创意产品等特色文化产品和服务"⟩
theorem rule_bd265aa28a01_13 (e : Evidence) (c : Claim) :
    review check_bd265aa28a01_13 e c = .matchesText ↔ applies check_bd265aa28a01_13 e c :=
  matches_iff check_bd265aa28a01_13 e c
example : tests check_bd265aa28a01_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海南自由贸易港国际船舶条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6114a69c2c7c
原文节选
第三十九条（节选）　支持在海南自由贸易港注册的国际船舶企业通过保单融资、仓单质押贷款、应收账款质押贷款、知识产权质押贷款等方式开展融资业务。
支持事项
-/
def check_b4a055744cc3_39 : Rule := ⟨.support, "", none, "在海南自由贸易港注册的国际船舶企业通过保单融资、仓单质押贷款、应收账款质押贷款、知识产权质押贷款等方式开展融资业务"⟩
theorem rule_b4a055744cc3_39 (e : Evidence) (c : Claim) :
    review check_b4a055744cc3_39 e c = .matchesText ↔ applies check_b4a055744cc3_39 e c :=
  matches_iff check_b4a055744cc3_39 e c
example : tests check_b4a055744cc3_39 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海南自由贸易港国际船舶条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6114a69c2c7c
原文节选
第四十三条（节选）　支持境内外企业和机构在海南自由贸易港开展航运保险、船舶融资租赁、海损理算、船舶交易和航运仲裁等服务。
支持事项
-/
def check_b4a055744cc3_43 : Rule := ⟨.support, "", none, "境内外企业和机构在海南自由贸易港开展航运保险、船舶融资租赁、海损理算、船舶交易和航运仲裁等服务"⟩
theorem rule_b4a055744cc3_43 (e : Evidence) (c : Claim) :
    review check_b4a055744cc3_43 e c = .matchesText ↔ applies check_b4a055744cc3_43 e c :=
  matches_iff check_b4a055744cc3_43 e c
example : tests check_b4a055744cc3_43 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海南自由贸易港国际船舶条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6114a69c2c7c
原文节选
第四十四条（节选）　鼓励在海南自由贸易港设立的海运企业依照有关规定成立相互保险组织和自保公司。
鼓励事项
-/
def check_b4a055744cc3_44 : Rule := ⟨.encourage, "", none, "在海南自由贸易港设立的海运企业依照有关规定成立相互保险组织和自保公司"⟩
theorem rule_b4a055744cc3_44 (e : Evidence) (c : Claim) :
    review check_b4a055744cc3_44 e c = .matchesText ↔ applies check_b4a055744cc3_44 e c :=
  matches_iff check_b4a055744cc3_44 e c
example : tests check_b4a055744cc3_44 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
