import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《杭州市文物保护管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cbaec1bf5
原文节选
第十五条（节选）　公安、工商、海关等行政管理部门和法院、检察院依法查缴、没收的文物，应妥善保管，并在处理终结后三个月内移交给文物行政管理部门，由文物行政管理部门按国家有关规定处理。
明确转引的办理依据及事项
-/
def check_a32a112b6f94_15 : Rule :=
  ⟨"公安、工商、海关等行政管理部门和法院、检察院依法查缴、没收的文物，应妥善保管，并在处理终结后三个月内移交给文物行政管理部门，由文物行政管理部门", "国家有关规定", "处理", .direct⟩
theorem rule_a32a112b6f94_15 (e : Evidence) :
    documented check_a32a112b6f94_15 e = true ↔ e.sameVersion = true ∧ e.inScope check_a32a112b6f94_15.matter = .yes ∧
      e.identified check_a32a112b6f94_15.basis = .yes ∧ e.fits check_a32a112b6f94_15.matter check_a32a112b6f94_15.basis = .yes ∧
      condition check_a32a112b6f94_15.mode e = true ∧ e.performed check_a32a112b6f94_15.basis check_a32a112b6f94_15.action = .yes :=
  documented_iff check_a32a112b6f94_15 e
example : tests check_a32a112b6f94_15 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
