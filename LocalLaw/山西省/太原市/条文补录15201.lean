import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《太原市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179b22f45623856
原文节选
第二十条（节选）　市、县（市、区）社区治理工作应当在本级党委的领导下，坚持政府治理为主导、居民需求为导向、改革创新为动力，构建党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的城乡社区治理体系，建设人人有责、人人尽责、人人享有的社会治理共同体。
事项及完整规范内容核对·履行义务
-/
-- 主体栏为原句直接限定的对象或事项。事项本身需要符合要求时，不据此指定负责机关。
def check_d8e921adfebe_20 : Rule :=
  ⟨"市、县（市、区）社区治理工作", "市、县（市、区）社区治理工作", "", "在本级党委的领导下，坚持政府治理为主导、居民需求为导向、改革创新为动力，构建党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的城乡社区治理体系，建设人人有责、人人尽责、人人享有的社会治理共同体", .duty⟩
theorem rule_d8e921adfebe_20 (e : Evidence) :
    review check_d8e921adfebe_20 e = outcome check_d8e921adfebe_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_d8e921adfebe_20.context = .yes ∧ e.party check_d8e921adfebe_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d8e921adfebe_20.action = .yes ∧ qualification check_d8e921adfebe_20 e = .yes :=
  review_iff check_d8e921adfebe_20 e
example : tests check_d8e921adfebe_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
