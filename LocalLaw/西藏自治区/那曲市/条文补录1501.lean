import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《那曲市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecbc0d9003e5d
原文节选
第二十九条（节选）　鼓励有条件的单位、企业、住宅小区将专用停车场向社会开放。
鼓励事项
-/
def check_758078a36296_29 : Rule := ⟨.encourage, "", some "有条件的", "单位、企业、住宅小区将专用停车场向社会开放"⟩
theorem rule_758078a36296_29 (e : Evidence) (c : Claim) :
    review check_758078a36296_29 e c = .matchesText ↔ applies check_758078a36296_29 e c :=
  matches_iff check_758078a36296_29 e c
example : tests check_758078a36296_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《那曲市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dd009e71084
原文节选
第二十六条（节选）　鼓励社会资本参与饮用水水源地生态保护、生态修复和补偿项目。
鼓励事项
-/
def check_fad54f77c27e_26 : Rule := ⟨.encourage, "", none, "社会资本参与饮用水水源地生态保护、生态修复和补偿项目"⟩
theorem rule_fad54f77c27e_26 (e : Evidence) (c : Claim) :
    review check_fad54f77c27e_26 e c = .matchesText ↔ applies check_fad54f77c27e_26 e c :=
  matches_iff check_fad54f77c27e_26 e c
example : tests check_fad54f77c27e_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
