import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《黄冈市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9c6db9a060a
原文节选
第四十四条（节选）　龙感湖管理区、白莲河示范区管委会参照本条例关于县（市、区）人民政府的规定，负责本辖区的文明行为促进工作。
参照依据与可比性记录
-/
def check_32969c8180e7_44 : Rule :=
  ⟨"龙感湖管理区、白莲河示范区管委会", "本条例关于县（市、区）人民政府的规定", "负责本辖区的文明行为促进工作", .reference⟩
theorem rule_32969c8180e7_44 (e : Evidence) :
    documented check_32969c8180e7_44 e = true ↔ e.sameVersion = true ∧ e.inScope check_32969c8180e7_44.matter = .yes ∧
      e.identified check_32969c8180e7_44.basis = .yes ∧ e.fits check_32969c8180e7_44.matter check_32969c8180e7_44.basis = .yes ∧
      condition check_32969c8180e7_44.mode e = true ∧ e.performed check_32969c8180e7_44.basis check_32969c8180e7_44.action = .yes :=
  documented_iff check_32969c8180e7_44 e
example : tests check_32969c8180e7_44 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

end LocalLaw.Supplement
