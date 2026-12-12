import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《安阳市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a6b6259626488
原文节选
第二十九条（节选）　鼓励各类既有建筑转换为市政基础设施、公共服务设施、公共安全设施。
鼓励事项
-/
def check_5c2b80da91fe_29 : Rule := ⟨.encourage, "", none, "各类既有建筑转换为市政基础设施、公共服务设施、公共安全设施"⟩
theorem rule_5c2b80da91fe_29 (e : Evidence) (c : Claim) :
    review check_5c2b80da91fe_29 e c = .matchesText ↔ applies check_5c2b80da91fe_29 e c :=
  matches_iff check_5c2b80da91fe_29 e c
example : tests check_5c2b80da91fe_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e0096076118
原文节选
第三十一条（节选）　鼓励公众使用公共交通、自行车等绿色、低碳出行方式。
鼓励事项
-/
def check_69e1f0ff1adc_31 : Rule := ⟨.encourage, "", none, "公众使用公共交通、自行车等绿色、低碳出行方式"⟩
theorem rule_69e1f0ff1adc_31 (e : Evidence) (c : Claim) :
    review check_69e1f0ff1adc_31 e c = .matchesText ↔ applies check_69e1f0ff1adc_31 e c :=
  matches_iff check_69e1f0ff1adc_31 e c
example : tests check_69e1f0ff1adc_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安阳市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab29bd855e25
原文节选
第十一条（节选）　鼓励和支持国有企业、事业单位盘活闲置资产开展居家社区养老服务；
鼓励与支持事项
-/
def check_0f3e22b9d0dd_11 : Rule := ⟨.both, "", none, "国有企业、事业单位盘活闲置资产开展居家社区养老服务"⟩
theorem rule_0f3e22b9d0dd_11 (e : Evidence) (c : Claim) :
    review check_0f3e22b9d0dd_11 e c = .matchesText ↔ applies check_0f3e22b9d0dd_11 e c :=
  matches_iff check_0f3e22b9d0dd_11 e c
example : tests check_0f3e22b9d0dd_11 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e06fb9e4a17
原文节选
第九条（节选）　鼓励机关、企业事业单位和其他社会组织对其职工、成员在实施文明行为或者制止不文明行为中作出贡献者予以表彰奖励。
鼓励事项
-/
def check_72fe52c6eb0c_9 : Rule := ⟨.encourage, "", none, "机关、企业事业单位和其他社会组织对其职工、成员在实施文明行为或者制止不文明行为中作出贡献者予以表彰奖励"⟩
theorem rule_72fe52c6eb0c_9 (e : Evidence) (c : Claim) :
    review check_72fe52c6eb0c_9 e c = .matchesText ↔ applies check_72fe52c6eb0c_9 e c :=
  matches_iff check_72fe52c6eb0c_9 e c
example : tests check_72fe52c6eb0c_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91eb3dce31a6
原文节选
第七条（节选）　鼓励、支持运用人工智能等新一代信息技术发展智慧燃气。
鼓励与支持事项
-/
def check_d80167cab51c_7 : Rule := ⟨.both, "", none, "运用人工智能等新一代信息技术发展智慧燃气"⟩
theorem rule_d80167cab51c_7 (e : Evidence) (c : Claim) :
    review check_d80167cab51c_7 e c = .matchesText ↔ applies check_d80167cab51c_7 e c :=
  matches_iff check_d80167cab51c_7 e c
example : tests check_d80167cab51c_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
