import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《巴彦淖尔市农田灌溉用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf6135634e59
原文节选
第二十三条（节选）　鼓励将节水行为规范纳入村规民约。
鼓励事项
-/
def check_9230279037de_23 : Rule := ⟨.encourage, "", none, "将节水行为规范纳入村规民约"⟩
theorem rule_9230279037de_23 (e : Evidence) (c : Claim) :
    review check_9230279037de_23 e c = .matchesText ↔ applies check_9230279037de_23 e c :=
  matches_iff check_9230279037de_23 e c
example : tests check_9230279037de_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《巴彦淖尔市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ef4ec02f135a
原文节选
第十六条（节选）　鼓励临街单位向社会开放使用内部停车场。
鼓励事项
-/
def check_08783636acd4_16 : Rule := ⟨.encourage, "", none, "临街单位向社会开放使用内部停车场"⟩
theorem rule_08783636acd4_16 (e : Evidence) (c : Claim) :
    review check_08783636acd4_16 e c = .matchesText ↔ applies check_08783636acd4_16 e c :=
  matches_iff check_08783636acd4_16 e c
example : tests check_08783636acd4_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
