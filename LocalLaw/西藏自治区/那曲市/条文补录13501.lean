import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《那曲市那曲冬虫夏草保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963226b38c4c17
原文节选
第三十七条（节选）　各县（区）可以参照本条例依法制定实施细则。
参照依据与可比性记录
-/
def check_5972f075a288_37 : Rule :=
  ⟨"各县（区）可以", "本条例", "依法制定实施细则", .reference⟩
theorem rule_5972f075a288_37 (e : Evidence) :
    documented check_5972f075a288_37 e = true ↔ e.sameVersion = true ∧ e.inScope check_5972f075a288_37.matter = .yes ∧
      e.identified check_5972f075a288_37.basis = .yes ∧ e.fits check_5972f075a288_37.matter check_5972f075a288_37.basis = .yes ∧
      condition check_5972f075a288_37.mode e = true ∧ e.performed check_5972f075a288_37.basis check_5972f075a288_37.action = .yes :=
  documented_iff check_5972f075a288_37 e
example : tests check_5972f075a288_37 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

end LocalLaw.Supplement
