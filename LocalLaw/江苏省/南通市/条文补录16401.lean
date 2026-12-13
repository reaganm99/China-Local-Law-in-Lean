import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《南通市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843621d10e1acd
原文节选
第四十四条（节选）　因紧急情况、举办重大活动等需要，公共停车场不能满足社会停车需求时，公安机关交通管理部门可以依法要求公共建筑物配建的专用停车场在满足自身停车需求的情况下，向社会开放。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ce0b4a0c23b1_44 : Rule :=
  ⟨"因紧急情况、举办重大活动等需要，公共停车场不能满足社会停车需求时", "公安机关交通管理部门", "", "依法要求公共建筑物配建的专用停车场在满足自身停车需求的情况下，向社会开放", .choice⟩
theorem rule_ce0b4a0c23b1_44 (e : Evidence) :
    review check_ce0b4a0c23b1_44 e = outcome check_ce0b4a0c23b1_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce0b4a0c23b1_44.context = .yes ∧ e.party check_ce0b4a0c23b1_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce0b4a0c23b1_44.action = .yes ∧ qualification check_ce0b4a0c23b1_44 e = .yes :=
  review_iff check_ce0b4a0c23b1_44 e
example : tests check_ce0b4a0c23b1_44 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《南通市濠河风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d018193897dac1e02
原文节选
第十六条（节选）　禁止违反风景区规划在核心景区建设与风景名胜资源保护无关的建筑物和设施。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a3db6795d574_16 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "违反风景区规划在核心景区建设与风景名胜资源保护无关的建筑物和设施", .ban⟩
theorem rule_a3db6795d574_16 (e : Evidence) :
    review check_a3db6795d574_16 e = outcome check_a3db6795d574_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_a3db6795d574_16.context = .yes ∧ e.party check_a3db6795d574_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a3db6795d574_16.action = .yes ∧ qualification check_a3db6795d574_16 e = .yes :=
  review_iff check_a3db6795d574_16 e
example : tests check_a3db6795d574_16 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《南通市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a99320c272a
原文节选
第三十六条（节选）　禁止在轨道交通车站出入口、通风亭、变电站、冷却塔周围堆放杂物、晾晒物品、摆设摊点、躺卧、乱停车辆、揽客拉客，或者从事其他妨碍乘客通行、救援疏散的活动。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_512384e65fdf_36 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在轨道交通车站出入口、通风亭、变电站、冷却塔周围堆放杂物、晾晒物品、摆设摊点、躺卧、乱停车辆、揽客拉客，或者从事其他妨碍乘客通行、救援疏散的活动", .ban⟩
theorem rule_512384e65fdf_36 (e : Evidence) :
    review check_512384e65fdf_36 e = outcome check_512384e65fdf_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_512384e65fdf_36.context = .yes ∧ e.party check_512384e65fdf_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_512384e65fdf_36.action = .yes ∧ qualification check_512384e65fdf_36 e = .yes :=
  review_iff check_512384e65fdf_36 e
example : tests check_512384e65fdf_36 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
