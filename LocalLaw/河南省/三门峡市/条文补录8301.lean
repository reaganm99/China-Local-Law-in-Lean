import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《三门峡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804181b21a1a
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，引导和促进文明行为，提升公民道德素质和社会文明程度，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_dfe6c882ef56_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，引导和促进文明行为，提升公民道德素质和社会文明程度", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_dfe6c882ef56_1 (e : Point → Fact) :
    review check_dfe6c882ef56_1 e = .consistent ↔
    e (.aim check_dfe6c882ef56_1.purpose) = .yes ∧ e (.localFacts check_dfe6c882ef56_1.locality) = .yes ∧
    (∀ s ∈ check_dfe6c882ef56_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_dfe6c882ef56_1.general, e (.general s) = .yes) :=
  consistent_iff check_dfe6c882ef56_1 e
example : tests check_dfe6c882ef56_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《三门峡市白天鹅及其栖息地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805036c30e6b
原文节选
第一条（节选）　为了加强本市白天鹅及其栖息地保护，根据《中华人民共和国生态环境法典》、《中华人民共和国野生动物保护法》、《中华人民共和国自然保护区条例》、《河南省湿地保护条例》等有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_2667b19caf67_1 : Rule :=
  ⟨"加强本市白天鹅及其栖息地保护", ["中华人民共和国生态环境法典", "中华人民共和国野生动物保护法", "中华人民共和国自然保护区条例", "河南省湿地保护条例"], some "等有关法律、法规", "结合本市实际"⟩
theorem rule_2667b19caf67_1 (e : Point → Fact) :
    review check_2667b19caf67_1 e = .consistent ↔
    e (.aim check_2667b19caf67_1.purpose) = .yes ∧ e (.localFacts check_2667b19caf67_1.locality) = .yes ∧
    (∀ s ∈ check_2667b19caf67_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_2667b19caf67_1.general, e (.general s) = .yes) :=
  consistent_iff check_2667b19caf67_1 e
example : tests check_2667b19caf67_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《三门峡市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec4d1d3f5a5f
原文节选
第一条（节选）　为了加强红色资源保护利用，弘扬建党精神，传承红色基因，赓续红色血脉，培育和践行社会主义核心价值观，根据有关法律、法规，结合三门峡市实际，制定本条例。
制定目的与概括依据核对
-/
def check_481235dcac19_1 : Rule :=
  ⟨"加强红色资源保护利用，弘扬建党精神，传承红色基因，赓续红色血脉，培育和践行社会主义核心价值观", [], some "有关法律、法规", "结合三门峡市实际"⟩
theorem rule_481235dcac19_1 (e : Point → Fact) :
    review check_481235dcac19_1 e = .consistent ↔
    e (.aim check_481235dcac19_1.purpose) = .yes ∧ e (.localFacts check_481235dcac19_1.locality) = .yes ∧
    (∀ s ∈ check_481235dcac19_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_481235dcac19_1.general, e (.general s) = .yes) :=
  consistent_iff check_481235dcac19_1 e
example : tests check_481235dcac19_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
