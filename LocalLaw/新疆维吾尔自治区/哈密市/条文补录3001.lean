import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《哈密市百里风区公路极端天气防范应对规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8eca74c60d6
原文节选
第六条（节选）　应急预案应当明确组织指挥机制、风险管控、监测预警、信息报告、组织自救互救、应急处置措施、现场管控、队伍物资保障等内容。
明确事项核对
-/
def check_e9ba955037ec_6 : Rule := ⟨"应急预案", .specify, none, "明确", "组织指挥机制、风险管控、监测预警、信息报告、组织自救互救、应急处置措施、现场管控、队伍物资保障等内容", []⟩
theorem rule_e9ba955037ec_6 (e : Evidence) :
    review check_e9ba955037ec_6 e = .unmet ↔ deficient check_e9ba955037ec_6 e :=
  gap_iff check_e9ba955037ec_6 e
example : tests check_e9ba955037ec_6 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
