import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《白山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bbe53af3a18
原文节选
第二十一条（节选）　鼓励支持秸秆还田、能源化利用、饲料化利用、收储运体系建设。
鼓励与支持事项
-/
def check_1b4b68a579c9_21 : Rule := ⟨.both, "", none, "秸秆还田、能源化利用、饲料化利用、收储运体系建设"⟩
theorem rule_1b4b68a579c9_21 (e : Evidence) (c : Claim) :
    review check_1b4b68a579c9_21 e c = .matchesText ↔ applies check_1b4b68a579c9_21 e c :=
  matches_iff check_1b4b68a579c9_21 e c
example : tests check_1b4b68a579c9_21 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《白山市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f067e32c5f2b
原文节选
第十二条（节选）　鼓励在行道树下建设具有雨水收集功能的植物种植池。
鼓励事项
-/
def check_a3f9aa505df8_12 : Rule := ⟨.encourage, "", none, "在行道树下建设具有雨水收集功能的植物种植池"⟩
theorem rule_a3f9aa505df8_12 (e : Evidence) (c : Claim) :
    review check_a3f9aa505df8_12 e c = .matchesText ↔ applies check_a3f9aa505df8_12 e c :=
  matches_iff check_a3f9aa505df8_12 e c
example : tests check_a3f9aa505df8_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《白山市室外公共体育设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a04656f015af0
原文节选
第五条（节选）　鼓励企业事业单位、社会组织和个人投资建设或者捐赠室外公共体育设施。
鼓励事项
-/
def check_c542d4b2f023_5 : Rule := ⟨.encourage, "", none, "企业事业单位、社会组织和个人投资建设或者捐赠室外公共体育设施"⟩
theorem rule_c542d4b2f023_5 (e : Evidence) (c : Claim) :
    review check_c542d4b2f023_5 e c = .matchesText ↔ applies check_c542d4b2f023_5 e c :=
  matches_iff check_c542d4b2f023_5 e c
example : tests check_c542d4b2f023_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《白山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882498f9f40461
原文节选
第六条（节选）　鼓励自媒体刊发、传播积极向上的文明用语、视频等宣传品。
鼓励事项
-/
def check_bc323a212755_6 : Rule := ⟨.encourage, "", none, "自媒体刊发、传播积极向上的文明用语、视频等宣传品"⟩
theorem rule_bc323a212755_6 (e : Evidence) (c : Claim) :
    review check_bc323a212755_6 e c = .matchesText ↔ applies check_bc323a212755_6 e c :=
  matches_iff check_bc323a212755_6 e c
example : tests check_bc323a212755_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《白山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882498f9f40461
原文节选
第二十二条（节选）　鼓励公民为需要帮助的人员拨打急救、报警等紧急服务电话呼救。
鼓励事项
-/
def check_bc323a212755_22 : Rule := ⟨.encourage, "", none, "公民为需要帮助的人员拨打急救、报警等紧急服务电话呼救"⟩
theorem rule_bc323a212755_22 (e : Evidence) (c : Claim) :
    review check_bc323a212755_22 e c = .matchesText ↔ applies check_bc323a212755_22 e c :=
  matches_iff check_bc323a212755_22 e c
example : tests check_bc323a212755_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《白山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882498f9f40461
原文节选
第二十三条（节选）　鼓励国家机关、企业事业单位和社会组织所属的体育健身设施、停车场、卫生间向公众开放。
鼓励事项
-/
def check_bc323a212755_23 : Rule := ⟨.encourage, "", none, "国家机关、企业事业单位和社会组织所属的体育健身设施、停车场、卫生间向公众开放"⟩
theorem rule_bc323a212755_23 (e : Evidence) (c : Claim) :
    review check_bc323a212755_23 e c = .matchesText ↔ applies check_bc323a212755_23 e c :=
  matches_iff check_bc323a212755_23 e c
example : tests check_bc323a212755_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
