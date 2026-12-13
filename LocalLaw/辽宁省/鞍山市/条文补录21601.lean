import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《鞍山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8c64af41285
原文节选
第十五条（节选）　经批准设置的集贸市场，要按批准的范围设立明显的界限和隔离设施，保持摊床整洁。
明确转引的办理依据及事项
-/
def check_04c0d6be4552_15 : Rule :=
  ⟨"经批准设置的集贸市场，要", "批准的范围", "设立明显的界限和隔离设施，保持摊床整洁", .direct⟩
theorem rule_04c0d6be4552_15 (e : Evidence) :
    documented check_04c0d6be4552_15 e = true ↔ e.sameVersion = true ∧ e.inScope check_04c0d6be4552_15.matter = .yes ∧
      e.identified check_04c0d6be4552_15.basis = .yes ∧ e.fits check_04c0d6be4552_15.matter check_04c0d6be4552_15.basis = .yes ∧
      condition check_04c0d6be4552_15.mode e = true ∧ e.performed check_04c0d6be4552_15.basis check_04c0d6be4552_15.action = .yes :=
  documented_iff check_04c0d6be4552_15 e
example : tests check_04c0d6be4552_15 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
