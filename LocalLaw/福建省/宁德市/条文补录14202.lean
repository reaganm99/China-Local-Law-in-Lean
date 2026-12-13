import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《宁德市霍童溪流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19ba8cf7a4f0c
原文节选
第二条（节选）　流域内涉及自然保护区、风景名胜区、饮用水水源保护区、湿地等的保护和管理，依照国家、本省有关法律、法规执行。
转引依据与办理记录
-/
def check_7d4f54d272e5_2 : Rule :=
  ⟨"流域内涉及自然保护区、风景名胜区、饮用水水源保护区、湿地等的保护和管理，", "国家、本省有关法律、法规", "执行", .direct⟩
theorem rule_7d4f54d272e5_2 (e : Evidence) :
    documented check_7d4f54d272e5_2 e = true ↔ e.sameVersion = true ∧ e.inScope check_7d4f54d272e5_2.matter = .yes ∧
      e.identified check_7d4f54d272e5_2.basis = .yes ∧ e.fits check_7d4f54d272e5_2.matter check_7d4f54d272e5_2.basis = .yes ∧
      condition check_7d4f54d272e5_2.mode e = true ∧ e.performed check_7d4f54d272e5_2.basis check_7d4f54d272e5_2.action = .yes :=
  documented_iff check_7d4f54d272e5_2 e
example : tests check_7d4f54d272e5_2 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
