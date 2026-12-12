import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《庆阳市董志塬保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199288834553838
原文节选
第二十一条（节选）　鼓励有条件的单位和个人新建、改建或者扩建蓄水、提水工程。
鼓励事项
-/
def check_56798317ad8d_21 : Rule := ⟨.encourage, "", some "有条件的", "单位和个人新建、改建或者扩建蓄水、提水工程"⟩
theorem rule_56798317ad8d_21 (e : Evidence) (c : Claim) :
    review check_56798317ad8d_21 e c = .matchesText ↔ applies check_56798317ad8d_21 e c :=
  matches_iff check_56798317ad8d_21 e c
example : tests check_56798317ad8d_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《庆阳市董志塬保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199288834553838
原文节选
第三十八条（节选）　鼓励、支持单位和个人建立董志塬保护基金；
鼓励与支持事项
-/
def check_56798317ad8d_38 : Rule := ⟨.both, "", none, "单位和个人建立董志塬保护基金"⟩
theorem rule_56798317ad8d_38 (e : Evidence) (c : Claim) :
    review check_56798317ad8d_38 e c = .matchesText ↔ applies check_56798317ad8d_38 e c :=
  matches_iff check_56798317ad8d_38 e c
example : tests check_56798317ad8d_38 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
