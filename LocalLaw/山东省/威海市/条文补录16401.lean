import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《威海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7aa011b6077
原文节选
第五十七条（节选）　向市人民代表大会常务委员会提出地方性法规案，应当于常务委员会会议举行的一个月前提出。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_8dabf71afec6_57 : Rule :=
  ⟨"向市人民代表大会常务委员会提出地方性法规案，", "本分句依上下文确定的适用主体", "", "于常务委员会会议举行的一个月前提出", .duty⟩
theorem rule_8dabf71afec6_57 (e : Evidence) :
    review check_8dabf71afec6_57 e = outcome check_8dabf71afec6_57.mode true ↔ e.sameEvent = true ∧
    e.applies check_8dabf71afec6_57.context = .yes ∧ e.party check_8dabf71afec6_57.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8dabf71afec6_57.action = .yes ∧ qualification check_8dabf71afec6_57 e = .yes :=
  review_iff check_8dabf71afec6_57 e
example : tests check_8dabf71afec6_57 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《威海市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c7dc6cc50bed
原文节选
第三十一条（节选）　医疗机构及医务人员应当对捐献者遗体进行符合伦理原则的医学处理，维护捐献者的尊严。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7605d4e0e6dc_31 : Rule :=
  ⟨"本条适用范围与共同条件", "医疗机构及医务人员", "", "对捐献者遗体进行符合伦理原则的医学处理，维护捐献者的尊严", .duty⟩
theorem rule_7605d4e0e6dc_31 (e : Evidence) :
    review check_7605d4e0e6dc_31 e = outcome check_7605d4e0e6dc_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_7605d4e0e6dc_31.context = .yes ∧ e.party check_7605d4e0e6dc_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7605d4e0e6dc_31.action = .yes ∧ qualification check_7605d4e0e6dc_31 e = .yes :=
  review_iff check_7605d4e0e6dc_31 e
example : tests check_7605d4e0e6dc_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《威海市温泉资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3580269232e3
原文节选
第十五条（节选）　禁止利用渗井、渗坑、裂隙，私设暗管，篡改、伪造监测数据，或者不正常运行水污染防治设施等逃避监管的方式排放污水。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_5aebaae81f5b_15 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "利用渗井、渗坑、裂隙，私设暗管，篡改、伪造监测数据，或者不正常运行水污染防治设施等逃避监管的方式排放污水", .ban⟩
theorem rule_5aebaae81f5b_15 (e : Evidence) :
    review check_5aebaae81f5b_15 e = outcome check_5aebaae81f5b_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_5aebaae81f5b_15.context = .yes ∧ e.party check_5aebaae81f5b_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5aebaae81f5b_15.action = .yes ∧ qualification check_5aebaae81f5b_15 e = .yes :=
  review_iff check_5aebaae81f5b_15 e
example : tests check_5aebaae81f5b_15 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
