import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《聊城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0242d901c6ace
原文节选
第四十九条（节选）　在城市规划区新建绿化工程时应当选用不易产生飞絮的绿化树木，并逐步更换现有易产生飞絮的绿化树木。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f51297b3b9c9_49 : Rule :=
  ⟨"在城市规划区新建绿化工程时", "本分句依上下文确定的适用主体", "", "选用不易产生飞絮的绿化树木，并逐步更换现有易产生飞絮的绿化树木", .duty⟩
theorem rule_f51297b3b9c9_49 (e : Evidence) :
    review check_f51297b3b9c9_49 e = outcome check_f51297b3b9c9_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_f51297b3b9c9_49.context = .yes ∧ e.party check_f51297b3b9c9_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f51297b3b9c9_49.action = .yes ∧ qualification check_f51297b3b9c9_49 e = .yes :=
  review_iff check_f51297b3b9c9_49 e
example : tests check_f51297b3b9c9_49 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《聊城市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a8040dfd6830
原文节选
第三十条（节选）　合理布局水产养殖区域，根据养殖水域生态环境，投放适宜养殖品种，推广生态环保的养殖模式，控制和减少饲料、兽药使用，禁止向公共水域排放污染养殖尾水，防止污染公共水域。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c05b328b2e02_30 : Rule :=
  ⟨"合理布局水产养殖区域，根据养殖水域生态环境，投放适宜养殖品种，推广生态环保的养殖模式，控制和减少饲料、兽药使用，", "本分句依上下文确定的适用主体", "", "向公共水域排放污染养殖尾水，防止污染公共水域", .ban⟩
theorem rule_c05b328b2e02_30 (e : Evidence) :
    review check_c05b328b2e02_30 e = outcome check_c05b328b2e02_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_c05b328b2e02_30.context = .yes ∧ e.party check_c05b328b2e02_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c05b328b2e02_30.action = .yes ∧ qualification check_c05b328b2e02_30 e = .yes :=
  review_iff check_c05b328b2e02_30 e
example : tests check_c05b328b2e02_30 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《聊城市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a450bdd2611
原文节选
第三十一条（节选）　未取得道路客运经营许可、驾驶人无道路客运从业资格的三轮车、四轮车和其他机动车，不得从事道路客运经营活动。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c558358b5288_31 : Rule :=
  ⟨"未取得道路客运经营许可、驾驶人无道路客运从业资格的三轮车、四轮车和其他机动车，", "本分句依上下文确定的适用主体", "", "从事道路客运经营活动", .ban⟩
theorem rule_c558358b5288_31 (e : Evidence) :
    review check_c558358b5288_31 e = outcome check_c558358b5288_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_c558358b5288_31.context = .yes ∧ e.party check_c558358b5288_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c558358b5288_31.action = .yes ∧ qualification check_c558358b5288_31 e = .yes :=
  review_iff check_c558358b5288_31 e
example : tests check_c558358b5288_31 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
