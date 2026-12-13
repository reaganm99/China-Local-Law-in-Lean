import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《中卫市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a93479a93d07
原文节选
第一条（节选）　为了加强养犬管理，规范养犬行为，保障公民人身安全和健康，维护社会公共秩序和市容环境卫生，提升公民文明素养、促进文明城市建设，根据相关法律法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_b8e19ce71264_1 : Rule :=
  ⟨"加强养犬管理，规范养犬行为，保障公民人身安全和健康，维护社会公共秩序和市容环境卫生，提升公民文明素养、促进文明城市建设", [], some "相关法律法规", "结合本市实际"⟩
theorem rule_b8e19ce71264_1 (e : Point → Fact) :
    review check_b8e19ce71264_1 e = .consistent ↔
    e (.aim check_b8e19ce71264_1.purpose) = .yes ∧ e (.localFacts check_b8e19ce71264_1.locality) = .yes ∧
    (∀ s ∈ check_b8e19ce71264_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_b8e19ce71264_1.general, e (.general s) = .yes) :=
  consistent_iff check_b8e19ce71264_1 e
example : tests check_b8e19ce71264_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《中卫市城乡居民饮用水安全保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b22d80d702d7
原文节选
第一条（节选）　为了保障城乡居民饮用水安全，根据《中华人民共和国水法》、《中华人民共和国水污染防治法》、《城市供水条例》等法律、法规的规定，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_c4b1c1c3b9c8_1 : Rule :=
  ⟨"保障城乡居民饮用水安全", ["中华人民共和国水法", "中华人民共和国水污染防治法", "城市供水条例"], some "等法律、法规的规定", "结合本市实际"⟩
theorem rule_c4b1c1c3b9c8_1 (e : Point → Fact) :
    review check_c4b1c1c3b9c8_1 e = .consistent ↔
    e (.aim check_c4b1c1c3b9c8_1.purpose) = .yes ∧ e (.localFacts check_c4b1c1c3b9c8_1.locality) = .yes ∧
    (∀ s ∈ check_c4b1c1c3b9c8_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_c4b1c1c3b9c8_1.general, e (.general s) = .yes) :=
  consistent_iff check_c4b1c1c3b9c8_1 e
example : tests check_c4b1c1c3b9c8_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《中卫市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754074b9331379
原文节选
第一条（节选）　为了促进公民文明行为，提升公民文明素质和社会文明水平，践行社会主义核心价值观，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_3f5cbf1f075b_1 : Rule :=
  ⟨"促进公民文明行为，提升公民文明素质和社会文明水平，践行社会主义核心价值观", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_3f5cbf1f075b_1 (e : Point → Fact) :
    review check_3f5cbf1f075b_1 e = .consistent ↔
    e (.aim check_3f5cbf1f075b_1.purpose) = .yes ∧ e (.localFacts check_3f5cbf1f075b_1.locality) = .yes ∧
    (∀ s ∈ check_3f5cbf1f075b_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_3f5cbf1f075b_1.general, e (.general s) = .yes) :=
  consistent_iff check_3f5cbf1f075b_1 e
example : tests check_3f5cbf1f075b_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
