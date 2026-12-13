import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《随州市城乡饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032af29bf2887
原文节选
第二十八条（节选）　尚未划定保护区的饮用水水源保护，参照本条例关于饮用水水源保护区和准保护区的规定执行。
参照依据与可比性记录
-/
def check_2700e951775a_28 : Rule :=
  ⟨"尚未划定保护区的饮用水水源保护，", "本条例关于饮用水水源保护区和准保护区的规定", "执行", .reference⟩
theorem rule_2700e951775a_28 (e : Evidence) :
    documented check_2700e951775a_28 e = true ↔ e.sameVersion = true ∧ e.inScope check_2700e951775a_28.matter = .yes ∧
      e.identified check_2700e951775a_28.basis = .yes ∧ e.fits check_2700e951775a_28.matter check_2700e951775a_28.basis = .yes ∧
      condition check_2700e951775a_28.mode e = true ∧ e.performed check_2700e951775a_28.basis check_2700e951775a_28.action = .yes :=
  documented_iff check_2700e951775a_28 e
example : tests check_2700e951775a_28 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

end LocalLaw.Supplement
