import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《辽阳市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dd92fcdd67e8d
原文节选
第三十五条（节选）　本条例未作规定的，依照相关法律、法规执行。
补充转引与本地空缺记录
-/
def check_43395950b01d_35 : Rule :=
  ⟨"本条例未作规定的，", "相关法律、法规", "执行", .gap⟩
theorem rule_43395950b01d_35 (e : Evidence) :
    documented check_43395950b01d_35 e = true ↔ e.sameVersion = true ∧ e.inScope check_43395950b01d_35.matter = .yes ∧
      e.identified check_43395950b01d_35.basis = .yes ∧ e.fits check_43395950b01d_35.matter check_43395950b01d_35.basis = .yes ∧
      condition check_43395950b01d_35.mode e = true ∧ e.performed check_43395950b01d_35.basis check_43395950b01d_35.action = .yes :=
  documented_iff check_43395950b01d_35 e
example : tests check_43395950b01d_35 =
    [true, false, false, false, false, false, false, false, false, true, true] := by rfl

/- 《辽阳市学前教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dd935ea377eb5
原文节选
第二十三条（节选）　本条例未作规定的，依照相关法律、法规执行。
补充转引与本地空缺记录
-/
def check_fc7537a5f477_23 : Rule :=
  ⟨"本条例未作规定的，", "相关法律、法规", "执行", .gap⟩
theorem rule_fc7537a5f477_23 (e : Evidence) :
    documented check_fc7537a5f477_23 e = true ↔ e.sameVersion = true ∧ e.inScope check_fc7537a5f477_23.matter = .yes ∧
      e.identified check_fc7537a5f477_23.basis = .yes ∧ e.fits check_fc7537a5f477_23.matter check_fc7537a5f477_23.basis = .yes ∧
      condition check_fc7537a5f477_23.mode e = true ∧ e.performed check_fc7537a5f477_23.basis check_fc7537a5f477_23.action = .yes :=
  documented_iff check_fc7537a5f477_23 e
example : tests check_fc7537a5f477_23 =
    [true, false, false, false, false, false, false, false, false, true, true] := by rfl

/- 《辽阳市学前教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dd935ea377eb5
原文节选
第二十四条（节选）　对三周岁以下幼儿实施保育教育，参照本条例执行。
参照依据与可比性记录
-/
def check_fc7537a5f477_24 : Rule :=
  ⟨"对三周岁以下幼儿实施保育教育，", "本条例", "执行", .reference⟩
theorem rule_fc7537a5f477_24 (e : Evidence) :
    documented check_fc7537a5f477_24 e = true ↔ e.sameVersion = true ∧ e.inScope check_fc7537a5f477_24.matter = .yes ∧
      e.identified check_fc7537a5f477_24.basis = .yes ∧ e.fits check_fc7537a5f477_24.matter check_fc7537a5f477_24.basis = .yes ∧
      condition check_fc7537a5f477_24.mode e = true ∧ e.performed check_fc7537a5f477_24.basis check_fc7537a5f477_24.action = .yes :=
  documented_iff check_fc7537a5f477_24 e
example : tests check_fc7537a5f477_24 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

end LocalLaw.Supplement
