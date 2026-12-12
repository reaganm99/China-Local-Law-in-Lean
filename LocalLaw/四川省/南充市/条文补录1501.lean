import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《南充市《四川省嘉陵江流域生态环境保护条例》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5503e296d95
原文节选
第二十九条（节选）　鼓励单位和个人通过投资、捐赠、志愿服务、科普宣传等方式参与生态环境保护和绿色发展工作。
鼓励事项
-/
def check_ca9bca9bef45_29 : Rule := ⟨.encourage, "", none, "单位和个人通过投资、捐赠、志愿服务、科普宣传等方式参与生态环境保护和绿色发展工作"⟩
theorem rule_ca9bca9bef45_29 (e : Evidence) (c : Claim) :
    review check_ca9bca9bef45_29 e c = .matchesText ↔ applies check_ca9bca9bef45_29 e c :=
  matches_iff check_ca9bca9bef45_29 e c
example : tests check_ca9bca9bef45_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南充市传统地方戏剧保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8f2607a020dc
原文节选
第十七条（节选）　鼓励代表性传承人、戏剧名角、优秀演员到学校兼职任教、建立工作室。
鼓励事项
-/
def check_4b4f180cab7f_17 : Rule := ⟨.encourage, "", none, "代表性传承人、戏剧名角、优秀演员到学校兼职任教、建立工作室"⟩
theorem rule_4b4f180cab7f_17 (e : Evidence) (c : Claim) :
    review check_4b4f180cab7f_17 e c = .matchesText ↔ applies check_4b4f180cab7f_17 e c :=
  matches_iff check_4b4f180cab7f_17 e c
example : tests check_4b4f180cab7f_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南充市传统地方戏剧保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8f2607a020dc
原文节选
第三十条（节选）　支持村（居）委会、民间文艺社团、戏剧爱好者举办传统地方戏剧演出活动。
支持事项
-/
def check_4b4f180cab7f_30 : Rule := ⟨.support, "", none, "村（居）委会、民间文艺社团、戏剧爱好者举办传统地方戏剧演出活动"⟩
theorem rule_4b4f180cab7f_30 (e : Evidence) (c : Claim) :
    review check_4b4f180cab7f_30 e c = .matchesText ↔ applies check_4b4f180cab7f_30 e c :=
  matches_iff check_4b4f180cab7f_30 e c
example : tests check_4b4f180cab7f_30 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南充市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9bd45350cd
原文节选
第十六条（节选）　鼓励对嘉陵江沿岸、城市重要街道、城市门户等重点区域周边的居住建筑立面进行公建化处理。
鼓励事项
-/
def check_cff42ec3936d_16 : Rule := ⟨.encourage, "", none, "对嘉陵江沿岸、城市重要街道、城市门户等重点区域周边的居住建筑立面进行公建化处理"⟩
theorem rule_cff42ec3936d_16 (e : Evidence) (c : Claim) :
    review check_cff42ec3936d_16 e c = .matchesText ↔ applies check_cff42ec3936d_16 e c :=
  matches_iff check_cff42ec3936d_16 e c
example : tests check_cff42ec3936d_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南充市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9bd45350cd
原文节选
第二十三条（节选）　鼓励在嘉陵江及其支流沿岸、城市重要公共空间配置城市雕塑、壁画、绿化造景或者艺术化的景观灯光、水景等公共环境艺术品。
鼓励事项
-/
def check_cff42ec3936d_23 : Rule := ⟨.encourage, "", none, "在嘉陵江及其支流沿岸、城市重要公共空间配置城市雕塑、壁画、绿化造景或者艺术化的景观灯光、水景等公共环境艺术品"⟩
theorem rule_cff42ec3936d_23 (e : Evidence) (c : Claim) :
    review check_cff42ec3936d_23 e c = .matchesText ↔ applies check_cff42ec3936d_23 e c :=
  matches_iff check_cff42ec3936d_23 e c
example : tests check_cff42ec3936d_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南充市城镇环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0473a7d3e7d2b
原文节选
第三十七条（节选）　鼓励商场、餐饮、宾馆、加油站等场所内的公用厕所在营业时间内向社会免费开放。
鼓励事项
-/
def check_421bb1e539e8_37 : Rule := ⟨.encourage, "", none, "商场、餐饮、宾馆、加油站等场所内的公用厕所在营业时间内向社会免费开放"⟩
theorem rule_421bb1e539e8_37 (e : Evidence) (c : Claim) :
    review check_421bb1e539e8_37 e c = .matchesText ↔ applies check_421bb1e539e8_37 e c :=
  matches_iff check_421bb1e539e8_37 e c
example : tests check_421bb1e539e8_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南充市朱德纪念地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1539df6df3a89
原文节选
第二十二条（节选）　鼓励机关、团体、企业事业单位和其他组织在朱德纪念地开展教育和纪念活动。
鼓励事项
-/
def check_2e0867b974c7_22 : Rule := ⟨.encourage, "", none, "机关、团体、企业事业单位和其他组织在朱德纪念地开展教育和纪念活动"⟩
theorem rule_2e0867b974c7_22 (e : Evidence) (c : Claim) :
    review check_2e0867b974c7_22 e c = .matchesText ↔ applies check_2e0867b974c7_22 e c :=
  matches_iff check_2e0867b974c7_22 e c
example : tests check_2e0867b974c7_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南充市朱德纪念地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1539df6df3a89
原文节选
第二十三条（节选）　鼓励和支持文艺工作者、文艺团体等创作和宣传朱德崇高思想和精神风范的文艺作品。
鼓励与支持事项
-/
def check_2e0867b974c7_23 : Rule := ⟨.both, "", none, "文艺工作者、文艺团体等创作和宣传朱德崇高思想和精神风范的文艺作品"⟩
theorem rule_2e0867b974c7_23 (e : Evidence) (c : Claim) :
    review check_2e0867b974c7_23 e c = .matchesText ↔ applies check_2e0867b974c7_23 e c :=
  matches_iff check_2e0867b974c7_23 e c
example : tests check_2e0867b974c7_23 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南充市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b3f596e3f60
原文节选
第二十一条（节选）　鼓励组织和个人将收藏的红色物质资源捐赠或者出借给档案馆、博物馆、纪念馆、图书馆和方志馆等收藏、研究单位进行保管、展览和研究。
鼓励事项
-/
def check_fc50e20508c1_21 : Rule := ⟨.encourage, "", none, "组织和个人将收藏的红色物质资源捐赠或者出借给档案馆、博物馆、纪念馆、图书馆和方志馆等收藏、研究单位进行保管、展览和研究"⟩
theorem rule_fc50e20508c1_21 (e : Evidence) (c : Claim) :
    review check_fc50e20508c1_21 e c = .matchesText ↔ applies check_fc50e20508c1_21 e c :=
  matches_iff check_fc50e20508c1_21 e c
example : tests check_fc50e20508c1_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南充市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b3f596e3f60
原文节选
第二十三条（节选）　鼓励公民、法人和其他组织运用自媒体等方式宣传、展示、传播红色资源。
鼓励事项
-/
def check_fc50e20508c1_23 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织运用自媒体等方式宣传、展示、传播红色资源"⟩
theorem rule_fc50e20508c1_23 (e : Evidence) (c : Claim) :
    review check_fc50e20508c1_23 e c = .matchesText ↔ applies check_fc50e20508c1_23 e c :=
  matches_iff check_fc50e20508c1_23 e c
example : tests check_fc50e20508c1_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南充市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b3f596e3f60
原文节选
第二十七条（节选）　鼓励在爱国主义教育基地、红色旧址遗址、纪念设施或者场所开展中国共产党党员、中国共产主义青年团团员、中国少年先锋队队员宣誓等活动。
鼓励事项
-/
def check_fc50e20508c1_27 : Rule := ⟨.encourage, "", none, "在爱国主义教育基地、红色旧址遗址、纪念设施或者场所开展中国共产党党员、中国共产主义青年团团员、中国少年先锋队队员宣誓等活动"⟩
theorem rule_fc50e20508c1_27 (e : Evidence) (c : Claim) :
    review check_fc50e20508c1_27 e c = .matchesText ↔ applies check_fc50e20508c1_27 e c :=
  matches_iff check_fc50e20508c1_27 e c
example : tests check_fc50e20508c1_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南充市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b3f596e3f60
原文节选
第三十三条（节选）　鼓励老党员、老干部、老战士、英雄模范、退役军人、烈士亲属等参加红色资源保护传承活动。
鼓励事项
-/
def check_fc50e20508c1_33 : Rule := ⟨.encourage, "", none, "老党员、老干部、老战士、英雄模范、退役军人、烈士亲属等参加红色资源保护传承活动"⟩
theorem rule_fc50e20508c1_33 (e : Evidence) (c : Claim) :
    review check_fc50e20508c1_33 e c = .matchesText ↔ applies check_fc50e20508c1_33 e c :=
  matches_iff check_fc50e20508c1_33 e c
example : tests check_fc50e20508c1_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
