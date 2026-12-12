import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《朝阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01847a12edb72ef0
原文节选
第二十六条（节选）　鼓励沿街机关、企事业单位向社会免费开放厕所。
鼓励事项
-/
def check_7584c1216666_26 : Rule := ⟨.encourage, "", none, "沿街机关、企事业单位向社会免费开放厕所"⟩
theorem rule_7584c1216666_26 (e : Evidence) (c : Claim) :
    review check_7584c1216666_26 e c = .matchesText ↔ applies check_7584c1216666_26 e c :=
  matches_iff check_7584c1216666_26 e c
example : tests check_7584c1216666_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《朝阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0bda8ef6a7dd8
原文节选
第十八条（节选）　鼓励和支持生活垃圾源头减量、资源利用的新技术、新工艺的研发和应用。
鼓励与支持事项
-/
def check_56f412c2b1ac_18 : Rule := ⟨.both, "", none, "生活垃圾源头减量、资源利用的新技术、新工艺的研发和应用"⟩
theorem rule_56f412c2b1ac_18 (e : Evidence) (c : Claim) :
    review check_56f412c2b1ac_18 e c = .matchesText ↔ applies check_56f412c2b1ac_18 e c :=
  matches_iff check_56f412c2b1ac_18 e c
example : tests check_56f412c2b1ac_18 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《朝阳市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bdb1983c7b3a
原文节选
第二十九条（节选）　鼓励金融机构对守信主体在融资授信、利率费率、融资期限等方面给予优惠或者便利。
鼓励事项
-/
def check_a432044acb04_29 : Rule := ⟨.encourage, "", none, "金融机构对守信主体在融资授信、利率费率、融资期限等方面给予优惠或者便利"⟩
theorem rule_a432044acb04_29 (e : Evidence) (c : Claim) :
    review check_a432044acb04_29 e c = .matchesText ↔ applies check_a432044acb04_29 e c :=
  matches_iff check_a432044acb04_29 e c
example : tests check_a432044acb04_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
