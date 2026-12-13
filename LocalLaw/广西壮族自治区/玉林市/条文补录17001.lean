import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《玉林市秸秆露天禁烧和综合利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a9007d944d8
原文节选
第二十条（节选）　市、县（市、区）人民政府应当支持发展以秸秆为基料的食用菌生产、以秸秆为原料的秸秆基质产业，采用清洁工艺生产以秸秆为原料的农业育苗钵、绿化草毯、土壤改良有机碳肥等。
同一主体整组行为的履行义务
-/
def check_3d3bfb6d609e_20 : Rule :=
  ⟨"本条适用范围与共同条件", "市、县（市、区）人民政府", "", "支持发展以秸秆为基料的食用菌生产、以秸秆为原料的秸秆基质产业，采用清洁工艺生产以秸秆为原料的农业育苗钵、绿化草毯、土壤改良有机碳肥等", .duty⟩
theorem rule_3d3bfb6d609e_20 (e : Evidence) :
    review check_3d3bfb6d609e_20 e = outcome check_3d3bfb6d609e_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_3d3bfb6d609e_20.context = .yes ∧ e.party check_3d3bfb6d609e_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3d3bfb6d609e_20.action = .yes ∧ qualification check_3d3bfb6d609e_20 e = .yes :=
  review_iff check_3d3bfb6d609e_20 e
example : tests check_3d3bfb6d609e_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
