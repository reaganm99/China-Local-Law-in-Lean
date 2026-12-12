import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《惠州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d26dbcd0863
原文节选
第三条（节选）　重点管理区应当包括城市建成区和其他实行城市化管理的区域，
明确事项核对
-/
def check_88a671645e71_3 : Rule := ⟨"重点管理区", .specify, none, "包括", "城市建成区和其他实行城市化管理的区域", []⟩
theorem rule_88a671645e71_3 (e : Evidence) :
    review check_88a671645e71_3 e = .unmet ↔ deficient check_88a671645e71_3 e :=
  gap_iff check_88a671645e71_3 e
example : tests check_88a671645e71_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
