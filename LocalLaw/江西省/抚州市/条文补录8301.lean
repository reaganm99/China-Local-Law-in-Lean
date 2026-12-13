import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《抚州市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190d9357d4165f7
原文节选
第一条（节选）　为了加强城市地下管线管理，科学合理利用地下空间资源，规范地下管线工程建设行为，保障地下管线运行安全，根据《中华人民共和国城乡规划法》《建设工程质量管理条例》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_d8dcdb765c55_1 : Rule :=
  ⟨"加强城市地下管线管理，科学合理利用地下空间资源，规范地下管线工程建设行为，保障地下管线运行安全", ["中华人民共和国城乡规划法", "建设工程质量管理条例"], some "等法律、法规", "结合本市实际"⟩
theorem rule_d8dcdb765c55_1 (e : Point → Fact) :
    review check_d8dcdb765c55_1 e = .consistent ↔
    e (.aim check_d8dcdb765c55_1.purpose) = .yes ∧ e (.localFacts check_d8dcdb765c55_1.locality) = .yes ∧
    (∀ s ∈ check_d8dcdb765c55_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_d8dcdb765c55_1.general, e (.general s) = .yes) :=
  consistent_iff check_d8dcdb765c55_1 e
example : tests check_d8dcdb765c55_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
