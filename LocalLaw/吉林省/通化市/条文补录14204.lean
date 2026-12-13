import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《通化市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef42493592ac7
原文节选
第二条（节选）　市人民代表大会坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，依照宪法和法律规定行使职权。
转引依据与办理记录
-/
def check_cad2e06e1f75_2 : Rule :=
  ⟨"市人民代表大会坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，", "宪法和法律规定", "行使职权", .direct⟩
theorem rule_cad2e06e1f75_2 (e : Evidence) :
    documented check_cad2e06e1f75_2 e = true ↔ e.sameVersion = true ∧ e.inScope check_cad2e06e1f75_2.matter = .yes ∧
      e.identified check_cad2e06e1f75_2.basis = .yes ∧ e.fits check_cad2e06e1f75_2.matter check_cad2e06e1f75_2.basis = .yes ∧
      condition check_cad2e06e1f75_2.mode e = true ∧ e.performed check_cad2e06e1f75_2.basis check_cad2e06e1f75_2.action = .yes :=
  documented_iff check_cad2e06e1f75_2 e
example : tests check_cad2e06e1f75_2 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《通化市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0476c31a5e5c
原文节选
第五十五条（节选）　本条例施行前依法做出房屋征收决定并公告的，继续按照原有的规定执行。
转引依据与办理记录
-/
def check_bd5c2bb2fe08_55 : Rule :=
  ⟨"本条例施行前依法做出房屋征收决定并公告的，继续", "原有的规定", "执行", .direct⟩
theorem rule_bd5c2bb2fe08_55 (e : Evidence) :
    documented check_bd5c2bb2fe08_55 e = true ↔ e.sameVersion = true ∧ e.inScope check_bd5c2bb2fe08_55.matter = .yes ∧
      e.identified check_bd5c2bb2fe08_55.basis = .yes ∧ e.fits check_bd5c2bb2fe08_55.matter check_bd5c2bb2fe08_55.basis = .yes ∧
      condition check_bd5c2bb2fe08_55.mode e = true ∧ e.performed check_bd5c2bb2fe08_55.basis check_bd5c2bb2fe08_55.action = .yes :=
  documented_iff check_bd5c2bb2fe08_55 e
example : tests check_bd5c2bb2fe08_55 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
