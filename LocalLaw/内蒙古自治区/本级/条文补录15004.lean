import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《内蒙古自治区煤炭管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f4b380f0c71
原文节选
第二十七条（节选）　研究开发费用按照国家有关规定进行会计核算。
转引依据与办理记录
-/
def check_907ec407a9dd_27 : Rule :=
  ⟨"研究开发费用", "国家有关规定", "进行会计核算", .direct⟩
theorem rule_907ec407a9dd_27 (e : Evidence) :
    documented check_907ec407a9dd_27 e = true ↔ e.sameVersion = true ∧ e.inScope check_907ec407a9dd_27.matter = .yes ∧
      e.identified check_907ec407a9dd_27.basis = .yes ∧ e.fits check_907ec407a9dd_27.matter check_907ec407a9dd_27.basis = .yes ∧
      condition check_907ec407a9dd_27.mode e = true ∧ e.performed check_907ec407a9dd_27.basis check_907ec407a9dd_27.action = .yes :=
  documented_iff check_907ec407a9dd_27 e
example : tests check_907ec407a9dd_27 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
