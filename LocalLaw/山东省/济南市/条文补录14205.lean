import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《济南市地名管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849c10808b1
原文节选
第三十九条（节选）　本办法实施前已经使用的地名，由市民政部门编入地名录的，视为依照本办法批准、登记的地名。
转引依据与办理记录
-/
def check_d29f06259dff_39 : Rule :=
  ⟨"本办法实施前已经使用的地名，由市民政部门编入地名录的，视为", "本办法", "批准、登记的地名", .direct⟩
theorem rule_d29f06259dff_39 (e : Evidence) :
    documented check_d29f06259dff_39 e = true ↔ e.sameVersion = true ∧ e.inScope check_d29f06259dff_39.matter = .yes ∧
      e.identified check_d29f06259dff_39.basis = .yes ∧ e.fits check_d29f06259dff_39.matter check_d29f06259dff_39.basis = .yes ∧
      condition check_d29f06259dff_39.mode e = true ∧ e.performed check_d29f06259dff_39.basis check_d29f06259dff_39.action = .yes :=
  documented_iff check_d29f06259dff_39 e
example : tests check_d29f06259dff_39 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
