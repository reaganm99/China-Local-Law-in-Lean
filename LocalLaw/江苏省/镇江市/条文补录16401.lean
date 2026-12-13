import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《镇江市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f165343603
原文节选
第十八条（节选）　一级山体保护名录的山体保护控制线内，禁止实施与山体保护无关的任何活动；
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f497d4000a5c_18 : Rule :=
  ⟨"一级山体保护名录的山体保护控制线内，", "本分句依上下文确定的适用主体", "", "实施与山体保护无关的任何活动", .ban⟩
theorem rule_f497d4000a5c_18 (e : Evidence) :
    review check_f497d4000a5c_18 e = outcome check_f497d4000a5c_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_f497d4000a5c_18.context = .yes ∧ e.party check_f497d4000a5c_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f497d4000a5c_18.action = .yes ∧ qualification check_f497d4000a5c_18 e = .yes :=
  review_iff check_f497d4000a5c_18 e
example : tests check_f497d4000a5c_18 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《镇江市房屋安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585369b931355
原文节选
第十五条（节选）　可能对相邻房屋安全造成危害的，建设单位在开工前应当委托房屋安全鉴定单位进行施工对相邻房屋影响鉴定，并依据鉴定报告，结合实际采取措施，确保安全。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c5fafa6f8ab2_15 : Rule :=
  ⟨"可能对相邻房屋安全造成危害的，建设单位在开工前", "本分句依上下文确定的适用主体", "", "委托房屋安全鉴定单位进行施工对相邻房屋影响鉴定，并依据鉴定报告，结合实际采取措施，确保安全", .duty⟩
theorem rule_c5fafa6f8ab2_15 (e : Evidence) :
    review check_c5fafa6f8ab2_15 e = outcome check_c5fafa6f8ab2_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_c5fafa6f8ab2_15.context = .yes ∧ e.party check_c5fafa6f8ab2_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c5fafa6f8ab2_15.action = .yes ∧ qualification check_c5fafa6f8ab2_15 e = .yes :=
  review_iff check_c5fafa6f8ab2_15 e
example : tests check_c5fafa6f8ab2_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《镇江市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739195ff03c3
原文节选
第十七条（节选）　使用明火或者进行开挖施工的，应当事先告知输送管道的管理、使用单位，设置警示标志，制定并实施保护方案。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_5f98bc38da1f_17 : Rule :=
  ⟨"使用明火或者进行开挖施工的，", "本分句依上下文确定的适用主体", "", "事先告知输送管道的管理、使用单位，设置警示标志，制定并实施保护方案", .duty⟩
theorem rule_5f98bc38da1f_17 (e : Evidence) :
    review check_5f98bc38da1f_17 e = outcome check_5f98bc38da1f_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_5f98bc38da1f_17.context = .yes ∧ e.party check_5f98bc38da1f_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5f98bc38da1f_17.action = .yes ∧ qualification check_5f98bc38da1f_17 e = .yes :=
  review_iff check_5f98bc38da1f_17 e
example : tests check_5f98bc38da1f_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《镇江市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588731209528c
原文节选
第三十条（节选）　救援结束后应当对电梯进行检修，排除故障并做好记录。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e68a25aa4d11_30 : Rule :=
  ⟨"救援结束后", "本分句依上下文确定的适用主体", "", "对电梯进行检修，排除故障并做好记录", .duty⟩
theorem rule_e68a25aa4d11_30 (e : Evidence) :
    review check_e68a25aa4d11_30 e = outcome check_e68a25aa4d11_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_e68a25aa4d11_30.context = .yes ∧ e.party check_e68a25aa4d11_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e68a25aa4d11_30.action = .yes ∧ qualification check_e68a25aa4d11_30 e = .yes :=
  review_iff check_e68a25aa4d11_30 e
example : tests check_e68a25aa4d11_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
