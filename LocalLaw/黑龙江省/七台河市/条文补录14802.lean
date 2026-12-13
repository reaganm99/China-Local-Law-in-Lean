import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《七台河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177052f97731f4f
原文节选
第八条（节选）　市、县（区）人民政府应当建立文明行为电子信息数据库，记录公民参加慈善公益、志愿服务等文明行为和受到处罚的不文明行为。
适用语境与履行义务
-/
def check_eeaafe91fb3f_8 : Rule :=
  ⟨"市、县（区）人民政府", "市、县（区）人民政府", "", "建立文明行为电子信息数据库，记录公民参加慈善公益、志愿服务等文明行为和受到处罚的不文明行为", .duty⟩
theorem rule_eeaafe91fb3f_8 (e : Evidence) :
    review check_eeaafe91fb3f_8 e = outcome check_eeaafe91fb3f_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_eeaafe91fb3f_8.context = .yes ∧ e.party check_eeaafe91fb3f_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eeaafe91fb3f_8.action = .yes ∧ qualification check_eeaafe91fb3f_8 e = .yes :=
  review_iff check_eeaafe91fb3f_8 e
example : tests check_eeaafe91fb3f_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
