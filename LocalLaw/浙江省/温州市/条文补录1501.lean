import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《温州市“两个健康”先行区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de153cb322efd
原文节选
第十六条（节选）　支持非公有制经济组织主导或者参与制定行业、国家和国际标准。
支持事项
-/
def check_9fe79acee7f5_16 : Rule := ⟨.support, "", none, "非公有制经济组织主导或者参与制定行业、国家和国际标准"⟩
theorem rule_9fe79acee7f5_16 (e : Evidence) (c : Claim) :
    review check_9fe79acee7f5_16 e c = .matchesText ↔ applies check_9fe79acee7f5_16 e c :=
  matches_iff check_9fe79acee7f5_16 e c
example : tests check_9fe79acee7f5_16 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《温州市企业商业秘密保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931a7ad2b109cc
原文节选
第十一条（节选）　鼓励和支持知识产权鉴定评估、检验检测等服务机构为企业提供商业秘密保护专业化服务。
鼓励与支持事项
-/
def check_6d815f93018e_11 : Rule := ⟨.both, "", none, "知识产权鉴定评估、检验检测等服务机构为企业提供商业秘密保护专业化服务"⟩
theorem rule_6d815f93018e_11 (e : Evidence) (c : Claim) :
    review check_6d815f93018e_11 e c = .matchesText ↔ applies check_6d815f93018e_11 e c :=
  matches_iff check_6d815f93018e_11 e c
example : tests check_6d815f93018e_11 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《温州市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900c5343028ff
原文节选
第十二条（节选）　鼓励依法利用城市空闲土地、边角地、城市路桥附属用地以及闲置商业、仓储用房等建设全民健身设施。
鼓励事项
-/
def check_3a8e44e9d056_12 : Rule := ⟨.encourage, "", none, "依法利用城市空闲土地、边角地、城市路桥附属用地以及闲置商业、仓储用房等建设全民健身设施"⟩
theorem rule_3a8e44e9d056_12 (e : Evidence) (c : Claim) :
    review check_3a8e44e9d056_12 e c = .matchesText ↔ applies check_3a8e44e9d056_12 e c :=
  matches_iff check_3a8e44e9d056_12 e c
example : tests check_3a8e44e9d056_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《温州市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900c5343028ff
原文节选
第二十五条（节选）　鼓励社会力量对全民健身事业进行捐赠和赞助。
鼓励事项
-/
def check_3a8e44e9d056_25 : Rule := ⟨.encourage, "", none, "社会力量对全民健身事业进行捐赠和赞助"⟩
theorem rule_3a8e44e9d056_25 (e : Evidence) (c : Claim) :
    review check_3a8e44e9d056_25 e c = .matchesText ↔ applies check_3a8e44e9d056_25 e c :=
  matches_iff check_3a8e44e9d056_25 e c
example : tests check_3a8e44e9d056_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《温州市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900c5343028ff
原文节选
第二十六条（节选）　鼓励、支持社会力量承接公益性全民健身培训指导、国民体质监测、全民健身相关标准规范研究、全民健身公共服务系统建设等公共服务。
鼓励与支持事项
-/
def check_3a8e44e9d056_26 : Rule := ⟨.both, "", none, "社会力量承接公益性全民健身培训指导、国民体质监测、全民健身相关标准规范研究、全民健身公共服务系统建设等公共服务"⟩
theorem rule_3a8e44e9d056_26 (e : Evidence) (c : Claim) :
    review check_3a8e44e9d056_26 e c = .matchesText ↔ applies check_3a8e44e9d056_26 e c :=
  matches_iff check_3a8e44e9d056_26 e c
example : tests check_3a8e44e9d056_26 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《温州市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900c5343028ff
原文节选
第二十九条（节选）　鼓励本村居（社区）的公民、法人和非法人组织自愿组建健身组织。
鼓励事项
-/
def check_3a8e44e9d056_29 : Rule := ⟨.encourage, "", none, "本村居（社区）的公民、法人和非法人组织自愿组建健身组织"⟩
theorem rule_3a8e44e9d056_29 (e : Evidence) (c : Claim) :
    review check_3a8e44e9d056_29 e c = .matchesText ↔ applies check_3a8e44e9d056_29 e c :=
  matches_iff check_3a8e44e9d056_29 e c
example : tests check_3a8e44e9d056_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《温州市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900c5343028ff
原文节选
第三十二条（节选）　鼓励运动员、教练员、体育教师、体育专业学生、体育科技工作者、医务工作者以及其他热心全民健身事业人士参与全民健身志愿服务。
鼓励事项
-/
def check_3a8e44e9d056_32 : Rule := ⟨.encourage, "", none, "运动员、教练员、体育教师、体育专业学生、体育科技工作者、医务工作者以及其他热心全民健身事业人士参与全民健身志愿服务"⟩
theorem rule_3a8e44e9d056_32 (e : Evidence) (c : Claim) :
    review check_3a8e44e9d056_32 e c = .matchesText ↔ applies check_3a8e44e9d056_32 e c :=
  matches_iff check_3a8e44e9d056_32 e c
example : tests check_3a8e44e9d056_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《温州市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900c5343028ff
原文节选
第三十三条（节选）　鼓励在百姓健身房等全民健身活动站点配置智能体质检测仪器设备。
鼓励事项
-/
def check_3a8e44e9d056_33 : Rule := ⟨.encourage, "", none, "在百姓健身房等全民健身活动站点配置智能体质检测仪器设备"⟩
theorem rule_3a8e44e9d056_33 (e : Evidence) (c : Claim) :
    review check_3a8e44e9d056_33 e c = .matchesText ↔ applies check_3a8e44e9d056_33 e c :=
  matches_iff check_3a8e44e9d056_33 e c
example : tests check_3a8e44e9d056_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《温州市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900c5343028ff
原文节选
第三十五条（节选）　鼓励创作具有时代特征、健身内涵和本地特色的影视、音乐、动漫等全民健身文化作品。
鼓励事项
-/
def check_3a8e44e9d056_35 : Rule := ⟨.encourage, "", none, "创作具有时代特征、健身内涵和本地特色的影视、音乐、动漫等全民健身文化作品"⟩
theorem rule_3a8e44e9d056_35 (e : Evidence) (c : Claim) :
    review check_3a8e44e9d056_35 e c = .matchesText ↔ applies check_3a8e44e9d056_35 e c :=
  matches_iff check_3a8e44e9d056_35 e c
example : tests check_3a8e44e9d056_35 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《温州市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900c5343028ff
原文节选
第三十七条（节选）　鼓励保险机构开发全民健身公共服务、运动健身人身财产安全相关保险产品和服务。
鼓励事项
-/
def check_3a8e44e9d056_37 : Rule := ⟨.encourage, "", none, "保险机构开发全民健身公共服务、运动健身人身财产安全相关保险产品和服务"⟩
theorem rule_3a8e44e9d056_37 (e : Evidence) (c : Claim) :
    review check_3a8e44e9d056_37 e c = .matchesText ↔ applies check_3a8e44e9d056_37 e c :=
  matches_iff check_3a8e44e9d056_37 e c
example : tests check_3a8e44e9d056_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《温州市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de1578bf70e43
原文节选
第十三条（节选）　鼓励普通高等学校、科研机构等单位与公共图书馆联合建立互联互通的文献信息共享平台,实现阅读资源共享和通借通还。
鼓励事项
-/
def check_880459fb8959_13 : Rule := ⟨.encourage, "", none, "普通高等学校、科研机构等单位与公共图书馆联合建立互联互通的文献信息共享平台,实现阅读资源共享和通借通还"⟩
theorem rule_880459fb8959_13 (e : Evidence) (c : Claim) :
    review check_880459fb8959_13 e c = .matchesText ↔ applies check_880459fb8959_13 e c :=
  matches_iff check_880459fb8959_13 e c
example : tests check_880459fb8959_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《温州市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de1578bf70e43
原文节选
第十四条（节选）　鼓励实体书店、特色书报亭等城乡出版物发行网点探索创新阅读服务理念和经营发展模式,提供特色化公益性阅读服务。
鼓励事项
-/
def check_880459fb8959_14 : Rule := ⟨.encourage, "", none, "实体书店、特色书报亭等城乡出版物发行网点探索创新阅读服务理念和经营发展模式,提供特色化公益性阅读服务"⟩
theorem rule_880459fb8959_14 (e : Evidence) (c : Claim) :
    review check_880459fb8959_14 e c = .matchesText ↔ applies check_880459fb8959_14 e c :=
  matches_iff check_880459fb8959_14 e c
example : tests check_880459fb8959_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《温州市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de1578bf70e43
原文节选
第十六条（节选）　鼓励普通高等学校、科研机构、新闻媒体与公共图书馆、实体书店和其他阅读服务组织合作,开发、推广和应用数字阅读新技术、新载体、新设施。
鼓励事项
-/
def check_880459fb8959_16 : Rule := ⟨.encourage, "", none, "普通高等学校、科研机构、新闻媒体与公共图书馆、实体书店和其他阅读服务组织合作,开发、推广和应用数字阅读新技术、新载体、新设施"⟩
theorem rule_880459fb8959_16 (e : Evidence) (c : Claim) :
    review check_880459fb8959_16 e c = .matchesText ↔ applies check_880459fb8959_16 e c :=
  matches_iff check_880459fb8959_16 e c
example : tests check_880459fb8959_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《温州市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de1578bf70e43
原文节选
第三十一条（节选）　鼓励从事阅读推广服务的组织和个人为幼儿园、学校、儿童福利机构、养老服务机构、残疾人服务机构以及其他机关企事业单位和村(社区)、军营等,提供公益性阅读推广服务。
鼓励事项
-/
def check_880459fb8959_31 : Rule := ⟨.encourage, "", none, "从事阅读推广服务的组织和个人为幼儿园、学校、儿童福利机构、养老服务机构、残疾人服务机构以及其他机关企事业单位和村(社区)、军营等,提供公益性阅读推广服务"⟩
theorem rule_880459fb8959_31 (e : Evidence) (c : Claim) :
    review check_880459fb8959_31 e c = .matchesText ↔ applies check_880459fb8959_31 e c :=
  matches_iff check_880459fb8959_31 e c
example : tests check_880459fb8959_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《温州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c506a40e0773
原文节选
第十一条（节选）　鼓励社会团体协助开展依法文明养犬的宣传教育。
鼓励事项
-/
def check_997e8192ec38_11 : Rule := ⟨.encourage, "", none, "社会团体协助开展依法文明养犬的宣传教育"⟩
theorem rule_997e8192ec38_11 (e : Evidence) (c : Claim) :
    review check_997e8192ec38_11 e c = .matchesText ↔ applies check_997e8192ec38_11 e c :=
  matches_iff check_997e8192ec38_11 e c
example : tests check_997e8192ec38_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《温州市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc94143d4966
原文节选
第五条（节选）　鼓励家政服务行业组织制定行业服务规范指引和服务价格指引。
鼓励事项
-/
def check_a77f55251856_5 : Rule := ⟨.encourage, "", none, "家政服务行业组织制定行业服务规范指引和服务价格指引"⟩
theorem rule_a77f55251856_5 (e : Evidence) (c : Claim) :
    review check_a77f55251856_5 e c = .matchesText ↔ applies check_a77f55251856_5 e c :=
  matches_iff check_a77f55251856_5 e c
example : tests check_a77f55251856_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《温州市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc94143d4966
原文节选
第二十条（节选）　支持职业学校、高等院校开设家政服务相关专业和实习实训课程。
支持事项
-/
def check_a77f55251856_20 : Rule := ⟨.support, "", none, "职业学校、高等院校开设家政服务相关专业和实习实训课程"⟩
theorem rule_a77f55251856_20 (e : Evidence) (c : Claim) :
    review check_a77f55251856_20 e c = .matchesText ↔ applies check_a77f55251856_20 e c :=
  matches_iff check_a77f55251856_20 e c
example : tests check_a77f55251856_20 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《温州市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc94143d4966
原文节选
第二十一条（节选）　鼓励家政服务人员参加职业培训、职业技能等级认定、专项职业能力考核和职业技能竞赛。
鼓励事项
-/
def check_a77f55251856_21 : Rule := ⟨.encourage, "", none, "家政服务人员参加职业培训、职业技能等级认定、专项职业能力考核和职业技能竞赛"⟩
theorem rule_a77f55251856_21 (e : Evidence) (c : Claim) :
    review check_a77f55251856_21 e c = .matchesText ↔ applies check_a77f55251856_21 e c :=
  matches_iff check_a77f55251856_21 e c
example : tests check_a77f55251856_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《温州市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc94143d4966
原文节选
第二十三条（节选）　鼓励保险机构开发、经营家政服务相关保险产品。
鼓励事项
-/
def check_a77f55251856_23 : Rule := ⟨.encourage, "", none, "保险机构开发、经营家政服务相关保险产品"⟩
theorem rule_a77f55251856_23 (e : Evidence) (c : Claim) :
    review check_a77f55251856_23 e c = .matchesText ↔ applies check_a77f55251856_23 e c :=
  matches_iff check_a77f55251856_23 e c
example : tests check_a77f55251856_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《温州市居家养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8b9ced068c1
原文节选
第十六条（节选）　鼓励组织和个人将闲置的场所、设施用于居家养老服务。
鼓励事项
-/
def check_bbae76bc49ab_16 : Rule := ⟨.encourage, "", none, "组织和个人将闲置的场所、设施用于居家养老服务"⟩
theorem rule_bbae76bc49ab_16 (e : Evidence) (c : Claim) :
    review check_bbae76bc49ab_16 e c = .matchesText ↔ applies check_bbae76bc49ab_16 e c :=
  matches_iff check_bbae76bc49ab_16 e c
example : tests check_bbae76bc49ab_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《温州市居家养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8b9ced068c1
原文节选
第二十三条（节选）　鼓励有条件的组织和个人为居家老年人提供助餐服务。
鼓励事项
-/
def check_bbae76bc49ab_23 : Rule := ⟨.encourage, "", some "有条件的", "组织和个人为居家老年人提供助餐服务"⟩
theorem rule_bbae76bc49ab_23 (e : Evidence) (c : Claim) :
    review check_bbae76bc49ab_23 e c = .matchesText ↔ applies check_bbae76bc49ab_23 e c :=
  matches_iff check_bbae76bc49ab_23 e c
example : tests check_bbae76bc49ab_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《温州市居家养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8b9ced068c1
原文节选
第二十五条（节选）　鼓励设立兼具居家养老服务和机构养老服务功能的嵌入式养老服务机构。
鼓励事项
-/
def check_bbae76bc49ab_25 : Rule := ⟨.encourage, "", none, "设立兼具居家养老服务和机构养老服务功能的嵌入式养老服务机构"⟩
theorem rule_bbae76bc49ab_25 (e : Evidence) (c : Claim) :
    review check_bbae76bc49ab_25 e c = .matchesText ↔ applies check_bbae76bc49ab_25 e c :=
  matches_iff check_bbae76bc49ab_25 e c
example : tests check_bbae76bc49ab_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《温州市居家养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8b9ced068c1
原文节选
第三十五条（节选）　鼓励商业保险机构开发推广与长期护理保险相关联的保险产品。
鼓励事项
-/
def check_bbae76bc49ab_35 : Rule := ⟨.encourage, "", none, "商业保险机构开发推广与长期护理保险相关联的保险产品"⟩
theorem rule_bbae76bc49ab_35 (e : Evidence) (c : Claim) :
    review check_bbae76bc49ab_35 e c = .matchesText ↔ applies check_bbae76bc49ab_35 e c :=
  matches_iff check_bbae76bc49ab_35 e c
example : tests check_bbae76bc49ab_35 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《温州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a80a33c3da3
原文节选
第三十三条（节选）　鼓励商业服务窗口单位、宾馆饭店以及机关、其他企事业单位附设的内部厕所在工作（营业）时间免费对外开放。
鼓励事项
-/
def check_82ed56df4de1_33 : Rule := ⟨.encourage, "", none, "商业服务窗口单位、宾馆饭店以及机关、其他企事业单位附设的内部厕所在工作（营业）时间免费对外开放"⟩
theorem rule_82ed56df4de1_33 (e : Evidence) (c : Claim) :
    review check_82ed56df4de1_33 e c = .matchesText ↔ applies check_82ed56df4de1_33 e c :=
  matches_iff check_82ed56df4de1_33 e c
example : tests check_82ed56df4de1_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《温州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb08180168129dddc4014b
原文节选
第七条（节选）　鼓励和支持国家机关、企事业单位、社会团体和其他组织开展应急救护技能培训；
鼓励与支持事项
-/
def check_32d176ff7408_7 : Rule := ⟨.both, "", none, "国家机关、企事业单位、社会团体和其他组织开展应急救护技能培训"⟩
theorem rule_32d176ff7408_7 (e : Evidence) (c : Claim) :
    review check_32d176ff7408_7 e c = .matchesText ↔ applies check_32d176ff7408_7 e c :=
  matches_iff check_32d176ff7408_7 e c
example : tests check_32d176ff7408_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《温州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb08180168129dddc4014b
原文节选
第九条（节选）　鼓励单位和个人开展扶老、助残、救孤、济困、助学、赈灾、医疗救助等慈善活动。
鼓励事项
-/
def check_32d176ff7408_9 : Rule := ⟨.encourage, "", none, "单位和个人开展扶老、助残、救孤、济困、助学、赈灾、医疗救助等慈善活动"⟩
theorem rule_32d176ff7408_9 (e : Evidence) (c : Claim) :
    review check_32d176ff7408_9 e c = .matchesText ↔ applies check_32d176ff7408_9 e c :=
  matches_iff check_32d176ff7408_9 e c
example : tests check_32d176ff7408_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《温州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb08180168129dddc4014b
原文节选
第十条（节选）　鼓励和支持公民参加志愿服务活动、依法设立志愿服务组织。
鼓励与支持事项
-/
def check_32d176ff7408_10 : Rule := ⟨.both, "", none, "公民参加志愿服务活动、依法设立志愿服务组织"⟩
theorem rule_32d176ff7408_10 (e : Evidence) (c : Claim) :
    review check_32d176ff7408_10 e c = .matchesText ↔ applies check_32d176ff7408_10 e c :=
  matches_iff check_32d176ff7408_10 e c
example : tests check_32d176ff7408_10 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《温州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb08180168129dddc4014b
原文节选
第十一条（节选）　鼓励用人单位对职工文明行为进行奖励。
鼓励事项
-/
def check_32d176ff7408_11 : Rule := ⟨.encourage, "", none, "用人单位对职工文明行为进行奖励"⟩
theorem rule_32d176ff7408_11 (e : Evidence) (c : Claim) :
    review check_32d176ff7408_11 e c = .matchesText ↔ applies check_32d176ff7408_11 e c :=
  matches_iff check_32d176ff7408_11 e c
example : tests check_32d176ff7408_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《温州市民营企业科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2caf855a31cb
原文节选
第十六条（节选）　鼓励民营企业与研究开发机构、高等学校建立科技人才双向流动机制。
鼓励事项
-/
def check_d245458ab8c0_16 : Rule := ⟨.encourage, "", none, "民营企业与研究开发机构、高等学校建立科技人才双向流动机制"⟩
theorem rule_d245458ab8c0_16 (e : Evidence) (c : Claim) :
    review check_d245458ab8c0_16 e c = .matchesText ↔ applies check_d245458ab8c0_16 e c :=
  matches_iff check_d245458ab8c0_16 e c
example : tests check_d245458ab8c0_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《温州市气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f85fd4fd43ba
原文节选
第二十条（节选）　鼓励单位和个人合理安装使用太阳能热水、光伏发电等太阳能利用系统。
鼓励事项
-/
def check_a4f1dc7cdb2e_20 : Rule := ⟨.encourage, "", none, "单位和个人合理安装使用太阳能热水、光伏发电等太阳能利用系统"⟩
theorem rule_a4f1dc7cdb2e_20 (e : Evidence) (c : Claim) :
    review check_a4f1dc7cdb2e_20 e c = .matchesText ↔ applies check_a4f1dc7cdb2e_20 e c :=
  matches_iff check_a4f1dc7cdb2e_20 e c
example : tests check_a4f1dc7cdb2e_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《温州市永嘉昆曲保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905da99e2d5564
原文节选
第十三条（节选）　鼓励通过开展征集新创、整理改编等方式推出永嘉昆曲优秀剧本。
鼓励事项
-/
def check_322ca1b35b72_13 : Rule := ⟨.encourage, "", none, "通过开展征集新创、整理改编等方式推出永嘉昆曲优秀剧本"⟩
theorem rule_322ca1b35b72_13 (e : Evidence) (c : Claim) :
    review check_322ca1b35b72_13 e c = .matchesText ↔ applies check_322ca1b35b72_13 e c :=
  matches_iff check_322ca1b35b72_13 e c
example : tests check_322ca1b35b72_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《温州市永嘉昆曲保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905da99e2d5564
原文节选
第十八条（节选）　支持将永嘉昆曲纳入中小学生艺术类竞赛项目范围。
支持事项
-/
def check_322ca1b35b72_18 : Rule := ⟨.support, "", none, "将永嘉昆曲纳入中小学生艺术类竞赛项目范围"⟩
theorem rule_322ca1b35b72_18 (e : Evidence) (c : Claim) :
    review check_322ca1b35b72_18 e c = .matchesText ↔ applies check_322ca1b35b72_18 e c :=
  matches_iff check_322ca1b35b72_18 e c
example : tests check_322ca1b35b72_18 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《温州市永嘉昆曲保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905da99e2d5564
原文节选
第二十一条（节选）　鼓励国家机关、企业事业单位、社会团体和个人为永嘉昆曲保护公益活动提供场地场所、设施设备以及媒介资源。
鼓励事项
-/
def check_322ca1b35b72_21 : Rule := ⟨.encourage, "", none, "国家机关、企业事业单位、社会团体和个人为永嘉昆曲保护公益活动提供场地场所、设施设备以及媒介资源"⟩
theorem rule_322ca1b35b72_21 (e : Evidence) (c : Claim) :
    review check_322ca1b35b72_21 e c = .matchesText ↔ applies check_322ca1b35b72_21 e c :=
  matches_iff check_322ca1b35b72_21 e c
example : tests check_322ca1b35b72_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《温州市泰顺廊桥保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f7a622b94331
原文节选
第六条（节选）　鼓励将泰顺廊桥保护事项纳入村规民约。
鼓励事项
-/
def check_b8aa228f2dde_6 : Rule := ⟨.encourage, "", none, "将泰顺廊桥保护事项纳入村规民约"⟩
theorem rule_b8aa228f2dde_6 (e : Evidence) (c : Claim) :
    review check_b8aa228f2dde_6 e c = .matchesText ↔ applies check_b8aa228f2dde_6 e c :=
  matches_iff check_b8aa228f2dde_6 e c
example : tests check_b8aa228f2dde_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《温州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcde6768f3a0f
原文节选
第四条（节选）　鼓励采用数字化等新技术、新方法提高物业管理和服务水平。
鼓励事项
-/
def check_a02c5e47175c_4 : Rule := ⟨.encourage, "", none, "采用数字化等新技术、新方法提高物业管理和服务水平"⟩
theorem rule_a02c5e47175c_4 (e : Evidence) (c : Claim) :
    review check_a02c5e47175c_4 e c = .matchesText ↔ applies check_a02c5e47175c_4 e c :=
  matches_iff check_a02c5e47175c_4 e c
example : tests check_a02c5e47175c_4 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《温州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcde6768f3a0f
原文节选
第四十四条（节选）　鼓励物业服务与养老、托幼、托育、家政等社区生活服务相结合。
鼓励事项
-/
def check_a02c5e47175c_44 : Rule := ⟨.encourage, "", none, "物业服务与养老、托幼、托育、家政等社区生活服务相结合"⟩
theorem rule_a02c5e47175c_44 (e : Evidence) (c : Claim) :
    review check_a02c5e47175c_44 e c = .matchesText ↔ applies check_a02c5e47175c_44 e c :=
  matches_iff check_a02c5e47175c_44 e c
example : tests check_a02c5e47175c_44 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《温州市瓯柑保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b914947d34a32
原文节选
第三十条（节选）　鼓励和支持运用物联网、区块链、大数据等数字技术赋能瓯柑产业发展。
鼓励与支持事项
-/
def check_0c1985eb45d7_30 : Rule := ⟨.both, "", none, "运用物联网、区块链、大数据等数字技术赋能瓯柑产业发展"⟩
theorem rule_0c1985eb45d7_30 (e : Evidence) (c : Claim) :
    review check_0c1985eb45d7_30 e c = .matchesText ↔ applies check_0c1985eb45d7_30 e c :=
  matches_iff check_0c1985eb45d7_30 e c
example : tests check_0c1985eb45d7_30 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《温州市瓯柑保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b914947d34a32
原文节选
第三十二条（节选）　鼓励保险机构开发瓯柑相关保险服务。
鼓励事项
-/
def check_0c1985eb45d7_32 : Rule := ⟨.encourage, "", none, "保险机构开发瓯柑相关保险服务"⟩
theorem rule_0c1985eb45d7_32 (e : Evidence) (c : Claim) :
    review check_0c1985eb45d7_32 e c = .matchesText ↔ applies check_0c1985eb45d7_32 e c :=
  matches_iff check_0c1985eb45d7_32 e c
example : tests check_0c1985eb45d7_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《温州市瓯柑保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b914947d34a32
原文节选
第三十四条（节选）　鼓励和支持瓯柑相关非物质文化遗产代表性传承人开展授徒、传艺、交流等传承传播活动。
鼓励与支持事项
-/
def check_0c1985eb45d7_34 : Rule := ⟨.both, "", none, "瓯柑相关非物质文化遗产代表性传承人开展授徒、传艺、交流等传承传播活动"⟩
theorem rule_0c1985eb45d7_34 (e : Evidence) (c : Claim) :
    review check_0c1985eb45d7_34 e c = .matchesText ↔ applies check_0c1985eb45d7_34 e c :=
  matches_iff check_0c1985eb45d7_34 e c
example : tests check_0c1985eb45d7_34 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《温州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fc4d721e5a28
原文节选
第七条（节选）　鼓励、支持电梯制造、使用管理、维护保养等单位投保电梯安全责任保险。
鼓励与支持事项
-/
def check_66a98cf0ce13_7 : Rule := ⟨.both, "", none, "电梯制造、使用管理、维护保养等单位投保电梯安全责任保险"⟩
theorem rule_66a98cf0ce13_7 (e : Evidence) (c : Claim) :
    review check_66a98cf0ce13_7 e c = .matchesText ↔ applies check_66a98cf0ce13_7 e c :=
  matches_iff check_66a98cf0ce13_7 e c
example : tests check_66a98cf0ce13_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《温州市青年发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965781811b6971
原文节选
第十条（节选）　鼓励青年提高职业技能和就业创业能力。
鼓励事项
-/
def check_6ea74613f973_10 : Rule := ⟨.encourage, "", none, "青年提高职业技能和就业创业能力"⟩
theorem rule_6ea74613f973_10 (e : Evidence) (c : Claim) :
    review check_6ea74613f973_10 e c = .matchesText ↔ applies check_6ea74613f973_10 e c :=
  matches_iff check_6ea74613f973_10 e c
example : tests check_6ea74613f973_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《温州市青年发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965781811b6971
原文节选
第十二条（节选）　鼓励和支持体育社会组织为青年开展健身活动提供指导和服务。
鼓励与支持事项
-/
def check_6ea74613f973_12 : Rule := ⟨.both, "", none, "体育社会组织为青年开展健身活动提供指导和服务"⟩
theorem rule_6ea74613f973_12 (e : Evidence) (c : Claim) :
    review check_6ea74613f973_12 e c = .matchesText ↔ applies check_6ea74613f973_12 e c :=
  matches_iff check_6ea74613f973_12 e c
example : tests check_6ea74613f973_12 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《温州市青年发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965781811b6971
原文节选
第二十一条（节选）　鼓励机关、企业事业单位、社会组织等为青年组织健康向上的集体交友、集体婚礼等活动。
鼓励事项
-/
def check_6ea74613f973_21 : Rule := ⟨.encourage, "", none, "机关、企业事业单位、社会组织等为青年组织健康向上的集体交友、集体婚礼等活动"⟩
theorem rule_6ea74613f973_21 (e : Evidence) (c : Claim) :
    review check_6ea74613f973_21 e c = .matchesText ↔ applies check_6ea74613f973_21 e c :=
  matches_iff check_6ea74613f973_21 e c
example : tests check_6ea74613f973_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《温州市青年发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965781811b6971
原文节选
第二十五条（节选）　鼓励用人单位开办职工食堂。
鼓励事项
-/
def check_6ea74613f973_25 : Rule := ⟨.encourage, "", none, "用人单位开办职工食堂"⟩
theorem rule_6ea74613f973_25 (e : Evidence) (c : Claim) :
    review check_6ea74613f973_25 e c = .matchesText ↔ applies check_6ea74613f973_25 e c :=
  matches_iff check_6ea74613f973_25 e c
example : tests check_6ea74613f973_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《温州市青年发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965781811b6971
原文节选
第二十六条（节选）　鼓励和支持青年参与文化街区、体育公园、艺术场馆、特色书店、演艺场所等城市公共空间的设计建设和运营管理。
鼓励与支持事项
-/
def check_6ea74613f973_26 : Rule := ⟨.both, "", none, "青年参与文化街区、体育公园、艺术场馆、特色书店、演艺场所等城市公共空间的设计建设和运营管理"⟩
theorem rule_6ea74613f973_26 (e : Evidence) (c : Claim) :
    review check_6ea74613f973_26 e c = .matchesText ↔ applies check_6ea74613f973_26 e c :=
  matches_iff check_6ea74613f973_26 e c
example : tests check_6ea74613f973_26 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
