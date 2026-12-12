import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《清远市促进英德红茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bda680f6945ce
原文节选
第六条（节选）　鼓励英德红茶行业社会组织、企业制定高于国家、行业、地方标准的团体标准、企业标准。
鼓励事项
-/
def check_91177504fb57_6 : Rule := ⟨.encourage, "", none, "英德红茶行业社会组织、企业制定高于国家、行业、地方标准的团体标准、企业标准"⟩
theorem rule_91177504fb57_6 (e : Evidence) (c : Claim) :
    review check_91177504fb57_6 e c = .matchesText ↔ applies check_91177504fb57_6 e c :=
  matches_iff check_91177504fb57_6 e c
example : tests check_91177504fb57_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《清远市促进英德红茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bda680f6945ce
原文节选
第十八条（节选）　鼓励在机场、铁路、酒店、旅游景区、高速公路服务区、连锁超市、电商平台等推广、销售英德红茶。
鼓励事项
-/
def check_91177504fb57_18 : Rule := ⟨.encourage, "", none, "在机场、铁路、酒店、旅游景区、高速公路服务区、连锁超市、电商平台等推广、销售英德红茶"⟩
theorem rule_91177504fb57_18 (e : Evidence) (c : Claim) :
    review check_91177504fb57_18 e c = .matchesText ↔ applies check_91177504fb57_18 e c :=
  matches_iff check_91177504fb57_18 e c
example : tests check_91177504fb57_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《清远市促进英德红茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bda680f6945ce
原文节选
第二十条（节选）　鼓励金融机构依法开发、创新适合英德红茶产业发展的金融产品和服务。
鼓励事项
-/
def check_91177504fb57_20 : Rule := ⟨.encourage, "", none, "金融机构依法开发、创新适合英德红茶产业发展的金融产品和服务"⟩
theorem rule_91177504fb57_20 (e : Evidence) (c : Claim) :
    review check_91177504fb57_20 e c = .matchesText ↔ applies check_91177504fb57_20 e c :=
  matches_iff check_91177504fb57_20 e c
example : tests check_91177504fb57_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《清远市促进英德红茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bda680f6945ce
原文节选
第二十三条（节选）　支持英德红茶生产经营者参加职业技能等级认定以及职业技能培训、竞赛等活动。
支持事项
-/
def check_91177504fb57_23 : Rule := ⟨.support, "", none, "英德红茶生产经营者参加职业技能等级认定以及职业技能培训、竞赛等活动"⟩
theorem rule_91177504fb57_23 (e : Evidence) (c : Claim) :
    review check_91177504fb57_23 e c = .matchesText ↔ applies check_91177504fb57_23 e c :=
  matches_iff check_91177504fb57_23 e c
example : tests check_91177504fb57_23 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《清远市城乡建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019444e259f87668
原文节选
第二十条（节选）　鼓励、支持社会力量参与建筑垃圾污染环境防治工作和建筑垃圾资源化利用。
鼓励与支持事项
-/
def check_2fe13f818a82_20 : Rule := ⟨.both, "", none, "社会力量参与建筑垃圾污染环境防治工作和建筑垃圾资源化利用"⟩
theorem rule_2fe13f818a82_20 (e : Evidence) (c : Claim) :
    review check_2fe13f818a82_20 e c = .matchesText ↔ applies check_2fe13f818a82_20 e c :=
  matches_iff check_2fe13f818a82_20 e c
example : tests check_2fe13f818a82_20 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《清远市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175f4153a451afa
原文节选
第二十四条（节选）　鼓励和支持开展文明城市、文明村镇、文明单位、文明家庭、文明校园等群众性精神文明创建活动。
鼓励与支持事项
-/
def check_d5f9d5512713_24 : Rule := ⟨.both, "", none, "开展文明城市、文明村镇、文明单位、文明家庭、文明校园等群众性精神文明创建活动"⟩
theorem rule_d5f9d5512713_24 (e : Evidence) (c : Claim) :
    review check_d5f9d5512713_24 e c = .matchesText ↔ applies check_d5f9d5512713_24 e c :=
  matches_iff check_d5f9d5512713_24 e c
example : tests check_d5f9d5512713_24 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《清远市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175f4153a451afa
原文节选
第二十五条（节选）　鼓励国家机关、企业事业单位和社会组织对其干部职工、会员的文明行为给予表彰奖励。
鼓励事项
-/
def check_d5f9d5512713_25 : Rule := ⟨.encourage, "", none, "国家机关、企业事业单位和社会组织对其干部职工、会员的文明行为给予表彰奖励"⟩
theorem rule_d5f9d5512713_25 (e : Evidence) (c : Claim) :
    review check_d5f9d5512713_25 e c = .matchesText ↔ applies check_d5f9d5512713_25 e c :=
  matches_iff check_d5f9d5512713_25 e c
example : tests check_d5f9d5512713_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《清远市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175f4153a451afa
原文节选
第二十九条（节选）　鼓励国家机关、人民团体、企业事业单位和社会组织为志愿服务组织、志愿者开展志愿服务活动提供必要的场所和条件。
鼓励事项
-/
def check_d5f9d5512713_29 : Rule := ⟨.encourage, "", none, "国家机关、人民团体、企业事业单位和社会组织为志愿服务组织、志愿者开展志愿服务活动提供必要的场所和条件"⟩
theorem rule_d5f9d5512713_29 (e : Evidence) (c : Claim) :
    review check_d5f9d5512713_29 e c = .matchesText ↔ applies check_d5f9d5512713_29 e c :=
  matches_iff check_d5f9d5512713_29 e c
example : tests check_d5f9d5512713_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《清远市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed36e7e612304
原文节选
第九条（节选）　鼓励和支持社会力量建立社会应急救援队伍。
鼓励与支持事项
-/
def check_c983fd148268_9 : Rule := ⟨.both, "", none, "社会力量建立社会应急救援队伍"⟩
theorem rule_c983fd148268_9 (e : Evidence) (c : Claim) :
    review check_c983fd148268_9 e c = .matchesText ↔ applies check_c983fd148268_9 e c :=
  matches_iff check_c983fd148268_9 e c
example : tests check_c983fd148268_9 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《清远市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740af5a89a5331
原文节选
第十五条（节选）　鼓励对交通沿线、风景名胜区内村庄的建筑风貌和外立面色调等实施统一改造。
鼓励事项
-/
def check_410b59294965_15 : Rule := ⟨.encourage, "", none, "对交通沿线、风景名胜区内村庄的建筑风貌和外立面色调等实施统一改造"⟩
theorem rule_410b59294965_15 (e : Evidence) (c : Claim) :
    review check_410b59294965_15 e c = .matchesText ↔ applies check_410b59294965_15 e c :=
  matches_iff check_410b59294965_15 e c
example : tests check_410b59294965_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《清远市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740af5a89a5331
原文节选
第三十五条（节选）　鼓励农村集体经济组织及其成员探索以转让、出租、合作等方式盘活利用闲置宅基地和闲置住宅。
鼓励事项
-/
def check_410b59294965_35 : Rule := ⟨.encourage, "", none, "农村集体经济组织及其成员探索以转让、出租、合作等方式盘活利用闲置宅基地和闲置住宅"⟩
theorem rule_410b59294965_35 (e : Evidence) (c : Claim) :
    review check_410b59294965_35 e c = .matchesText ↔ applies check_410b59294965_35 e c :=
  matches_iff check_410b59294965_35 e c
example : tests check_410b59294965_35 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《清远市耕地利用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6e2c98f386c
原文节选
第二十条（节选）　鼓励耕地使用者将农业生产中部分或者全部作业环节委托给农业社会化服务组织承担。
鼓励事项
-/
def check_c8a1bde6f8be_20 : Rule := ⟨.encourage, "", none, "耕地使用者将农业生产中部分或者全部作业环节委托给农业社会化服务组织承担"⟩
theorem rule_c8a1bde6f8be_20 (e : Evidence) (c : Claim) :
    review check_c8a1bde6f8be_20 e c = .matchesText ↔ applies check_c8a1bde6f8be_20 e c :=
  matches_iff check_c8a1bde6f8be_20 e c
example : tests check_c8a1bde6f8be_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《清远市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967fa5ce823a3a
原文节选
第八条（节选）　鼓励和支持公民、法人和其他组织通过研究、教学、收藏、展示、传承、捐赠、志愿服务、开发文化旅游产品等方式参与非物质文化遗产保护工作。
鼓励与支持事项
-/
def check_c8746c05a9b6_8 : Rule := ⟨.both, "", none, "公民、法人和其他组织通过研究、教学、收藏、展示、传承、捐赠、志愿服务、开发文化旅游产品等方式参与非物质文化遗产保护工作"⟩
theorem rule_c8746c05a9b6_8 (e : Evidence) (c : Claim) :
    review check_c8746c05a9b6_8 e c = .matchesText ↔ applies check_c8746c05a9b6_8 e c :=
  matches_iff check_c8746c05a9b6_8 e c
example : tests check_c8746c05a9b6_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《清远市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967fa5ce823a3a
原文节选
第二十四条（节选）　鼓励有条件的高等院校、职业院校、技工院校开设非物质文化遗产相关专业或者课程；
鼓励事项
-/
def check_c8746c05a9b6_24 : Rule := ⟨.encourage, "", some "有条件的", "高等院校、职业院校、技工院校开设非物质文化遗产相关专业或者课程"⟩
theorem rule_c8746c05a9b6_24 (e : Evidence) (c : Claim) :
    review check_c8746c05a9b6_24 e c = .matchesText ↔ applies check_c8746c05a9b6_24 e c :=
  matches_iff check_c8746c05a9b6_24 e c
example : tests check_c8746c05a9b6_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《清远市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967fa5ce823a3a
原文节选
第二十六条（节选）　鼓励和支持相关领域社会团体、研究机构、专家学者开展非物质文化遗产的科学、医学、技术、艺术和社会研究。
鼓励与支持事项
-/
def check_c8746c05a9b6_26 : Rule := ⟨.both, "", none, "相关领域社会团体、研究机构、专家学者开展非物质文化遗产的科学、医学、技术、艺术和社会研究"⟩
theorem rule_c8746c05a9b6_26 (e : Evidence) (c : Claim) :
    review check_c8746c05a9b6_26 e c = .matchesText ↔ applies check_c8746c05a9b6_26 e c :=
  matches_iff check_c8746c05a9b6_26 e c
example : tests check_c8746c05a9b6_26 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《清远市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967fa5ce823a3a
原文节选
第二十八条（节选）　鼓励报刊、广播、电视、网络等媒体通过设立专题专栏、拍摄小视频、创作纪录片等方式开展非物质文化遗产传播活动。
鼓励事项
-/
def check_c8746c05a9b6_28 : Rule := ⟨.encourage, "", none, "报刊、广播、电视、网络等媒体通过设立专题专栏、拍摄小视频、创作纪录片等方式开展非物质文化遗产传播活动"⟩
theorem rule_c8746c05a9b6_28 (e : Evidence) (c : Claim) :
    review check_c8746c05a9b6_28 e c = .matchesText ↔ applies check_c8746c05a9b6_28 e c :=
  matches_iff check_c8746c05a9b6_28 e c
example : tests check_c8746c05a9b6_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《清远市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967fa5ce823a3a
原文节选
第二十九条（节选）　鼓励行业协会等社会组织在乡村、社区开展非物质文化遗产宣传、展示、交流等活动。
鼓励事项
-/
def check_c8746c05a9b6_29 : Rule := ⟨.encourage, "", none, "行业协会等社会组织在乡村、社区开展非物质文化遗产宣传、展示、交流等活动"⟩
theorem rule_c8746c05a9b6_29 (e : Evidence) (c : Claim) :
    review check_c8746c05a9b6_29 e c = .matchesText ↔ applies check_c8746c05a9b6_29 e c :=
  matches_iff check_c8746c05a9b6_29 e c
example : tests check_c8746c05a9b6_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
