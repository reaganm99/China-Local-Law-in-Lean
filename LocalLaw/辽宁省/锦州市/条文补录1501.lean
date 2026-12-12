import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《锦州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193523d104d7306
原文节选
第十三条（节选）　鼓励电动自行车所有人投保车辆第三者责任保险、人身意外伤害保险和财产损失保险等相关责任保险。
鼓励事项
-/
def check_ffa451c7b02c_13 : Rule := ⟨.encourage, "", none, "电动自行车所有人投保车辆第三者责任保险、人身意外伤害保险和财产损失保险等相关责任保险"⟩
theorem rule_ffa451c7b02c_13 (e : Evidence) (c : Claim) :
    review check_ffa451c7b02c_13 e c = .matchesText ↔ applies check_ffa451c7b02c_13 e c :=
  matches_iff check_ffa451c7b02c_13 e c
example : tests check_ffa451c7b02c_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《锦州市红色资源保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf84e93c81f2f
原文节选
第七条（节选）　鼓励单位和个人以捐赠、资助、志愿服务等方式参与红色资源的保护与传承。
鼓励事项
-/
def check_5de7790272c4_7 : Rule := ⟨.encourage, "", none, "单位和个人以捐赠、资助、志愿服务等方式参与红色资源的保护与传承"⟩
theorem rule_5de7790272c4_7 (e : Evidence) (c : Claim) :
    review check_5de7790272c4_7 e c = .matchesText ↔ applies check_5de7790272c4_7 e c :=
  matches_iff check_5de7790272c4_7 e c
example : tests check_5de7790272c4_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《锦州市红色资源保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf84e93c81f2f
原文节选
第二十三条（节选）　鼓励社会各界开展与红色资源有关的理论和应用研究。
鼓励事项
-/
def check_5de7790272c4_23 : Rule := ⟨.encourage, "", none, "社会各界开展与红色资源有关的理论和应用研究"⟩
theorem rule_5de7790272c4_23 (e : Evidence) (c : Claim) :
    review check_5de7790272c4_23 e c = .matchesText ↔ applies check_5de7790272c4_23 e c :=
  matches_iff check_5de7790272c4_23 e c
example : tests check_5de7790272c4_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
