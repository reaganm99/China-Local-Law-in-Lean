import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《安阳市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a6b6259626488
原文节选
第一条（节选）　为了推进和规范城市更新工作，转变城市发展理念和发展方式，促进城市结构优化、动能转换、品质提升、绿色转型、文脉赓续、治理增效，建设创新、宜居、美丽、韧性、文明、智慧城市，推动城市高质量发展，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_5c2b80da91fe_1 : Rule :=
  ⟨"推进和规范城市更新工作，转变城市发展理念和发展方式，促进城市结构优化、动能转换、品质提升、绿色转型、文脉赓续、治理增效，建设创新、宜居、美丽、韧性、文明、智慧城市，推动城市高质量发展", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_5c2b80da91fe_1 (e : Point → Fact) :
    review check_5c2b80da91fe_1 e = .consistent ↔
    e (.aim check_5c2b80da91fe_1.purpose) = .yes ∧ e (.localFacts check_5c2b80da91fe_1.locality) = .yes ∧
    (∀ s ∈ check_5c2b80da91fe_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_5c2b80da91fe_1.general, e (.general s) = .yes) :=
  consistent_iff check_5c2b80da91fe_1 e
example : tests check_5c2b80da91fe_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《安阳市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d508f53830c27
原文节选
第一条（节选）　为了规范政务服务行为，提高行政效能，优化营商环境，建设服务型政府，推进治理体系和治理能力现代化，根据有关法律法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_d835a1b409e5_1 : Rule :=
  ⟨"规范政务服务行为，提高行政效能，优化营商环境，建设服务型政府，推进治理体系和治理能力现代化", [], some "有关法律法规", "结合本市实际"⟩
theorem rule_d835a1b409e5_1 (e : Point → Fact) :
    review check_d835a1b409e5_1 e = .consistent ↔
    e (.aim check_d835a1b409e5_1.purpose) = .yes ∧ e (.localFacts check_d835a1b409e5_1.locality) = .yes ∧
    (∀ s ∈ check_d835a1b409e5_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_d835a1b409e5_1.general, e (.general s) = .yes) :=
  consistent_iff check_d835a1b409e5_1 e
example : tests check_d835a1b409e5_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《安阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e06fb9e4a17
原文节选
第一条（节选）　为了引导和规范文明行为，培育和践行社会主义核心价值观，提升公民文明素质和社会文明程度，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_72fe52c6eb0c_1 : Rule :=
  ⟨"引导和规范文明行为，培育和践行社会主义核心价值观，提升公民文明素质和社会文明程度", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_72fe52c6eb0c_1 (e : Point → Fact) :
    review check_72fe52c6eb0c_1 e = .consistent ↔
    e (.aim check_72fe52c6eb0c_1.purpose) = .yes ∧ e (.localFacts check_72fe52c6eb0c_1.locality) = .yes ∧
    (∀ s ∈ check_72fe52c6eb0c_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_72fe52c6eb0c_1.general, e (.general s) = .yes) :=
  consistent_iff check_72fe52c6eb0c_1 e
example : tests check_72fe52c6eb0c_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《安阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919803bfc95465
原文节选
第一条（节选）　为了规范海绵城市建设和管理，涵养城市水资源，增强城市排水防涝能力，提升城市生态系统功能，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_91f45789c93e_1 : Rule :=
  ⟨"规范海绵城市建设和管理，涵养城市水资源，增强城市排水防涝能力，提升城市生态系统功能", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_91f45789c93e_1 (e : Point → Fact) :
    review check_91f45789c93e_1 e = .consistent ↔
    e (.aim check_91f45789c93e_1.purpose) = .yes ∧ e (.localFacts check_91f45789c93e_1.locality) = .yes ∧
    (∀ s ∈ check_91f45789c93e_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_91f45789c93e_1.general, e (.general s) = .yes) :=
  consistent_iff check_91f45789c93e_1 e
example : tests check_91f45789c93e_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
