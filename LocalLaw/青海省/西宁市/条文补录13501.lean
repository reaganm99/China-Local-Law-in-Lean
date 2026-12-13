import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《西宁市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef459d32a2d9f
原文节选
第二十七条（节选）　调整事项比较单一或者部分修改的地方性法规案，各方面意见比较一致的，或者遇有紧急情形的，可以经一次常务委员会会议审议后，由法制委员会根据审议意见提出修改情况说明或者审议结果报告和地方性法规草案表决稿。
转引依据与办理记录
-/
def check_7e740532c39c_27 : Rule :=
  ⟨"调整事项比较单一或者部分修改的地方性法规案，各方面意见比较一致的，或者遇有紧急情形的，可以经一次常务委员会会议审议后，由法制委员会", "审议意见", "提出修改情况说明或者审议结果报告和地方性法规草案表决稿", .direct⟩
theorem rule_7e740532c39c_27 (e : Evidence) :
    documented check_7e740532c39c_27 e = true ↔ e.sameVersion = true ∧ e.inScope check_7e740532c39c_27.matter = .yes ∧
      e.identified check_7e740532c39c_27.basis = .yes ∧ e.fits check_7e740532c39c_27.matter check_7e740532c39c_27.basis = .yes ∧
      condition check_7e740532c39c_27.mode e = true ∧ e.performed check_7e740532c39c_27.basis check_7e740532c39c_27.action = .yes :=
  documented_iff check_7e740532c39c_27 e
example : tests check_7e740532c39c_27 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
