import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《佛山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921d004a9d6965
原文节选
第六十二条（节选）　公示内容应当包括业主交纳物业服务费用总额，
明确事项核对
-/
def check_d79d5dd38fd4_62 : Rule := ⟨"公示内容", .specify, none, "包括", "业主交纳物业服务费用总额", []⟩
theorem rule_d79d5dd38fd4_62 (e : Evidence) :
    review check_d79d5dd38fd4_62 e = .unmet ↔ deficient check_d79d5dd38fd4_62 e :=
  gap_iff check_d79d5dd38fd4_62 e
example : tests check_d79d5dd38fd4_62 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
