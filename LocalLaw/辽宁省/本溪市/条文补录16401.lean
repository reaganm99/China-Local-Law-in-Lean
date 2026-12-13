import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《本溪市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb2eab3c1d
原文节选
第十九条（节选）　未经批准的外市车辆不得到本市接运遗体。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_8e4aec44149c_19 : Rule :=
  ⟨"未经批准的外市车辆", "本分句依上下文确定的适用主体", "", "到本市接运遗体", .ban⟩
theorem rule_8e4aec44149c_19 (e : Evidence) :
    review check_8e4aec44149c_19 e = outcome check_8e4aec44149c_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_8e4aec44149c_19.context = .yes ∧ e.party check_8e4aec44149c_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8e4aec44149c_19.action = .yes ∧ qualification check_8e4aec44149c_19 e = .yes :=
  review_iff check_8e4aec44149c_19 e
example : tests check_8e4aec44149c_19 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《本溪市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170ecd2ae2c4b38
原文节选
第十六条（节选）　市、县(区)人民政府应当加强对人工影响天气工作的领导和协调，建立健全人工影响天气作业体系，根据防灾减灾需要，组织实施人工影响天气作业，并按照气象灾害防御规划，设立人工影响天气作业点。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_85c3ef75d930_16 : Rule :=
  ⟨"本条适用范围与共同条件", "市、县(区)人民政府", "", "加强对人工影响天气工作的领导和协调，建立健全人工影响天气作业体系，根据防灾减灾需要，组织实施人工影响天气作业，并按照气象灾害防御规划，设立人工影响天气作业点", .duty⟩
theorem rule_85c3ef75d930_16 (e : Evidence) :
    review check_85c3ef75d930_16 e = outcome check_85c3ef75d930_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_85c3ef75d930_16.context = .yes ∧ e.party check_85c3ef75d930_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_85c3ef75d930_16.action = .yes ∧ qualification check_85c3ef75d930_16 e = .yes :=
  review_iff check_85c3ef75d930_16 e
example : tests check_85c3ef75d930_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
