import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《肇庆市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c810def493f
原文节选
第十一条（节选）　立法计划应当明确法规草案拟提请市人民代表大会常务委员会会议审议的时间。
明确事项核对
-/
def check_b2c79f8cedf7_11 : Rule := ⟨"立法计划", .specify, none, "明确", "法规草案拟提请市人民代表大会常务委员会会议审议的时间", []⟩
theorem rule_b2c79f8cedf7_11 (e : Evidence) :
    review check_b2c79f8cedf7_11 e = .unmet ↔ deficient check_b2c79f8cedf7_11 e :=
  gap_iff check_b2c79f8cedf7_11 e
example : tests check_b2c79f8cedf7_11 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
