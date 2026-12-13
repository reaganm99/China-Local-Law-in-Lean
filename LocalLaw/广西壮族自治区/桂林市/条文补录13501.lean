import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《桂林市石刻保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824f4e2674c
原文节选
第二十九条（节选）　市、县级人民政府文物行政主管部门接到通报后，发现属于尚未登记公布的石刻，应当按照本条例第二十五条的规定处理。
转引依据与办理记录
-/
def check_3054a57c1cae_29 : Rule :=
  ⟨"市、县级人民政府文物行政主管部门接到通报后，发现属于尚未登记公布的石刻，应当", "本条例第二十五条的规定", "处理", .direct⟩
theorem rule_3054a57c1cae_29 (e : Evidence) :
    documented check_3054a57c1cae_29 e = true ↔ e.sameVersion = true ∧ e.inScope check_3054a57c1cae_29.matter = .yes ∧
      e.identified check_3054a57c1cae_29.basis = .yes ∧ e.fits check_3054a57c1cae_29.matter check_3054a57c1cae_29.basis = .yes ∧
      condition check_3054a57c1cae_29.mode e = true ∧ e.performed check_3054a57c1cae_29.basis check_3054a57c1cae_29.action = .yes :=
  documented_iff check_3054a57c1cae_29 e
example : tests check_3054a57c1cae_29 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
