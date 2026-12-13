import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《济宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bac59e0f62ab9
原文节选
第三十二条（节选）　市、县（市）公安机关应当根据养犬管理工作需要设立犬只收容救助留检场所，收留处置流浪、送交、暂扣、没收的犬只。
明示主体的整句履行义务
-/
def check_1d38b14489e8_32 : Rule :=
  ⟨"市、县（市）公安机关", "市、县（市）公安机关", "", "根据养犬管理工作需要设立犬只收容救助留检场所，收留处置流浪、送交、暂扣、没收的犬只", .duty⟩
theorem rule_1d38b14489e8_32 (e : Evidence) :
    review check_1d38b14489e8_32 e = outcome check_1d38b14489e8_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_1d38b14489e8_32.context = .yes ∧ e.party check_1d38b14489e8_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1d38b14489e8_32.action = .yes ∧ qualification check_1d38b14489e8_32 e = .yes :=
  review_iff check_1d38b14489e8_32 e
example : tests check_1d38b14489e8_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
