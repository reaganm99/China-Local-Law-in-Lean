import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《淄博市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a179d094810b9
原文节选
第十三条（节选）　燃气工程项目竣工后，建设单位应当依法组织竣工验收，并在验收合格之日起十五日内，按照有关规定向区县住房城乡建设主管部门备案并移交项目档案。
转引依据与办理记录
-/
def check_01e3bef050d1_13 : Rule :=
  ⟨"燃气工程项目竣工后，建设单位应当依法组织竣工验收，并在验收合格之日起十五日内，", "有关规定", "向区县住房城乡建设主管部门备案并移交项目档案", .direct⟩
theorem rule_01e3bef050d1_13 (e : Evidence) :
    documented check_01e3bef050d1_13 e = true ↔ e.sameVersion = true ∧ e.inScope check_01e3bef050d1_13.matter = .yes ∧
      e.identified check_01e3bef050d1_13.basis = .yes ∧ e.fits check_01e3bef050d1_13.matter check_01e3bef050d1_13.basis = .yes ∧
      condition check_01e3bef050d1_13.mode e = true ∧ e.performed check_01e3bef050d1_13.basis check_01e3bef050d1_13.action = .yes :=
  documented_iff check_01e3bef050d1_13 e
example : tests check_01e3bef050d1_13 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
