import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《乌海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194009852c503a8
原文节选
第一条（节选）　为了规范养犬行为，保障公民人身健康和安全，维护城市环境卫生和社会公共秩序，促进城市文明和社会和谐，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_5e5821c84c33_1 : Rule :=
  ⟨"规范养犬行为，保障公民人身健康和安全，维护城市环境卫生和社会公共秩序，促进城市文明和社会和谐", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_5e5821c84c33_1 (e : Point → Fact) :
    review check_5e5821c84c33_1 e = .consistent ↔
    e (.aim check_5e5821c84c33_1.purpose) = .yes ∧ e (.localFacts check_5e5821c84c33_1.locality) = .yes ∧
    (∀ s ∈ check_5e5821c84c33_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_5e5821c84c33_1.general, e (.general s) = .yes) :=
  consistent_iff check_5e5821c84c33_1 e
example : tests check_5e5821c84c33_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《乌海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187c065728c629a
原文节选
第一条（节选）　为了加强节约用水管理，提升水资源节约集约利用水平，科学高效利用水资源，推动建设节水型社会，根据《中华人民共和国水法》《内蒙古自治区节约用水条例》等有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_8e3948ef8961_1 : Rule :=
  ⟨"加强节约用水管理，提升水资源节约集约利用水平，科学高效利用水资源，推动建设节水型社会", ["中华人民共和国水法", "内蒙古自治区节约用水条例"], some "等有关法律、法规", "结合本市实际"⟩
theorem rule_8e3948ef8961_1 (e : Point → Fact) :
    review check_8e3948ef8961_1 e = .consistent ↔
    e (.aim check_8e3948ef8961_1.purpose) = .yes ∧ e (.localFacts check_8e3948ef8961_1.locality) = .yes ∧
    (∀ s ∈ check_8e3948ef8961_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_8e3948ef8961_1.general, e (.general s) = .yes) :=
  consistent_iff check_8e3948ef8961_1 e
example : tests check_8e3948ef8961_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
