import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《六安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b848d1c31536e
原文节选
第十六条（节选）　鼓励建设生态林荫停车场。
鼓励事项
-/
def check_82f56865cb01_16 : Rule := ⟨.encourage, "", none, "建设生态林荫停车场"⟩
theorem rule_82f56865cb01_16 (e : Evidence) (c : Claim) :
    review check_82f56865cb01_16 e c = .matchesText ↔ applies check_82f56865cb01_16 e c :=
  matches_iff check_82f56865cb01_16 e c
example : tests check_82f56865cb01_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《六安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760787f41237ad
原文节选
第三十二条（节选）　鼓励单位和个人主动参与门前包卫生、包绿化、包秩序等活动。
鼓励事项
-/
def check_31e7b31fb763_32 : Rule := ⟨.encourage, "", none, "单位和个人主动参与门前包卫生、包绿化、包秩序等活动"⟩
theorem rule_31e7b31fb763_32 (e : Evidence) (c : Claim) :
    review check_31e7b31fb763_32 e c = .matchesText ↔ applies check_31e7b31fb763_32 e c :=
  matches_iff check_31e7b31fb763_32 e c
example : tests check_31e7b31fb763_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《六安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760787f41237ad
原文节选
第三十四条（节选）　鼓励用人单位按照规定在同等条件下优先录用、聘用道德模范、身边好人、优秀志愿者等先进人物。
鼓励事项
-/
def check_31e7b31fb763_34 : Rule := ⟨.encourage, "", none, "用人单位按照规定在同等条件下优先录用、聘用道德模范、身边好人、优秀志愿者等先进人物"⟩
theorem rule_31e7b31fb763_34 (e : Evidence) (c : Claim) :
    review check_31e7b31fb763_34 e c = .matchesText ↔ applies check_31e7b31fb763_34 e c :=
  matches_iff check_31e7b31fb763_34 e c
example : tests check_31e7b31fb763_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
