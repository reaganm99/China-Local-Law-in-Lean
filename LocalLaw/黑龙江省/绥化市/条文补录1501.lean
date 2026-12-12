import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《绥化市规模以下畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019467bb0e5e6014
原文节选
第十二条（节选）　鼓励畜禽养殖专业户、畜禽养殖散户委托第三方处置企业对畜禽养殖废弃物代为综合利用和无害化处理。
鼓励事项
-/
def check_7b4c070c6a9b_12 : Rule := ⟨.encourage, "", none, "畜禽养殖专业户、畜禽养殖散户委托第三方处置企业对畜禽养殖废弃物代为综合利用和无害化处理"⟩
theorem rule_7b4c070c6a9b_12 (e : Evidence) (c : Claim) :
    review check_7b4c070c6a9b_12 e c = .matchesText ↔ applies check_7b4c070c6a9b_12 e c :=
  matches_iff check_7b4c070c6a9b_12 e c
example : tests check_7b4c070c6a9b_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
