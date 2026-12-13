import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《大庆市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6
原文节选
第六十六条（节选）　全体会议或者分组会议审议后，由法制委员会根据常务委员会组成人员、有关的专门委员会的审议意见和各方面的意见，对地方性法规案进行统一审议，提出审议结果的报告和地方性法规草案表决稿。
转引依据与办理记录
-/
def check_11d725c005da_66 : Rule :=
  ⟨"全体会议或者分组会议审议后，由法制委员会", "常务委员会组成人员、有关的专门委员会的审议意见和各方面的意见", "对地方性法规案进行统一审议，提出审议结果的报告和地方性法规草案表决稿", .direct⟩
theorem rule_11d725c005da_66 (e : Evidence) :
    documented check_11d725c005da_66 e = true ↔ e.sameVersion = true ∧ e.inScope check_11d725c005da_66.matter = .yes ∧
      e.identified check_11d725c005da_66.basis = .yes ∧ e.fits check_11d725c005da_66.matter check_11d725c005da_66.basis = .yes ∧
      condition check_11d725c005da_66.mode e = true ∧ e.performed check_11d725c005da_66.basis check_11d725c005da_66.action = .yes :=
  documented_iff check_11d725c005da_66 e
example : tests check_11d725c005da_66 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
