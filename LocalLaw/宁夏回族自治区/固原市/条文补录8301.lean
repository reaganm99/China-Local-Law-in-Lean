import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《固原市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a931052a3cf6
原文节选
第一条（节选）　为了加强市容管理，创建整洁、卫生、文明的城市环境，根据有关法律、法规规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_dca5e18cc380_1 : Rule :=
  ⟨"加强市容管理，创建整洁、卫生、文明的城市环境", [], some "有关法律、法规规定", "结合本市实际"⟩
theorem rule_dca5e18cc380_1 (e : Point → Fact) :
    review check_dca5e18cc380_1 e = .consistent ↔
    e (.aim check_dca5e18cc380_1.purpose) = .yes ∧ e (.localFacts check_dca5e18cc380_1.locality) = .yes ∧
    (∀ s ∈ check_dca5e18cc380_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_dca5e18cc380_1.general, e (.general s) = .yes) :=
  consistent_iff check_dca5e18cc380_1 e
example : tests check_dca5e18cc380_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《固原市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a0263fc4a613a
原文节选
第一条（节选）　为了加强精神文明建设，规范和促进公民文明行为，提高社会文明程度，培育和践行社会主义核心价值观，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_17f1a77338db_1 : Rule :=
  ⟨"加强精神文明建设，规范和促进公民文明行为，提高社会文明程度，培育和践行社会主义核心价值观", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_17f1a77338db_1 (e : Point → Fact) :
    review check_17f1a77338db_1 e = .consistent ↔
    e (.aim check_17f1a77338db_1.purpose) = .yes ∧ e (.localFacts check_17f1a77338db_1.locality) = .yes ∧
    (∀ s ∈ check_17f1a77338db_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_17f1a77338db_1.general, e (.general s) = .yes) :=
  consistent_iff check_17f1a77338db_1 e
example : tests check_17f1a77338db_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《固原市须弥山石窟保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c972e6fb6
原文节选
第一条（节选）　为了加强对须弥山石窟的保护和管理，根据《中华人民共和国文物保护法》《中华人民共和国文物保护法实施条例》和有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_03a2da79ab3e_1 : Rule :=
  ⟨"加强对须弥山石窟的保护和管理", ["中华人民共和国文物保护法", "中华人民共和国文物保护法实施条例"], some "和有关法律、法规", "结合本市实际"⟩
theorem rule_03a2da79ab3e_1 (e : Point → Fact) :
    review check_03a2da79ab3e_1 e = .consistent ↔
    e (.aim check_03a2da79ab3e_1.purpose) = .yes ∧ e (.localFacts check_03a2da79ab3e_1.locality) = .yes ∧
    (∀ s ∈ check_03a2da79ab3e_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_03a2da79ab3e_1.general, e (.general s) = .yes) :=
  consistent_iff check_03a2da79ab3e_1 e
example : tests check_03a2da79ab3e_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
