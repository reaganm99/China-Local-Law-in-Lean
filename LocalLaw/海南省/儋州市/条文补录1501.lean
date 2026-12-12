import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《儋州市矿山生态修复规定》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919e1de4d73fb2
原文节选
第九条（节选）　鼓励本规定施行前已有的矿山按照绿色矿山建设规范进行升级改造。
鼓励事项
-/
def check_8287cffa24ff_9 : Rule := ⟨.encourage, "", none, "本规定施行前已有的矿山按照绿色矿山建设规范进行升级改造"⟩
theorem rule_8287cffa24ff_9 (e : Evidence) (c : Claim) :
    review check_8287cffa24ff_9 e c = .matchesText ↔ applies check_8287cffa24ff_9 e c :=
  matches_iff check_8287cffa24ff_9 e c
example : tests check_8287cffa24ff_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
