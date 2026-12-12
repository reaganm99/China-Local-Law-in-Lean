import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《漯河市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e27458a4c95
原文节选
第八条（节选）　城市生活垃圾分类管理专项规划应当明确生活垃圾处理体系，
明确事项核对
-/
def check_7c1199979800_8 : Rule := ⟨"城市生活垃圾分类管理专项规划", .specify, none, "明确", "生活垃圾处理体系", []⟩
theorem rule_7c1199979800_8 (e : Evidence) :
    review check_7c1199979800_8 e = .unmet ↔ deficient check_7c1199979800_8 e :=
  gap_iff check_7c1199979800_8 e
example : tests check_7c1199979800_8 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
