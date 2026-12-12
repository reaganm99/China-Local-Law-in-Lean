import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《淮南市城市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed020fa7f2d7d
原文节选
第八条（节选）　保障性住房规划应当包括保障性住房的发展目标、总体要求、筹集和供应、土地和资金安排以及规划实施措施和工作机制等内容。
明确事项核对
-/
def check_9e2aeb89dcff_8 : Rule := ⟨"保障性住房规划", .specify, none, "包括", "保障性住房的发展目标、总体要求、筹集和供应、土地和资金安排以及规划实施措施和工作机制等内容", []⟩
theorem rule_9e2aeb89dcff_8 (e : Evidence) :
    review check_9e2aeb89dcff_8 e = .unmet ↔ deficient check_9e2aeb89dcff_8 e :=
  gap_iff check_9e2aeb89dcff_8 e
example : tests check_9e2aeb89dcff_8 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《淮南市城市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed020fa7f2d7d
原文节选
第九条（节选）　保障性住房年度计划应当包括保障性住房的土地供应和资金使用安排、保障性住房的建设数量和区域分布、保障对象的范围和标准等内容。
明确事项核对
-/
def check_9e2aeb89dcff_9 : Rule := ⟨"保障性住房年度计划", .specify, none, "包括", "保障性住房的土地供应和资金使用安排、保障性住房的建设数量和区域分布、保障对象的范围和标准等内容", []⟩
theorem rule_9e2aeb89dcff_9 (e : Evidence) :
    review check_9e2aeb89dcff_9 e = .unmet ↔ deficient check_9e2aeb89dcff_9 e :=
  gap_iff check_9e2aeb89dcff_9 e
example : tests check_9e2aeb89dcff_9 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
