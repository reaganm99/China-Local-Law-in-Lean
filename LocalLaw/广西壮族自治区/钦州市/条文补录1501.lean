import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《钦州市传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8ab219017a8e672e130431
原文节选
第三十条（节选）　鼓励、支持对传统村落的红色文化、英雄文化、楹联文化、书院文化、岭南文化、坭兴陶文化、海丝文化等优秀历史文化的挖掘、整理、阐释和合理利用。
鼓励与支持事项
-/
def check_7e4f1afb9755_30 : Rule := ⟨.both, "", none, "对传统村落的红色文化、英雄文化、楹联文化、书院文化、岭南文化、坭兴陶文化、海丝文化等优秀历史文化的挖掘、整理、阐释和合理利用"⟩
theorem rule_7e4f1afb9755_30 (e : Evidence) (c : Claim) :
    review check_7e4f1afb9755_30 e c = .matchesText ↔ applies check_7e4f1afb9755_30 e c :=
  matches_iff check_7e4f1afb9755_30 e c
example : tests check_7e4f1afb9755_30 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《钦州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b0826802d2ae3
原文节选
第十一条（节选）　支持利用道路、广场、绿地以及公共交通场站等公共设施的地下空间建设公共停车场。
支持事项
-/
def check_4110ab6fce75_11 : Rule := ⟨.support, "", none, "利用道路、广场、绿地以及公共交通场站等公共设施的地下空间建设公共停车场"⟩
theorem rule_4110ab6fce75_11 (e : Evidence) (c : Claim) :
    review check_4110ab6fce75_11 e c = .matchesText ↔ applies check_4110ab6fce75_11 e c :=
  matches_iff check_4110ab6fce75_11 e c
example : tests check_4110ab6fce75_11 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《钦州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b0826802d2ae3
原文节选
第二十三条（节选）　鼓励商业设施、写字楼、旅游景区、体育场馆等单位的专用停车场在空闲时段向社会开放。
鼓励事项
-/
def check_4110ab6fce75_23 : Rule := ⟨.encourage, "", none, "商业设施、写字楼、旅游景区、体育场馆等单位的专用停车场在空闲时段向社会开放"⟩
theorem rule_4110ab6fce75_23 (e : Evidence) (c : Claim) :
    review check_4110ab6fce75_23 e c = .matchesText ↔ applies check_4110ab6fce75_23 e c :=
  matches_iff check_4110ab6fce75_23 e c
example : tests check_4110ab6fce75_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《钦州市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6daaa1d4c64
原文节选
第三十条（节选）　鼓励和支持在历史文化街区内展示具有钦州特色的民俗风情、民间艺术、传统手工技艺等。
鼓励与支持事项
-/
def check_c2d1111a3d47_30 : Rule := ⟨.both, "", none, "在历史文化街区内展示具有钦州特色的民俗风情、民间艺术、传统手工技艺等"⟩
theorem rule_c2d1111a3d47_30 (e : Evidence) (c : Claim) :
    review check_c2d1111a3d47_30 e c = .matchesText ↔ applies check_c2d1111a3d47_30 e c :=
  matches_iff check_c2d1111a3d47_30 e c
example : tests check_c2d1111a3d47_30 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《钦州市坭兴陶土资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824dc52672c
原文节选
第七条（节选）　鼓励投资者依法开采和利用坭兴陶土资源。
鼓励事项
-/
def check_5dae1cc927b7_7 : Rule := ⟨.encourage, "", none, "投资者依法开采和利用坭兴陶土资源"⟩
theorem rule_5dae1cc927b7_7 (e : Evidence) (c : Claim) :
    review check_5dae1cc927b7_7 e c = .matchesText ↔ applies check_5dae1cc927b7_7 e c :=
  matches_iff check_5dae1cc927b7_7 e c
example : tests check_5dae1cc927b7_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
