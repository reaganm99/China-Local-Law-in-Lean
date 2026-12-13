import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《阳泉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819fd8101f0d
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，引导和促进文明行为，提升公民文明素质和社会文明程度，根据有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_4a9ba984cbda_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，引导和促进文明行为，提升公民文明素质和社会文明程度", [], some "有关法律、法规的规定", "结合本市实际"⟩
theorem rule_4a9ba984cbda_1 (e : Point → Fact) :
    review check_4a9ba984cbda_1 e = .consistent ↔
    e (.aim check_4a9ba984cbda_1.purpose) = .yes ∧ e (.localFacts check_4a9ba984cbda_1.locality) = .yes ∧
    (∀ s ∈ check_4a9ba984cbda_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_4a9ba984cbda_1.general, e (.general s) = .yes) :=
  consistent_iff check_4a9ba984cbda_1 e
example : tests check_4a9ba984cbda_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《阳泉市野外用火管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cbbdf0a152da4
原文节选
第一条（节选）　为了规范野外用火行为，预防森林草原火灾，保护生态环境和人民生命财产安全，依据《中华人民共和国森林法》、《森林防火条例》、《山西省人民代表大会常务委员会关于禁止野外用火的决定》等法律、法规，结合本市实际，制定本规定。
制定目的与混合依据核对
-/
def check_f817f495db3f_1 : Rule :=
  ⟨"规范野外用火行为，预防森林草原火灾，保护生态环境和人民生命财产安全", ["中华人民共和国森林法", "森林防火条例", "山西省人民代表大会常务委员会关于禁止野外用火的决定"], some "等法律、法规", "结合本市实际"⟩
theorem rule_f817f495db3f_1 (e : Point → Fact) :
    review check_f817f495db3f_1 e = .consistent ↔
    e (.aim check_f817f495db3f_1.purpose) = .yes ∧ e (.localFacts check_f817f495db3f_1.locality) = .yes ∧
    (∀ s ∈ check_f817f495db3f_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_f817f495db3f_1.general, e (.general s) = .yes) :=
  consistent_iff check_f817f495db3f_1 e
example : tests check_f817f495db3f_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《阳泉市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747b0bb12d136e
原文节选
第一条（节选）　为了加强集中供热管理，规范供热用热行为，维护热用户、供热企业和热源企业的合法权益，保障供热安全，促进城乡供热事业健康发展，根据有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_574e8e95fe28_1 : Rule :=
  ⟨"加强集中供热管理，规范供热用热行为，维护热用户、供热企业和热源企业的合法权益，保障供热安全，促进城乡供热事业健康发展", [], some "有关法律、法规的规定", "结合本市实际"⟩
theorem rule_574e8e95fe28_1 (e : Point → Fact) :
    review check_574e8e95fe28_1 e = .consistent ↔
    e (.aim check_574e8e95fe28_1.purpose) = .yes ∧ e (.localFacts check_574e8e95fe28_1.locality) = .yes ∧
    (∀ s ∈ check_574e8e95fe28_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_574e8e95fe28_1.general, e (.general s) = .yes) :=
  consistent_iff check_574e8e95fe28_1 e
example : tests check_574e8e95fe28_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
