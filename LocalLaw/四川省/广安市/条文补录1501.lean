import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《广安市公共餐具饮具消毒管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175643bdbe93385
原文节选
第十四条（节选）　鼓励餐饮服务提供者使用集中消毒的公共餐具、饮具。
鼓励事项
-/
def check_b074ccfd5f01_14 : Rule := ⟨.encourage, "", none, "餐饮服务提供者使用集中消毒的公共餐具、饮具"⟩
theorem rule_b074ccfd5f01_14 (e : Evidence) (c : Claim) :
    review check_b074ccfd5f01_14 e c = .matchesText ↔ applies check_b074ccfd5f01_14 e c :=
  matches_iff check_b074ccfd5f01_14 e c
example : tests check_b074ccfd5f01_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4798321e4a
原文节选
第三十条（节选）　鼓励发展屋顶绿化、垂直绿化等多种形式的立体绿化和开放式绿化。
鼓励事项
-/
def check_95a3f9332520_30 : Rule := ⟨.encourage, "", none, "发展屋顶绿化、垂直绿化等多种形式的立体绿化和开放式绿化"⟩
theorem rule_95a3f9332520_30 (e : Evidence) (c : Claim) :
    review check_95a3f9332520_30 e c = .matchesText ↔ applies check_95a3f9332520_30 e c :=
  matches_iff check_95a3f9332520_30 e c
example : tests check_95a3f9332520_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855cd4c76e3919
原文节选
第三十三条（节选）　鼓励国家机关、企业事业单位、社会团体、其他组织和个人为志愿服务等公益活动提供场所和其他便利条件。
鼓励事项
-/
def check_f7999c9f8478_33 : Rule := ⟨.encourage, "", none, "国家机关、企业事业单位、社会团体、其他组织和个人为志愿服务等公益活动提供场所和其他便利条件"⟩
theorem rule_f7999c9f8478_33 (e : Evidence) (c : Claim) :
    review check_f7999c9f8478_33 e c = .matchesText ↔ applies check_f7999c9f8478_33 e c :=
  matches_iff check_f7999c9f8478_33 e c
example : tests check_f7999c9f8478_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855cd4c76e3919
原文节选
第三十七条（节选）　鼓励用人单位在同等条件下优先招录、聘用道德模范、身边好人、优秀志愿者、见义勇为等先进人物。
鼓励事项
-/
def check_f7999c9f8478_37 : Rule := ⟨.encourage, "", none, "用人单位在同等条件下优先招录、聘用道德模范、身边好人、优秀志愿者、见义勇为等先进人物"⟩
theorem rule_f7999c9f8478_37 (e : Evidence) (c : Claim) :
    review check_f7999c9f8478_37 e c = .matchesText ↔ applies check_f7999c9f8478_37 e c :=
  matches_iff check_f7999c9f8478_37 e c
example : tests check_f7999c9f8478_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广安市西溪河岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e8f28848d0088
原文节选
第七条（节选）　鼓励社会资本有序参与西溪河岸线保护和利用。
鼓励事项
-/
def check_35c5acb87b53_7 : Rule := ⟨.encourage, "", none, "社会资本有序参与西溪河岸线保护和利用"⟩
theorem rule_35c5acb87b53_7 (e : Evidence) (c : Claim) :
    review check_35c5acb87b53_7 e c = .matchesText ↔ applies check_35c5acb87b53_7 e c :=
  matches_iff check_35c5acb87b53_7 e c
example : tests check_35c5acb87b53_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《邓小平故里历史文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddabf8b8c21b4
原文节选
第三十条（节选）　鼓励和支持对邓小平故里历史文化遗存的永续传承、合理利用、有序开放。
鼓励与支持事项
-/
def check_23d23624f703_30 : Rule := ⟨.both, "", none, "对邓小平故里历史文化遗存的永续传承、合理利用、有序开放"⟩
theorem rule_23d23624f703_30 (e : Evidence) (c : Claim) :
    review check_23d23624f703_30 e c = .matchesText ↔ applies check_23d23624f703_30 e c :=
  matches_iff check_23d23624f703_30 e c
example : tests check_23d23624f703_30 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《邓小平故里历史文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddabf8b8c21b4
原文节选
第三十六条（节选）　鼓励和支持国家机关、企业事业单位、社会团体等在邓小平故里开展党史党性教育、改革开放史教育等爱国主义教育活动。
鼓励与支持事项
-/
def check_23d23624f703_36 : Rule := ⟨.both, "", none, "国家机关、企业事业单位、社会团体等在邓小平故里开展党史党性教育、改革开放史教育等爱国主义教育活动"⟩
theorem rule_23d23624f703_36 (e : Evidence) (c : Claim) :
    review check_23d23624f703_36 e c = .matchesText ↔ applies check_23d23624f703_36 e c :=
  matches_iff check_23d23624f703_36 e c
example : tests check_23d23624f703_36 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《邓小平故里历史文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddabf8b8c21b4
原文节选
第三十七条（节选）　鼓励和支持创作宣传邓小平丰功伟绩与品格风范、传播邓小平理论的文化艺术作品。
鼓励与支持事项
-/
def check_23d23624f703_37 : Rule := ⟨.both, "", none, "创作宣传邓小平丰功伟绩与品格风范、传播邓小平理论的文化艺术作品"⟩
theorem rule_23d23624f703_37 (e : Evidence) (c : Claim) :
    review check_23d23624f703_37 e c = .matchesText ↔ applies check_23d23624f703_37 e c :=
  matches_iff check_23d23624f703_37 e c
example : tests check_23d23624f703_37 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
