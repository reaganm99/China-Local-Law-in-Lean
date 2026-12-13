import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《吉林市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bf8ee95d2497
原文节选
第一条（节选）　为规范养犬行为，维护社会公共秩序，维护市容和环境卫生，保障公民人身和财产安全，根据有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_c3481f729050_1 : Rule :=
  ⟨"规范养犬行为，维护社会公共秩序，维护市容和环境卫生，保障公民人身和财产安全", [], some "有关法律、法规的规定", "结合本市实际"⟩
theorem rule_c3481f729050_1 (e : Point → Fact) :
    review check_c3481f729050_1 e = .consistent ↔
    e (.aim check_c3481f729050_1.purpose) = .yes ∧ e (.localFacts check_c3481f729050_1.locality) = .yes ∧
    (∀ s ∈ check_c3481f729050_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_c3481f729050_1.general, e (.general s) = .yes) :=
  consistent_iff check_c3481f729050_1 e
example : tests check_c3481f729050_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《吉林市文明祭祀管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e96018616603f426460
原文节选
第一条（节选）　为了树立文明祭祀新风，倡导和鼓励文明祭祀、绿色祭祀，培育和践行社会主义核心价值观，促进社会主义精神文明和生态文明建设，根据《殡葬管理条例》等法律法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_2c90b9e5672d_1 : Rule :=
  ⟨"树立文明祭祀新风，倡导和鼓励文明祭祀、绿色祭祀，培育和践行社会主义核心价值观，促进社会主义精神文明和生态文明建设", ["殡葬管理条例"], some "等法律法规", "结合本市实际"⟩
theorem rule_2c90b9e5672d_1 (e : Point → Fact) :
    review check_2c90b9e5672d_1 e = .consistent ↔
    e (.aim check_2c90b9e5672d_1.purpose) = .yes ∧ e (.localFacts check_2c90b9e5672d_1.locality) = .yes ∧
    (∀ s ∈ check_2c90b9e5672d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_2c90b9e5672d_1.general, e (.general s) = .yes) :=
  consistent_iff check_2c90b9e5672d_1 e
example : tests check_2c90b9e5672d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《吉林市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176884a39dc067b
原文节选
第一条（节选）　为深入培育和践行社会主义核心价值观，促进和引导文明行为，提高公民文明素质和社会文明程度，根据有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_043e2d3e4340_1 : Rule :=
  ⟨"深入培育和践行社会主义核心价值观，促进和引导文明行为，提高公民文明素质和社会文明程度", [], some "有关法律、法规的规定", "结合本市实际"⟩
theorem rule_043e2d3e4340_1 (e : Point → Fact) :
    review check_043e2d3e4340_1 e = .consistent ↔
    e (.aim check_043e2d3e4340_1.purpose) = .yes ∧ e (.localFacts check_043e2d3e4340_1.locality) = .yes ∧
    (∀ s ∈ check_043e2d3e4340_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_043e2d3e4340_1.general, e (.general s) = .yes) :=
  consistent_iff check_043e2d3e4340_1 e
example : tests check_043e2d3e4340_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《吉林市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666df9ccb01c2
原文节选
第一条（节选）　为加强档案管理，有效保护和利用档案，为经济建设和社会发展服务，根据《中华人民共和国档案法》和《吉林省档案条例》等有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_b19f1ba95a1e_1 : Rule :=
  ⟨"加强档案管理，有效保护和利用档案，为经济建设和社会发展服务", ["中华人民共和国档案法", "吉林省档案条例"], some "等有关法律、法规", "结合本市实际"⟩
theorem rule_b19f1ba95a1e_1 (e : Point → Fact) :
    review check_b19f1ba95a1e_1 e = .consistent ↔
    e (.aim check_b19f1ba95a1e_1.purpose) = .yes ∧ e (.localFacts check_b19f1ba95a1e_1.locality) = .yes ∧
    (∀ s ∈ check_b19f1ba95a1e_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_b19f1ba95a1e_1.general, e (.general s) = .yes) :=
  consistent_iff check_b19f1ba95a1e_1 e
example : tests check_b19f1ba95a1e_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
