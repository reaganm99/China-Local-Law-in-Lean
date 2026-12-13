import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《宁波市人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286fa0182dc2
原文节选
第三十五条（节选）　各区县（市）和乡、镇人民代表大会代表建议、批评和意见的办理，可以参照本条例执行。
参照依据与可比性记录
-/
def check_254a9fbecb2d_35 : Rule :=
  ⟨"各区县（市）和乡、镇人民代表大会代表建议、批评和意见的办理，可以", "本条例", "执行", .reference⟩
theorem rule_254a9fbecb2d_35 (e : Evidence) :
    documented check_254a9fbecb2d_35 e = true ↔ e.sameVersion = true ∧ e.inScope check_254a9fbecb2d_35.matter = .yes ∧
      e.identified check_254a9fbecb2d_35.basis = .yes ∧ e.fits check_254a9fbecb2d_35.matter check_254a9fbecb2d_35.basis = .yes ∧
      condition check_254a9fbecb2d_35.mode e = true ∧ e.performed check_254a9fbecb2d_35.basis check_254a9fbecb2d_35.action = .yes :=
  documented_iff check_254a9fbecb2d_35 e
example : tests check_254a9fbecb2d_35 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《宁波市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de165e9b10eca
原文节选
第四十三条（节选）　违反本条例规定的行为，按照有关法律、法规的规定予以处理。
转引依据与办理记录
-/
def check_47fe2886eb36_43 : Rule :=
  ⟨"违反本条例规定的行为，", "有关法律、法规的规定", "予以处理", .direct⟩
theorem rule_47fe2886eb36_43 (e : Evidence) :
    documented check_47fe2886eb36_43 e = true ↔ e.sameVersion = true ∧ e.inScope check_47fe2886eb36_43.matter = .yes ∧
      e.identified check_47fe2886eb36_43.basis = .yes ∧ e.fits check_47fe2886eb36_43.matter check_47fe2886eb36_43.basis = .yes ∧
      condition check_47fe2886eb36_43.mode e = true ∧ e.performed check_47fe2886eb36_43.basis check_47fe2886eb36_43.action = .yes :=
  documented_iff check_47fe2886eb36_43 e
example : tests check_47fe2886eb36_43 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
