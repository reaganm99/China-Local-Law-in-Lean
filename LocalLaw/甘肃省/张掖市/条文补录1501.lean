import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《张掖市城市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f9456e5691
原文节选
第四十条（节选）　鼓励属于非机动车的电动车购买相关责任保险。
鼓励事项
-/
def check_36941edfa4e5_40 : Rule := ⟨.encourage, "", none, "属于非机动车的电动车购买相关责任保险"⟩
theorem rule_36941edfa4e5_40 (e : Evidence) (c : Claim) :
    review check_36941edfa4e5_40 e c = .matchesText ↔ applies check_36941edfa4e5_40 e c :=
  matches_iff check_36941edfa4e5_40 e c
example : tests check_36941edfa4e5_40 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《张掖市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fe9f2d0362
原文节选
第八条（节选）　鼓励、支持社会资本投入大气污染防治。
鼓励与支持事项
-/
def check_6f8457095d3f_8 : Rule := ⟨.both, "", none, "社会资本投入大气污染防治"⟩
theorem rule_6f8457095d3f_8 (e : Evidence) (c : Claim) :
    review check_6f8457095d3f_8 e c = .matchesText ↔ applies check_6f8457095d3f_8 e c :=
  matches_iff check_6f8457095d3f_8 e c
example : tests check_6f8457095d3f_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
