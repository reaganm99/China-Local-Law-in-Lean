import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《兰州市南北两山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0a1801e061d
原文节选
第十二条（节选）　南北两山绿化建设范围内依法属于集体所有的宜林荒山荒地，由所在乡（镇）人民政府和村民委员会负责组织造林绿化，也可以承包给单位和个人造林绿化。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c7b9dc5af577_12 : Rule :=
  ⟨"南北两山绿化建设范围内依法属于集体所有的宜林荒山荒地，由所在乡（镇）人民政府和村民委员会负责组织造林绿化，也", "本分句依上下文确定的适用主体", "", "承包给单位和个人造林绿化", .choice⟩
theorem rule_c7b9dc5af577_12 (e : Evidence) :
    review check_c7b9dc5af577_12 e = outcome check_c7b9dc5af577_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_c7b9dc5af577_12.context = .yes ∧ e.party check_c7b9dc5af577_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c7b9dc5af577_12.action = .yes ∧ qualification check_c7b9dc5af577_12 e = .yes :=
  review_iff check_c7b9dc5af577_12 e
example : tests check_c7b9dc5af577_12 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《兰州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4e5dd2d356d
原文节选
第三条（节选）　本市城乡规划应当落实和细化甘肃省国土空间总体规划，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_63e4f5ba690c_3 : Rule :=
  ⟨"本条适用范围与共同条件", "本市城乡规划", "", "落实和细化甘肃省国土空间总体规划", .duty⟩
theorem rule_63e4f5ba690c_3 (e : Evidence) :
    review check_63e4f5ba690c_3 e = outcome check_63e4f5ba690c_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_63e4f5ba690c_3.context = .yes ∧ e.party check_63e4f5ba690c_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_63e4f5ba690c_3.action = .yes ∧ qualification check_63e4f5ba690c_3 e = .yes :=
  review_iff check_63e4f5ba690c_3 e
example : tests check_63e4f5ba690c_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《兰州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0ade770f69e8
原文节选
第十一条（节选）　单位和个人有依法使用市政设施的权利，有权对盗窃、损坏、侵占及其他影响市政设施正常使用的行为进行劝阻、投诉和举报。
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_2d08586e9de8_11 : Rule :=
  ⟨"单位和个人有依法使用市政设施的权利，", "本分句依上下文确定的适用主体", "", "对盗窃、损坏、侵占及其他影响市政设施正常使用的行为进行劝阻、投诉和举报", .right⟩
theorem rule_2d08586e9de8_11 (e : Evidence) :
    review check_2d08586e9de8_11 e = outcome check_2d08586e9de8_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_2d08586e9de8_11.context = .yes ∧ e.party check_2d08586e9de8_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2d08586e9de8_11.action = .yes ∧ qualification check_2d08586e9de8_11 e = .yes :=
  review_iff check_2d08586e9de8_11 e
example : tests check_2d08586e9de8_11 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《兰州经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128073e70490a
原文节选
第五条（节选）　开发区实行国家有关经济技术开发区的政策和管理体制，建立完善的投资服务体系，创造和维护良好的发展环境，并应当按照社会主义市场经济的要求，积极推进与其相适应的管理体制和运行机制的改革创新。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b0d80e4bd7f5_5 : Rule :=
  ⟨"开发区实行国家有关经济技术开发区的政策和管理体制，建立完善的投资服务体系，创造和维护良好的发展环境，并", "本分句依上下文确定的适用主体", "", "按照社会主义市场经济的要求，积极推进与其相适应的管理体制和运行机制的改革创新", .duty⟩
theorem rule_b0d80e4bd7f5_5 (e : Evidence) :
    review check_b0d80e4bd7f5_5 e = outcome check_b0d80e4bd7f5_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_b0d80e4bd7f5_5.context = .yes ∧ e.party check_b0d80e4bd7f5_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b0d80e4bd7f5_5.action = .yes ∧ qualification check_b0d80e4bd7f5_5 e = .yes :=
  review_iff check_b0d80e4bd7f5_5 e
example : tests check_b0d80e4bd7f5_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
