import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《温州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb08180168129dddc4014b
原文节选
第十九条（节选）　市、县（市、区）人民政府应当根据有关规定，对见义勇为人员、无偿献血者、造血干细胞捐献者、志愿服务人员和道德模范等给予激励、帮扶。
明示主体的整句履行义务
-/
def check_32d176ff7408_19 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "", "根据有关规定，对见义勇为人员、无偿献血者、造血干细胞捐献者、志愿服务人员和道德模范等给予激励、帮扶", .duty⟩
theorem rule_32d176ff7408_19 (e : Evidence) :
    review check_32d176ff7408_19 e = outcome check_32d176ff7408_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_32d176ff7408_19.context = .yes ∧ e.party check_32d176ff7408_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_32d176ff7408_19.action = .yes ∧ qualification check_32d176ff7408_19 e = .yes :=
  review_iff check_32d176ff7408_19 e
example : tests check_32d176ff7408_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
