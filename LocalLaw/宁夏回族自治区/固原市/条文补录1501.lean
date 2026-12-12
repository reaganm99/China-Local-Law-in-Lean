import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《固原古城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a036e7919225bb
原文节选
第七条（节选）　鼓励公民、法人和其他组织通过志愿服务、捐助、提供线索等方式参与固原古城遗址的保护、管理、利用工作。
鼓励事项
-/
def check_0f3af937d1a9_7 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织通过志愿服务、捐助、提供线索等方式参与固原古城遗址的保护、管理、利用工作"⟩
theorem rule_0f3af937d1a9_7 (e : Evidence) (c : Claim) :
    review check_0f3af937d1a9_7 e c = .matchesText ↔ applies check_0f3af937d1a9_7 e c :=
  matches_iff check_0f3af937d1a9_7 e c
example : tests check_0f3af937d1a9_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《固原市北朝隋唐墓地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167975f005e1ddb
原文节选
第八条（节选）　鼓励社会各界、国内外组织和个人通过捐赠等方式资助保护固原北朝隋唐墓地。
鼓励事项
-/
def check_0562b9d3673a_8 : Rule := ⟨.encourage, "", none, "社会各界、国内外组织和个人通过捐赠等方式资助保护固原北朝隋唐墓地"⟩
theorem rule_0562b9d3673a_8 (e : Evidence) (c : Claim) :
    review check_0562b9d3673a_8 e c = .matchesText ↔ applies check_0562b9d3673a_8 e c :=
  matches_iff check_0562b9d3673a_8 e c
example : tests check_0562b9d3673a_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《固原市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a0263fc4a613a
原文节选
第八条（节选）　鼓励个人参与文明行为促进活动。
鼓励事项
-/
def check_17f1a77338db_8 : Rule := ⟨.encourage, "", none, "个人参与文明行为促进活动"⟩
theorem rule_17f1a77338db_8 (e : Evidence) (c : Claim) :
    review check_17f1a77338db_8 e c = .matchesText ↔ applies check_17f1a77338db_8 e c :=
  matches_iff check_17f1a77338db_8 e c
example : tests check_17f1a77338db_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《固原市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36d6f28a64f3
原文节选
第六条（节选）　鼓励单位和个人捐赠与红色文化遗址保护有关的文献资料和实物。
鼓励事项
-/
def check_131dc940e8c6_6 : Rule := ⟨.encourage, "", none, "单位和个人捐赠与红色文化遗址保护有关的文献资料和实物"⟩
theorem rule_131dc940e8c6_6 (e : Evidence) (c : Claim) :
    review check_131dc940e8c6_6 e c = .matchesText ↔ applies check_131dc940e8c6_6 e c :=
  matches_iff check_131dc940e8c6_6 e c
example : tests check_131dc940e8c6_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《固原市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36d6f28a64f3
原文节选
第三十二条（节选）　鼓励红色文化遗址对社会公众开放。
鼓励事项
-/
def check_131dc940e8c6_32 : Rule := ⟨.encourage, "", none, "红色文化遗址对社会公众开放"⟩
theorem rule_131dc940e8c6_32 (e : Evidence) (c : Claim) :
    review check_131dc940e8c6_32 e c = .matchesText ↔ applies check_131dc940e8c6_32 e c :=
  matches_iff check_131dc940e8c6_32 e c
example : tests check_131dc940e8c6_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
