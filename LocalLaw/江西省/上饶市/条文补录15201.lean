import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《上饶市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f3a46bc4
原文节选
第十四条（节选）　由市人民政府法制工作机构或者有关部门牵头起草的法规草案，市人民代表大会有关专门委员会或者市人民代表大会常务委员会的有关工作机构可以提前参与有关问题的调研、论证，提出意见和建议。
事项及完整规范内容核对·选择办理
-/
-- 主体栏为原句直接限定的对象或事项。事项本身需要符合要求时，不据此指定负责机关。
def check_fd807b6b9127_14 : Rule :=
  ⟨"由市人民政府法制工作机构或者有关部门牵头起草的法规草案", "市人民代表大会有关专门委员会或者市人民代表大会常务委员会的有关工作机构", "", "提前参与有关问题的调研、论证，提出意见和建议", .choice⟩
theorem rule_fd807b6b9127_14 (e : Evidence) :
    review check_fd807b6b9127_14 e = outcome check_fd807b6b9127_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_fd807b6b9127_14.context = .yes ∧ e.party check_fd807b6b9127_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fd807b6b9127_14.action = .yes ∧ qualification check_fd807b6b9127_14 e = .yes :=
  review_iff check_fd807b6b9127_14 e
example : tests check_fd807b6b9127_14 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
