import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《通辽市校外托管机构管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a29a343731138
原文节选
第二十五条（节选）　“小饭桌”托管服务以及相关活动的管理，参照本条例执行。
参照依据与可比性记录
-/
def check_de3ca5baed3b_25 : Rule :=
  ⟨"“小饭桌”托管服务以及相关活动的管理，", "本条例", "执行", .reference⟩
theorem rule_de3ca5baed3b_25 (e : Evidence) :
    documented check_de3ca5baed3b_25 e = true ↔ e.sameVersion = true ∧ e.inScope check_de3ca5baed3b_25.matter = .yes ∧
      e.identified check_de3ca5baed3b_25.basis = .yes ∧ e.fits check_de3ca5baed3b_25.matter check_de3ca5baed3b_25.basis = .yes ∧
      condition check_de3ca5baed3b_25.mode e = true ∧ e.performed check_de3ca5baed3b_25.basis check_de3ca5baed3b_25.action = .yes :=
  documented_iff check_de3ca5baed3b_25 e
example : tests check_de3ca5baed3b_25 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

end LocalLaw.Supplement
