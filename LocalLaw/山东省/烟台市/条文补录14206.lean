import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《烟台市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e793f026c3
原文节选
第五十条（节选）　向市人民代表大会及其常务委员会提出的地方性法规案,在列入会议议程前,提案人有权撤回。
适用语境与行使权利
-/
def check_77fa3048e858_50 : Rule :=
  ⟨"向市人民代表大会及其常务委员会提出的地方性法规案,在列入会议议程前,提案人", "向市人民代表大会及其常务委员会提出的地方性法规案,在列入会议议程前,提案人", "", "撤回", .right⟩
theorem rule_77fa3048e858_50 (e : Evidence) :
    review check_77fa3048e858_50 e = outcome check_77fa3048e858_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_77fa3048e858_50.context = .yes ∧ e.party check_77fa3048e858_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_77fa3048e858_50.action = .yes ∧ qualification check_77fa3048e858_50 e = .yes :=
  review_iff check_77fa3048e858_50 e
example : tests check_77fa3048e858_50 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《烟台市安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea35db2f1223
原文节选
第三条（节选）　安全生产工作应当以人为本，坚持人民至上、生命至上，把保护人民生命安全摆在首位，树牢安全发展理念，坚持安全第一、预防为主、综合治理的方针，从源头上防范化解重大安全风险。
适用语境与履行义务
-/
def check_a3518b1c0700_3 : Rule :=
  ⟨"安全生产工作", "安全生产工作", "", "以人为本，坚持人民至上、生命至上，把保护人民生命安全摆在首位，树牢安全发展理念，坚持安全第一、预防为主、综合治理的方针，从源头上防范化解重大安全风险", .duty⟩
theorem rule_a3518b1c0700_3 (e : Evidence) :
    review check_a3518b1c0700_3 e = outcome check_a3518b1c0700_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_a3518b1c0700_3.context = .yes ∧ e.party check_a3518b1c0700_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a3518b1c0700_3.action = .yes ∧ qualification check_a3518b1c0700_3 e = .yes :=
  review_iff check_a3518b1c0700_3 e
example : tests check_a3518b1c0700_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
