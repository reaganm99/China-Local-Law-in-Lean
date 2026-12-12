import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《宜昌市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb690500d6016909c0687c00c8
原文节选
第二十二条（节选）　鼓励和支持依法开展非物质文化遗产代表性项目的国内外交流与合作。
鼓励与支持事项
-/
def check_66c0ca4d7260_22 : Rule := ⟨.both, "", none, "依法开展非物质文化遗产代表性项目的国内外交流与合作"⟩
theorem rule_66c0ca4d7260_22 (e : Evidence) (c : Claim) :
    review check_66c0ca4d7260_22 e c = .matchesText ↔ applies check_66c0ca4d7260_22 e c :=
  matches_iff check_66c0ca4d7260_22 e c
example : tests check_66c0ca4d7260_22 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
