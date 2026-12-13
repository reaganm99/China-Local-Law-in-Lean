import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《襄阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3aab785ad7
原文节选
第二十七条（节选）　市、县（市、区）人民政府应当科学规划、合理布局，建设完善公共交通、环境卫生、公共文化体育、公益宣传、新时代文明实践中心、无障碍设施等城市文明建设基础设施和公共服务体系，促进城市文明建设。
适用语境与履行义务
-/
def check_67eb48eeb82e_27 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "", "科学规划、合理布局，建设完善公共交通、环境卫生、公共文化体育、公益宣传、新时代文明实践中心、无障碍设施等城市文明建设基础设施和公共服务体系，促进城市文明建设", .duty⟩
theorem rule_67eb48eeb82e_27 (e : Evidence) :
    review check_67eb48eeb82e_27 e = outcome check_67eb48eeb82e_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_67eb48eeb82e_27.context = .yes ∧ e.party check_67eb48eeb82e_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_67eb48eeb82e_27.action = .yes ∧ qualification check_67eb48eeb82e_27 e = .yes :=
  review_iff check_67eb48eeb82e_27 e
example : tests check_67eb48eeb82e_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
