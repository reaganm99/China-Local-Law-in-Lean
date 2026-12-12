import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《惠州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d6278545b1e61
原文节选
第十九条（节选）　鼓励国家机关、企业事业单位、社会团体和其他组织等向公众开放内设运动场、停车场、厕所等服务设施。
鼓励事项
-/
def check_43dc1652ebf3_19 : Rule := ⟨.encourage, "", none, "国家机关、企业事业单位、社会团体和其他组织等向公众开放内设运动场、停车场、厕所等服务设施"⟩
theorem rule_43dc1652ebf3_19 (e : Evidence) (c : Claim) :
    review check_43dc1652ebf3_19 e c = .matchesText ↔ applies check_43dc1652ebf3_19 e c :=
  matches_iff check_43dc1652ebf3_19 e c
example : tests check_43dc1652ebf3_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《惠州市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde35db575fe0
原文节选
第十四条（节选）　鼓励公众通过多种渠道主动关注、依法传播暴雨预警信号以及相关信息。
鼓励事项
-/
def check_827649f3ef20_14 : Rule := ⟨.encourage, "", none, "公众通过多种渠道主动关注、依法传播暴雨预警信号以及相关信息"⟩
theorem rule_827649f3ef20_14 (e : Evidence) (c : Claim) :
    review check_827649f3ef20_14 e c = .matchesText ↔ applies check_827649f3ef20_14 e c :=
  matches_iff check_827649f3ef20_14 e c
example : tests check_827649f3ef20_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《惠州市西枝江水系水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b18305163e8
原文节选
第二十三条（节选）　鼓励和支持西枝江流域企业事业单位和其他生产经营者委托有治理能力的单位运营其防治污染设施或者实施污染治理。
鼓励与支持事项
-/
def check_0faa1de155e8_23 : Rule := ⟨.both, "", none, "西枝江流域企业事业单位和其他生产经营者委托有治理能力的单位运营其防治污染设施或者实施污染治理"⟩
theorem rule_0faa1de155e8_23 (e : Evidence) (c : Claim) :
    review check_0faa1de155e8_23 e c = .matchesText ↔ applies check_0faa1de155e8_23 e c :=
  matches_iff check_0faa1de155e8_23 e c
example : tests check_0faa1de155e8_23 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《惠州西湖风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174206c1bc46e2a
原文节选
第七条（节选）　鼓励自然人、法人或者其他组织依法通过设立社会基金、捐赠、认种认养等方式参与惠州西湖风景名胜区的保护。
鼓励事项
-/
def check_ac2da1bd71ad_7 : Rule := ⟨.encourage, "", none, "自然人、法人或者其他组织依法通过设立社会基金、捐赠、认种认养等方式参与惠州西湖风景名胜区的保护"⟩
theorem rule_ac2da1bd71ad_7 (e : Evidence) (c : Claim) :
    review check_ac2da1bd71ad_7 e c = .matchesText ↔ applies check_ac2da1bd71ad_7 e c :=
  matches_iff check_ac2da1bd71ad_7 e c
example : tests check_ac2da1bd71ad_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
