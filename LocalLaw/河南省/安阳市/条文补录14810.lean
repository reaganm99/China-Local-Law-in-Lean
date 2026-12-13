import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《安阳市城镇居民二次供水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ad596a5b0b10
原文节选
第十三条（节选）　需要使用住宅专项维修资金的，按照住宅专项维修资金的相关规定执行。
转引依据与办理记录
-/
def check_2d399d8d95c9_13 : Rule :=
  ⟨"需要使用住宅专项维修资金的，", "住宅专项维修资金的相关规定", "执行", .direct⟩
theorem rule_2d399d8d95c9_13 (e : Evidence) :
    documented check_2d399d8d95c9_13 e = true ↔ e.sameVersion = true ∧ e.inScope check_2d399d8d95c9_13.matter = .yes ∧
      e.identified check_2d399d8d95c9_13.basis = .yes ∧ e.fits check_2d399d8d95c9_13.matter check_2d399d8d95c9_13.basis = .yes ∧
      condition check_2d399d8d95c9_13.mode e = true ∧ e.performed check_2d399d8d95c9_13.basis check_2d399d8d95c9_13.action = .yes :=
  documented_iff check_2d399d8d95c9_13 e
example : tests check_2d399d8d95c9_13 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
