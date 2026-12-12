import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《天水市伏羲文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bef6b7d59695d
原文节选
第二十七条（节选）　鼓励支持各类学校将伏羲文化纳入特色教学实践活动。
鼓励与支持事项
-/
def check_ca3df2e419b8_27 : Rule := ⟨.both, "", none, "各类学校将伏羲文化纳入特色教学实践活动"⟩
theorem rule_ca3df2e419b8_27 (e : Evidence) (c : Claim) :
    review check_ca3df2e419b8_27 e c = .matchesText ↔ applies check_ca3df2e419b8_27 e c :=
  matches_iff check_ca3df2e419b8_27 e c
example : tests check_ca3df2e419b8_27 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天水市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01799dda1b350cdf
原文节选
第十四条（节选）　鼓励和支持民间犬只救助组织和志愿者依法从事犬只收容、救助等活动。
鼓励与支持事项
-/
def check_00d8551127d1_14 : Rule := ⟨.both, "", none, "民间犬只救助组织和志愿者依法从事犬只收容、救助等活动"⟩
theorem rule_00d8551127d1_14 (e : Evidence) (c : Claim) :
    review check_00d8551127d1_14 e c = .matchesText ↔ applies check_00d8551127d1_14 e c :=
  matches_iff check_00d8551127d1_14 e c
example : tests check_00d8551127d1_14 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天水市武山旋鼓舞保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0ae7ed4328f1
原文节选
第十四条（节选）　鼓励支持中、小学校将武山旋鼓舞纳入特色教学实践活动。
鼓励与支持事项
-/
def check_d69c52f8a0f0_14 : Rule := ⟨.both, "", none, "中、小学校将武山旋鼓舞纳入特色教学实践活动"⟩
theorem rule_d69c52f8a0f0_14 (e : Evidence) (c : Claim) :
    review check_d69c52f8a0f0_14 e c = .matchesText ↔ applies check_d69c52f8a0f0_14 e c :=
  matches_iff check_d69c52f8a0f0_14 e c
example : tests check_d69c52f8a0f0_14 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天水市渭河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0667e93c628ad
原文节选
第十条（节选）　鼓励和支持企业事业单位、社会团体以及其他组织和个人等社会力量以投资、捐资等方式参与渭河流域生态保护和高质量发展工作。
鼓励与支持事项
-/
def check_0deb042d1e21_10 : Rule := ⟨.both, "", none, "企业事业单位、社会团体以及其他组织和个人等社会力量以投资、捐资等方式参与渭河流域生态保护和高质量发展工作"⟩
theorem rule_0deb042d1e21_10 (e : Evidence) (c : Claim) :
    review check_0deb042d1e21_10 e c = .matchesText ↔ applies check_0deb042d1e21_10 e c :=
  matches_iff check_0deb042d1e21_10 e c
example : tests check_0deb042d1e21_10 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天水市渭河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0667e93c628ad
原文节选
第二十七条（节选）　鼓励在二十五度以上坡地建设水土保持林。
鼓励事项
-/
def check_0deb042d1e21_27 : Rule := ⟨.encourage, "", none, "在二十五度以上坡地建设水土保持林"⟩
theorem rule_0deb042d1e21_27 (e : Evidence) (c : Claim) :
    review check_0deb042d1e21_27 e c = .matchesText ↔ applies check_0deb042d1e21_27 e c :=
  matches_iff check_0deb042d1e21_27 e c
example : tests check_0deb042d1e21_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《天水市花牛苹果产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a93495b14f9d
原文节选
第十八条（节选）　鼓励机关团体、企业事业单位、社会组织、新闻媒体和个人依法参与花牛苹果品牌宣传和产业文化传播活动。
鼓励事项
-/
def check_355c0388731a_18 : Rule := ⟨.encourage, "", none, "机关团体、企业事业单位、社会组织、新闻媒体和个人依法参与花牛苹果品牌宣传和产业文化传播活动"⟩
theorem rule_355c0388731a_18 (e : Evidence) (c : Claim) :
    review check_355c0388731a_18 e c = .matchesText ↔ applies check_355c0388731a_18 e c :=
  matches_iff check_355c0388731a_18 e c
example : tests check_355c0388731a_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
