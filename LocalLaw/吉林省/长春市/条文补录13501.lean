import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《长春市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188245484285e71
原文节选
第二条（节选）　市人大常委会的人事任免工作，坚持党的全面领导和党管干部原则，深入贯彻新时代党的组织路线和干部工作方针政策，坚持新时期好干部标准，坚持德才兼备、以德为先，实行民主集中制，严格依照法定程序进行。
转引依据与办理记录
-/
def check_ca8334b4bb06_2 : Rule :=
  ⟨"市人大常委会的人事任免工作，坚持党的全面领导和党管干部原则，深入贯彻新时代党的组织路线和干部工作方针政策，坚持新时期好干部标准，坚持德才兼备、以德为先，实行民主集中制，严格", "法定程序", "进行", .direct⟩
theorem rule_ca8334b4bb06_2 (e : Evidence) :
    documented check_ca8334b4bb06_2 e = true ↔ e.sameVersion = true ∧ e.inScope check_ca8334b4bb06_2.matter = .yes ∧
      e.identified check_ca8334b4bb06_2.basis = .yes ∧ e.fits check_ca8334b4bb06_2.matter check_ca8334b4bb06_2.basis = .yes ∧
      condition check_ca8334b4bb06_2.mode e = true ∧ e.performed check_ca8334b4bb06_2.basis check_ca8334b4bb06_2.action = .yes :=
  documented_iff check_ca8334b4bb06_2 e
example : tests check_ca8334b4bb06_2 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《长春市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a185495b55683c
原文节选
第二条（节选）　市人民代表大会坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，依照宪法和法律规定行使职权。
转引依据与办理记录
-/
def check_ba56b5dabdff_2 : Rule :=
  ⟨"市人民代表大会坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，", "宪法和法律规定", "行使职权", .direct⟩
theorem rule_ba56b5dabdff_2 (e : Evidence) :
    documented check_ba56b5dabdff_2 e = true ↔ e.sameVersion = true ∧ e.inScope check_ba56b5dabdff_2.matter = .yes ∧
      e.identified check_ba56b5dabdff_2.basis = .yes ∧ e.fits check_ba56b5dabdff_2.matter check_ba56b5dabdff_2.basis = .yes ∧
      condition check_ba56b5dabdff_2.mode e = true ∧ e.performed check_ba56b5dabdff_2.basis check_ba56b5dabdff_2.action = .yes :=
  documented_iff check_ba56b5dabdff_2 e
example : tests check_ba56b5dabdff_2 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《长春市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941098681647e2
原文节选
第五十一条（节选）　不可移动文物、工业遗产、农业文化遗产、古树名木、非物质文化遗产、地名文化遗产等的保护和管理，按照有关法律、法规执行。
转引依据与办理记录
-/
def check_f7ea3c4dc2b8_51 : Rule :=
  ⟨"不可移动文物、工业遗产、农业文化遗产、古树名木、非物质文化遗产、地名文化遗产等的保护和管理，", "有关法律、法规", "执行", .direct⟩
theorem rule_f7ea3c4dc2b8_51 (e : Evidence) :
    documented check_f7ea3c4dc2b8_51 e = true ↔ e.sameVersion = true ∧ e.inScope check_f7ea3c4dc2b8_51.matter = .yes ∧
      e.identified check_f7ea3c4dc2b8_51.basis = .yes ∧ e.fits check_f7ea3c4dc2b8_51.matter check_f7ea3c4dc2b8_51.basis = .yes ∧
      condition check_f7ea3c4dc2b8_51.mode e = true ∧ e.performed check_f7ea3c4dc2b8_51.basis check_f7ea3c4dc2b8_51.action = .yes :=
  documented_iff check_f7ea3c4dc2b8_51 e
example : tests check_f7ea3c4dc2b8_51 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
