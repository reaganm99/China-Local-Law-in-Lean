import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《张掖市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190919604607725
原文节选
第六十九条（节选）　实施地方立法中对本条例未能规定或者规定不详的事项，按照《中华人民共和国立法法》的相关规定和本省人民代表大会及其常务委员会制定的相关法律的规定执行。
转引依据与办理记录
-/
def check_0c81645cd16c_69 : Rule :=
  ⟨"实施地方立法中对本条例未能规定或者规定不详的事项，", "《中华人民共和国立法法》的相关规定和本省人民代表大会及其常务委员会制定的相关法律的规定", "执行", .direct⟩
theorem rule_0c81645cd16c_69 (e : Evidence) :
    documented check_0c81645cd16c_69 e = true ↔ e.sameVersion = true ∧ e.inScope check_0c81645cd16c_69.matter = .yes ∧
      e.identified check_0c81645cd16c_69.basis = .yes ∧ e.fits check_0c81645cd16c_69.matter check_0c81645cd16c_69.basis = .yes ∧
      condition check_0c81645cd16c_69.mode e = true ∧ e.performed check_0c81645cd16c_69.basis check_0c81645cd16c_69.action = .yes :=
  documented_iff check_0c81645cd16c_69 e
example : tests check_0c81645cd16c_69 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
