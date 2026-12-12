import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《宁夏回族自治区社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194f812445c7935
原文节选
第九条（节选）　鼓励、支持公民、法人和其他组织参与社会救助。
鼓励与支持事项
-/
def check_719fa6e5c2d3_9 : Rule := ⟨.both, "", none, "公民、法人和其他组织参与社会救助"⟩
theorem rule_719fa6e5c2d3_9 (e : Evidence) (c : Claim) :
    review check_719fa6e5c2d3_9 e c = .matchesText ↔ applies check_719fa6e5c2d3_9 e c :=
  matches_iff check_719fa6e5c2d3_9 e c
example : tests check_719fa6e5c2d3_9 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁夏回族自治区社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194f812445c7935
原文节选
第三十六条（节选）　鼓励、支持实施特殊困难老年人家庭适老化改造或者残疾人家庭无障碍改造。
鼓励与支持事项
-/
def check_719fa6e5c2d3_36 : Rule := ⟨.both, "", none, "实施特殊困难老年人家庭适老化改造或者残疾人家庭无障碍改造"⟩
theorem rule_719fa6e5c2d3_36 (e : Evidence) (c : Claim) :
    review check_719fa6e5c2d3_36 e c = .matchesText ↔ applies check_719fa6e5c2d3_36 e c :=
  matches_iff check_719fa6e5c2d3_36 e c
example : tests check_719fa6e5c2d3_36 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
