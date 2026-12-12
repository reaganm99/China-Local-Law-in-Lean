import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《海北藏族自治州社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938bf63e934099
原文节选
第二十八条（节选）　鼓励企业事业单位、社会团体及其他组织参照法律规定设立人民调解委员会。
鼓励事项
-/
def check_70dc30a3bc9b_28 : Rule := ⟨.encourage, "", none, "企业事业单位、社会团体及其他组织参照法律规定设立人民调解委员会"⟩
theorem rule_70dc30a3bc9b_28 (e : Evidence) (c : Claim) :
    review check_70dc30a3bc9b_28 e c = .matchesText ↔ applies check_70dc30a3bc9b_28 e c :=
  matches_iff check_70dc30a3bc9b_28 e c
example : tests check_70dc30a3bc9b_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
