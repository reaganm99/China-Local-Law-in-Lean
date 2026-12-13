import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《营口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa59a0a47357a
原文节选
第三十五条（节选）　露天烧烤、砂石料堆场、噪声污染防治、园林绿化、机动车停车、生活垃圾分类等由有关部门依据相关法律、法规管理。
转引依据与办理记录
-/
def check_b26aa68bdaf5_35 : Rule :=
  ⟨"露天烧烤、砂石料堆场、噪声污染防治、园林绿化、机动车停车、生活垃圾分类等由有关部门", "相关法律、法规", "管理", .direct⟩
theorem rule_b26aa68bdaf5_35 (e : Evidence) :
    documented check_b26aa68bdaf5_35 e = true ↔ e.sameVersion = true ∧ e.inScope check_b26aa68bdaf5_35.matter = .yes ∧
      e.identified check_b26aa68bdaf5_35.basis = .yes ∧ e.fits check_b26aa68bdaf5_35.matter check_b26aa68bdaf5_35.basis = .yes ∧
      condition check_b26aa68bdaf5_35.mode e = true ∧ e.performed check_b26aa68bdaf5_35.basis check_b26aa68bdaf5_35.action = .yes :=
  documented_iff check_b26aa68bdaf5_35 e
example : tests check_b26aa68bdaf5_35 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
