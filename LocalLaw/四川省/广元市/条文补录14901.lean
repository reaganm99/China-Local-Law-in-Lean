import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《广元市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e6aa760650e
原文节选
第十一条（节选）　市、县区人民政府应当根据本行政区域经济社会发展需要和水资源开发利用现状，选择水质良好、水量充沛的江河、湖泊、水库等确定为饮用水水源地，并确定备用水源地，保障应急状态下饮用水供应。
明示主体的整句履行义务
-/
def check_8c227f46cd81_11 : Rule :=
  ⟨"市、县区人民政府", "市、县区人民政府", "", "根据本行政区域经济社会发展需要和水资源开发利用现状，选择水质良好、水量充沛的江河、湖泊、水库等确定为饮用水水源地，并确定备用水源地，保障应急状态下饮用水供应", .duty⟩
theorem rule_8c227f46cd81_11 (e : Evidence) :
    review check_8c227f46cd81_11 e = outcome check_8c227f46cd81_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_8c227f46cd81_11.context = .yes ∧ e.party check_8c227f46cd81_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8c227f46cd81_11.action = .yes ∧ qualification check_8c227f46cd81_11 e = .yes :=
  review_iff check_8c227f46cd81_11 e
example : tests check_8c227f46cd81_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
