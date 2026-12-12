import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《驻马店市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08074c8210f9c
原文节选
第十三条（节选）　鼓励村民采取堆肥、生产沼气等方式就近就地处理易腐垃圾。
鼓励事项
-/
def check_31768060d934_13 : Rule := ⟨.encourage, "", none, "村民采取堆肥、生产沼气等方式就近就地处理易腐垃圾"⟩
theorem rule_31768060d934_13 (e : Evidence) (c : Claim) :
    review check_31768060d934_13 e c = .matchesText ↔ applies check_31768060d934_13 e c :=
  matches_iff check_31768060d934_13 e c
example : tests check_31768060d934_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《驻马店市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080744f230f8e
原文节选
第二十六条（节选）　鼓励支持社会资本在自然资源和规划主管部门的指导下参与修复治理工作。
鼓励与支持事项
-/
def check_5feb71f4ca71_26 : Rule := ⟨.both, "", none, "社会资本在自然资源和规划主管部门的指导下参与修复治理工作"⟩
theorem rule_5feb71f4ca71_26 (e : Evidence) (c : Claim) :
    review check_5feb71f4ca71_26 e c = .matchesText ↔ applies check_5feb71f4ca71_26 e c :=
  matches_iff check_5feb71f4ca71_26 e c
example : tests check_5feb71f4ca71_26 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《驻马店市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019197f9039453df
原文节选
第六条（节选）　鼓励和支持采用大数据、互联网、物联网等先进技术和科学管理手段提高电梯安全性能和管理水平。
鼓励与支持事项
-/
def check_a070b3695fb3_6 : Rule := ⟨.both, "", none, "采用大数据、互联网、物联网等先进技术和科学管理手段提高电梯安全性能和管理水平"⟩
theorem rule_a070b3695fb3_6 (e : Evidence) (c : Claim) :
    review check_a070b3695fb3_6 e c = .matchesText ↔ applies check_a070b3695fb3_6 e c :=
  matches_iff check_a070b3695fb3_6 e c
example : tests check_a070b3695fb3_6 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
