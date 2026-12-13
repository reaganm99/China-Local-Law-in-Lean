import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《林芝市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a9dda4595000
原文节选
第二条（节选）　市人民代表大会坚持中国共产党的领导、人民当家作主和依法治国有机统一，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，依照宪法和法律规定行使职权。
转引依据与办理记录
-/
def check_bbf407120c28_2 : Rule :=
  ⟨"市人民代表大会坚持中国共产党的领导、人民当家作主和依法治国有机统一，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，", "宪法和法律规定", "行使职权", .direct⟩
theorem rule_bbf407120c28_2 (e : Evidence) :
    documented check_bbf407120c28_2 e = true ↔ e.sameVersion = true ∧ e.inScope check_bbf407120c28_2.matter = .yes ∧
      e.identified check_bbf407120c28_2.basis = .yes ∧ e.fits check_bbf407120c28_2.matter check_bbf407120c28_2.basis = .yes ∧
      condition check_bbf407120c28_2.mode e = true ∧ e.performed check_bbf407120c28_2.basis check_bbf407120c28_2.action = .yes :=
  documented_iff check_bbf407120c28_2 e
example : tests check_bbf407120c28_2 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
