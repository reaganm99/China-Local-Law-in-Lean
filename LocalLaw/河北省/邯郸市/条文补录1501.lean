import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《邯郸市传统地方戏剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8ff7a760fcd
原文节选
第七条（节选）　鼓励社会资本参与传统地方戏剧保护传承活动。
鼓励事项
-/
def check_16727c12d46f_7 : Rule := ⟨.encourage, "", none, "社会资本参与传统地方戏剧保护传承活动"⟩
theorem rule_16727c12d46f_7 (e : Evidence) (c : Claim) :
    review check_16727c12d46f_7 e c = .matchesText ↔ applies check_16727c12d46f_7 e c :=
  matches_iff check_16727c12d46f_7 e c
example : tests check_16727c12d46f_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《邯郸市传统地方戏剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8ff7a760fcd
原文节选
第十三条（节选）　鼓励在公园、广场、街区等公共场所有序开展传统地方戏剧宣传、展示、展演等活动。
鼓励事项
-/
def check_16727c12d46f_13 : Rule := ⟨.encourage, "", none, "在公园、广场、街区等公共场所有序开展传统地方戏剧宣传、展示、展演等活动"⟩
theorem rule_16727c12d46f_13 (e : Evidence) (c : Claim) :
    review check_16727c12d46f_13 e c = .matchesText ↔ applies check_16727c12d46f_13 e c :=
  matches_iff check_16727c12d46f_13 e c
example : tests check_16727c12d46f_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《邯郸市传统地方戏剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8ff7a760fcd
原文节选
第二十条（节选）　支持专业院校、传统地方戏剧院团、代表性传承人、戏剧名家等进学校开展传统地方戏剧普及教育。
支持事项
-/
def check_16727c12d46f_20 : Rule := ⟨.support, "", none, "专业院校、传统地方戏剧院团、代表性传承人、戏剧名家等进学校开展传统地方戏剧普及教育"⟩
theorem rule_16727c12d46f_20 (e : Evidence) (c : Claim) :
    review check_16727c12d46f_20 e c = .matchesText ↔ applies check_16727c12d46f_20 e c :=
  matches_iff check_16727c12d46f_20 e c
example : tests check_16727c12d46f_20 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《邯郸市传统地方戏剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8ff7a760fcd
原文节选
第二十二条（节选）　鼓励推出具有传统地方戏剧特色的旅游演艺项目、沉浸式体验场景和主题旅游线路等。
鼓励事项
-/
def check_16727c12d46f_22 : Rule := ⟨.encourage, "", none, "推出具有传统地方戏剧特色的旅游演艺项目、沉浸式体验场景和主题旅游线路等"⟩
theorem rule_16727c12d46f_22 (e : Evidence) (c : Claim) :
    review check_16727c12d46f_22 e c = .matchesText ↔ applies check_16727c12d46f_22 e c :=
  matches_iff check_16727c12d46f_22 e c
example : tests check_16727c12d46f_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《邯郸市传统地方戏剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8ff7a760fcd
原文节选
第二十四条（节选）　鼓励通过微电影、短视频和网络直播等方式普及推广传统地方戏剧。
鼓励事项
-/
def check_16727c12d46f_24 : Rule := ⟨.encourage, "", none, "通过微电影、短视频和网络直播等方式普及推广传统地方戏剧"⟩
theorem rule_16727c12d46f_24 (e : Evidence) (c : Claim) :
    review check_16727c12d46f_24 e c = .matchesText ↔ applies check_16727c12d46f_24 e c :=
  matches_iff check_16727c12d46f_24 e c
example : tests check_16727c12d46f_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《邯郸市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4998a07f72c8
原文节选
第六十八条（节选）　鼓励建设水冲式公共厕所。
鼓励事项
-/
def check_2b7615f24642_68 : Rule := ⟨.encourage, "", none, "建设水冲式公共厕所"⟩
theorem rule_2b7615f24642_68 (e : Evidence) (c : Claim) :
    review check_2b7615f24642_68 e c = .matchesText ↔ applies check_2b7615f24642_68 e c :=
  matches_iff check_2b7615f24642_68 e c
example : tests check_2b7615f24642_68 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《邯郸市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eca42d3f97403
原文节选
第三十条（节选）　鼓励社会投资的单体建筑面积大于二万平方米的大型公共建筑以及绿色建筑专项规划确定的绿色低碳发展示范区域内建筑按照二星级及以上绿色建筑标准建设。
鼓励事项
-/
def check_6e7ba13f4f1d_30 : Rule := ⟨.encourage, "", none, "社会投资的单体建筑面积大于二万平方米的大型公共建筑以及绿色建筑专项规划确定的绿色低碳发展示范区域内建筑按照二星级及以上绿色建筑标准建设"⟩
theorem rule_6e7ba13f4f1d_30 (e : Evidence) (c : Claim) :
    review check_6e7ba13f4f1d_30 e c = .matchesText ↔ applies check_6e7ba13f4f1d_30 e c :=
  matches_iff check_6e7ba13f4f1d_30 e c
example : tests check_6e7ba13f4f1d_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《邯郸市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eca42d3f97403
原文节选
第三十五条（节选）　鼓励在社区更新中将居住、研发、办公、商业和公共服务等功能在不影响相邻功能前提下复合设置。
鼓励事项
-/
def check_6e7ba13f4f1d_35 : Rule := ⟨.encourage, "", none, "在社区更新中将居住、研发、办公、商业和公共服务等功能在不影响相邻功能前提下复合设置"⟩
theorem rule_6e7ba13f4f1d_35 (e : Evidence) (c : Claim) :
    review check_6e7ba13f4f1d_35 e c = .matchesText ↔ applies check_6e7ba13f4f1d_35 e c :=
  matches_iff check_6e7ba13f4f1d_35 e c
example : tests check_6e7ba13f4f1d_35 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《邯郸市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d90822ea26954
原文节选
第十五条（节选）　鼓励医疗卫生机构和其他社会团体、企业事业单位为妇科疾病、乳腺疾病检查提供社会公益服务或者捐助。
鼓励事项
-/
def check_b5fa0ed35a9c_15 : Rule := ⟨.encourage, "", none, "医疗卫生机构和其他社会团体、企业事业单位为妇科疾病、乳腺疾病检查提供社会公益服务或者捐助"⟩
theorem rule_b5fa0ed35a9c_15 (e : Evidence) (c : Claim) :
    review check_b5fa0ed35a9c_15 e c = .matchesText ↔ applies check_b5fa0ed35a9c_15 e c :=
  matches_iff check_b5fa0ed35a9c_15 e c
example : tests check_b5fa0ed35a9c_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《邯郸市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e14018068e60fb26de7
原文节选
第七条（节选）　鼓励自然人、法人和其他组织捐赠财产用于志愿服务。
鼓励事项
-/
def check_b4b6f1ff7d0c_7 : Rule := ⟨.encourage, "", none, "自然人、法人和其他组织捐赠财产用于志愿服务"⟩
theorem rule_b4b6f1ff7d0c_7 (e : Evidence) (c : Claim) :
    review check_b4b6f1ff7d0c_7 e c = .matchesText ↔ applies check_b4b6f1ff7d0c_7 e c :=
  matches_iff check_b4b6f1ff7d0c_7 e c
example : tests check_b4b6f1ff7d0c_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《邯郸市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e14018068e60fb26de7
原文节选
第八条（节选）　鼓励将志愿精神纳入市民公约、村规民约、居民公约、行业规范和学生守则。
鼓励事项
-/
def check_b4b6f1ff7d0c_8 : Rule := ⟨.encourage, "", none, "将志愿精神纳入市民公约、村规民约、居民公约、行业规范和学生守则"⟩
theorem rule_b4b6f1ff7d0c_8 (e : Evidence) (c : Claim) :
    review check_b4b6f1ff7d0c_8 e c = .matchesText ↔ applies check_b4b6f1ff7d0c_8 e c :=
  matches_iff check_b4b6f1ff7d0c_8 e c
example : tests check_b4b6f1ff7d0c_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《邯郸市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e14018068e60fb26de7
原文节选
第十一条（节选）　鼓励企业事业单位、基层群众性自治组织和其他组织为开展志愿服务提供场所和其他便利条件。
鼓励事项
-/
def check_b4b6f1ff7d0c_11 : Rule := ⟨.encourage, "", none, "企业事业单位、基层群众性自治组织和其他组织为开展志愿服务提供场所和其他便利条件"⟩
theorem rule_b4b6f1ff7d0c_11 (e : Evidence) (c : Claim) :
    review check_b4b6f1ff7d0c_11 e c = .matchesText ↔ applies check_b4b6f1ff7d0c_11 e c :=
  matches_iff check_b4b6f1ff7d0c_11 e c
example : tests check_b4b6f1ff7d0c_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《邯郸市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e14018068e60fb26de7
原文节选
第十二条（节选）　鼓励和支持志愿者、志愿服务组织依托志愿服务站点开展经常性、形式多样的便民志愿服务活动。
鼓励与支持事项
-/
def check_b4b6f1ff7d0c_12 : Rule := ⟨.both, "", none, "志愿者、志愿服务组织依托志愿服务站点开展经常性、形式多样的便民志愿服务活动"⟩
theorem rule_b4b6f1ff7d0c_12 (e : Evidence) (c : Claim) :
    review check_b4b6f1ff7d0c_12 e c = .matchesText ↔ applies check_b4b6f1ff7d0c_12 e c :=
  matches_iff check_b4b6f1ff7d0c_12 e c
example : tests check_b4b6f1ff7d0c_12 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《邯郸市村庄建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657a41f7d90a2c
原文节选
第五条（节选）　鼓励社会资本参与村庄项目建设或者服务。
鼓励事项
-/
def check_77217e2e99d3_5 : Rule := ⟨.encourage, "", none, "社会资本参与村庄项目建设或者服务"⟩
theorem rule_77217e2e99d3_5 (e : Evidence) (c : Claim) :
    review check_77217e2e99d3_5 e c = .matchesText ↔ applies check_77217e2e99d3_5 e c :=
  matches_iff check_77217e2e99d3_5 e c
example : tests check_77217e2e99d3_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《邯郸市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017699018dad1d9e
原文节选
第十八条（节选）　鼓励使用严于国家标准的新型、智能型计量设施。
鼓励事项
-/
def check_f0d16e0372f3_18 : Rule := ⟨.encourage, "", none, "使用严于国家标准的新型、智能型计量设施"⟩
theorem rule_f0d16e0372f3_18 (e : Evidence) (c : Claim) :
    review check_f0d16e0372f3_18 e c = .matchesText ↔ applies check_f0d16e0372f3_18 e c :=
  matches_iff check_f0d16e0372f3_18 e c
example : tests check_f0d16e0372f3_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《邯郸市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017699018dad1d9e
原文节选
第二十条（节选）　鼓励企业建设内部污水处理回用设施。
鼓励事项
-/
def check_f0d16e0372f3_20 : Rule := ⟨.encourage, "", none, "企业建设内部污水处理回用设施"⟩
theorem rule_f0d16e0372f3_20 (e : Evidence) (c : Claim) :
    review check_f0d16e0372f3_20 e c = .matchesText ↔ applies check_f0d16e0372f3_20 e c :=
  matches_iff check_f0d16e0372f3_20 e c
example : tests check_f0d16e0372f3_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《邯郸市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d907fab204bbc
原文节选
第五十条（节选）　鼓励燃气经营者和燃气用户参加燃气事故责任险。
鼓励事项
-/
def check_d2e797ab5d2c_50 : Rule := ⟨.encourage, "", none, "燃气经营者和燃气用户参加燃气事故责任险"⟩
theorem rule_d2e797ab5d2c_50 (e : Evidence) (c : Claim) :
    review check_d2e797ab5d2c_50 e c = .matchesText ↔ applies check_d2e797ab5d2c_50 e c :=
  matches_iff check_d2e797ab5d2c_50 e c
example : tests check_d2e797ab5d2c_50 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《邯郸市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ebb6044fd6755
原文节选
第六条（节选）　鼓励单位和个人通过捐赠、创办服务机构、提供志愿服务等方式参与爱国卫生公益活动。
鼓励事项
-/
def check_6106e8ddad70_6 : Rule := ⟨.encourage, "", none, "单位和个人通过捐赠、创办服务机构、提供志愿服务等方式参与爱国卫生公益活动"⟩
theorem rule_6106e8ddad70_6 (e : Evidence) (c : Claim) :
    review check_6106e8ddad70_6 e c = .matchesText ↔ applies check_6106e8ddad70_6 e c :=
  matches_iff check_6106e8ddad70_6 e c
example : tests check_6106e8ddad70_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《邯郸市电动自行车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191692bd93d30a1
原文节选
第八条（节选）　鼓励电动自行车及其蓄电池的生产者、销售者采取以旧换新、折价回购等方式回收废旧电动自行车以及蓄电池。
鼓励事项
-/
def check_780e22bf05d0_8 : Rule := ⟨.encourage, "", none, "电动自行车及其蓄电池的生产者、销售者采取以旧换新、折价回购等方式回收废旧电动自行车以及蓄电池"⟩
theorem rule_780e22bf05d0_8 (e : Evidence) (c : Claim) :
    review check_780e22bf05d0_8 e c = .matchesText ↔ applies check_780e22bf05d0_8 e c :=
  matches_iff check_780e22bf05d0_8 e c
example : tests check_780e22bf05d0_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《邯郸市电动自行车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191692bd93d30a1
原文节选
第十条（节选）　鼓励电动自行车所有人投保电动自行车第三者责任保险、人身伤害保险和财产损失保险。
鼓励事项
-/
def check_780e22bf05d0_10 : Rule := ⟨.encourage, "", none, "电动自行车所有人投保电动自行车第三者责任保险、人身伤害保险和财产损失保险"⟩
theorem rule_780e22bf05d0_10 (e : Evidence) (c : Claim) :
    review check_780e22bf05d0_10 e c = .matchesText ↔ applies check_780e22bf05d0_10 e c :=
  matches_iff check_780e22bf05d0_10 e c
example : tests check_780e22bf05d0_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《邯郸市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc126711d2dbc
原文节选
第十六条（节选）　鼓励既有住宅加装电梯。
鼓励事项
-/
def check_27b225a0a9f6_16 : Rule := ⟨.encourage, "", none, "既有住宅加装电梯"⟩
theorem rule_27b225a0a9f6_16 (e : Evidence) (c : Claim) :
    review check_27b225a0a9f6_16 e c = .matchesText ↔ applies check_27b225a0a9f6_16 e c :=
  matches_iff check_27b225a0a9f6_16 e c
example : tests check_27b225a0a9f6_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《邯郸市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc126711d2dbc
原文节选
第四十二条（节选）　鼓励电梯生产、使用管理、维护保养等单位投保电梯安全责任保险。
鼓励事项
-/
def check_27b225a0a9f6_42 : Rule := ⟨.encourage, "", none, "电梯生产、使用管理、维护保养等单位投保电梯安全责任保险"⟩
theorem rule_27b225a0a9f6_42 (e : Evidence) (c : Claim) :
    review check_27b225a0a9f6_42 e c = .matchesText ↔ applies check_27b225a0a9f6_42 e c :=
  matches_iff check_27b225a0a9f6_42 e c
example : tests check_27b225a0a9f6_42 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《邯郸市见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca538a6960270
原文节选
第二十五条（节选）　鼓励相关民营场所对上述人员给予优先优惠或者免费开放。
鼓励事项
-/
def check_4c1e339b97ca_25 : Rule := ⟨.encourage, "", none, "相关民营场所对上述人员给予优先优惠或者免费开放"⟩
theorem rule_4c1e339b97ca_25 (e : Evidence) (c : Claim) :
    review check_4c1e339b97ca_25 e c = .matchesText ↔ applies check_4c1e339b97ca_25 e c :=
  matches_iff check_4c1e339b97ca_25 e c
example : tests check_4c1e339b97ca_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
