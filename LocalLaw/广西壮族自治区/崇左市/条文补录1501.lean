import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《崇左市优化营商环境规定》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190529262330ba4
原文节选
第五条（节选）　鼓励采取长期租赁、先租后让、租让结合、弹性年期出让等方式供应工业用地。
鼓励事项
-/
def check_cca7a7a95ac1_5 : Rule := ⟨.encourage, "", none, "采取长期租赁、先租后让、租让结合、弹性年期出让等方式供应工业用地"⟩
theorem rule_cca7a7a95ac1_5 (e : Evidence) (c : Claim) :
    review check_cca7a7a95ac1_5 e c = .matchesText ↔ applies check_cca7a7a95ac1_5 e c :=
  matches_iff check_cca7a7a95ac1_5 e c
example : tests check_cca7a7a95ac1_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《崇左市农村留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b0821184e2ab4
原文节选
第九条（节选）　鼓励外出务工的父母携带未成年子女共同生活或者一方留家照料。
鼓励事项
-/
def check_7e40c4a6a930_9 : Rule := ⟨.encourage, "", none, "外出务工的父母携带未成年子女共同生活或者一方留家照料"⟩
theorem rule_7e40c4a6a930_9 (e : Evidence) (c : Claim) :
    review check_7e40c4a6a930_9 e c = .matchesText ↔ applies check_7e40c4a6a930_9 e c :=
  matches_iff check_7e40c4a6a930_9 e c
example : tests check_7e40c4a6a930_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《崇左市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b6843bd4b2a73
原文节选
第十五条（节选）　鼓励农贸市场开办者对自产食用农产品销售者免收或者减收场地使用费。
鼓励事项
-/
def check_c26643a69b90_15 : Rule := ⟨.encourage, "", none, "农贸市场开办者对自产食用农产品销售者免收或者减收场地使用费"⟩
theorem rule_c26643a69b90_15 (e : Evidence) (c : Claim) :
    review check_c26643a69b90_15 e c = .matchesText ↔ applies check_c26643a69b90_15 e c :=
  matches_iff check_c26643a69b90_15 e c
example : tests check_c26643a69b90_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
