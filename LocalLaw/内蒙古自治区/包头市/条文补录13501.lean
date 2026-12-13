import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《包头市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b964cfe23a9
原文节选
第二条（节选）　市人民代表大会坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，依照宪法和法律规定行使职权。
转引依据与办理记录
-/
def check_d46332588422_2 : Rule :=
  ⟨"市人民代表大会坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，", "宪法和法律规定", "行使职权", .direct⟩
theorem rule_d46332588422_2 (e : Evidence) :
    documented check_d46332588422_2 e = true ↔ e.sameVersion = true ∧ e.inScope check_d46332588422_2.matter = .yes ∧
      e.identified check_d46332588422_2.basis = .yes ∧ e.fits check_d46332588422_2.matter check_d46332588422_2.basis = .yes ∧
      condition check_d46332588422_2.mode e = true ∧ e.performed check_d46332588422_2.basis check_d46332588422_2.action = .yes :=
  documented_iff check_d46332588422_2 e
example : tests check_d46332588422_2 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《包头市再生水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf345c332a9c
原文节选
第十一条（节选）　向污水集中处理设施排放的工业废水还应当按照国家有关规定进行预处理，达到集中处理设施处理工艺要求后方可排放。
转引依据与办理记录
-/
def check_17accc1d7e15_11 : Rule :=
  ⟨"向污水集中处理设施排放的工业废水还应当", "国家有关规定", "进行预处理，达到集中处理设施处理工艺要求后方可排放", .direct⟩
theorem rule_17accc1d7e15_11 (e : Evidence) :
    documented check_17accc1d7e15_11 e = true ↔ e.sameVersion = true ∧ e.inScope check_17accc1d7e15_11.matter = .yes ∧
      e.identified check_17accc1d7e15_11.basis = .yes ∧ e.fits check_17accc1d7e15_11.matter check_17accc1d7e15_11.basis = .yes ∧
      condition check_17accc1d7e15_11.mode e = true ∧ e.performed check_17accc1d7e15_11.basis check_17accc1d7e15_11.action = .yes :=
  documented_iff check_17accc1d7e15_11 e
example : tests check_17accc1d7e15_11 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
