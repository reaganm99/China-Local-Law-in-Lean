import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《阜新市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d84a6b8e7f47
原文节选
第二十二条（节选）　本条例未作规定的，依照有关法律、法规规定执行。
补充转引与本地空缺记录
-/
def check_a14bdb803209_22 : Rule :=
  ⟨"本条例未作规定的，", "有关法律、法规规定", "执行", .gap⟩
theorem rule_a14bdb803209_22 (e : Evidence) :
    documented check_a14bdb803209_22 e = true ↔ e.sameVersion = true ∧ e.inScope check_a14bdb803209_22.matter = .yes ∧
      e.identified check_a14bdb803209_22.basis = .yes ∧ e.fits check_a14bdb803209_22.matter check_a14bdb803209_22.basis = .yes ∧
      condition check_a14bdb803209_22.mode e = true ∧ e.performed check_a14bdb803209_22.basis check_a14bdb803209_22.action = .yes :=
  documented_iff check_a14bdb803209_22 e
example : tests check_a14bdb803209_22 =
    [true, false, false, false, false, false, false, false, false, true, true] := by rfl

/- 《阜新市细河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926636464f580e
原文节选
第四十五条（节选）　违反本条例规定，由水行政、生态环境、住房城乡建设、自然资源、农业农村等主管部门依据相关法律法规予以处理。
转引依据与办理记录
-/
def check_99b2301e1739_45 : Rule :=
  ⟨"违反本条例规定，由水行政、生态环境、住房城乡建设、自然资源、农业农村等主管部门", "相关法律法规", "予以处理", .direct⟩
theorem rule_99b2301e1739_45 (e : Evidence) :
    documented check_99b2301e1739_45 e = true ↔ e.sameVersion = true ∧ e.inScope check_99b2301e1739_45.matter = .yes ∧
      e.identified check_99b2301e1739_45.basis = .yes ∧ e.fits check_99b2301e1739_45.matter check_99b2301e1739_45.basis = .yes ∧
      condition check_99b2301e1739_45.mode e = true ∧ e.performed check_99b2301e1739_45.basis check_99b2301e1739_45.action = .yes :=
  documented_iff check_99b2301e1739_45 e
example : tests check_99b2301e1739_45 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
