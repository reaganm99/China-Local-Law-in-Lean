import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《盐城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858522e8e212c2
原文节选
第三十七条（节选）　查验记录应当包括查验时间、查验人员、项目名称、查验范围、查验方法、存在问题、修复情况以及查验结论等内容。
明确事项核对
-/
def check_f185a5f37f86_37 : Rule := ⟨"查验记录", .specify, none, "包括", "查验时间、查验人员、项目名称、查验范围、查验方法、存在问题、修复情况以及查验结论等内容", []⟩
theorem rule_f185a5f37f86_37 (e : Evidence) :
    review check_f185a5f37f86_37 e = .unmet ↔ deficient check_f185a5f37f86_37 e :=
  gap_iff check_f185a5f37f86_37 e
example : tests check_f185a5f37f86_37 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
