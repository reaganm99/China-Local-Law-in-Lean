import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《贵阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d2b63a79c2
原文节选
第十五条（节选）　燃气企业、燃气供（加）气站（点）的经营许可以及年审，按照国务院有关规定、《贵州省城镇燃气管理条例》和本条例的规定办理。
转引依据与办理记录
-/
def check_2daf069caf0e_15 : Rule :=
  ⟨"燃气企业、燃气供（加）气站（点）的经营许可以及年审，", "国务院有关规定、《贵州省城镇燃气管理条例》和本条例的规定", "办理", .direct⟩
theorem rule_2daf069caf0e_15 (e : Evidence) :
    documented check_2daf069caf0e_15 e = true ↔ e.sameVersion = true ∧ e.inScope check_2daf069caf0e_15.matter = .yes ∧
      e.identified check_2daf069caf0e_15.basis = .yes ∧ e.fits check_2daf069caf0e_15.matter check_2daf069caf0e_15.basis = .yes ∧
      condition check_2daf069caf0e_15.mode e = true ∧ e.performed check_2daf069caf0e_15.basis check_2daf069caf0e_15.action = .yes :=
  documented_iff check_2daf069caf0e_15 e
example : tests check_2daf069caf0e_15 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
