import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《秦皇岛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad96d13902
原文节选
第一条（节选）　为了加强养犬管理，规范养犬行为，保障公民健康和人身安全，维护社会公共秩序，保持市容环境卫生，促进文明城市建设，根据有关法律法规规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_f0827efcffa1_1 : Rule :=
  ⟨"加强养犬管理，规范养犬行为，保障公民健康和人身安全，维护社会公共秩序，保持市容环境卫生，促进文明城市建设", [], some "有关法律法规规定", "结合本市实际"⟩
theorem rule_f0827efcffa1_1 (e : Point → Fact) :
    review check_f0827efcffa1_1 e = .consistent ↔
    e (.aim check_f0827efcffa1_1.purpose) = .yes ∧ e (.localFacts check_f0827efcffa1_1.locality) = .yes ∧
    (∀ s ∈ check_f0827efcffa1_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_f0827efcffa1_1.general, e (.general s) = .yes) :=
  consistent_iff check_f0827efcffa1_1 e
example : tests check_f0827efcffa1_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《秦皇岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169af3ade391d
原文节选
第一条（节选）　为了引导和促进公民文明行为，培育和践行社会主义核心价值观，提升公民文明素质和社会文明程度，促进文明秦皇岛和国际一流旅游城市建设，根据有关法律法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_c340d8a07de7_1 : Rule :=
  ⟨"引导和促进公民文明行为，培育和践行社会主义核心价值观，提升公民文明素质和社会文明程度，促进文明秦皇岛和国际一流旅游城市建设", [], some "有关法律法规", "结合本市实际"⟩
theorem rule_c340d8a07de7_1 (e : Point → Fact) :
    review check_c340d8a07de7_1 e = .consistent ↔
    e (.aim check_c340d8a07de7_1.purpose) = .yes ∧ e (.localFacts check_c340d8a07de7_1.locality) = .yes ∧
    (∀ s ∈ check_c340d8a07de7_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_c340d8a07de7_1.general, e (.general s) = .yes) :=
  consistent_iff check_c340d8a07de7_1 e
example : tests check_c340d8a07de7_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《秦皇岛市沿海防护林条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169adc44c371d
原文节选
第一条（节选）　为了践行绿水青山就是金山银山理念，加强沿海防护林的规划、建设、管理和保护，保障沿海防护林生态安全，改善沿海生态环境，建设生态文明，根据《中华人民共和国森林法》《中华人民共和国环境保护法》等有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_ca4279ab4aa8_1 : Rule :=
  ⟨"践行绿水青山就是金山银山理念，加强沿海防护林的规划、建设、管理和保护，保障沿海防护林生态安全，改善沿海生态环境，建设生态文明", ["中华人民共和国森林法", "中华人民共和国环境保护法"], some "等有关法律、法规", "结合本市实际"⟩
theorem rule_ca4279ab4aa8_1 (e : Point → Fact) :
    review check_ca4279ab4aa8_1 e = .consistent ↔
    e (.aim check_ca4279ab4aa8_1.purpose) = .yes ∧ e (.localFacts check_ca4279ab4aa8_1.locality) = .yes ∧
    (∀ s ∈ check_ca4279ab4aa8_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_ca4279ab4aa8_1.general, e (.general s) = .yes) :=
  consistent_iff check_ca4279ab4aa8_1 e
example : tests check_ca4279ab4aa8_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《秦皇岛市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911c1f3e09
原文节选
第一条（节选）　为了加强爱国卫生工作，动员全社会广泛参与爱国卫生运动，提高人民群众的健康意识和健康水平，促进健康秦皇岛建设，根据有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_56ab34e53f30_1 : Rule :=
  ⟨"加强爱国卫生工作，动员全社会广泛参与爱国卫生运动，提高人民群众的健康意识和健康水平，促进健康秦皇岛建设", [], some "有关法律、法规的规定", "结合本市实际"⟩
theorem rule_56ab34e53f30_1 (e : Point → Fact) :
    review check_56ab34e53f30_1 e = .consistent ↔
    e (.aim check_56ab34e53f30_1.purpose) = .yes ∧ e (.localFacts check_56ab34e53f30_1.locality) = .yes ∧
    (∀ s ∈ check_56ab34e53f30_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_56ab34e53f30_1.general, e (.general s) = .yes) :=
  consistent_iff check_56ab34e53f30_1 e
example : tests check_56ab34e53f30_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《秦皇岛市碣石山葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a02c8a082439c
原文节选
第一条（节选）　为了加强碣石山葡萄酒产区保护，保障产区葡萄酒品质，培育知名品牌，促进产业融合，推进葡萄酒产业高质量发展，打造特色农业强市，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_f0eaa9326ff2_1 : Rule :=
  ⟨"加强碣石山葡萄酒产区保护，保障产区葡萄酒品质，培育知名品牌，促进产业融合，推进葡萄酒产业高质量发展，打造特色农业强市", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_f0eaa9326ff2_1 (e : Point → Fact) :
    review check_f0eaa9326ff2_1 e = .consistent ↔
    e (.aim check_f0eaa9326ff2_1.purpose) = .yes ∧ e (.localFacts check_f0eaa9326ff2_1.locality) = .yes ∧
    (∀ s ∈ check_f0eaa9326ff2_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_f0eaa9326ff2_1.general, e (.general s) = .yes) :=
  consistent_iff check_f0eaa9326ff2_1 e
example : tests check_f0eaa9326ff2_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《秦皇岛市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169911ba236a6
原文节选
第一条（节选）　为了加强长城保护，规范长城利用行为，根据《中华人民共和国文物保护法》《长城保护条例》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_c9e49466a76d_1 : Rule :=
  ⟨"加强长城保护，规范长城利用行为", ["中华人民共和国文物保护法", "长城保护条例"], some "等法律、法规", "结合本市实际"⟩
theorem rule_c9e49466a76d_1 (e : Point → Fact) :
    review check_c9e49466a76d_1 e = .consistent ↔
    e (.aim check_c9e49466a76d_1.purpose) = .yes ∧ e (.localFacts check_c9e49466a76d_1.locality) = .yes ∧
    (∀ s ∈ check_c9e49466a76d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_c9e49466a76d_1.general, e (.general s) = .yes) :=
  consistent_iff check_c9e49466a76d_1 e
example : tests check_c9e49466a76d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
