import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《北京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9de668027e6e
原文节选
第六十五条（节选）　本市推进养老服务领域社会信用体系建设，加强养老服务信用信息的记录、归集、共享和披露，按照国家和本市规定实行信用管理。
转引依据与办理记录
-/
def check_a5d1e412c3da_65 : Rule :=
  ⟨"本市推进养老服务领域社会信用体系建设，加强养老服务信用信息的记录、归集、共享和披露，", "国家和本市规定", "实行信用管理", .direct⟩
theorem rule_a5d1e412c3da_65 (e : Evidence) :
    documented check_a5d1e412c3da_65 e = true ↔ e.sameVersion = true ∧ e.inScope check_a5d1e412c3da_65.matter = .yes ∧
      e.identified check_a5d1e412c3da_65.basis = .yes ∧ e.fits check_a5d1e412c3da_65.matter check_a5d1e412c3da_65.basis = .yes ∧
      condition check_a5d1e412c3da_65.mode e = true ∧ e.performed check_a5d1e412c3da_65.basis check_a5d1e412c3da_65.action = .yes :=
  documented_iff check_a5d1e412c3da_65 e
example : tests check_a5d1e412c3da_65 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《北京市征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280be3d24c9b
原文节选
第二十三条（节选）　参加政治审查工作的人员，应当按照征兵政治审查工作的有关规定，对应征公民的有关政治状况等进行审查，重点查清其现实表现。
转引依据与办理记录
-/
def check_c8e0383d6045_23 : Rule :=
  ⟨"参加政治审查工作的人员，应当", "征兵政治审查工作的有关规定", "对应征公民的有关政治状况等进行审查，重点查清其现实表现", .direct⟩
theorem rule_c8e0383d6045_23 (e : Evidence) :
    documented check_c8e0383d6045_23 e = true ↔ e.sameVersion = true ∧ e.inScope check_c8e0383d6045_23.matter = .yes ∧
      e.identified check_c8e0383d6045_23.basis = .yes ∧ e.fits check_c8e0383d6045_23.matter check_c8e0383d6045_23.basis = .yes ∧
      condition check_c8e0383d6045_23.mode e = true ∧ e.performed check_c8e0383d6045_23.basis check_c8e0383d6045_23.action = .yes :=
  documented_iff check_c8e0383d6045_23 e
example : tests check_c8e0383d6045_23 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
