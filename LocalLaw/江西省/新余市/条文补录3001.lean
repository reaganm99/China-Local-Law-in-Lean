import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《新余市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a299670091070
原文节选
第二十八条（节选）　养犬人将放弃饲养的犬只送至犬只收容留检场所的，应当提交书面声明，
文书及材料核对
-/
def check_c14790ea3bc6_28 : Rule := ⟨"养犬人将放弃饲养的犬只送至犬只收容留检场所的，", .submit, none, "提交", "书面声明", []⟩
theorem rule_c14790ea3bc6_28 (e : Evidence) :
    review check_c14790ea3bc6_28 e = .unmet ↔ deficient check_c14790ea3bc6_28 e :=
  gap_iff check_c14790ea3bc6_28 e
example : tests check_c14790ea3bc6_28 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
