import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《池州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b8497fa484167
原文节选
第十条（节选）　市和县、区人民政府应当按照城乡统筹的要求组织开展城乡环境卫生综合整治，提高城乡环境卫生整体水平。
适用语境与履行义务
-/
def check_1d40e6196a55_10 : Rule :=
  ⟨"市和县、区人民政府", "市和县、区人民政府", "", "按照城乡统筹的要求组织开展城乡环境卫生综合整治，提高城乡环境卫生整体水平", .duty⟩
theorem rule_1d40e6196a55_10 (e : Evidence) :
    review check_1d40e6196a55_10 e = outcome check_1d40e6196a55_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_1d40e6196a55_10.context = .yes ∧ e.party check_1d40e6196a55_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1d40e6196a55_10.action = .yes ∧ qualification check_1d40e6196a55_10 e = .yes :=
  review_iff check_1d40e6196a55_10 e
example : tests check_1d40e6196a55_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
