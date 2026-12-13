import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《鄂州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdd7a70181d7f794ca424c
原文节选
第一条（节选）　为了规范养犬行为，保障公民健康和人身安全，维护社会公共秩序和市容环境卫生，促进全国文明典范城市建设，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_ed78a2cbabdc_1 : Rule :=
  ⟨"规范养犬行为，保障公民健康和人身安全，维护社会公共秩序和市容环境卫生，促进全国文明典范城市建设", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_ed78a2cbabdc_1 (e : Point → Fact) :
    review check_ed78a2cbabdc_1 e = .consistent ↔
    e (.aim check_ed78a2cbabdc_1.purpose) = .yes ∧ e (.localFacts check_ed78a2cbabdc_1.locality) = .yes ∧
    (∀ s ∈ check_ed78a2cbabdc_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_ed78a2cbabdc_1.general, e (.general s) = .yes) :=
  consistent_iff check_ed78a2cbabdc_1 e
example : tests check_ed78a2cbabdc_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《鄂州市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281773dc5800
原文节选
第一条（节选）　为了规范户外广告和招牌设置管理，根据《中华人民共和国广告法》、《湖北省城市市容和环境卫生管理条例》等有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_4cf09c1a358b_1 : Rule :=
  ⟨"规范户外广告和招牌设置管理", ["中华人民共和国广告法", "湖北省城市市容和环境卫生管理条例"], some "等有关法律、法规", "结合本市实际"⟩
theorem rule_4cf09c1a358b_1 (e : Point → Fact) :
    review check_4cf09c1a358b_1 e = .consistent ↔
    e (.aim check_4cf09c1a358b_1.purpose) = .yes ∧ e (.localFacts check_4cf09c1a358b_1.locality) = .yes ∧
    (∀ s ∈ check_4cf09c1a358b_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_4cf09c1a358b_1.general, e (.general s) = .yes) :=
  consistent_iff check_4cf09c1a358b_1 e
example : tests check_4cf09c1a358b_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《鄂州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830253f73ac
原文节选
第一条（节选）　为了依法促进公民文明行为，倡导文明风尚，培育和践行社会主义核心价值观，提升公民文明素养和社会文明水平，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_abfb1bdaf2ed_1 : Rule :=
  ⟨"依法促进公民文明行为，倡导文明风尚，培育和践行社会主义核心价值观，提升公民文明素养和社会文明水平", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_abfb1bdaf2ed_1 (e : Point → Fact) :
    review check_abfb1bdaf2ed_1 e = .consistent ↔
    e (.aim check_abfb1bdaf2ed_1.purpose) = .yes ∧ e (.localFacts check_abfb1bdaf2ed_1.locality) = .yes ∧
    (∀ s ∈ check_abfb1bdaf2ed_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_abfb1bdaf2ed_1.general, e (.general s) = .yes) :=
  consistent_iff check_abfb1bdaf2ed_1 e
example : tests check_abfb1bdaf2ed_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
