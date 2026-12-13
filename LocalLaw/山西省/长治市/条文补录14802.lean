import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《长治市漳泽湖生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018831bfe2125016
原文节选
第二十条（节选）　河湖长的设立、职责确定和工作机制，按照河湖长制的有关规定执行。
转引依据与办理记录
-/
def check_a782ba9ca328_20 : Rule :=
  ⟨"河湖长的设立、职责确定和工作机制，", "河湖长制的有关规定", "执行", .direct⟩
theorem rule_a782ba9ca328_20 (e : Evidence) :
    documented check_a782ba9ca328_20 e = true ↔ e.sameVersion = true ∧ e.inScope check_a782ba9ca328_20.matter = .yes ∧
      e.identified check_a782ba9ca328_20.basis = .yes ∧ e.fits check_a782ba9ca328_20.matter check_a782ba9ca328_20.basis = .yes ∧
      condition check_a782ba9ca328_20.mode e = true ∧ e.performed check_a782ba9ca328_20.basis check_a782ba9ca328_20.action = .yes :=
  documented_iff check_a782ba9ca328_20 e
example : tests check_a782ba9ca328_20 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
