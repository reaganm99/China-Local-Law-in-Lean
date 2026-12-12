import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《厦门市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ab05d199d0d07
原文节选
第四十八条（节选）　部分未划入公园的用地，应当明确用地性质，
明确事项核对
-/
def check_480b70ef33e5_48 : Rule := ⟨"部分未划入公园的用地，", .specify, none, "明确", "用地性质", []⟩
theorem rule_480b70ef33e5_48 (e : Evidence) :
    review check_480b70ef33e5_48 e = .unmet ↔ deficient check_480b70ef33e5_48 e :=
  gap_iff check_480b70ef33e5_48 e
example : tests check_480b70ef33e5_48 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《厦门市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc8cb6c59bc
原文节选
第三十五条（节选）　新建、扩建、改建工程项目，在总预算中应当包括排水设施和污水处理设施的建设投资。
明确事项核对
-/
def check_18b1a9e58074_35 : Rule := ⟨"新建、扩建、改建工程项目，在总预算中", .specify, none, "包括", "排水设施和污水处理设施的建设投资", []⟩
theorem rule_18b1a9e58074_35 (e : Evidence) :
    review check_18b1a9e58074_35 e = .unmet ↔ deficient check_18b1a9e58074_35 e :=
  gap_iff check_18b1a9e58074_35 e
example : tests check_18b1a9e58074_35 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
