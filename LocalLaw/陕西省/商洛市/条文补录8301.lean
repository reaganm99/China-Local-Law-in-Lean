import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《商洛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882903facf24f0
原文节选
第一条（节选）　为加强养犬管理，规范养犬行为，保障公众健康和人身安全，维护社会公共秩序和环境卫生，根据有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_2c9f7054c36e_1 : Rule :=
  ⟨"加强养犬管理，规范养犬行为，保障公众健康和人身安全，维护社会公共秩序和环境卫生", [], some "有关法律、法规的规定", "结合本市实际"⟩
theorem rule_2c9f7054c36e_1 (e : Point → Fact) :
    review check_2c9f7054c36e_1 e = .consistent ↔
    e (.aim check_2c9f7054c36e_1.purpose) = .yes ∧ e (.localFacts check_2c9f7054c36e_1.locality) = .yes ∧
    (∀ s ∈ check_2c9f7054c36e_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_2c9f7054c36e_1.general, e (.general s) = .yes) :=
  consistent_iff check_2c9f7054c36e_1 e
example : tests check_2c9f7054c36e_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《商洛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193491d02ef445d
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，引导、规范和促进文明行为，提升公民文明素养和社会文明程度，推动社会文明进步，建设美丽中国先行区，根据相关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_230b6b215b5e_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，引导、规范和促进文明行为，提升公民文明素养和社会文明程度，推动社会文明进步，建设美丽中国先行区", [], some "相关法律、法规", "结合本市实际"⟩
theorem rule_230b6b215b5e_1 (e : Point → Fact) :
    review check_230b6b215b5e_1 e = .consistent ↔
    e (.aim check_230b6b215b5e_1.purpose) = .yes ∧ e (.localFacts check_230b6b215b5e_1.locality) = .yes ∧
    (∀ s ∈ check_230b6b215b5e_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_230b6b215b5e_1.general, e (.general s) = .yes) :=
  consistent_iff check_230b6b215b5e_1 e
example : tests check_230b6b215b5e_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《商洛市陕南民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ab208994bb0
原文节选
第一条（节选）　为了保护传承发展陕南民歌，弘扬中华优秀传统文化，践行社会主义核心价值观，根据《中华人民共和国非物质文化遗产法》、《中华人民共和国公共文化服务保障法》、《陕西省非物质文化遗产条例》等法律法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_b5ce8fb7e257_1 : Rule :=
  ⟨"保护传承发展陕南民歌，弘扬中华优秀传统文化，践行社会主义核心价值观", ["中华人民共和国非物质文化遗产法", "中华人民共和国公共文化服务保障法", "陕西省非物质文化遗产条例"], some "等法律法规", "结合本市实际"⟩
theorem rule_b5ce8fb7e257_1 (e : Point → Fact) :
    review check_b5ce8fb7e257_1 e = .consistent ↔
    e (.aim check_b5ce8fb7e257_1.purpose) = .yes ∧ e (.localFacts check_b5ce8fb7e257_1.locality) = .yes ∧
    (∀ s ∈ check_b5ce8fb7e257_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_b5ce8fb7e257_1.general, e (.general s) = .yes) :=
  consistent_iff check_b5ce8fb7e257_1 e
example : tests check_b5ce8fb7e257_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
