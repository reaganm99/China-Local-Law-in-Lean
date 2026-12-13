import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《衢州市国际花园城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cd8b45dde729b
原文节选
第三条（节选）　国际花园城市促进工作应当坚持新发展理念，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_6479b605db2b_3 : Rule :=
  ⟨"本条适用范围与共同条件", "国际花园城市促进工作", "", "坚持新发展理念", .duty⟩
theorem rule_6479b605db2b_3 (e : Evidence) :
    review check_6479b605db2b_3 e = outcome check_6479b605db2b_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_6479b605db2b_3.context = .yes ∧ e.party check_6479b605db2b_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6479b605db2b_3.action = .yes ∧ qualification check_6479b605db2b_3 e = .yes :=
  review_iff check_6479b605db2b_3 e
example : tests check_6479b605db2b_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《衢州市市区电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215ab9897557e
原文节选
第三十二条（节选）　拒不改正，妨碍其他车辆和行人通行的，可以处二十元罚款。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1fa2ea23285b_32 : Rule :=
  ⟨"拒不改正，妨碍其他车辆和行人通行的，", "本分句依上下文确定的适用主体", "", "处二十元罚款", .choice⟩
theorem rule_1fa2ea23285b_32 (e : Evidence) :
    review check_1fa2ea23285b_32 e = outcome check_1fa2ea23285b_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_1fa2ea23285b_32.context = .yes ∧ e.party check_1fa2ea23285b_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1fa2ea23285b_32.action = .yes ∧ qualification check_1fa2ea23285b_32 e = .yes :=
  review_iff check_1fa2ea23285b_32 e
example : tests check_1fa2ea23285b_32 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《衢州市烟花爆竹经营燃放管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215b0bdee1fc8
原文节选
第二十一条（节选）　公安机关、应急管理部门对投诉、举报、报告应当受理并及时查处。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b17fc38c2c0d_21 : Rule :=
  ⟨"本条适用范围与共同条件", "公安机关、应急管理部门对投诉、举报、报告", "", "受理并及时查处", .duty⟩
theorem rule_b17fc38c2c0d_21 (e : Evidence) :
    review check_b17fc38c2c0d_21 e = outcome check_b17fc38c2c0d_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_b17fc38c2c0d_21.context = .yes ∧ e.party check_b17fc38c2c0d_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b17fc38c2c0d_21.action = .yes ∧ qualification check_b17fc38c2c0d_21 e = .yes :=
  review_iff check_b17fc38c2c0d_21 e
example : tests check_b17fc38c2c0d_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
