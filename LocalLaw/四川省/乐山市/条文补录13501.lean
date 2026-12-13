import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《乐山市三江岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13eafcd88458e
原文节选
第十八条（节选）　因三江岸线保护的需要，不能保障农村村民一户拥有一处宅基地的地区，县级人民政府在充分尊重农村村民意愿的基础上，按照有关规定和标准保障农村村民实现户有所居。
转引依据与办理记录
-/
def check_c5a493458b75_18 : Rule :=
  ⟨"因三江岸线保护的需要，不能保障农村村民一户拥有一处宅基地的地区，县级人民政府在充分尊重农村村民意愿的基础上，", "有关规定和标准", "保障农村村民实现户有所居", .direct⟩
theorem rule_c5a493458b75_18 (e : Evidence) :
    documented check_c5a493458b75_18 e = true ↔ e.sameVersion = true ∧ e.inScope check_c5a493458b75_18.matter = .yes ∧
      e.identified check_c5a493458b75_18.basis = .yes ∧ e.fits check_c5a493458b75_18.matter check_c5a493458b75_18.basis = .yes ∧
      condition check_c5a493458b75_18.mode e = true ∧ e.performed check_c5a493458b75_18.basis check_c5a493458b75_18.action = .yes :=
  documented_iff check_c5a493458b75_18 e
example : tests check_c5a493458b75_18 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
