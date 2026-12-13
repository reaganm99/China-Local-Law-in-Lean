import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《资阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e57b444f6
原文节选
第二十五条（节选）　年度立法计划经常务委员会主任会议通过后印发常务委员会会议，并向社会公布，同时按照要求报送省人民代表大会常务委员会法制工作机构。
明确转引的办理依据及事项
-/
def check_463c8cd5aa99_25 : Rule :=
  ⟨"年度立法计划经常务委员会主任会议通过后印发常务委员会会议，并向社会公布，同时", "照要求", "报送省人民代表大会常务委员会法制工作机构", .direct⟩
theorem rule_463c8cd5aa99_25 (e : Evidence) :
    documented check_463c8cd5aa99_25 e = true ↔ e.sameVersion = true ∧ e.inScope check_463c8cd5aa99_25.matter = .yes ∧
      e.identified check_463c8cd5aa99_25.basis = .yes ∧ e.fits check_463c8cd5aa99_25.matter check_463c8cd5aa99_25.basis = .yes ∧
      condition check_463c8cd5aa99_25.mode e = true ∧ e.performed check_463c8cd5aa99_25.basis check_463c8cd5aa99_25.action = .yes :=
  documented_iff check_463c8cd5aa99_25 e
example : tests check_463c8cd5aa99_25 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
