import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《阜阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a203f471c07a9
原文节选
第二十二条（节选）　支持投保知识产权保险。
支持事项
-/
def check_3c6a2eefc720_22 : Rule := ⟨.support, "", none, "投保知识产权保险"⟩
theorem rule_3c6a2eefc720_22 (e : Evidence) (c : Claim) :
    review check_3c6a2eefc720_22 e c = .matchesText ↔ applies check_3c6a2eefc720_22 e c :=
  matches_iff check_3c6a2eefc720_22 e c
example : tests check_3c6a2eefc720_22 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《阜阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a31cfde5378
原文节选
第十三条（节选）　鼓励中共党员、人大代表、政协委员和具有工程、评估、法律、会计、咨询等专业知识的业主参选业主委员会委员。
鼓励事项
-/
def check_abd2098a1b60_13 : Rule := ⟨.encourage, "", none, "中共党员、人大代表、政协委员和具有工程、评估、法律、会计、咨询等专业知识的业主参选业主委员会委员"⟩
theorem rule_abd2098a1b60_13 (e : Evidence) (c : Claim) :
    review check_abd2098a1b60_13 e c = .matchesText ↔ applies check_abd2098a1b60_13 e c :=
  matches_iff check_abd2098a1b60_13 e c
example : tests check_abd2098a1b60_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《阜阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a31cfde5378
原文节选
第二十四条（节选）　鼓励业主大会通过公开招标的方式选聘物业服务企业。
鼓励事项
-/
def check_abd2098a1b60_24 : Rule := ⟨.encourage, "", none, "业主大会通过公开招标的方式选聘物业服务企业"⟩
theorem rule_abd2098a1b60_24 (e : Evidence) (c : Claim) :
    review check_abd2098a1b60_24 e c = .matchesText ↔ applies check_abd2098a1b60_24 e c :=
  matches_iff check_abd2098a1b60_24 e c
example : tests check_abd2098a1b60_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《阜阳市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ce1f7183fff
原文节选
第四十条（节选）　鼓励燃气经营企业和燃气用户投保相关责任保险。
鼓励事项
-/
def check_20b1da958355_40 : Rule := ⟨.encourage, "", none, "燃气经营企业和燃气用户投保相关责任保险"⟩
theorem rule_20b1da958355_40 (e : Evidence) (c : Claim) :
    review check_20b1da958355_40 e c = .matchesText ↔ applies check_20b1da958355_40 e c :=
  matches_iff check_20b1da958355_40 e c
example : tests check_20b1da958355_40 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《阜阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d867cda5ded
原文节选
第二十五条（节选）　鼓励企业事业单位、社会组织对其职工、会员的文明行为给予表彰和奖励。
鼓励事项
-/
def check_a05c95beddff_25 : Rule := ⟨.encourage, "", none, "企业事业单位、社会组织对其职工、会员的文明行为给予表彰和奖励"⟩
theorem rule_a05c95beddff_25 (e : Evidence) (c : Claim) :
    review check_a05c95beddff_25 e c = .matchesText ↔ applies check_a05c95beddff_25 e c :=
  matches_iff check_a05c95beddff_25 e c
example : tests check_a05c95beddff_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《阜阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d867cda5ded
原文节选
第三十一条（节选）　鼓励有条件的单位向社会免费开放停车位和厕所。
鼓励事项
-/
def check_a05c95beddff_31 : Rule := ⟨.encourage, "", some "有条件的", "单位向社会免费开放停车位和厕所"⟩
theorem rule_a05c95beddff_31 (e : Evidence) (c : Claim) :
    review check_a05c95beddff_31 e c = .matchesText ↔ applies check_a05c95beddff_31 e c :=
  matches_iff check_a05c95beddff_31 e c
example : tests check_a05c95beddff_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《阜阳市消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e56eb2f2fda
原文节选
第十六条（节选）　鼓励设置具备火焰识别功能的视频监控系统。
鼓励事项
-/
def check_d5d737dec897_16 : Rule := ⟨.encourage, "", none, "设置具备火焰识别功能的视频监控系统"⟩
theorem rule_d5d737dec897_16 (e : Evidence) (c : Claim) :
    review check_d5d737dec897_16 e c = .matchesText ↔ applies check_d5d737dec897_16 e c :=
  matches_iff check_d5d737dec897_16 e c
example : tests check_d5d737dec897_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《阜阳市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba07154594c36
原文节选
第十二条（节选）　鼓励非物质文化遗产代表性项目保护单位、代表性传承人建设面向社会公众开放的专题展示馆或者传承体验中心。
鼓励事项
-/
def check_32ac79206290_12 : Rule := ⟨.encourage, "", none, "非物质文化遗产代表性项目保护单位、代表性传承人建设面向社会公众开放的专题展示馆或者传承体验中心"⟩
theorem rule_32ac79206290_12 (e : Evidence) (c : Claim) :
    review check_32ac79206290_12 e c = .matchesText ↔ applies check_32ac79206290_12 e c :=
  matches_iff check_32ac79206290_12 e c
example : tests check_32ac79206290_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《阜阳市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba07154594c36
原文节选
第十六条（节选）　鼓励行业协会等社会组织在村（社区）开展非物质文化遗产宣传、展示、交流等活动。
鼓励事项
-/
def check_32ac79206290_16 : Rule := ⟨.encourage, "", none, "行业协会等社会组织在村（社区）开展非物质文化遗产宣传、展示、交流等活动"⟩
theorem rule_32ac79206290_16 (e : Evidence) (c : Claim) :
    review check_32ac79206290_16 e c = .matchesText ↔ applies check_32ac79206290_16 e c :=
  matches_iff check_32ac79206290_16 e c
example : tests check_32ac79206290_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
