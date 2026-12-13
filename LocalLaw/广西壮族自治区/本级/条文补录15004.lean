import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《广西壮族自治区地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e265e047a5
原文节选
第十七条（节选）　地质遗迹保护区或者地质公园的设立、建设、保护和利用，按照国家和自治区的有关规定执行。
转引依据与办理记录
-/
def check_092116ffa523_17 : Rule :=
  ⟨"地质遗迹保护区或者地质公园的设立、建设、保护和利用，", "国家和自治区的有关规定", "执行", .direct⟩
theorem rule_092116ffa523_17 (e : Evidence) :
    documented check_092116ffa523_17 e = true ↔ e.sameVersion = true ∧ e.inScope check_092116ffa523_17.matter = .yes ∧
      e.identified check_092116ffa523_17.basis = .yes ∧ e.fits check_092116ffa523_17.matter check_092116ffa523_17.basis = .yes ∧
      condition check_092116ffa523_17.mode e = true ∧ e.performed check_092116ffa523_17.basis check_092116ffa523_17.action = .yes :=
  documented_iff check_092116ffa523_17 e
example : tests check_092116ffa523_17 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e75d022689
原文节选
第十九条（节选）　湿地自然保护区的建设和管理按照国家和自治区有关自然保护区的规定执行。
转引依据与办理记录
-/
def check_36065208b626_19 : Rule :=
  ⟨"湿地自然保护区的建设和管理", "国家和自治区有关自然保护区的规定", "执行", .direct⟩
theorem rule_36065208b626_19 (e : Evidence) :
    documented check_36065208b626_19 e = true ↔ e.sameVersion = true ∧ e.inScope check_36065208b626_19.matter = .yes ∧
      e.identified check_36065208b626_19.basis = .yes ∧ e.fits check_36065208b626_19.matter check_36065208b626_19.basis = .yes ∧
      condition check_36065208b626_19.mode e = true ∧ e.performed check_36065208b626_19.basis check_36065208b626_19.action = .yes :=
  documented_iff check_36065208b626_19 e
example : tests check_36065208b626_19 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
