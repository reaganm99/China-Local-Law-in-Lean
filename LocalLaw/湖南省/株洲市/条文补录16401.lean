import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《株洲市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f97aac3c04c8
原文节选
第十四条（节选）　禁止携犬进入机关办公区、医院、幼儿园、学校、体育场馆、博物馆、展览馆、青少年宫、音乐厅、图书馆、影剧院、候车（机、船）室、文物和工业遗产保护单位等公共场所或者乘坐公共汽车、电车、有轨车辆等公共交通工具。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e46247ea50f9_14 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "携犬进入机关办公区、医院、幼儿园、学校、体育场馆、博物馆、展览馆、青少年宫、音乐厅、图书馆、影剧院、候车（机、船）室、文物和工业遗产保护单位等公共场所或者乘坐公共汽车、电车、有轨车辆等公共交通工具", .ban⟩
theorem rule_e46247ea50f9_14 (e : Evidence) :
    review check_e46247ea50f9_14 e = outcome check_e46247ea50f9_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_e46247ea50f9_14.context = .yes ∧ e.party check_e46247ea50f9_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e46247ea50f9_14.action = .yes ∧ qualification check_e46247ea50f9_14 e = .yes :=
  review_iff check_e46247ea50f9_14 e
example : tests check_e46247ea50f9_14 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
