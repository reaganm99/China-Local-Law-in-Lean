import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《广东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb799c2b1a
原文节选
第八十八条（节选）　本省行政区域内乡规划的制定、修改、实施工作，参照本条例关于镇规划的规定执行。
参照依据与可比性记录
-/
def check_af315c3996bd_88 : Rule :=
  ⟨"本省行政区域内乡规划的制定、修改、实施工作，", "本条例关于镇规划的规定", "执行", .reference⟩
theorem rule_af315c3996bd_88 (e : Evidence) :
    documented check_af315c3996bd_88 e = true ↔ e.sameVersion = true ∧ e.inScope check_af315c3996bd_88.matter = .yes ∧
      e.identified check_af315c3996bd_88.basis = .yes ∧ e.fits check_af315c3996bd_88.matter check_af315c3996bd_88.basis = .yes ∧
      condition check_af315c3996bd_88.mode e = true ∧ e.performed check_af315c3996bd_88.basis check_af315c3996bd_88.action = .yes :=
  documented_iff check_af315c3996bd_88 e
example : tests check_af315c3996bd_88 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

end LocalLaw.Supplement
