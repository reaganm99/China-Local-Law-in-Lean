import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《凉山彝族自治州禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7d440aa8243a
原文节选
第六条（节选）　鼓励和支持社会组织、社会工作专业人才和志愿者参与禁毒宣传、戒毒康复等社会工作和志愿服务。
鼓励与支持事项
-/
def check_baacb5e44359_6 : Rule := ⟨.both, "", none, "社会组织、社会工作专业人才和志愿者参与禁毒宣传、戒毒康复等社会工作和志愿服务"⟩
theorem rule_baacb5e44359_6 (e : Evidence) (c : Claim) :
    review check_baacb5e44359_6 e c = .matchesText ↔ applies check_baacb5e44359_6 e c :=
  matches_iff check_baacb5e44359_6 e c
example : tests check_baacb5e44359_6 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《凉山彝族自治州艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e017491100dc707d3
原文节选
第十一条（节选）　鼓励和支持中小学校、中等职业学校、高等学校开展以艾滋病防治为主题的课外活动或者志愿者服务活动。
鼓励与支持事项
-/
def check_24060305691a_11 : Rule := ⟨.both, "", none, "中小学校、中等职业学校、高等学校开展以艾滋病防治为主题的课外活动或者志愿者服务活动"⟩
theorem rule_24060305691a_11 (e : Evidence) (c : Claim) :
    review check_24060305691a_11 e c = .matchesText ↔ applies check_24060305691a_11 e c :=
  matches_iff check_24060305691a_11 e c
example : tests check_24060305691a_11 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
