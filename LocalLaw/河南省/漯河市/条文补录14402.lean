import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《漯河市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e1f326f6364
原文节选
第三十二条（节选）　漯河经济技术开发区、漯河市城乡一体化示范区、漯河市西城区管委会参照本条例关于县（区）人民政府的规定，负责辖区内的扬尘污染防治工作。
参照依据与可比性记录
-/
def check_da13e6aa35ea_32 : Rule :=
  ⟨"漯河经济技术开发区、漯河市城乡一体化示范区、漯河市西城区管委会", "本条例关于县（区）人民政府的规定", "负责辖区内的扬尘污染防治工作", .reference⟩
theorem rule_da13e6aa35ea_32 (e : Evidence) :
    documented check_da13e6aa35ea_32 e = true ↔ e.sameVersion = true ∧ e.inScope check_da13e6aa35ea_32.matter = .yes ∧
      e.identified check_da13e6aa35ea_32.basis = .yes ∧ e.fits check_da13e6aa35ea_32.matter check_da13e6aa35ea_32.basis = .yes ∧
      condition check_da13e6aa35ea_32.mode e = true ∧ e.performed check_da13e6aa35ea_32.basis check_da13e6aa35ea_32.action = .yes :=
  documented_iff check_da13e6aa35ea_32 e
example : tests check_da13e6aa35ea_32 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《漯河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e29346e4cb9
原文节选
第四十条（节选）　漯河经济技术开发区、漯河市城乡一体化示范区、漯河市西城区管委会参照本条例关于县（区）人民政府的规定，负责本辖区的文明行为促进工作。
参照依据与可比性记录
-/
def check_85561b286fe0_40 : Rule :=
  ⟨"漯河经济技术开发区、漯河市城乡一体化示范区、漯河市西城区管委会", "本条例关于县（区）人民政府的规定", "负责本辖区的文明行为促进工作", .reference⟩
theorem rule_85561b286fe0_40 (e : Evidence) :
    documented check_85561b286fe0_40 e = true ↔ e.sameVersion = true ∧ e.inScope check_85561b286fe0_40.matter = .yes ∧
      e.identified check_85561b286fe0_40.basis = .yes ∧ e.fits check_85561b286fe0_40.matter check_85561b286fe0_40.basis = .yes ∧
      condition check_85561b286fe0_40.mode e = true ∧ e.performed check_85561b286fe0_40.basis check_85561b286fe0_40.action = .yes :=
  documented_iff check_85561b286fe0_40 e
example : tests check_85561b286fe0_40 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

end LocalLaw.Supplement
