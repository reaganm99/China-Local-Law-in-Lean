import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《武威市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978b19a58634d1
原文节选
第七条（节选）　不符合强制性国家标准的电动自行车和未列入《道路机动车辆生产企业及产品公告》的电动摩托车、低速电动车不得在本市生产和销售。
适用语境与禁止行为
-/
def check_c4522fdc9e03_7 : Rule :=
  ⟨"不符合强制性国家标准的电动自行车和未列入《道路机动车辆生产企业及产品公告》的电动摩托车、低速电动车", "不符合强制性国家标准的电动自行车和未列入《道路机动车辆生产企业及产品公告》的电动摩托车、低速电动车", "", "在本市生产和销售", .ban⟩
theorem rule_c4522fdc9e03_7 (e : Evidence) :
    review check_c4522fdc9e03_7 e = outcome check_c4522fdc9e03_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_c4522fdc9e03_7.context = .yes ∧ e.party check_c4522fdc9e03_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c4522fdc9e03_7.action = .yes ∧ qualification check_c4522fdc9e03_7 e = .yes :=
  review_iff check_c4522fdc9e03_7 e
example : tests check_c4522fdc9e03_7 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
