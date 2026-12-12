import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《沧州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b45d82b86156
原文节选
第五十八条（节选）　市人民代表大会及其常务委员会制定的地方性法规报请省人民代表大会常务委员会批准时应当提交书面报告、法规文本、说明、立法依据和其他必要的资料。
文书及材料核对
-/
def check_97292c2c5e99_58 : Rule := ⟨"市人民代表大会及其常务委员会制定的地方性法规报请省人民代表大会常务委员会批准时", .submit, none, "提交", "书面报告、法规文本、说明、立法依据和其他必要的资料", []⟩
theorem rule_97292c2c5e99_58 (e : Evidence) :
    review check_97292c2c5e99_58 e = .unmet ↔ deficient check_97292c2c5e99_58 e :=
  gap_iff check_97292c2c5e99_58 e
example : tests check_97292c2c5e99_58 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
