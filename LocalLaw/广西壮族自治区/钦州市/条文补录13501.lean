import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《钦州市绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c475dd18c0d2e
原文节选
第三十三条（节选）　绩效管理领导机构确定的本条例第二条规定以外的其他纳入绩效管理范围的单位，参照本条例执行。
参照依据与可比性记录
-/
def check_92d9d18e5196_33 : Rule :=
  ⟨"绩效管理领导机构确定的本条例第二条规定以外的其他纳入绩效管理范围的单位，", "本条例", "执行", .reference⟩
theorem rule_92d9d18e5196_33 (e : Evidence) :
    documented check_92d9d18e5196_33 e = true ↔ e.sameVersion = true ∧ e.inScope check_92d9d18e5196_33.matter = .yes ∧
      e.identified check_92d9d18e5196_33.basis = .yes ∧ e.fits check_92d9d18e5196_33.matter check_92d9d18e5196_33.basis = .yes ∧
      condition check_92d9d18e5196_33.mode e = true ∧ e.performed check_92d9d18e5196_33.basis check_92d9d18e5196_33.action = .yes :=
  documented_iff check_92d9d18e5196_33 e
example : tests check_92d9d18e5196_33 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

end LocalLaw.Supplement
