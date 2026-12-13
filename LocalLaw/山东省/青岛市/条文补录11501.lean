import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《青岛市浮山森林公园和太平山中央公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b3558620a0742
原文节选
第十二条（节选）　禁止改变浮山和太平山公园现有环山绿道的主体线型、断面，但为完善绿道布局需要与新建绿道相衔接的除外。
禁止分支的明文例外
-/
def check_a10912f5ae98_12 : Rule :=
  ⟨"禁止改变浮山和太平山公园现有环山绿道的主体线型、断面，但为完善绿道布局需要与新建绿道相衔接的除外。", "禁止改变浮山和太平山公园现有环山绿道的主体线型、断面", "为完善绿道布局需要与新建绿道相衔接的", .ban⟩
theorem rule_a10912f5ae98_12 (e : Evidence) :
    (review check_a10912f5ae98_12 e = .setAside ↔ e.generalCase check_a10912f5ae98_12.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_a10912f5ae98_12.exception = .yes) ∧
    (e.generalCase check_a10912f5ae98_12.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_a10912f5ae98_12.exception = .no → review check_a10912f5ae98_12 e = active check_a10912f5ae98_12 e) :=
  ⟨exception_iff check_a10912f5ae98_12 e, ordinary check_a10912f5ae98_12 e⟩
example : tests check_a10912f5ae98_12 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

/- 《青岛市胶州湾保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02354862c571c
原文节选
第三十一条（节选）　除因码头装卸船舶运输的石油需要配套建设的管线外，禁止穿越、跨越胶州湾海域建设输油管线。
禁止分支的明文例外
-/
def check_d42550b1628a_31 : Rule :=
  ⟨"除因码头装卸船舶运输的石油需要配套建设的管线外，禁止穿越、跨越胶州湾海域建设输油管线。", "禁止穿越、跨越胶州湾海域建设输油管线", "因码头装卸船舶运输的石油需要配套建设的管线", .ban⟩
theorem rule_d42550b1628a_31 (e : Evidence) :
    (review check_d42550b1628a_31 e = .setAside ↔ e.generalCase check_d42550b1628a_31.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_d42550b1628a_31.exception = .yes) ∧
    (e.generalCase check_d42550b1628a_31.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_d42550b1628a_31.exception = .no → review check_d42550b1628a_31 e = active check_d42550b1628a_31 e) :=
  ⟨exception_iff check_d42550b1628a_31 e, ordinary check_d42550b1628a_31 e⟩
example : tests check_d42550b1628a_31 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

end LocalLaw.Supplement
