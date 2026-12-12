import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《白银市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d809101799dcd62980c9b
原文节选
第二十七条（节选）　鼓励养犬人对所养犬只实行绝育手术。
鼓励事项
-/
def check_c6cc90aee13c_27 : Rule := ⟨.encourage, "", none, "养犬人对所养犬只实行绝育手术"⟩
theorem rule_c6cc90aee13c_27 (e : Evidence) (c : Claim) :
    review check_c6cc90aee13c_27 e c = .matchesText ↔ applies check_c6cc90aee13c_27 e c :=
  matches_iff check_c6cc90aee13c_27 e c
example : tests check_c6cc90aee13c_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《白银市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04267581e5fc0
原文节选
第二十四条（节选）　鼓励志愿者组织、其他社会组织和个人参与控制吸烟活动。
鼓励事项
-/
def check_e01d2490cd33_24 : Rule := ⟨.encourage, "", none, "志愿者组织、其他社会组织和个人参与控制吸烟活动"⟩
theorem rule_e01d2490cd33_24 (e : Evidence) (c : Claim) :
    review check_e01d2490cd33_24 e c = .matchesText ↔ applies check_e01d2490cd33_24 e c :=
  matches_iff check_e01d2490cd33_24 e c
example : tests check_e01d2490cd33_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《白银市祖厉河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04262b67d0d76
原文节选
第三十一条（节选）　鼓励社会资金参与祖厉河流域水环境保护与治理。
鼓励事项
-/
def check_0dfddc58cb18_31 : Rule := ⟨.encourage, "", none, "社会资金参与祖厉河流域水环境保护与治理"⟩
theorem rule_0dfddc58cb18_31 (e : Evidence) (c : Claim) :
    review check_0dfddc58cb18_31 e c = .matchesText ↔ applies check_0dfddc58cb18_31 e c :=
  matches_iff check_0dfddc58cb18_31 e c
example : tests check_0dfddc58cb18_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
