import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《太原市农村自建房管理服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f6239f5885e61
原文节选
第二十三条（节选）　乡（镇）人民政府依照本条例和省规定程序审核通过后，发放乡村建设规划许可证。
转引依据与办理记录
-/
def check_76cfd516c917_23 : Rule :=
  ⟨"乡（镇）人民政府", "本条例和省规定程序", "审核通过后，发放乡村建设规划许可证", .direct⟩
theorem rule_76cfd516c917_23 (e : Evidence) :
    documented check_76cfd516c917_23 e = true ↔ e.sameVersion = true ∧ e.inScope check_76cfd516c917_23.matter = .yes ∧
      e.identified check_76cfd516c917_23.basis = .yes ∧ e.fits check_76cfd516c917_23.matter check_76cfd516c917_23.basis = .yes ∧
      condition check_76cfd516c917_23.mode e = true ∧ e.performed check_76cfd516c917_23.basis check_76cfd516c917_23.action = .yes :=
  documented_iff check_76cfd516c917_23 e
example : tests check_76cfd516c917_23 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
