import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《黑河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174b9ca29d30bfb
原文节选
第四十条（节选）　五大连池风景名胜区自然保护区文明行为促进工作遵照本条例执行。
转引依据与办理记录
-/
def check_b6d9d8eb846f_40 : Rule :=
  ⟨"五大连池风景名胜区自然保护区文明行为促进工作", "本条例", "执行", .direct⟩
theorem rule_b6d9d8eb846f_40 (e : Evidence) :
    documented check_b6d9d8eb846f_40 e = true ↔ e.sameVersion = true ∧ e.inScope check_b6d9d8eb846f_40.matter = .yes ∧
      e.identified check_b6d9d8eb846f_40.basis = .yes ∧ e.fits check_b6d9d8eb846f_40.matter check_b6d9d8eb846f_40.basis = .yes ∧
      condition check_b6d9d8eb846f_40.mode e = true ∧ e.performed check_b6d9d8eb846f_40.basis check_b6d9d8eb846f_40.action = .yes :=
  documented_iff check_b6d9d8eb846f_40 e
example : tests check_b6d9d8eb846f_40 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《黑河市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a3313c9b04af
原文节选
第二十七条（节选）　五大连池风景名胜区自然保护区饮用水水源保护遵照本条例执行。
转引依据与办理记录
-/
def check_a86f8e2c5bfa_27 : Rule :=
  ⟨"五大连池风景名胜区自然保护区饮用水水源保护", "本条例", "执行", .direct⟩
theorem rule_a86f8e2c5bfa_27 (e : Evidence) :
    documented check_a86f8e2c5bfa_27 e = true ↔ e.sameVersion = true ∧ e.inScope check_a86f8e2c5bfa_27.matter = .yes ∧
      e.identified check_a86f8e2c5bfa_27.basis = .yes ∧ e.fits check_a86f8e2c5bfa_27.matter check_a86f8e2c5bfa_27.basis = .yes ∧
      condition check_a86f8e2c5bfa_27.mode e = true ∧ e.performed check_a86f8e2c5bfa_27.basis check_a86f8e2c5bfa_27.action = .yes :=
  documented_iff check_a86f8e2c5bfa_27 e
example : tests check_a86f8e2c5bfa_27 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
