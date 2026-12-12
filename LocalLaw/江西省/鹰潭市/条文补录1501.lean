import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《鹰潭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e094030dc205a
原文节选
第二十四条（节选）　鼓励公共场所管理单位在公共场所设置文明行为提示牌。
鼓励事项
-/
def check_5847a1d72e0f_24 : Rule := ⟨.encourage, "", none, "公共场所管理单位在公共场所设置文明行为提示牌"⟩
theorem rule_5847a1d72e0f_24 (e : Evidence) (c : Claim) :
    review check_5847a1d72e0f_24 e c = .matchesText ↔ applies check_5847a1d72e0f_24 e c :=
  matches_iff check_5847a1d72e0f_24 e c
example : tests check_5847a1d72e0f_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《鹰潭市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101725538892f6a0b
原文节选
第十八条（节选）　鼓励共享已建信息基础设施。
鼓励事项
-/
def check_bc6261e59dc5_18 : Rule := ⟨.encourage, "", none, "共享已建信息基础设施"⟩
theorem rule_bc6261e59dc5_18 (e : Evidence) (c : Claim) :
    review check_bc6261e59dc5_18 e c = .matchesText ↔ applies check_bc6261e59dc5_18 e c :=
  matches_iff check_bc6261e59dc5_18 e c
example : tests check_bc6261e59dc5_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
