import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《贵港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fa0f054e06d4
原文节选
第八条（节选）　鼓励单位和个人参加城市市容和环境卫生志愿服务的公益活动。
鼓励事项
-/
def check_cb7414ef6d48_8 : Rule := ⟨.encourage, "", none, "单位和个人参加城市市容和环境卫生志愿服务的公益活动"⟩
theorem rule_cb7414ef6d48_8 (e : Evidence) (c : Claim) :
    review check_cb7414ef6d48_8 e c = .matchesText ↔ applies check_cb7414ef6d48_8 e c :=
  matches_iff check_cb7414ef6d48_8 e c
example : tests check_cb7414ef6d48_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fa0f054e06d4
原文节选
第三十条（节选）　鼓励单位和个人对厕所粪污进行无害化处理、资源化利用。
鼓励事项
-/
def check_cb7414ef6d48_30 : Rule := ⟨.encourage, "", none, "单位和个人对厕所粪污进行无害化处理、资源化利用"⟩
theorem rule_cb7414ef6d48_30 (e : Evidence) (c : Claim) :
    review check_cb7414ef6d48_30 e c = .matchesText ↔ applies check_cb7414ef6d48_30 e c :=
  matches_iff check_cb7414ef6d48_30 e c
example : tests check_cb7414ef6d48_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵港市鹏山保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb01863a56049d4ddb
原文节选
第三十一条（节选）　鼓励旅游景区使用清洁能源专用交通工具。
鼓励事项
-/
def check_9010004980d3_31 : Rule := ⟨.encourage, "", none, "旅游景区使用清洁能源专用交通工具"⟩
theorem rule_9010004980d3_31 (e : Evidence) (c : Claim) :
    review check_9010004980d3_31 e c = .matchesText ↔ applies check_9010004980d3_31 e c :=
  matches_iff check_9010004980d3_31 e c
example : tests check_9010004980d3_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
