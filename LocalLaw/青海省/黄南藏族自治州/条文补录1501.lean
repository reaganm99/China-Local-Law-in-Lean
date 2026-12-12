import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《黄南藏族自治州城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada0183595a37ca2f84
原文节选
第七条（节选）　鼓励公民、法人及其分支机构和其他组织参与住所地城乡社区治理活动。
鼓励事项
-/
def check_d296dc6e4d52_7 : Rule := ⟨.encourage, "", none, "公民、法人及其分支机构和其他组织参与住所地城乡社区治理活动"⟩
theorem rule_d296dc6e4d52_7 (e : Evidence) (c : Claim) :
    review check_d296dc6e4d52_7 e c = .matchesText ↔ applies check_d296dc6e4d52_7 e c :=
  matches_iff check_d296dc6e4d52_7 e c
example : tests check_d296dc6e4d52_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黄南藏族自治州城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada0183595a37ca2f84
原文节选
第二十七条（节选）　鼓励和支持各类公益组织为村（居）民提供服务。
鼓励与支持事项
-/
def check_d296dc6e4d52_27 : Rule := ⟨.both, "", none, "各类公益组织为村（居）民提供服务"⟩
theorem rule_d296dc6e4d52_27 (e : Evidence) (c : Claim) :
    review check_d296dc6e4d52_27 e c = .matchesText ↔ applies check_d296dc6e4d52_27 e c :=
  matches_iff check_d296dc6e4d52_27 e c
example : tests check_d296dc6e4d52_27 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黄南藏族自治州城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada0183595a37ca2f84
原文节选
第四十二条（节选）　鼓励支持社会资本投资建设城乡社区综合服务设施。
鼓励与支持事项
-/
def check_d296dc6e4d52_42 : Rule := ⟨.both, "", none, "社会资本投资建设城乡社区综合服务设施"⟩
theorem rule_d296dc6e4d52_42 (e : Evidence) (c : Claim) :
    review check_d296dc6e4d52_42 e c = .matchesText ↔ applies check_d296dc6e4d52_42 e c :=
  matches_iff check_d296dc6e4d52_42 e c
example : tests check_d296dc6e4d52_42 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
