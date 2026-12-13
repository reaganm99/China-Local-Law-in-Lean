import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《楚雄彝族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756d8cd00a3dc4
原文节选
第十二条（节选）　保洁员由村（居）民委员会或者村（居）民小组等村（居）民组织聘用，按照聘用约定支付报酬。
转引依据与办理记录
-/
def check_d0d36481cb91_12 : Rule :=
  ⟨"保洁员由村（居）民委员会或者村（居）民小组等村（居）民组织聘用，", "聘用约定", "支付报酬", .direct⟩
theorem rule_d0d36481cb91_12 (e : Evidence) :
    documented check_d0d36481cb91_12 e = true ↔ e.sameVersion = true ∧ e.inScope check_d0d36481cb91_12.matter = .yes ∧
      e.identified check_d0d36481cb91_12.basis = .yes ∧ e.fits check_d0d36481cb91_12.matter check_d0d36481cb91_12.basis = .yes ∧
      condition check_d0d36481cb91_12.mode e = true ∧ e.performed check_d0d36481cb91_12.basis check_d0d36481cb91_12.action = .yes :=
  documented_iff check_d0d36481cb91_12 e
example : tests check_d0d36481cb91_12 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《楚雄彝族自治州元谋人遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01df22a3a5107
原文节选
第十一条（节选）　元谋人遗址的保护按照保护范围、建设控制地带和考古遗址公园规划范围，实行分区管控。
转引依据与办理记录
-/
def check_faceed255dce_11 : Rule :=
  ⟨"元谋人遗址的保护", "保护范围、建设控制地带和考古遗址公园规划范围", "实行分区管控", .direct⟩
theorem rule_faceed255dce_11 (e : Evidence) :
    documented check_faceed255dce_11 e = true ↔ e.sameVersion = true ∧ e.inScope check_faceed255dce_11.matter = .yes ∧
      e.identified check_faceed255dce_11.basis = .yes ∧ e.fits check_faceed255dce_11.matter check_faceed255dce_11.basis = .yes ∧
      condition check_faceed255dce_11.mode e = true ∧ e.performed check_faceed255dce_11.basis check_faceed255dce_11.action = .yes :=
  documented_iff check_faceed255dce_11 e
example : tests check_faceed255dce_11 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
