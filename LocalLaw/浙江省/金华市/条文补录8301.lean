import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《金华市企业科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f019817312c390504
原文节选
第一条（节选）　为了优化企业科技创新生态，激发企业科技创新活力，因地制宜发展新质生产力，根据《中华人民共和国科学技术进步法》《中华人民共和国促进科技成果转化法》《浙江省科学技术进步条例》《浙江省促进科技成果转化条例》等有关法律法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_c1dca7bc2f89_1 : Rule :=
  ⟨"优化企业科技创新生态，激发企业科技创新活力，因地制宜发展新质生产力", ["中华人民共和国科学技术进步法", "中华人民共和国促进科技成果转化法", "浙江省科学技术进步条例", "浙江省促进科技成果转化条例"], some "等有关法律法规", "结合本市实际"⟩
theorem rule_c1dca7bc2f89_1 (e : Point → Fact) :
    review check_c1dca7bc2f89_1 e = .consistent ↔
    e (.aim check_c1dca7bc2f89_1.purpose) = .yes ∧ e (.localFacts check_c1dca7bc2f89_1.locality) = .yes ∧
    (∀ s ∈ check_c1dca7bc2f89_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_c1dca7bc2f89_1.general, e (.general s) = .yes) :=
  consistent_iff check_c1dca7bc2f89_1 e
example : tests check_c1dca7bc2f89_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《金华市养犬管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016556a468a0067f
原文节选
第一条（节选）　为了加强养犬管理，规范养犬行为，维护社会公共秩序，改善城乡环境卫生，保障公众健康和人身安全，根据有关法律、法规，结合本市实际，制定本规定。
制定目的与概括依据核对
-/
def check_4b009fa80391_1 : Rule :=
  ⟨"加强养犬管理，规范养犬行为，维护社会公共秩序，改善城乡环境卫生，保障公众健康和人身安全", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_4b009fa80391_1 (e : Point → Fact) :
    review check_4b009fa80391_1 e = .consistent ↔
    e (.aim check_4b009fa80391_1.purpose) = .yes ∧ e (.localFacts check_4b009fa80391_1.locality) = .yes ∧
    (∀ s ∈ check_4b009fa80391_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_4b009fa80391_1.general, e (.general s) = .yes) :=
  consistent_iff check_4b009fa80391_1 e
example : tests check_4b009fa80391_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《金华市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a662c5903dc
原文节选
第一条（节选）　为了引导和促进公民文明行为，提高公民文明素质和社会文明程度，培育和践行社会主义核心价值观，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_801df106f9dd_1 : Rule :=
  ⟨"引导和促进公民文明行为，提高公民文明素质和社会文明程度，培育和践行社会主义核心价值观", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_801df106f9dd_1 (e : Point → Fact) :
    review check_801df106f9dd_1 e = .consistent ↔
    e (.aim check_801df106f9dd_1.purpose) = .yes ∧ e (.localFacts check_801df106f9dd_1.locality) = .yes ∧
    (∀ s ∈ check_801df106f9dd_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_801df106f9dd_1.general, e (.general s) = .yes) :=
  consistent_iff check_801df106f9dd_1 e
example : tests check_801df106f9dd_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《金华市海绵城市规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cfc71ab9238d1
原文节选
第一条（节选）　为了系统推进海绵城市规划建设管理，增强城市雨洪自然调节能力，保护和改善水生态环境，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_bc4afa78558e_1 : Rule :=
  ⟨"系统推进海绵城市规划建设管理，增强城市雨洪自然调节能力，保护和改善水生态环境", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_bc4afa78558e_1 (e : Point → Fact) :
    review check_bc4afa78558e_1 e = .consistent ↔
    e (.aim check_bc4afa78558e_1.purpose) = .yes ∧ e (.localFacts check_bc4afa78558e_1.locality) = .yes ∧
    (∀ s ∈ check_bc4afa78558e_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_bc4afa78558e_1.general, e (.general s) = .yes) :=
  consistent_iff check_bc4afa78558e_1 e
example : tests check_bc4afa78558e_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《金华市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894407afff10bf
原文节选
第一条（节选）　为了加强红色资源保护利用，传承红色基因，赓续红色血脉，弘扬红色文化，培育和践行社会主义核心价值观，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_c75a32c3a4b7_1 : Rule :=
  ⟨"加强红色资源保护利用，传承红色基因，赓续红色血脉，弘扬红色文化，培育和践行社会主义核心价值观", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_c75a32c3a4b7_1 (e : Point → Fact) :
    review check_c75a32c3a4b7_1 e = .consistent ↔
    e (.aim check_c75a32c3a4b7_1.purpose) = .yes ∧ e (.localFacts check_c75a32c3a4b7_1.locality) = .yes ∧
    (∀ s ∈ check_c75a32c3a4b7_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_c75a32c3a4b7_1.general, e (.general s) = .yes) :=
  consistent_iff check_c75a32c3a4b7_1 e
example : tests check_c75a32c3a4b7_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
