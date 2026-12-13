import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《南阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183836ac8f859d9
原文节选
第一条（节选）　为了持续优化营商环境，高质量建设河南省副中心城市和豫南高效生态经济示范区，推进治理体系和治理能力现代化，平等保护各类市场主体的合法权益,充分激发市场活力，根据《优化营商环境条例》《河南省优化营商环境条例》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_17ce3eecf48b_1 : Rule :=
  ⟨"持续优化营商环境，高质量建设河南省副中心城市和豫南高效生态经济示范区，推进治理体系和治理能力现代化，平等保护各类市场主体的合法权益,充分激发市场活力", ["优化营商环境条例", "河南省优化营商环境条例"], some "等法律、法规", "结合本市实际"⟩
theorem rule_17ce3eecf48b_1 (e : Point → Fact) :
    review check_17ce3eecf48b_1 e = .consistent ↔
    e (.aim check_17ce3eecf48b_1.purpose) = .yes ∧ e (.localFacts check_17ce3eecf48b_1.locality) = .yes ∧
    (∀ s ∈ check_17ce3eecf48b_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_17ce3eecf48b_1.general, e (.general s) = .yes) :=
  consistent_iff check_17ce3eecf48b_1 e
example : tests check_17ce3eecf48b_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
