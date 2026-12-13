import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《合肥市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae0912d173f
原文节选
第五十一条（节选）　市人民政府、有关部门以及城市轨道交通建设运营单位应当储备必要的应急物资，配备专业应急救援装备，建立专业应急救援队伍，根据需要建立专职或者志愿消防队、微型消防站，招募志愿者参与公共安全防范与应急处置工作。
整句前提与履行义务
-/
def check_e1d4b77b5a38_51 : Rule :=
  ⟨"市人民政府、有关部门以及城市轨道交通建设运营单位", "市人民政府、有关部门以及城市轨道交通建设运营单位", "", "储备必要的应急物资，配备专业应急救援装备，建立专业应急救援队伍，根据需要建立专职或者志愿消防队、微型消防站，招募志愿者参与公共安全防范与应急处置工作", .duty⟩
theorem rule_e1d4b77b5a38_51 (e : Evidence) :
    review check_e1d4b77b5a38_51 e = outcome check_e1d4b77b5a38_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_e1d4b77b5a38_51.context = .yes ∧ e.party check_e1d4b77b5a38_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e1d4b77b5a38_51.action = .yes ∧ qualification check_e1d4b77b5a38_51 e = .yes :=
  review_iff check_e1d4b77b5a38_51 e
example : tests check_e1d4b77b5a38_51 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
