import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《银川市古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2c0fa21b7
原文节选
第二十六条（节选）　本市树龄在五十年以上一百年以下或者树型奇特、本市罕见的树木的保护管理参照本条例执行。
参照依据与可比性记录
-/
def check_43ae04c9d50b_26 : Rule :=
  ⟨"本市树龄在五十年以上一百年以下或者树型奇特、本市罕见的树木的保护管理", "本条例", "执行", .reference⟩
theorem rule_43ae04c9d50b_26 (e : Evidence) :
    documented check_43ae04c9d50b_26 e = true ↔ e.sameVersion = true ∧ e.inScope check_43ae04c9d50b_26.matter = .yes ∧
      e.identified check_43ae04c9d50b_26.basis = .yes ∧ e.fits check_43ae04c9d50b_26.matter check_43ae04c9d50b_26.basis = .yes ∧
      condition check_43ae04c9d50b_26.mode e = true ∧ e.performed check_43ae04c9d50b_26.basis check_43ae04c9d50b_26.action = .yes :=
  documented_iff check_43ae04c9d50b_26 e
example : tests check_43ae04c9d50b_26 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

end LocalLaw.Supplement
