import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《南平市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f828a03d6439
原文节选
第四十五条（节选）　省人民代表大会常务委员会依法退回修改的法规，由法制委员会进行修改，提请主任会议决定列入常务委员会会议议程，按照本条例规定的程序表决通过后，再次报请省人民代表大会常务委员会批准。
转引依据与办理记录
-/
def check_650a97aa7304_45 : Rule :=
  ⟨"省人民代表大会常务委员会依法退回修改的法规，由法制委员会进行修改，提请主任会议决定列入常务委员会会议议程，", "本条例规定的程序", "表决通过后，再次报请省人民代表大会常务委员会批准", .direct⟩
theorem rule_650a97aa7304_45 (e : Evidence) :
    documented check_650a97aa7304_45 e = true ↔ e.sameVersion = true ∧ e.inScope check_650a97aa7304_45.matter = .yes ∧
      e.identified check_650a97aa7304_45.basis = .yes ∧ e.fits check_650a97aa7304_45.matter check_650a97aa7304_45.basis = .yes ∧
      condition check_650a97aa7304_45.mode e = true ∧ e.performed check_650a97aa7304_45.basis check_650a97aa7304_45.action = .yes :=
  documented_iff check_650a97aa7304_45 e
example : tests check_650a97aa7304_45 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
