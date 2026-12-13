import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《苏州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f18ce28a0634
原文节选
第二十九条（节选）　本市行政区域内，禁止向个人销售大型犬只、烈性犬只。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_62377885dc7e_29 : Rule :=
  ⟨"本市行政区域内，", "本分句依上下文确定的适用主体", "", "向个人销售大型犬只、烈性犬只", .ban⟩
theorem rule_62377885dc7e_29 (e : Evidence) :
    review check_62377885dc7e_29 e = outcome check_62377885dc7e_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_62377885dc7e_29.context = .yes ∧ e.party check_62377885dc7e_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_62377885dc7e_29.action = .yes ∧ qualification check_62377885dc7e_29 e = .yes :=
  review_iff check_62377885dc7e_29 e
example : tests check_62377885dc7e_29 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《苏州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a512b0b0e90
原文节选
第三十九条（节选）　县级市（区）人民政府应当按照房屋使用安全管理突发事件应急抢险预案的相关规定，组织房屋使用人或者其他相关人员紧急撤离。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_5d58f81c4c83_39 : Rule :=
  ⟨"本条适用范围与共同条件", "县级市（区）人民政府", "", "按照房屋使用安全管理突发事件应急抢险预案的相关规定，组织房屋使用人或者其他相关人员紧急撤离", .duty⟩
theorem rule_5d58f81c4c83_39 (e : Evidence) :
    review check_5d58f81c4c83_39 e = outcome check_5d58f81c4c83_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_5d58f81c4c83_39.context = .yes ∧ e.party check_5d58f81c4c83_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5d58f81c4c83_39.action = .yes ∧ qualification check_5d58f81c4c83_39 e = .yes :=
  review_iff check_5d58f81c4c83_39 e
example : tests check_5d58f81c4c83_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《苏州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018435dcdbde1907
原文节选
第四十二条（节选）　禁止在轨道交通车站站前广场和出入口、变电所周围堆放杂物、摆设摊点、乱停车辆以及从事其他妨碍乘客通行和救援疏散的活动。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b805f67a0e0e_42 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在轨道交通车站站前广场和出入口、变电所周围堆放杂物、摆设摊点、乱停车辆以及从事其他妨碍乘客通行和救援疏散的活动", .ban⟩
theorem rule_b805f67a0e0e_42 (e : Evidence) :
    review check_b805f67a0e0e_42 e = outcome check_b805f67a0e0e_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_b805f67a0e0e_42.context = .yes ∧ e.party check_b805f67a0e0e_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b805f67a0e0e_42.action = .yes ∧ qualification check_b805f67a0e0e_42 e = .yes :=
  review_iff check_b805f67a0e0e_42 e
example : tests check_b805f67a0e0e_42 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《苏州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f1861af20604
原文节选
第三十条（节选）　禁止由他人替代记分、替代他人记分或者介绍替代记分。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_8c99fac24514_30 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "由他人替代记分、替代他人记分或者介绍替代记分", .ban⟩
theorem rule_8c99fac24514_30 (e : Evidence) :
    review check_8c99fac24514_30 e = outcome check_8c99fac24514_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_8c99fac24514_30.context = .yes ∧ e.party check_8c99fac24514_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8c99fac24514_30.action = .yes ∧ qualification check_8c99fac24514_30 e = .yes :=
  review_iff check_8c99fac24514_30 e
example : tests check_8c99fac24514_30 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《苏州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f1861af20604
原文节选
第三十四条（节选）　禁止行人、非机动车、摩托车、拖拉机、轮式专用机械车、履带车、载货汽车、专项作业车和悬挂教练车、试车号牌的车辆，以及其他影响城市快速路通行安全的车辆进入城市快速路。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_8c99fac24514_34 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "行人、非机动车、摩托车、拖拉机、轮式专用机械车、履带车、载货汽车、专项作业车和悬挂教练车、试车号牌的车辆，以及其他影响城市快速路通行安全的车辆进入城市快速路", .ban⟩
theorem rule_8c99fac24514_34 (e : Evidence) :
    review check_8c99fac24514_34 e = outcome check_8c99fac24514_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_8c99fac24514_34.context = .yes ∧ e.party check_8c99fac24514_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8c99fac24514_34.action = .yes ∧ qualification check_8c99fac24514_34 e = .yes :=
  review_iff check_8c99fac24514_34 e
example : tests check_8c99fac24514_34 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
