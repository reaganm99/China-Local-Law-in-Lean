import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《浙江省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f59b8635d3
原文节选
第二十一条（节选）　涉嫌走私的，按照国家有关规定移交海关统一处理。
转引依据与办理记录
-/
def check_2a1744aeb26f_21 : Rule :=
  ⟨"涉嫌走私的，", "国家有关规定", "移交海关统一处理", .direct⟩
theorem rule_2a1744aeb26f_21 (e : Evidence) :
    documented check_2a1744aeb26f_21 e = true ↔ e.sameVersion = true ∧ e.inScope check_2a1744aeb26f_21.matter = .yes ∧
      e.identified check_2a1744aeb26f_21.basis = .yes ∧ e.fits check_2a1744aeb26f_21.matter check_2a1744aeb26f_21.basis = .yes ∧
      condition check_2a1744aeb26f_21.mode e = true ∧ e.performed check_2a1744aeb26f_21.basis check_2a1744aeb26f_21.action = .yes :=
  documented_iff check_2a1744aeb26f_21 e
example : tests check_2a1744aeb26f_21 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
