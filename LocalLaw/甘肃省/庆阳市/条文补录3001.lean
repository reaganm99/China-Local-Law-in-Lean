import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《庆阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdceb30181d2886f512148
原文节选
第三十三条（节选）　建设单位与物业买受人签订的买卖合同应当包含前期物业服务合同约定的内容。
明确事项核对
-/
def check_e39cb1f0f207_33 : Rule := ⟨"建设单位与物业买受人签订的买卖合同", .specify, none, "包含", "前期物业服务合同约定的内容", []⟩
theorem rule_e39cb1f0f207_33 (e : Evidence) :
    review check_e39cb1f0f207_33 e = .unmet ↔ deficient check_e39cb1f0f207_33 e :=
  gap_iff check_e39cb1f0f207_33 e
example : tests check_e39cb1f0f207_33 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《庆阳市董志塬保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199288834553838
原文节选
第八条（节选）　董志塬保护规划应当包括保护名录、保护分区、法定图则、分区保护范围及措施、修复治理以及文化保护等有关事项。
明确事项核对
-/
def check_56798317ad8d_8 : Rule := ⟨"董志塬保护规划", .specify, none, "包括", "保护名录、保护分区、法定图则、分区保护范围及措施、修复治理以及文化保护等有关事项", []⟩
theorem rule_56798317ad8d_8 (e : Evidence) :
    review check_56798317ad8d_8 e = .unmet ↔ deficient check_56798317ad8d_8 e :=
  gap_iff check_56798317ad8d_8 e
example : tests check_56798317ad8d_8 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
