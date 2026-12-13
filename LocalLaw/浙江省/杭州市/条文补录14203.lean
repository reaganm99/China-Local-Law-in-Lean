import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《杭州市城市房地产开发经营管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b91f8c2f54a10
原文节选
第二十二条（节选）　本规定施行前已签订国有建设用地使用权出让合同的房地产开发项目需要预售的，预售条件仍按照原规定执行。
转引依据与办理记录
-/
def check_77ddcffda703_22 : Rule :=
  ⟨"本规定施行前已签订国有建设用地使用权出让合同的房地产开发项目需要预售的，预售条件仍", "原规定", "执行", .direct⟩
theorem rule_77ddcffda703_22 (e : Evidence) :
    documented check_77ddcffda703_22 e = true ↔ e.sameVersion = true ∧ e.inScope check_77ddcffda703_22.matter = .yes ∧
      e.identified check_77ddcffda703_22.basis = .yes ∧ e.fits check_77ddcffda703_22.matter check_77ddcffda703_22.basis = .yes ∧
      condition check_77ddcffda703_22.mode e = true ∧ e.performed check_77ddcffda703_22.basis check_77ddcffda703_22.action = .yes :=
  documented_iff check_77ddcffda703_22 e
example : tests check_77ddcffda703_22 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
