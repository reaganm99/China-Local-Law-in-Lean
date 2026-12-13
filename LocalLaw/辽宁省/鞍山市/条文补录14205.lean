import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《鞍山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8bb4d9c1212
原文节选
第五十二条（节选）　业主共同决定自行管理物业管理区域的，参照本条例执行。
参照依据与可比性记录
-/
def check_88c5a80c8c16_52 : Rule :=
  ⟨"业主共同决定自行管理物业管理区域的，", "本条例", "执行", .reference⟩
theorem rule_88c5a80c8c16_52 (e : Evidence) :
    documented check_88c5a80c8c16_52 e = true ↔ e.sameVersion = true ∧ e.inScope check_88c5a80c8c16_52.matter = .yes ∧
      e.identified check_88c5a80c8c16_52.basis = .yes ∧ e.fits check_88c5a80c8c16_52.matter check_88c5a80c8c16_52.basis = .yes ∧
      condition check_88c5a80c8c16_52.mode e = true ∧ e.performed check_88c5a80c8c16_52.basis check_88c5a80c8c16_52.action = .yes :=
  documented_iff check_88c5a80c8c16_52 e
example : tests check_88c5a80c8c16_52 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

end LocalLaw.Supplement
