import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《徐州市农村公路保护条例》
https://flk.npc.gov.cn/detail?id=ff808181865494e9018657fe68483d72
原文节选
第十九条（节选）　农村公路路段需要改划为城市道路的，经市、县（市）、铜山区、贾汪区人民政府决定，由交通运输主管部门移交城市道路管理部门，其管理、养护按照城市道路管理的有关规定执行。
转引依据与办理记录
-/
def check_80198ae73d36_19 : Rule :=
  ⟨"农村公路路段需要改划为城市道路的，经市、县（市）、铜山区、贾汪区人民政府决定，由交通运输主管部门移交城市道路管理部门，其管理、养护", "城市道路管理的有关规定", "执行", .direct⟩
theorem rule_80198ae73d36_19 (e : Evidence) :
    documented check_80198ae73d36_19 e = true ↔ e.sameVersion = true ∧ e.inScope check_80198ae73d36_19.matter = .yes ∧
      e.identified check_80198ae73d36_19.basis = .yes ∧ e.fits check_80198ae73d36_19.matter check_80198ae73d36_19.basis = .yes ∧
      condition check_80198ae73d36_19.mode e = true ∧ e.performed check_80198ae73d36_19.basis check_80198ae73d36_19.action = .yes :=
  documented_iff check_80198ae73d36_19 e
example : tests check_80198ae73d36_19 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《徐州市基础教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804affc5f44d88
原文节选
第四十八条（节选）　民办学校违反前款规定的，依照有关法律、法规的规定处理。
转引依据与办理记录
-/
def check_66676db82969_48 : Rule :=
  ⟨"民办学校违反前款规定的，", "有关法律、法规的规定", "处理", .direct⟩
theorem rule_66676db82969_48 (e : Evidence) :
    documented check_66676db82969_48 e = true ↔ e.sameVersion = true ∧ e.inScope check_66676db82969_48.matter = .yes ∧
      e.identified check_66676db82969_48.basis = .yes ∧ e.fits check_66676db82969_48.matter check_66676db82969_48.basis = .yes ∧
      condition check_66676db82969_48.mode e = true ∧ e.performed check_66676db82969_48.basis check_66676db82969_48.action = .yes :=
  documented_iff check_66676db82969_48 e
example : tests check_66676db82969_48 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《徐州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080710edf7160
原文节选
第五十条（节选）　食品加工、饮食服务、单位供餐等活动中产生的食物残渣、食品加工废料和废弃食用油脂等餐厨垃圾的管理，依照有关法律、法规和规章执行。
转引依据与办理记录
-/
def check_ccf36245318f_50 : Rule :=
  ⟨"食品加工、饮食服务、单位供餐等活动中产生的食物残渣、食品加工废料和废弃食用油脂等餐厨垃圾的管理，", "有关法律、法规和规章", "执行", .direct⟩
theorem rule_ccf36245318f_50 (e : Evidence) :
    documented check_ccf36245318f_50 e = true ↔ e.sameVersion = true ∧ e.inScope check_ccf36245318f_50.matter = .yes ∧
      e.identified check_ccf36245318f_50.basis = .yes ∧ e.fits check_ccf36245318f_50.matter check_ccf36245318f_50.basis = .yes ∧
      condition check_ccf36245318f_50.mode e = true ∧ e.performed check_ccf36245318f_50.basis check_ccf36245318f_50.action = .yes :=
  documented_iff check_ccf36245318f_50 e
example : tests check_ccf36245318f_50 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
