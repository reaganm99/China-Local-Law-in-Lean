import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《河南省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284288980203
原文节选
第十七条（节选）　洪泛区、蓄滞洪区和防洪保护区的范围，在防洪规划或者防御洪水方案中划定，并报请省人民政府按规定的权限批准后予以公告。
明确转引的办理依据及事项
-/
def check_2c856d295ec0_17 : Rule :=
  ⟨"洪泛区、蓄滞洪区和防洪保护区的范围，在防洪规划或者防御洪水方案中划定，并报请省人民政府", "规定的权限", "批准后予以公告", .direct⟩
theorem rule_2c856d295ec0_17 (e : Evidence) :
    documented check_2c856d295ec0_17 e = true ↔ e.sameVersion = true ∧ e.inScope check_2c856d295ec0_17.matter = .yes ∧
      e.identified check_2c856d295ec0_17.basis = .yes ∧ e.fits check_2c856d295ec0_17.matter check_2c856d295ec0_17.basis = .yes ∧
      condition check_2c856d295ec0_17.mode e = true ∧ e.performed check_2c856d295ec0_17.basis check_2c856d295ec0_17.action = .yes :=
  documented_iff check_2c856d295ec0_17 e
example : tests check_2c856d295ec0_17 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
