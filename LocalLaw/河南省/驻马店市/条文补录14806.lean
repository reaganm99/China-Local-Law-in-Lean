import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《驻马店市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa99101ba4ce0
原文节选
第二十八条（节选）　配套建设的中小学校、幼儿园竣工验收合格后三个月内，建设单位应当依据建设项目的土地出让合同的要求，将中小学校、幼儿园和相关建设资料移交市、县（区）人民政府教育部门或者教育部门指定的教育机构，并协助办理不动产登记。
转引依据与办理记录
-/
def check_2e9d104412a2_28 : Rule :=
  ⟨"配套建设的中小学校、幼儿园竣工验收合格后三个月内，建设单位应当", "建设项目的土地出让合同的要求", "将中小学校、幼儿园和相关建设资料移交市、县（区）人民政府教育部门或者教育部门指定的教育机构，并协助办理不动产登记", .direct⟩
theorem rule_2e9d104412a2_28 (e : Evidence) :
    documented check_2e9d104412a2_28 e = true ↔ e.sameVersion = true ∧ e.inScope check_2e9d104412a2_28.matter = .yes ∧
      e.identified check_2e9d104412a2_28.basis = .yes ∧ e.fits check_2e9d104412a2_28.matter check_2e9d104412a2_28.basis = .yes ∧
      condition check_2e9d104412a2_28.mode e = true ∧ e.performed check_2e9d104412a2_28.basis check_2e9d104412a2_28.action = .yes :=
  documented_iff check_2e9d104412a2_28 e
example : tests check_2e9d104412a2_28 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
