import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《赣州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1b00d41c57791
原文节选
第二十五条（节选）　具体责任承担依照相关法律、法规处理。
转引依据与办理记录
-/
def check_49e04f2055dd_25 : Rule :=
  ⟨"具体责任承担", "相关法律、法规", "处理", .direct⟩
theorem rule_49e04f2055dd_25 (e : Evidence) :
    documented check_49e04f2055dd_25 e = true ↔ e.sameVersion = true ∧ e.inScope check_49e04f2055dd_25.matter = .yes ∧
      e.identified check_49e04f2055dd_25.basis = .yes ∧ e.fits check_49e04f2055dd_25.matter check_49e04f2055dd_25.basis = .yes ∧
      condition check_49e04f2055dd_25.mode e = true ∧ e.performed check_49e04f2055dd_25.basis check_49e04f2055dd_25.action = .yes :=
  documented_iff check_49e04f2055dd_25 e
example : tests check_49e04f2055dd_25 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
