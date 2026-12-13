import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《福州市人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807e70949c9
原文节选
第三十三条（节选）　各县(市、区)人民代表大会代表建议、批评和意见处理工作，可以参照本办法执行。
参照依据与可比性记录
-/
def check_a35e949f4005_33 : Rule :=
  ⟨"各县(市、区)人民代表大会代表建议、批评和意见处理工作，可以", "本办法", "执行", .reference⟩
theorem rule_a35e949f4005_33 (e : Evidence) :
    documented check_a35e949f4005_33 e = true ↔ e.sameVersion = true ∧ e.inScope check_a35e949f4005_33.matter = .yes ∧
      e.identified check_a35e949f4005_33.basis = .yes ∧ e.fits check_a35e949f4005_33.matter check_a35e949f4005_33.basis = .yes ∧
      condition check_a35e949f4005_33.mode e = true ∧ e.performed check_a35e949f4005_33.basis check_a35e949f4005_33.action = .yes :=
  documented_iff check_a35e949f4005_33 e
example : tests check_a35e949f4005_33 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《福州市绿化保护带若干规定》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3435fa8d6264
原文节选
第十一条（节选）　自然保护小区由县（市）、区林业行政主管部门规划，由同级人民政府批准公布，并依照有关法律、法规管理。
转引依据与办理记录
-/
def check_f7de1b83eb1d_11 : Rule :=
  ⟨"自然保护小区由县（市）、区林业行政主管部门规划，由同级人民政府批准公布，并", "有关法律、法规", "管理", .direct⟩
theorem rule_f7de1b83eb1d_11 (e : Evidence) :
    documented check_f7de1b83eb1d_11 e = true ↔ e.sameVersion = true ∧ e.inScope check_f7de1b83eb1d_11.matter = .yes ∧
      e.identified check_f7de1b83eb1d_11.basis = .yes ∧ e.fits check_f7de1b83eb1d_11.matter check_f7de1b83eb1d_11.basis = .yes ∧
      condition check_f7de1b83eb1d_11.mode e = true ∧ e.performed check_f7de1b83eb1d_11.basis check_f7de1b83eb1d_11.action = .yes :=
  documented_iff check_f7de1b83eb1d_11 e
example : tests check_f7de1b83eb1d_11 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
