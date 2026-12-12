import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《广元市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c0010d457cc4
原文节选
第二十条（节选）　鼓励培育发展各类行业协会、商会。
鼓励事项
-/
def check_d8e580e6f49d_20 : Rule := ⟨.encourage, "", none, "培育发展各类行业协会、商会"⟩
theorem rule_d8e580e6f49d_20 (e : Evidence) (c : Claim) :
    review check_d8e580e6f49d_20 e c = .matchesText ↔ applies check_d8e580e6f49d_20 e c :=
  matches_iff check_d8e580e6f49d_20 e c
example : tests check_d8e580e6f49d_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广元市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c0010d457cc4
原文节选
第三十九条（节选）　鼓励商事调解组织、行业调解组织、专业调解组织在商事纠纷多发领域充分发挥调解作用。
鼓励事项
-/
def check_d8e580e6f49d_39 : Rule := ⟨.encourage, "", none, "商事调解组织、行业调解组织、专业调解组织在商事纠纷多发领域充分发挥调解作用"⟩
theorem rule_d8e580e6f49d_39 (e : Evidence) (c : Claim) :
    review check_d8e580e6f49d_39 e c = .matchesText ↔ applies check_d8e580e6f49d_39 e c :=
  matches_iff check_d8e580e6f49d_39 e c
example : tests check_d8e580e6f49d_39 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广元市剑门蜀道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d7555c2661cd3
原文节选
第二十八条（节选）　鼓励组织和个人参与剑门蜀道保护和利用工作。
鼓励事项
-/
def check_d683bfa29475_28 : Rule := ⟨.encourage, "", none, "组织和个人参与剑门蜀道保护和利用工作"⟩
theorem rule_d683bfa29475_28 (e : Evidence) (c : Claim) :
    review check_d683bfa29475_28 e c = .matchesText ↔ applies check_d683bfa29475_28 e c :=
  matches_iff check_d683bfa29475_28 e c
example : tests check_d683bfa29475_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广元市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b320e5de1974
原文节选
第八条（节选）　鼓励单位和个人以捐资、认建、认养、植树纪念、志愿服务等形式参与城市园林绿化的建设和养护。
鼓励事项
-/
def check_861956b7227f_8 : Rule := ⟨.encourage, "", none, "单位和个人以捐资、认建、认养、植树纪念、志愿服务等形式参与城市园林绿化的建设和养护"⟩
theorem rule_861956b7227f_8 (e : Evidence) (c : Claim) :
    review check_861956b7227f_8 e c = .matchesText ↔ applies check_861956b7227f_8 e c :=
  matches_iff check_861956b7227f_8 e c
example : tests check_861956b7227f_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广元市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba77c766f0b1f
原文节选
第七条（节选）　鼓励社会资本参与海绵城市投资建设和运营管理；
鼓励事项
-/
def check_f0810309e45a_7 : Rule := ⟨.encourage, "", none, "社会资本参与海绵城市投资建设和运营管理"⟩
theorem rule_f0810309e45a_7 (e : Evidence) (c : Claim) :
    review check_f0810309e45a_7 e c = .matchesText ↔ applies check_f0810309e45a_7 e c :=
  matches_iff check_f0810309e45a_7 e c
example : tests check_f0810309e45a_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广元市红色革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769287848f211e
原文节选
第三十二条（节选）　鼓励非国有可移动代表性实物资源共享。
鼓励事项
-/
def check_51abef99a56e_32 : Rule := ⟨.encourage, "", none, "非国有可移动代表性实物资源共享"⟩
theorem rule_51abef99a56e_32 (e : Evidence) (c : Claim) :
    review check_51abef99a56e_32 e c = .matchesText ↔ applies check_51abef99a56e_32 e c :=
  matches_iff check_51abef99a56e_32 e c
example : tests check_51abef99a56e_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
