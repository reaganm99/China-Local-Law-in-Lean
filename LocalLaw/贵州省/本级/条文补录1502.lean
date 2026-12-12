import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《贵州省高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc0d8b1ad8
原文节选
第十条（节选）　支持企业采用高新技术改造和提升传统产业。
支持事项
-/
def check_bb0aaecca007_10 : Rule := ⟨.support, "", none, "企业采用高新技术改造和提升传统产业"⟩
theorem rule_bb0aaecca007_10 (e : Evidence) (c : Claim) :
    review check_bb0aaecca007_10 e c = .matchesText ↔ applies check_bb0aaecca007_10 e c :=
  matches_iff check_bb0aaecca007_10 e c
example : tests check_bb0aaecca007_10 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc0d8b1ad8
原文节选
第十八条（节选）　鼓励高新技术产业发展项目和高新技术企业向国家级和省级高新技术产业开发区或者高新技术产业基地集聚发展。
鼓励事项
-/
def check_bb0aaecca007_18 : Rule := ⟨.encourage, "", none, "高新技术产业发展项目和高新技术企业向国家级和省级高新技术产业开发区或者高新技术产业基地集聚发展"⟩
theorem rule_bb0aaecca007_18 (e : Evidence) (c : Claim) :
    review check_bb0aaecca007_18 e c = .matchesText ↔ applies check_bb0aaecca007_18 e c :=
  matches_iff check_bb0aaecca007_18 e c
example : tests check_bb0aaecca007_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc0d8b1ad8
原文节选
第二十六条（节选）　鼓励市、州人民政府和地区行政公署、县级人民政府设立高新技术产业发展专项资金。
鼓励事项
-/
def check_bb0aaecca007_26 : Rule := ⟨.encourage, "", none, "市、州人民政府和地区行政公署、县级人民政府设立高新技术产业发展专项资金"⟩
theorem rule_bb0aaecca007_26 (e : Evidence) (c : Claim) :
    review check_bb0aaecca007_26 e c = .matchesText ↔ applies check_bb0aaecca007_26 e c :=
  matches_iff check_bb0aaecca007_26 e c
example : tests check_bb0aaecca007_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc0d8b1ad8
原文节选
第二十七条（节选）　支持保险公司投资创业风险投资企业。
支持事项
-/
def check_bb0aaecca007_27 : Rule := ⟨.support, "", none, "保险公司投资创业风险投资企业"⟩
theorem rule_bb0aaecca007_27 (e : Evidence) (c : Claim) :
    review check_bb0aaecca007_27 e c = .matchesText ↔ applies check_bb0aaecca007_27 e c :=
  matches_iff check_bb0aaecca007_27 e c
example : tests check_bb0aaecca007_27 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
