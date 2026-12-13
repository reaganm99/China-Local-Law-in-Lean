import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《甘肃省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184643424c279d1
原文节选
第六条（节选）　机关、团体、企业事业单位和其他组织以及公民都有保护档案的义务，
明文义务的履行记录
-/
def check_bc9a48e43f00_6 : Rule :=
  ⟨"本条适用范围与共同条件", "机关、团体、企业事业单位和其他组织以及公民", "", "保护档案", .duty⟩
theorem rule_bc9a48e43f00_6 (e : Evidence) :
    review check_bc9a48e43f00_6 e = outcome check_bc9a48e43f00_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_bc9a48e43f00_6.context = .yes ∧ e.party check_bc9a48e43f00_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bc9a48e43f00_6.action = .yes ∧ qualification check_bc9a48e43f00_6 e = .yes :=
  review_iff check_bc9a48e43f00_6 e
example : tests check_bc9a48e43f00_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b24ba4577755
原文节选
第十一条（节选）　消费者享有依法成立维护自身合法权益的社会组织的权利。
明文权利的行使记录
-/
def check_f0d85173c229_11 : Rule :=
  ⟨"消费者", "本分句依上下文确定的适用主体", "", "依法成立维护自身合法权益的社会组织", .right⟩
theorem rule_f0d85173c229_11 (e : Evidence) :
    review check_f0d85173c229_11 e = outcome check_f0d85173c229_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_f0d85173c229_11.context = .yes ∧ e.party check_f0d85173c229_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f0d85173c229_11.action = .yes ∧ qualification check_f0d85173c229_11 e = .yes :=
  review_iff check_f0d85173c229_11 e
example : tests check_f0d85173c229_11 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《甘肃省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b24ba4577755
原文节选
第十二条（节选）　消费者享有获得有关消费和消费者权益保护方面知识的权利。
明文权利的行使记录
-/
def check_f0d85173c229_12 : Rule :=
  ⟨"消费者", "本分句依上下文确定的适用主体", "", "获得有关消费和消费者权益保护方面知识", .right⟩
theorem rule_f0d85173c229_12 (e : Evidence) :
    review check_f0d85173c229_12 e = outcome check_f0d85173c229_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_f0d85173c229_12.context = .yes ∧ e.party check_f0d85173c229_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f0d85173c229_12.action = .yes ∧ qualification check_f0d85173c229_12 e = .yes :=
  review_iff check_f0d85173c229_12 e
example : tests check_f0d85173c229_12 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《甘肃省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b24ba4577755
原文节选
第十三条（节选）　消费者在购买、使用商品和接受服务时，依法享有人格尊严、民族风俗习惯得到尊重的权利，
明文权利的行使记录
-/
def check_f0d85173c229_13 : Rule :=
  ⟨"消费者在购买、使用商品和接受服务时，", "本分句依上下文确定的适用主体", "", "人格尊严、民族风俗习惯得到尊重", .right⟩
theorem rule_f0d85173c229_13 (e : Evidence) :
    review check_f0d85173c229_13 e = outcome check_f0d85173c229_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_f0d85173c229_13.context = .yes ∧ e.party check_f0d85173c229_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f0d85173c229_13.action = .yes ∧ qualification check_f0d85173c229_13 e = .yes :=
  review_iff check_f0d85173c229_13 e
example : tests check_f0d85173c229_13 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
