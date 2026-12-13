import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《南京市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0803ac8bc6ec2
原文节选
第十五条（节选）　规模化畜禽养殖场、屠宰场、养殖专业户应当采取防渗漏、防流失、防遗撒措施，防止畜禽养殖、屠宰的废水和废弃物对水环境造成污染。
同一事项的主体范围与履行义务
-/
def check_ef787242ea2c_15 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "规模化畜禽养殖场、屠宰场、养殖专业户", "", "采取防渗漏、防流失、防遗撒措施，防止畜禽养殖、屠宰的废水和废弃物对水环境造成污染", .duty⟩
theorem rule_ef787242ea2c_15 (e : Evidence) :
    review check_ef787242ea2c_15 e = outcome check_ef787242ea2c_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_ef787242ea2c_15.context = .yes ∧ e.party check_ef787242ea2c_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ef787242ea2c_15.action = .yes ∧ qualification check_ef787242ea2c_15 e = .yes :=
  review_iff check_ef787242ea2c_15 e
example : tests check_ef787242ea2c_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541042f6d1cdc
原文节选
第十七条（节选）　（五）对共用消防设施、器材以及消防安全标志定期组织检查、维护保养，需要动用专项维修资金进行维修、更新的，应当及时按照规定向有关部门或者单位报告；
同一事项的主体范围与履行义务
-/
def check_46663b52e1c9_17 : Rule :=
  ⟨"（五）对共用消防设施、器材以及消防安全标志定期组织检查、维护保养，需要动用专项维修资金进行维修、更新的", "依原条核实的行为主体或事项", "及时", "按照规定向有关部门或者单位报告", .duty⟩
theorem rule_46663b52e1c9_17 (e : Evidence) :
    review check_46663b52e1c9_17 e = outcome check_46663b52e1c9_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_46663b52e1c9_17.context = .yes ∧ e.party check_46663b52e1c9_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_46663b52e1c9_17.action = .yes ∧ qualification check_46663b52e1c9_17 e = .yes :=
  review_iff check_46663b52e1c9_17 e
example : tests check_46663b52e1c9_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《南京市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ac0a22b60abc
原文节选
第五十九条（节选）　根据道路交通安全管理工作的需要，公安机关交通管理部门可以聘用警务辅助人员，经培训合格后从事警务辅助工作。
同一事项的主体范围与选择办理
-/
def check_e3b6f3942ad4_59 : Rule :=
  ⟨"根据道路交通安全管理工作的需要", "公安机关交通管理部门", "", "聘用警务辅助人员，经培训合格后从事警务辅助工作", .choice⟩
theorem rule_e3b6f3942ad4_59 (e : Evidence) :
    review check_e3b6f3942ad4_59 e = outcome check_e3b6f3942ad4_59.mode true ↔ e.sameEvent = true ∧
    e.applies check_e3b6f3942ad4_59.context = .yes ∧ e.party check_e3b6f3942ad4_59.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e3b6f3942ad4_59.action = .yes ∧ qualification check_e3b6f3942ad4_59 e = .yes :=
  review_iff check_e3b6f3942ad4_59 e
example : tests check_e3b6f3942ad4_59 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
