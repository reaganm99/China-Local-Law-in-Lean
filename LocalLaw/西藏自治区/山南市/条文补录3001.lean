import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《山南市城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7b1175700bb
原文节选
第四十二条（节选）　市、县（区、市）人民政府城市管理主管部门和其他行政主管部门，应当明确各自的职责权限，
明确事项核对
-/
def check_45e070625b82_42 : Rule := ⟨"市、县（区、市）人民政府城市管理主管部门和其他行政主管部门，", .specify, none, "明确", "各自的职责权限", []⟩
theorem rule_45e070625b82_42 (e : Evidence) :
    review check_45e070625b82_42 e = .unmet ↔ deficient check_45e070625b82_42 e :=
  gap_iff check_45e070625b82_42 e
example : tests check_45e070625b82_42 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《山南市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a00214e27713a
原文节选
第七十二条（节选）　报送备案的文件，应当包括备案报告、规范性文件正式文本和说明等文件，
明确事项核对
-/
def check_c9885e79679d_72 : Rule := ⟨"报送备案的文件，", .specify, none, "包括", "备案报告、规范性文件正式文本和说明等文件", []⟩
theorem rule_c9885e79679d_72 (e : Evidence) :
    review check_c9885e79679d_72 e = .unmet ↔ deficient check_c9885e79679d_72 e :=
  gap_iff check_c9885e79679d_72 e
example : tests check_c9885e79679d_72 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
