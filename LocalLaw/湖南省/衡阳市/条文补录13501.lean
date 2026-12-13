import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《衡阳市三江六岸滨水区域规划条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172b6ee853b010b
原文节选
第十八条（节选）　本市内湘江、耒水、蒸水干流涉及的县（市）人民政府，可以参照本条例的规定编制滨水区域总体规划，确定风光带控制区和建设控制区，加强对滨水区域的规划管理。
参照依据与可比性记录
-/
def check_0208da6facf8_18 : Rule :=
  ⟨"本市内湘江、耒水、蒸水干流涉及的县（市）人民政府，可以", "本条例的规定", "编制滨水区域总体规划，确定风光带控制区和建设控制区，加强对滨水区域的规划管理", .reference⟩
theorem rule_0208da6facf8_18 (e : Evidence) :
    documented check_0208da6facf8_18 e = true ↔ e.sameVersion = true ∧ e.inScope check_0208da6facf8_18.matter = .yes ∧
      e.identified check_0208da6facf8_18.basis = .yes ∧ e.fits check_0208da6facf8_18.matter check_0208da6facf8_18.basis = .yes ∧
      condition check_0208da6facf8_18.mode e = true ∧ e.performed check_0208da6facf8_18.basis check_0208da6facf8_18.action = .yes :=
  documented_iff check_0208da6facf8_18 e
example : tests check_0208da6facf8_18 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

end LocalLaw.Supplement
