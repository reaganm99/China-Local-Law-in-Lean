import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《吐鲁番市城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e009d41420062
原文节选
第八条（节选）　鼓励、支持社会组织和个人参加城乡环境卫生志愿服务和公益活动。
鼓励与支持事项
-/
def check_e4f296a0cd49_8 : Rule := ⟨.both, "", none, "社会组织和个人参加城乡环境卫生志愿服务和公益活动"⟩
theorem rule_e4f296a0cd49_8 (e : Evidence) (c : Claim) :
    review check_e4f296a0cd49_8 e c = .matchesText ↔ applies check_e4f296a0cd49_8 e c :=
  matches_iff check_e4f296a0cd49_8 e c
example : tests check_e4f296a0cd49_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吐鲁番市婚丧事宜移风易俗规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940234d57b0edf
原文节选
第七条（节选）　鼓励公民、法人和非法人组织积极参与婚丧事宜移风易俗志愿服务活动。
鼓励事项
-/
def check_80b63f73ca76_7 : Rule := ⟨.encourage, "", none, "公民、法人和非法人组织积极参与婚丧事宜移风易俗志愿服务活动"⟩
theorem rule_80b63f73ca76_7 (e : Evidence) (c : Claim) :
    review check_80b63f73ca76_7 e c = .matchesText ↔ applies check_80b63f73ca76_7 e c :=
  matches_iff check_80b63f73ca76_7 e c
example : tests check_80b63f73ca76_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吐鲁番市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b59069f7152d
原文节选
第二十二条（节选）　鼓励和支持开展扶贫、助残、救孤、济困、赈灾、捐赠以及助老、助学、助医等慈善活动,依法保护慈善组织和从事慈善活动人员的合法权益。
鼓励与支持事项
-/
def check_830dcdfbbb1d_22 : Rule := ⟨.both, "", none, "开展扶贫、助残、救孤、济困、赈灾、捐赠以及助老、助学、助医等慈善活动,依法保护慈善组织和从事慈善活动人员的合法权益"⟩
theorem rule_830dcdfbbb1d_22 (e : Evidence) (c : Claim) :
    review check_830dcdfbbb1d_22 e c = .matchesText ↔ applies check_830dcdfbbb1d_22 e c :=
  matches_iff check_830dcdfbbb1d_22 e c
example : tests check_830dcdfbbb1d_22 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吐鲁番市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b59069f7152d
原文节选
第二十三条（节选）　鼓励和支持国家机关、企事业单位、社会团体为开展志愿服务活动提供场所和其他便利条件。
鼓励与支持事项
-/
def check_830dcdfbbb1d_23 : Rule := ⟨.both, "", none, "国家机关、企事业单位、社会团体为开展志愿服务活动提供场所和其他便利条件"⟩
theorem rule_830dcdfbbb1d_23 (e : Evidence) (c : Claim) :
    review check_830dcdfbbb1d_23 e c = .matchesText ↔ applies check_830dcdfbbb1d_23 e c :=
  matches_iff check_830dcdfbbb1d_23 e c
example : tests check_830dcdfbbb1d_23 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吐鲁番市葡萄干质量管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ceefa3264774
原文节选
第十七条（节选）　鼓励葡萄干生产企业在其产品包装上使用产品信息防伪查询技术。
鼓励事项
-/
def check_c22d4a6dd07b_17 : Rule := ⟨.encourage, "", none, "葡萄干生产企业在其产品包装上使用产品信息防伪查询技术"⟩
theorem rule_c22d4a6dd07b_17 (e : Evidence) (c : Claim) :
    review check_c22d4a6dd07b_17 e c = .matchesText ↔ applies check_c22d4a6dd07b_17 e c :=
  matches_iff check_c22d4a6dd07b_17 e c
example : tests check_c22d4a6dd07b_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
