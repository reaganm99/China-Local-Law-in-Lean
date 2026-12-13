import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《新疆维吾尔自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f909685265ec7
原文节选
第六十一条（节选）　违反本条例规定的其他行为，应当承担法律责任的，依照有关法律法规执行。
转引依据与办理记录
-/
def check_bf45ff4b7389_61 : Rule :=
  ⟨"违反本条例规定的其他行为，应当承担法律责任的，", "有关法律法规", "执行", .direct⟩
theorem rule_bf45ff4b7389_61 (e : Evidence) :
    documented check_bf45ff4b7389_61 e = true ↔ e.sameVersion = true ∧ e.inScope check_bf45ff4b7389_61.matter = .yes ∧
      e.identified check_bf45ff4b7389_61.basis = .yes ∧ e.fits check_bf45ff4b7389_61.matter check_bf45ff4b7389_61.basis = .yes ∧
      condition check_bf45ff4b7389_61.mode e = true ∧ e.performed check_bf45ff4b7389_61.basis check_bf45ff4b7389_61.action = .yes :=
  documented_iff check_bf45ff4b7389_61 e
example : tests check_bf45ff4b7389_61 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a6016b041f5a
原文节选
第五十一条（节选）　违反本条例规定应当承担法律责任的其他行为，依照有关法律、法规执行。
转引依据与办理记录
-/
def check_ddd6bba47abd_51 : Rule :=
  ⟨"违反本条例规定应当承担法律责任的其他行为，", "有关法律、法规", "执行", .direct⟩
theorem rule_ddd6bba47abd_51 (e : Evidence) :
    documented check_ddd6bba47abd_51 e = true ↔ e.sameVersion = true ∧ e.inScope check_ddd6bba47abd_51.matter = .yes ∧
      e.identified check_ddd6bba47abd_51.basis = .yes ∧ e.fits check_ddd6bba47abd_51.matter check_ddd6bba47abd_51.basis = .yes ∧
      condition check_ddd6bba47abd_51.mode e = true ∧ e.performed check_ddd6bba47abd_51.basis check_ddd6bba47abd_51.action = .yes :=
  documented_iff check_ddd6bba47abd_51 e
example : tests check_ddd6bba47abd_51 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c8dd130ce3a7f
原文节选
第六十七条（节选）　违反本条例规定应当承担法律责任的其他行为，依照有关法律、法规的规定执行。
转引依据与办理记录
-/
def check_a983a44f3999_67 : Rule :=
  ⟨"违反本条例规定应当承担法律责任的其他行为，", "有关法律、法规的规定", "执行", .direct⟩
theorem rule_a983a44f3999_67 (e : Evidence) :
    documented check_a983a44f3999_67 e = true ↔ e.sameVersion = true ∧ e.inScope check_a983a44f3999_67.matter = .yes ∧
      e.identified check_a983a44f3999_67.basis = .yes ∧ e.fits check_a983a44f3999_67.matter check_a983a44f3999_67.basis = .yes ∧
      condition check_a983a44f3999_67.mode e = true ∧ e.performed check_a983a44f3999_67.basis check_a983a44f3999_67.action = .yes :=
  documented_iff check_a983a44f3999_67 e
example : tests check_a983a44f3999_67 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
