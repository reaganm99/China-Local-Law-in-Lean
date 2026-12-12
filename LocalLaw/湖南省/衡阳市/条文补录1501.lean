import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《衡阳市平安村社区建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018df2dd5e2f3fee
原文节选
第二条（节选）　鼓励社会各界通过捐赠、公益赞助等方式参与平安村、社区建设。
鼓励事项
-/
def check_59f11169e48f_2 : Rule := ⟨.encourage, "", none, "社会各界通过捐赠、公益赞助等方式参与平安村、社区建设"⟩
theorem rule_59f11169e48f_2 (e : Evidence) (c : Claim) :
    review check_59f11169e48f_2 e c = .matchesText ↔ applies check_59f11169e48f_2 e c :=
  matches_iff check_59f11169e48f_2 e c
example : tests check_59f11169e48f_2 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《衡阳市慈善促进若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a96102b0350dc
原文节选
第二条（节选）　鼓励企业、行业协会商会、学校、医院、科研院所等依法设立慈善组织。
鼓励事项
-/
def check_972c0a77ac30_2 : Rule := ⟨.encourage, "", none, "企业、行业协会商会、学校、医院、科研院所等依法设立慈善组织"⟩
theorem rule_972c0a77ac30_2 (e : Evidence) (c : Claim) :
    review check_972c0a77ac30_2 e c = .matchesText ↔ applies check_972c0a77ac30_2 e c :=
  matches_iff check_972c0a77ac30_2 e c
example : tests check_972c0a77ac30_2 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《衡阳市慈善促进若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a96102b0350dc
原文节选
第三条（节选）　鼓励国家机关、企业事业单位和其他组织为开展慈善活动提供场所和其他便利条件。
鼓励事项
-/
def check_972c0a77ac30_3 : Rule := ⟨.encourage, "", none, "国家机关、企业事业单位和其他组织为开展慈善活动提供场所和其他便利条件"⟩
theorem rule_972c0a77ac30_3 (e : Evidence) (c : Claim) :
    review check_972c0a77ac30_3 e c = .matchesText ↔ applies check_972c0a77ac30_3 e c :=
  matches_iff check_972c0a77ac30_3 e c
example : tests check_972c0a77ac30_3 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
