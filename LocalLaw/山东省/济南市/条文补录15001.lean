import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《济南市森林资源保护管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612856892015df
原文节选
第二条（节选）　在本市城区内按照《济南市城市绿化管理办法》有关规定执行。
转引依据与办理记录
-/
def check_600cb1eb0c98_2 : Rule :=
  ⟨"在本市城区内", "《济南市城市绿化管理办法》有关规定", "执行", .direct⟩
theorem rule_600cb1eb0c98_2 (e : Evidence) :
    documented check_600cb1eb0c98_2 e = true ↔ e.sameVersion = true ∧ e.inScope check_600cb1eb0c98_2.matter = .yes ∧
      e.identified check_600cb1eb0c98_2.basis = .yes ∧ e.fits check_600cb1eb0c98_2.matter check_600cb1eb0c98_2.basis = .yes ∧
      condition check_600cb1eb0c98_2.mode e = true ∧ e.performed check_600cb1eb0c98_2.basis check_600cb1eb0c98_2.action = .yes :=
  documented_iff check_600cb1eb0c98_2 e
example : tests check_600cb1eb0c98_2 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
