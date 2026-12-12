import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《四平市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727936ba7d7792
原文节选
第七条（节选）　鼓励动物保护组织、宠物行业协会等社会团体和其他民间组织参与犬只领养、救助等活动。
鼓励事项
-/
def check_039b165116c3_7 : Rule := ⟨.encourage, "", none, "动物保护组织、宠物行业协会等社会团体和其他民间组织参与犬只领养、救助等活动"⟩
theorem rule_039b165116c3_7 (e : Evidence) (c : Claim) :
    review check_039b165116c3_7 e c = .matchesText ↔ applies check_039b165116c3_7 e c :=
  matches_iff check_039b165116c3_7 e c
example : tests check_039b165116c3_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四平市矛盾纠纷化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666f9c58e513d
原文节选
第十五条（节选）　鼓励企业事业单位、社会组织和个人通过社会捐赠、公益赞助、志愿服务等方式积极参与矛盾纠纷化解。
鼓励事项
-/
def check_61c55e089472_15 : Rule := ⟨.encourage, "", none, "企业事业单位、社会组织和个人通过社会捐赠、公益赞助、志愿服务等方式积极参与矛盾纠纷化解"⟩
theorem rule_61c55e089472_15 (e : Evidence) (c : Claim) :
    review check_61c55e089472_15 e c = .matchesText ↔ applies check_61c55e089472_15 e c :=
  matches_iff check_61c55e089472_15 e c
example : tests check_61c55e089472_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
