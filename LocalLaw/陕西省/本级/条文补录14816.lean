import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《陕西省各级人民代表大会常务委员会国有资产管理情况监督条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b67ad0d3b7a
原文节选
第四十条（节选）　企业（含金融企业）国有资产管理情况绩效评价应当包括国有资本保值增值、布局优化水平；
明确事项核对
-/
def check_b507347d699a_40 : Rule := ⟨"企业（含金融企业）国有资产管理情况绩效评价", .specify, none, "包括", "国有资本保值增值、布局优化水平", []⟩
theorem rule_b507347d699a_40 (e : Evidence) :
    review check_b507347d699a_40 e = .unmet ↔ deficient check_b507347d699a_40 e :=
  gap_iff check_b507347d699a_40 e
example : tests check_b507347d699a_40 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
