import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《莆田市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b43f8bc5f4977
原文节选
第七条（节选）　鼓励企业、事业单位、社会组织和个人通过捐赠、投资、志愿服务等方式参与历史文化名城保护。
鼓励事项
-/
def check_13d559671429_7 : Rule := ⟨.encourage, "", none, "企业、事业单位、社会组织和个人通过捐赠、投资、志愿服务等方式参与历史文化名城保护"⟩
theorem rule_13d559671429_7 (e : Evidence) (c : Claim) :
    review check_13d559671429_7 e c = .matchesText ↔ applies check_13d559671429_7 e c :=
  matches_iff check_13d559671429_7 e c
example : tests check_13d559671429_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《莆田市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b43f8bc5f4977
原文节选
第二十三条（节选）　支持发展文化旅游、非物质文化遗产保护传承等相关业态。
支持事项
-/
def check_13d559671429_23 : Rule := ⟨.support, "", none, "发展文化旅游、非物质文化遗产保护传承等相关业态"⟩
theorem rule_13d559671429_23 (e : Evidence) (c : Claim) :
    review check_13d559671429_23 e c = .matchesText ↔ applies check_13d559671429_23 e c :=
  matches_iff check_13d559671429_23 e c
example : tests check_13d559671429_23 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《莆田市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05588f89e2764
原文节选
第十二条（节选）　鼓励通过屋顶绿化、墙体绿化、护坡绿化等多种形式进行立体绿化。
鼓励事项
-/
def check_11ff289ebeb2_12 : Rule := ⟨.encourage, "", none, "通过屋顶绿化、墙体绿化、护坡绿化等多种形式进行立体绿化"⟩
theorem rule_11ff289ebeb2_12 (e : Evidence) (c : Claim) :
    review check_11ff289ebeb2_12 e c = .matchesText ↔ applies check_11ff289ebeb2_12 e c :=
  matches_iff check_11ff289ebeb2_12 e c
example : tests check_11ff289ebeb2_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《莆田市城市生态绿心保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05584cde834b7
原文节选
第六条（节选）　鼓励企业事业单位、社会组织、志愿团体以及市民参与绿心保护工作。
鼓励事项
-/
def check_f705b891eeef_6 : Rule := ⟨.encourage, "", none, "企业事业单位、社会组织、志愿团体以及市民参与绿心保护工作"⟩
theorem rule_f705b891eeef_6 (e : Evidence) (c : Claim) :
    review check_f705b891eeef_6 e c = .matchesText ↔ applies check_f705b891eeef_6 e c :=
  matches_iff check_f705b891eeef_6 e c
example : tests check_f705b891eeef_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《莆田市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558686d02745
原文节选
第十六条（节选）　鼓励企业、社会团体、其他组织和个人开展奖教、助教活动。
鼓励事项
-/
def check_cbbd90c03a4a_16 : Rule := ⟨.encourage, "", none, "企业、社会团体、其他组织和个人开展奖教、助教活动"⟩
theorem rule_cbbd90c03a4a_16 (e : Evidence) (c : Claim) :
    review check_cbbd90c03a4a_16 e c = .matchesText ↔ applies check_cbbd90c03a4a_16 e c :=
  matches_iff check_cbbd90c03a4a_16 e c
example : tests check_cbbd90c03a4a_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《莆田市木兰溪流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a055881f36350f
原文节选
第六条（节选）　鼓励和支持公民、法人或者其他组织参与流域保护和监督。
鼓励与支持事项
-/
def check_e0ba4add2a02_6 : Rule := ⟨.both, "", none, "公民、法人或者其他组织参与流域保护和监督"⟩
theorem rule_e0ba4add2a02_6 (e : Evidence) (c : Claim) :
    review check_e0ba4add2a02_6 e c = .matchesText ↔ applies check_e0ba4add2a02_6 e c :=
  matches_iff check_e0ba4add2a02_6 e c
example : tests check_e0ba4add2a02_6 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《莆田市莆仙戏保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21bfbb410f03
原文节选
第十条（节选）　支持高层次人才参加国有院团、艺术院校公开招聘和引进。
支持事项
-/
def check_17ec0f94fb37_10 : Rule := ⟨.support, "", none, "高层次人才参加国有院团、艺术院校公开招聘和引进"⟩
theorem rule_17ec0f94fb37_10 (e : Evidence) (c : Claim) :
    review check_17ec0f94fb37_10 e c = .matchesText ↔ applies check_17ec0f94fb37_10 e c :=
  matches_iff check_17ec0f94fb37_10 e c
example : tests check_17ec0f94fb37_10 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
