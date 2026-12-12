import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《伊春市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be310af763a6f
原文节选
第二十三条（节选）　鼓励沿街单位向社会公众免费开放卫生间。
鼓励事项
-/
def check_4fdea2e1b9e2_23 : Rule := ⟨.encourage, "", none, "沿街单位向社会公众免费开放卫生间"⟩
theorem rule_4fdea2e1b9e2_23 (e : Evidence) (c : Claim) :
    review check_4fdea2e1b9e2_23 e c = .matchesText ↔ applies check_4fdea2e1b9e2_23 e c :=
  matches_iff check_4fdea2e1b9e2_23 e c
example : tests check_4fdea2e1b9e2_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《伊春市红松保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184ac98399741f3
原文节选
第八条（节选）　鼓励单位和个人通过捐献资金、认领等方式参与红松保护活动。
鼓励事项
-/
def check_5c992a948841_8 : Rule := ⟨.encourage, "", none, "单位和个人通过捐献资金、认领等方式参与红松保护活动"⟩
theorem rule_5c992a948841_8 (e : Evidence) (c : Claim) :
    review check_5c992a948841_8 e c = .matchesText ↔ applies check_5c992a948841_8 e c :=
  matches_iff check_5c992a948841_8 e c
example : tests check_5c992a948841_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
