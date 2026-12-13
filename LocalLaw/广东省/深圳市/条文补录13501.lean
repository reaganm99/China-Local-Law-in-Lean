import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《深圳市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e38b822293
原文节选
第五十二条（节选）　司法行政部门及其工作人员、法律援助机构及其工作人员和律师事务所、律师违反法律援助规定，依照有关法律、法规处理。
转引依据与办理记录
-/
def check_f5ff2b8418a7_52 : Rule :=
  ⟨"司法行政部门及其工作人员、法律援助机构及其工作人员和律师事务所、律师违反法律援助规定，", "有关法律、法规", "处理", .direct⟩
theorem rule_f5ff2b8418a7_52 (e : Evidence) :
    documented check_f5ff2b8418a7_52 e = true ↔ e.sameVersion = true ∧ e.inScope check_f5ff2b8418a7_52.matter = .yes ∧
      e.identified check_f5ff2b8418a7_52.basis = .yes ∧ e.fits check_f5ff2b8418a7_52.matter check_f5ff2b8418a7_52.basis = .yes ∧
      condition check_f5ff2b8418a7_52.mode e = true ∧ e.performed check_f5ff2b8418a7_52.basis check_f5ff2b8418a7_52.action = .yes :=
  documented_iff check_f5ff2b8418a7_52 e
example : tests check_f5ff2b8418a7_52 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
