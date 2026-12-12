import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《陇南市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c226605b295f
原文节选
第十七条（节选）　向市人民代表大会提出法规案，应当同时提出法规草案、说明及有关资料。
文书及材料核对
-/
def check_344d81a25f43_17 : Rule := ⟨"向市人民代表大会提出法规案，", .submit, some "同时", "提出", "法规草案、说明及有关资料", []⟩
theorem rule_344d81a25f43_17 (e : Evidence) :
    review check_344d81a25f43_17 e = .unmet ↔ deficient check_344d81a25f43_17 e :=
  gap_iff check_344d81a25f43_17 e
example : tests check_344d81a25f43_17 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .unmet, .pending, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
