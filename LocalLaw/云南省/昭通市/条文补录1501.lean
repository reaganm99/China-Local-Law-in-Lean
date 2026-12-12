import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《昭通市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f1313e96c7fa0
原文节选
第十条（节选）　鼓励和支持村（居）民委员会、村（居）民小组开展乡村清洁评比和相关创建活动。
鼓励与支持事项
-/
def check_27e85ef42534_10 : Rule := ⟨.both, "", none, "村（居）民委员会、村（居）民小组开展乡村清洁评比和相关创建活动"⟩
theorem rule_27e85ef42534_10 (e : Evidence) (c : Claim) :
    review check_27e85ef42534_10 e c = .matchesText ↔ applies check_27e85ef42534_10 e c :=
  matches_iff check_27e85ef42534_10 e c
example : tests check_27e85ef42534_10 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《昭通市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b018027480e746890
原文节选
第六条（节选）　鼓励企业事业单位和其他生产经营者采用新技术、新设备、新工艺防治扬尘污染。
鼓励事项
-/
def check_fa9499f38c15_6 : Rule := ⟨.encourage, "", none, "企业事业单位和其他生产经营者采用新技术、新设备、新工艺防治扬尘污染"⟩
theorem rule_fa9499f38c15_6 (e : Evidence) (c : Claim) :
    review check_fa9499f38c15_6 e c = .matchesText ↔ applies check_fa9499f38c15_6 e c :=
  matches_iff check_fa9499f38c15_6 e c
example : tests check_fa9499f38c15_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
