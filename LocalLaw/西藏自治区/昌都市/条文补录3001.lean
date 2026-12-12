import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《昌都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977d01baa852e1
原文节选
第十五条（节选）　预备项目和调研项目应当明确负责起草论证的单位。
明确事项核对
-/
def check_b1817d99a17d_15 : Rule := ⟨"预备项目和调研项目", .specify, none, "明确", "负责起草论证的单位", []⟩
theorem rule_b1817d99a17d_15 (e : Evidence) :
    review check_b1817d99a17d_15 e = .unmet ↔ deficient check_b1817d99a17d_15 e :=
  gap_iff check_b1817d99a17d_15 e
example : tests check_b1817d99a17d_15 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
