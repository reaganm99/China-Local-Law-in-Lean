import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《晋城市太行古堡群保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301694bc332f01e33
原文节选
第二十七条（节选）　被认定为文物保护单位和历史文化名城名镇名村的古堡，依照相关法律法规执行。
转引依据与办理记录
-/
def check_ac4325271650_27 : Rule :=
  ⟨"被认定为文物保护单位和历史文化名城名镇名村的古堡，", "相关法律法规", "执行", .direct⟩
theorem rule_ac4325271650_27 (e : Evidence) :
    documented check_ac4325271650_27 e = true ↔ e.sameVersion = true ∧ e.inScope check_ac4325271650_27.matter = .yes ∧
      e.identified check_ac4325271650_27.basis = .yes ∧ e.fits check_ac4325271650_27.matter check_ac4325271650_27.basis = .yes ∧
      condition check_ac4325271650_27.mode e = true ∧ e.performed check_ac4325271650_27.basis check_ac4325271650_27.action = .yes :=
  documented_iff check_ac4325271650_27 e
example : tests check_ac4325271650_27 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
