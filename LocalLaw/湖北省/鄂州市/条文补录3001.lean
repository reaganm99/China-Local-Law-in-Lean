import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《鄂州市长港河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df582a45fed
原文节选
第八条（节选）　长港河保护规划应当包括长港河管理范围、防洪排涝以及水土保持等功能价值利用、生态环境保护、历史文化保护等内容。
明确事项核对
-/
def check_749cfb72197b_8 : Rule := ⟨"长港河保护规划", .specify, none, "包括", "长港河管理范围、防洪排涝以及水土保持等功能价值利用、生态环境保护、历史文化保护等内容", []⟩
theorem rule_749cfb72197b_8 (e : Evidence) :
    review check_749cfb72197b_8 e = .unmet ↔ deficient check_749cfb72197b_8 e :=
  gap_iff check_749cfb72197b_8 e
example : tests check_749cfb72197b_8 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
