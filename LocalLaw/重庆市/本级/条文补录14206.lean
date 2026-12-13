import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《重庆市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abdb6a8116d
原文节选
第七十三条（节选）　经依法批准用于社会公共运输的专用公路，以及等外级公路的管理，参照本条例执行。
参照依据与可比性记录
-/
def check_bd6e978d743a_73 : Rule :=
  ⟨"经依法批准用于社会公共运输的专用公路，以及等外级公路的管理，", "本条例", "执行", .reference⟩
theorem rule_bd6e978d743a_73 (e : Evidence) :
    documented check_bd6e978d743a_73 e = true ↔ e.sameVersion = true ∧ e.inScope check_bd6e978d743a_73.matter = .yes ∧
      e.identified check_bd6e978d743a_73.basis = .yes ∧ e.fits check_bd6e978d743a_73.matter check_bd6e978d743a_73.basis = .yes ∧
      condition check_bd6e978d743a_73.mode e = true ∧ e.performed check_bd6e978d743a_73.basis check_bd6e978d743a_73.action = .yes :=
  documented_iff check_bd6e978d743a_73 e
example : tests check_bd6e978d743a_73 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

end LocalLaw.Supplement
