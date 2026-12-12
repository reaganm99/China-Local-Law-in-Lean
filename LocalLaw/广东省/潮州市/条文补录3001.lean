import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《潮州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168832621da18ac
原文节选
第七条（节选）　建设单位在提交的建设项目环境影响评价文件中，应当包括扬尘污染的环境影响预测与评价，
明确事项核对
-/
def check_d550d5eb17b2_7 : Rule := ⟨"建设单位在提交的建设项目环境影响评价文件中，", .specify, none, "包括", "扬尘污染的环境影响预测与评价", []⟩
theorem rule_d550d5eb17b2_7 (e : Evidence) :
    review check_d550d5eb17b2_7 e = .unmet ↔ deficient check_d550d5eb17b2_7 e :=
  gap_iff check_d550d5eb17b2_7 e
example : tests check_d550d5eb17b2_7 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
