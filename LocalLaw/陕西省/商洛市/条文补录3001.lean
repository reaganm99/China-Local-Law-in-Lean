import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《商洛市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e54926a9a3a09
原文节选
第九条（节选）　建设单位的项目建议书、可行性研究报告、初步设计、设计招标文件应当明确海绵城市建设内容和指标要求。
明确事项核对
-/
def check_1b6df95c55ff_9 : Rule := ⟨"建设单位的项目建议书、可行性研究报告、初步设计、设计招标文件", .specify, none, "明确", "海绵城市建设内容和指标要求", []⟩
theorem rule_1b6df95c55ff_9 (e : Evidence) :
    review check_1b6df95c55ff_9 e = .unmet ↔ deficient check_1b6df95c55ff_9 e :=
  gap_iff check_1b6df95c55ff_9 e
example : tests check_1b6df95c55ff_9 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
