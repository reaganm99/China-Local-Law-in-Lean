import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《宁德市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019667680e510dfd
原文节选
第四十一条（节选）　省人民代表大会常务委员会依法退回修改或者不予批准的地方性法规，经法制委员会进行修改后，由主任会议决定列入常务委员会会议议程，按照本条例第三十七条规定的程序表决通过后，再报请省人民代表大会常务委员会批准。
转引依据与办理记录
-/
def check_be098a8d2e5b_41 : Rule :=
  ⟨"省人民代表大会常务委员会依法退回修改或者不予批准的地方性法规，经法制委员会进行修改后，由主任会议决定列入常务委员会会议议程，", "本条例第三十七条规定的程序", "表决通过后，再报请省人民代表大会常务委员会批准", .direct⟩
theorem rule_be098a8d2e5b_41 (e : Evidence) :
    documented check_be098a8d2e5b_41 e = true ↔ e.sameVersion = true ∧ e.inScope check_be098a8d2e5b_41.matter = .yes ∧
      e.identified check_be098a8d2e5b_41.basis = .yes ∧ e.fits check_be098a8d2e5b_41.matter check_be098a8d2e5b_41.basis = .yes ∧
      condition check_be098a8d2e5b_41.mode e = true ∧ e.performed check_be098a8d2e5b_41.basis check_be098a8d2e5b_41.action = .yes :=
  documented_iff check_be098a8d2e5b_41 e
example : tests check_be098a8d2e5b_41 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
