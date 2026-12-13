import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《齐齐哈尔市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736f28c73502c9
原文节选
第十六条（节选）　普通学校特殊教育班、随班就读和接受远程教育或送教进家庭、进社区、进福利机构等方式的义务教育阶段残疾学生生均公用经费，应当按照特殊教育学校生均公用经费的标准执行。
转引依据与办理记录
-/
def check_c2108b97db0c_16 : Rule :=
  ⟨"普通学校特殊教育班、随班就读和接受远程教育或送教进家庭、进社区、进福利机构等方式的义务教育阶段残疾学生生均公用经费，应当", "特殊教育学校生均公用经费的标准", "执行", .direct⟩
theorem rule_c2108b97db0c_16 (e : Evidence) :
    documented check_c2108b97db0c_16 e = true ↔ e.sameVersion = true ∧ e.inScope check_c2108b97db0c_16.matter = .yes ∧
      e.identified check_c2108b97db0c_16.basis = .yes ∧ e.fits check_c2108b97db0c_16.matter check_c2108b97db0c_16.basis = .yes ∧
      condition check_c2108b97db0c_16.mode e = true ∧ e.performed check_c2108b97db0c_16.basis check_c2108b97db0c_16.action = .yes :=
  documented_iff check_c2108b97db0c_16 e
example : tests check_c2108b97db0c_16 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
