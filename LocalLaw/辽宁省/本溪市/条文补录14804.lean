import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《本溪市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301759756dc0e67a8
原文节选
第十二条（节选）　电力设施保护区依照《辽宁省电力设施保护条例》有关规定确定。
转引依据与办理记录
-/
def check_fd4160b97f50_12 : Rule :=
  ⟨"电力设施保护区", "《辽宁省电力设施保护条例》有关规定", "确定", .direct⟩
theorem rule_fd4160b97f50_12 (e : Evidence) :
    documented check_fd4160b97f50_12 e = true ↔ e.sameVersion = true ∧ e.inScope check_fd4160b97f50_12.matter = .yes ∧
      e.identified check_fd4160b97f50_12.basis = .yes ∧ e.fits check_fd4160b97f50_12.matter check_fd4160b97f50_12.basis = .yes ∧
      condition check_fd4160b97f50_12.mode e = true ∧ e.performed check_fd4160b97f50_12.basis check_fd4160b97f50_12.action = .yes :=
  documented_iff check_fd4160b97f50_12 e
example : tests check_fd4160b97f50_12 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
