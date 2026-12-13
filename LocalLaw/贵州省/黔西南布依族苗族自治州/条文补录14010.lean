import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《黔西南布依族苗族自治州人民防空工程维护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf13eba7a047d
原文节选
第十七条（节选）　自治州人民政府可以根据本条例制定实施细则。
转引依据与办理记录
-/
def check_0a36a4677ed9_17 : Rule :=
  ⟨"自治州人民政府可以", "本条例", "制定实施细则", .direct⟩
theorem rule_0a36a4677ed9_17 (e : Evidence) :
    documented check_0a36a4677ed9_17 e = true ↔ e.sameVersion = true ∧ e.inScope check_0a36a4677ed9_17.matter = .yes ∧
      e.identified check_0a36a4677ed9_17.basis = .yes ∧ e.fits check_0a36a4677ed9_17.matter check_0a36a4677ed9_17.basis = .yes ∧
      condition check_0a36a4677ed9_17.mode e = true ∧ e.performed check_0a36a4677ed9_17.basis check_0a36a4677ed9_17.action = .yes :=
  documented_iff check_0a36a4677ed9_17 e
example : tests check_0a36a4677ed9_17 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《黔西南布依族苗族自治州农民工人身损害救助服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193bf345a8a13f0
原文节选
第十二条（节选）　农民工依照有关法律法规参加社会保险。
转引依据与办理记录
-/
def check_f4e25d1c64d6_12 : Rule :=
  ⟨"农民工", "有关法律法规", "参加社会保险", .direct⟩
theorem rule_f4e25d1c64d6_12 (e : Evidence) :
    documented check_f4e25d1c64d6_12 e = true ↔ e.sameVersion = true ∧ e.inScope check_f4e25d1c64d6_12.matter = .yes ∧
      e.identified check_f4e25d1c64d6_12.basis = .yes ∧ e.fits check_f4e25d1c64d6_12.matter check_f4e25d1c64d6_12.basis = .yes ∧
      condition check_f4e25d1c64d6_12.mode e = true ∧ e.performed check_f4e25d1c64d6_12.basis check_f4e25d1c64d6_12.action = .yes :=
  documented_iff check_f4e25d1c64d6_12 e
example : tests check_f4e25d1c64d6_12 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《黔西南布依族苗族自治州农民工人身损害救助服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193bf345a8a13f0
原文节选
第二十三条（节选）　无固定职业、没有稳定收入的城镇居民、易地扶贫搬迁居民在提供劳动或者劳务过程中遭受人身损害的，参照本条例执行。
参照依据与可比性记录
-/
def check_f4e25d1c64d6_23 : Rule :=
  ⟨"无固定职业、没有稳定收入的城镇居民、易地扶贫搬迁居民在提供劳动或者劳务过程中遭受人身损害的，", "本条例", "执行", .reference⟩
theorem rule_f4e25d1c64d6_23 (e : Evidence) :
    documented check_f4e25d1c64d6_23 e = true ↔ e.sameVersion = true ∧ e.inScope check_f4e25d1c64d6_23.matter = .yes ∧
      e.identified check_f4e25d1c64d6_23.basis = .yes ∧ e.fits check_f4e25d1c64d6_23.matter check_f4e25d1c64d6_23.basis = .yes ∧
      condition check_f4e25d1c64d6_23.mode e = true ∧ e.performed check_f4e25d1c64d6_23.basis check_f4e25d1c64d6_23.action = .yes :=
  documented_iff check_f4e25d1c64d6_23 e
example : tests check_f4e25d1c64d6_23 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

end LocalLaw.Supplement
