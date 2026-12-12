import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《保定市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45bb7ae80965
原文节选
第二十二条（节选）　确需修改的，组织编制机关应当提出修改论证报告，
文书及材料核对
-/
def check_58cdca8ade8f_22 : Rule := ⟨"确需修改的，组织编制机关", .submit, none, "提出", "修改论证报告", []⟩
theorem rule_58cdca8ade8f_22 (e : Evidence) :
    review check_58cdca8ade8f_22 e = .unmet ↔ deficient check_58cdca8ade8f_22 e :=
  gap_iff check_58cdca8ade8f_22 e
example : tests check_58cdca8ade8f_22 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《保定市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979b9e5f4d6314
原文节选
第十七条（节选）　城市更新项目实施方案应当包括更新范围、更新方式、更新内容、设计方案、建设计划、土地使用方式、公共服务设施建设、成本测算、资金筹措方式、运营管理模式、实施前后的产权情况、意见征询情况等内容。
明确事项核对
-/
def check_37a0abc9ece6_17 : Rule := ⟨"城市更新项目实施方案", .specify, none, "包括", "更新范围、更新方式、更新内容、设计方案、建设计划、土地使用方式、公共服务设施建设、成本测算、资金筹措方式、运营管理模式、实施前后的产权情况、意见征询情况等内容", []⟩
theorem rule_37a0abc9ece6_17 (e : Evidence) :
    review check_37a0abc9ece6_17 e = .unmet ↔ deficient check_37a0abc9ece6_17 e :=
  gap_iff check_37a0abc9ece6_17 e
example : tests check_37a0abc9ece6_17 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
