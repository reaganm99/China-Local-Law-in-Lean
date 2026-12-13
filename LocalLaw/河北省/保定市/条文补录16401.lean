import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《保定市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f3b7ef83472
原文节选
第二十八条（节选）　毗邻现有中小学校、幼儿园或者中小学校、幼儿园预留用地的新建、改建、扩建建筑物、构筑物和其他设施时，应当符合国家规定的间距、消防、安全和环保等要求，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_8fee1b776d0f_28 : Rule :=
  ⟨"毗邻现有中小学校、幼儿园或者中小学校、幼儿园预留用地的新建、改建、扩建建筑物、构筑物和其他设施时，", "本分句依上下文确定的适用主体", "", "符合国家规定的间距、消防、安全和环保等要求", .duty⟩
theorem rule_8fee1b776d0f_28 (e : Evidence) :
    review check_8fee1b776d0f_28 e = outcome check_8fee1b776d0f_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_8fee1b776d0f_28.context = .yes ∧ e.party check_8fee1b776d0f_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8fee1b776d0f_28.action = .yes ∧ qualification check_8fee1b776d0f_28 e = .yes :=
  review_iff check_8fee1b776d0f_28 e
example : tests check_8fee1b776d0f_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《保定市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176990e08cc2ba0
原文节选
第四十四条（节选）　建立健全城市公共汽车车辆安全管理制度，定期对运营车辆及附属设备进行检测、维护、更新，保证其处于良好状态，不得将存在安全隐患的车辆投入运营。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_5d78b5f33c4b_44 : Rule :=
  ⟨"建立健全城市公共汽车车辆安全管理制度，定期对运营车辆及附属设备进行检测、维护、更新，保证其处于良好状态，", "本分句依上下文确定的适用主体", "", "将存在安全隐患的车辆投入运营", .ban⟩
theorem rule_5d78b5f33c4b_44 (e : Evidence) :
    review check_5d78b5f33c4b_44 e = outcome check_5d78b5f33c4b_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_5d78b5f33c4b_44.context = .yes ∧ e.party check_5d78b5f33c4b_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5d78b5f33c4b_44.action = .yes ∧ qualification check_5d78b5f33c4b_44 e = .yes :=
  review_iff check_5d78b5f33c4b_44 e
example : tests check_5d78b5f33c4b_44 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《保定市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172920e759e0b0b
原文节选
第二十条（节选）　在水库的管理和保护范围内，禁止从事开矿、采石、取土、陡坡开荒以及擅自敷设管道等破坏水安全的活动；
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_75e68386fdae_20 : Rule :=
  ⟨"在水库的管理和保护范围内，", "本分句依上下文确定的适用主体", "", "从事开矿、采石、取土、陡坡开荒以及擅自敷设管道等破坏水安全的活动", .ban⟩
theorem rule_75e68386fdae_20 (e : Evidence) :
    review check_75e68386fdae_20 e = outcome check_75e68386fdae_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_75e68386fdae_20.context = .yes ∧ e.party check_75e68386fdae_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_75e68386fdae_20.action = .yes ∧ qualification check_75e68386fdae_20 e = .yes :=
  review_iff check_75e68386fdae_20 e
example : tests check_75e68386fdae_20 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
