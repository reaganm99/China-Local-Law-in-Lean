import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《宝鸡市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79d1c00e0713
原文节选
第十九条（节选）　在重点管理区内饲养犬只的需缴纳限制养犬管理费用，具体收费标准由市物价管理机构根据法律法规规定的程序依法确定。
转引依据与办理记录
-/
def check_15b3136bd09d_19 : Rule :=
  ⟨"在重点管理区内饲养犬只的需缴纳限制养犬管理费用，具体收费标准由市物价管理机构", "法律法规规定的程序", "依法确定", .direct⟩
theorem rule_15b3136bd09d_19 (e : Evidence) :
    documented check_15b3136bd09d_19 e = true ↔ e.sameVersion = true ∧ e.inScope check_15b3136bd09d_19.matter = .yes ∧
      e.identified check_15b3136bd09d_19.basis = .yes ∧ e.fits check_15b3136bd09d_19.matter check_15b3136bd09d_19.basis = .yes ∧
      condition check_15b3136bd09d_19.mode e = true ∧ e.performed check_15b3136bd09d_19.basis check_15b3136bd09d_19.action = .yes :=
  documented_iff check_15b3136bd09d_19 e
example : tests check_15b3136bd09d_19 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
