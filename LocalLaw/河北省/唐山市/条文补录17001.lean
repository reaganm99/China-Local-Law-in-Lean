import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《唐山市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2ab6383fe1
原文节选
第四十三条（节选）　城市供水主管部门和卫生健康、公安等部门应当对二次供水设施建设进行监督，督促建设单位严格执行相关标准规范，落实技术、卫生和安全防范等要求，确保工程建设质量。
同一主体整组行为的履行义务
-/
def check_8f7c494d0a49_43 : Rule :=
  ⟨"本条适用范围与共同条件", "城市供水主管部门和卫生健康、公安等部门", "", "对二次供水设施建设进行监督，督促建设单位严格执行相关标准规范，落实技术、卫生和安全防范等要求，确保工程建设质量", .duty⟩
theorem rule_8f7c494d0a49_43 (e : Evidence) :
    review check_8f7c494d0a49_43 e = outcome check_8f7c494d0a49_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_8f7c494d0a49_43.context = .yes ∧ e.party check_8f7c494d0a49_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8f7c494d0a49_43.action = .yes ∧ qualification check_8f7c494d0a49_43 e = .yes :=
  review_iff check_8f7c494d0a49_43 e
example : tests check_8f7c494d0a49_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
