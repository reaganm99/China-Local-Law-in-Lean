import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《茂名市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b96452f1ba2
原文节选
第十六条（节选）　养殖区域划定后原则上五年内不作调整，确需调整的应当根据法律法规和有关技术规范按划定程序进行。
转引依据与办理记录
-/
def check_4f70fd66c3ac_16 : Rule :=
  ⟨"养殖区域划定后原则上五年内不作调整，确需调整的应当", "法律法规和有关技术规范", "按划定程序进行", .direct⟩
theorem rule_4f70fd66c3ac_16 (e : Evidence) :
    documented check_4f70fd66c3ac_16 e = true ↔ e.sameVersion = true ∧ e.inScope check_4f70fd66c3ac_16.matter = .yes ∧
      e.identified check_4f70fd66c3ac_16.basis = .yes ∧ e.fits check_4f70fd66c3ac_16.matter check_4f70fd66c3ac_16.basis = .yes ∧
      condition check_4f70fd66c3ac_16.mode e = true ∧ e.performed check_4f70fd66c3ac_16.basis check_4f70fd66c3ac_16.action = .yes :=
  documented_iff check_4f70fd66c3ac_16 e
example : tests check_4f70fd66c3ac_16 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
