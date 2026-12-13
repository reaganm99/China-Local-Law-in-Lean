import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《宁德市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19bbf169f0c54
原文节选
第十六条（节选）　连续施工作业证明应当载明作业时间、内容、方式、理由、环境噪声防治措施以及投诉渠道。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b1ed619d3fc4_16 : Rule :=
  ⟨"本条适用范围与共同条件", "连续施工作业证明", "", "载明作业时间、内容、方式、理由、环境噪声防治措施以及投诉渠道", .duty⟩
theorem rule_b1ed619d3fc4_16 (e : Evidence) :
    review check_b1ed619d3fc4_16 e = outcome check_b1ed619d3fc4_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_b1ed619d3fc4_16.context = .yes ∧ e.party check_b1ed619d3fc4_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b1ed619d3fc4_16.action = .yes ∧ qualification check_b1ed619d3fc4_16 e = .yes :=
  review_iff check_b1ed619d3fc4_16 e
example : tests check_b1ed619d3fc4_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁德市城市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164350c1766752a
原文节选
第十二条（节选）　依法利用人防工程设置停车场，应当兼顾平战结合，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9fa9361329b2_12 : Rule :=
  ⟨"依法利用人防工程设置停车场，", "本分句依上下文确定的适用主体", "", "兼顾平战结合", .duty⟩
theorem rule_9fa9361329b2_12 (e : Evidence) :
    review check_9fa9361329b2_12 e = outcome check_9fa9361329b2_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_9fa9361329b2_12.context = .yes ∧ e.party check_9fa9361329b2_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9fa9361329b2_12.action = .yes ∧ qualification check_9fa9361329b2_12 e = .yes :=
  review_iff check_9fa9361329b2_12 e
example : tests check_9fa9361329b2_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁德市城市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164350c1766752a
原文节选
第二十六条（节选）　封闭式住宅小区物业管理范围内配建停车场不能满足业主停车需求的，经业主大会决定，可以在小区内部通道、场地设置临时停车场。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9fa9361329b2_26 : Rule :=
  ⟨"封闭式住宅小区物业管理范围内配建停车场不能满足业主停车需求的，经业主大会决定，", "本分句依上下文确定的适用主体", "", "在小区内部通道、场地设置临时停车场", .choice⟩
theorem rule_9fa9361329b2_26 (e : Evidence) :
    review check_9fa9361329b2_26 e = outcome check_9fa9361329b2_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_9fa9361329b2_26.context = .yes ∧ e.party check_9fa9361329b2_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9fa9361329b2_26.action = .yes ∧ qualification check_9fa9361329b2_26 e = .yes :=
  review_iff check_9fa9361329b2_26 e
example : tests check_9fa9361329b2_26 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁德市霍童溪流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19ba8cf7a4f0c
原文节选
第二十四条（节选）　禁止任何单位或者个人在流域内擅自引进或者放生外来物种，改变生态功能，破坏野生动植物的生存环境。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7d4f54d272e5_24 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "任何单位或者个人在流域内擅自引进或者放生外来物种，改变生态功能，破坏野生动植物的生存环境", .ban⟩
theorem rule_7d4f54d272e5_24 (e : Evidence) :
    review check_7d4f54d272e5_24 e = outcome check_7d4f54d272e5_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_7d4f54d272e5_24.context = .yes ∧ e.party check_7d4f54d272e5_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7d4f54d272e5_24.action = .yes ∧ qualification check_7d4f54d272e5_24 e = .yes :=
  review_iff check_7d4f54d272e5_24 e
example : tests check_7d4f54d272e5_24 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
