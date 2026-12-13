import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《濮阳市不可降解塑料制品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e366a737168
原文节选
第二十条（节选）　濮阳经济技术开发区、河南濮阳工业园区和濮阳市城乡一体化示范区的不可降解一次性塑料制品的污染防治和监督管理等工作，参照本条例执行。
参照依据与可比性记录
-/
def check_d798d109d404_20 : Rule :=
  ⟨"濮阳经济技术开发区、河南濮阳工业园区和濮阳市城乡一体化示范区的不可降解一次性塑料制品的污染防治和监督管理等工作，", "本条例", "执行", .reference⟩
theorem rule_d798d109d404_20 (e : Evidence) :
    documented check_d798d109d404_20 e = true ↔ e.sameVersion = true ∧ e.inScope check_d798d109d404_20.matter = .yes ∧
      e.identified check_d798d109d404_20.basis = .yes ∧ e.fits check_d798d109d404_20.matter check_d798d109d404_20.basis = .yes ∧
      condition check_d798d109d404_20.mode e = true ∧ e.performed check_d798d109d404_20.basis check_d798d109d404_20.action = .yes :=
  documented_iff check_d798d109d404_20 e
example : tests check_d798d109d404_20 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

end LocalLaw.Supplement
