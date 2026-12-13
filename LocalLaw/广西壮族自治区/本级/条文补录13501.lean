import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《广西壮族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ef63f8ef54791
原文节选
第二条（节选）　自治区人民代表大会坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持和完善人民代表大会制度，依照宪法和法律法规规定行使职权。
转引依据与办理记录
-/
def check_b0c84ee8f95e_2 : Rule :=
  ⟨"自治区人民代表大会坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持和完善人民代表大会制度，", "宪法和法律法规规定", "行使职权", .direct⟩
theorem rule_b0c84ee8f95e_2 (e : Evidence) :
    documented check_b0c84ee8f95e_2 e = true ↔ e.sameVersion = true ∧ e.inScope check_b0c84ee8f95e_2.matter = .yes ∧
      e.identified check_b0c84ee8f95e_2.basis = .yes ∧ e.fits check_b0c84ee8f95e_2.matter check_b0c84ee8f95e_2.basis = .yes ∧
      condition check_b0c84ee8f95e_2.mode e = true ∧ e.performed check_b0c84ee8f95e_2.basis check_b0c84ee8f95e_2.action = .yes :=
  documented_iff check_b0c84ee8f95e_2 e
example : tests check_b0c84ee8f95e_2 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
