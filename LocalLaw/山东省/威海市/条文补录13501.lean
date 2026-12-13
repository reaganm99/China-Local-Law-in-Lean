import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《威海市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240333d868c5
原文节选
第十二条（节选）　建立城市风貌保护名录，根据本条例第十一条所列内容，确定城市风貌保护项目。
转引依据与办理记录
-/
def check_aa6d0d64f364_12 : Rule :=
  ⟨"建立城市风貌保护名录，", "本条例第十一条所列内容", "确定城市风貌保护项目", .direct⟩
theorem rule_aa6d0d64f364_12 (e : Evidence) :
    documented check_aa6d0d64f364_12 e = true ↔ e.sameVersion = true ∧ e.inScope check_aa6d0d64f364_12.matter = .yes ∧
      e.identified check_aa6d0d64f364_12.basis = .yes ∧ e.fits check_aa6d0d64f364_12.matter check_aa6d0d64f364_12.basis = .yes ∧
      condition check_aa6d0d64f364_12.mode e = true ∧ e.performed check_aa6d0d64f364_12.basis check_aa6d0d64f364_12.action = .yes :=
  documented_iff check_aa6d0d64f364_12 e
example : tests check_aa6d0d64f364_12 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
