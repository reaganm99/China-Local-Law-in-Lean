import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《牡丹江市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1438f633868e2
原文节选
第六条（节选）　鼓励单位、社会组织和个人以投资、捐资、捐赠、认建、认养等形式参与城市绿化建设和养护。
鼓励事项
-/
def check_cbc12a4c2d66_6 : Rule := ⟨.encourage, "", none, "单位、社会组织和个人以投资、捐资、捐赠、认建、认养等形式参与城市绿化建设和养护"⟩
theorem rule_cbc12a4c2d66_6 (e : Evidence) (c : Claim) :
    review check_cbc12a4c2d66_6 e c = .matchesText ↔ applies check_cbc12a4c2d66_6 e c :=
  matches_iff check_cbc12a4c2d66_6 e c
example : tests check_cbc12a4c2d66_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《牡丹江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143908c4511f4
原文节选
第十一条（节选）　鼓励积极参与济困救灾、敬老救孤、恤病助残、法律援助、文化支教、环境保护、健康指导等方面的志愿服务和其他慈善公益活动。
鼓励事项
-/
def check_dddb7f1c173c_11 : Rule := ⟨.encourage, "", none, "积极参与济困救灾、敬老救孤、恤病助残、法律援助、文化支教、环境保护、健康指导等方面的志愿服务和其他慈善公益活动"⟩
theorem rule_dddb7f1c173c_11 (e : Evidence) (c : Claim) :
    review check_dddb7f1c173c_11 e c = .matchesText ↔ applies check_dddb7f1c173c_11 e c :=
  matches_iff check_dddb7f1c173c_11 e c
example : tests check_dddb7f1c173c_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《牡丹江市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017705110c751d0f
原文节选
第九条（节选）　鼓励单位和个人以捐赠、捐助、志愿服务等方式参与红色文化遗存保护利用工作。
鼓励事项
-/
def check_a2f0d393d55a_9 : Rule := ⟨.encourage, "", none, "单位和个人以捐赠、捐助、志愿服务等方式参与红色文化遗存保护利用工作"⟩
theorem rule_a2f0d393d55a_9 (e : Evidence) (c : Claim) :
    review check_a2f0d393d55a_9 e c = .matchesText ↔ applies check_a2f0d393d55a_9 e c :=
  matches_iff check_a2f0d393d55a_9 e c
example : tests check_a2f0d393d55a_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《牡丹江市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017705110c751d0f
原文节选
第二十六条（节选）　鼓励社会各界开展与红色文化遗存有关的理论和应用研究。
鼓励事项
-/
def check_a2f0d393d55a_26 : Rule := ⟨.encourage, "", none, "社会各界开展与红色文化遗存有关的理论和应用研究"⟩
theorem rule_a2f0d393d55a_26 (e : Evidence) (c : Claim) :
    review check_a2f0d393d55a_26 e c = .matchesText ↔ applies check_a2f0d393d55a_26 e c :=
  matches_iff check_a2f0d393d55a_26 e c
example : tests check_a2f0d393d55a_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《镜泊湖水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be9b058fd4e1b
原文节选
第五条（节选）　鼓励社会资本参与镜泊湖水生态环境保护。
鼓励事项
-/
def check_7621443fc67e_5 : Rule := ⟨.encourage, "", none, "社会资本参与镜泊湖水生态环境保护"⟩
theorem rule_7621443fc67e_5 (e : Evidence) (c : Claim) :
    review check_7621443fc67e_5 e c = .matchesText ↔ applies check_7621443fc67e_5 e c :=
  matches_iff check_7621443fc67e_5 e c
example : tests check_7621443fc67e_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
